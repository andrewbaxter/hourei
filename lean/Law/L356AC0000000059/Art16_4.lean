import Horei
import Law.L129AC0000000089.Persons
import Law.L129AC0000000089.Art141
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art4
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art30
import Law.L356AC0000000059.Art41
import Law.L356AC0000000059.Art59

/-! # 銀行法 第十六条の四（銀行等による議決権の取得等の制限）

銀行又はその子会社が国内の会社の議決権を合算して基準議決権数（総株主等の議決権の百分の五）を超えて
取得・保有することの禁止（第一項）、内閣府令で定める事由による場合の例外と一年の保有制限（第二項）、
その承認の範囲と条件（第三項）、合併等の場合の例外と認可の禁止（第四項）、処分の条件（第五項）、
子会社の保有分のみなし（第六項）、特定子会社のみなし（第七項）、特例対象会社の定義（第八項）、
議決権の数え方（第九項、第二条第十一項の準用）を符号化する。

読み方（関係による符号化、`Horei.Relation`）:

* 銀行、会社、子会社は人（`Ref «民法».«人»`）であり、銀行・子会社・国内の会社・総株主等の議決権・保有する
  議決権は第二条、第十六条の二第一項各号の会社・特定子会社・特例持株会社・子会社対象銀行等は第十六条の二の
  定義による。本条の事実は `«第十六条の四の事実»` に置き、これは第十六条の二の `«第十六条の二の事実»`、
  第三十条の合併及び会社分割等の事実、第四十一条の事実（第四条第一項の免許を受けた日）を拡張する。
  旧符号化の `«第十六条の四の会社の事実»`（`«番号»` で関係者の主体と対応させた記録）、`«第十六条の四の事実»` の
  会社の一覧と `«子会社の範囲に関する事実の部分»` はなくなつた。会社だけについての事実はその会社の事実、銀行と
  会社の間の事実（事由が生じた日、承認、各号に定める日に保有することとなる議決権の数、条件）は二人の事実である。
* 「合算する銀行又はその子会社」は人の一覧である（旧 `«合算する銀行又はその子会社の番号»` を
  `«合算する銀行又はその子会社»` とした。）。
* 基準議決権数は有理数（総株主等の議決権 × 百分の五）とし、超えるかは「百倍した議決権の数 ＞ 総株主等の議決権 × 五」と自然数で比べる。第十六条の二の
  `«合算して基準議決権数を超える議決権を保有する»` は本条第一項のプレースホルダーである（循環のため）。
* 第二項ただし書の承認は、繰り返されうる内閣総理大臣の行為として実体（`«第十六条の四第二項ただし書の承認»`）とし、
  承認をした日、対象とした議決権の数、条件をその承認の事実とする。旧符号化は承認の有無だけを見ていたが、
  「あらかじめ」承認を受けた場合に限るので、承認をした日が一年の期間の末日以前であることを要するものとした
  （読み誤りの訂正）。
* 第四項各号の事由は、旧符号化では銀行の事実の列挙（`«第四項の事由»`）に日付と認可の有無を持たせていたが、
  第一号は銀行とその子会社対象銀行等の間の事実（第十六条の二の子会社となつた日と第四項の認可を受けた日）、
  第二号・第三号は第三十条の合併（`«合併»`）、第四号から第六号までは第三十条の会社分割等
  （`«銀行法施行令».«会社分割等»`）の事実で判断する。第三十条第一項から第三項までの認可は同条の定義を呼ぶ
  （旧符号化のプレースホルダーを解消した。）。合併が新設合併か、合併をした日、会社分割が吸収分割か共同新設分割か、分割により事業を
  承継する会社、会社分割等をした日は本条で合併・会社分割等の事実として置く。当該銀行に係る合併・会社分割等は
  銀行の事実（すべてを挙げる。）とする。第四号の免許を受けた日は第四十一条の事実による。
* 第三項・第五項の「条件としなければならない」は、承認・認可をする行政機関の義務（あらかじめ、特定の者に対して
  負うものではない）とする。義務を負う行政機関は、第五十九条により当該権限を行う行政機関である。第二項の承認の
  権限は本条が定め、第四項第四号の免許の権限は第四条の `«第四条第一項の免許の権限»` である。金融機関の合併及び転換に関する法律第五条第一項の認可は同法の権限の
  委任が符号化されていないので内閣総理大臣とする（PLACEHOLDER）。
* 第七項の「第十六条の二第一項第十二号に掲げる会社、特別事業再生会社又は同項第十四号に掲げる会社」は、
  同項第十二号・第十四号の会社の限定（特定子会社以外の子会社による保有）がこの項の判断そのものに
  依存するので、限定を除いた会社の類型（新たな事業分野を開拓する会社等）で判断する。
* 旧符号化の `lint: allow party` のうち第八項のもの（特殊の関係）は不要になつたので削つた。
* 第八項の委任事項（内閣府令で定める会社、内閣府令で定める特殊の関係）は、施行規則第十七条の七の三が当該銀行又はその
  子会社との関係と日付つきの事実で定めるので、当該銀行と判断の日を受け取る。特例対象会社・国内の会社の判断も判断の日を
  受け取り、各規定はその基準日（第一項・第二項・第六項）又は当該各号に定める日（第四項ただし書・第五項）を渡す。 -/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第二項ただし書・第三項: 内閣総理大臣がした一の承認。 -/
@[provision "16_4/3", term "同項の承認" en "the approval under that paragraph", entity]
structure «第十六条の四第二項ただし書の承認» where
  deriving Repr, DecidableEq

/-- 第十六条の四の判断に必要な事実。会社だけについての事実は会社の事実、銀行と会社の間の事実は二人の事実、
合併・会社分割等についての事実はその合併・会社分割等の事実とする。 -/
@[provision "16_4", situation]
structure «第十六条の四の事実» extends «第十六条の二の事実», «第三十条第一項の合併の事実»,
    «第三十条の会社分割等の事実», «第四十一条の事実» where
  /-- 第八項: 当該銀行について、その会社が、判断の日に、地域の活性化に資すると認められる事業活動を行う会社として
  内閣府令で定める会社（特例対象会社の類型）に該当するか（委任事項。施行規則第十七条の七の三第一項から第三項までは
  当該銀行又はその子会社との関係と日付つきの事実で定める。）。 -/
  «特例対象会社として内閣府令で定める会社に該当する» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → («日» : Date) → Bool
  /-- 第八項: 当該銀行について、その会社が、判断の日に、他の会社と内閣府令で定める特殊の関係にあるか（委任事項。
  施行規則第十七条の七の三第四項の括弧書は当該銀行又はその子会社の保有で定める。）。 -/
  «内閣府令で定める特殊の関係にある» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») →
    («他の会社» : Ref «民法».«人») → («日» : Date) → Bool
  /-- 第二項: 担保権の実行による株式等の取得その他の内閣府令で定める事由により、当該銀行又はその子会社が
  その会社の議決権を基準議決権数を超えて取得し、又は保有することとなつた日。そうでなければ none。 -/
  «内閣府令で定める事由により超えることとなつた日» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Option Date
  /-- 第二項ただし書: その会社の議決権について当該銀行が受けた内閣総理大臣の承認。受けていなければ none。 -/
  «受けた第二項ただし書の承認» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») →
    Option (Ref «第十六条の四第二項ただし書の承認»)
  /-- 第二項ただし書: 承認をした日。 -/
  «第二項ただし書の承認をした日» : Ref «第十六条の四第二項ただし書の承認» → Date
  /-- 第三項: 承認の対象とした議決権の数（基準議決権数を超える部分のうち、保有を認めたもの）。 -/
  «第二項ただし書の承認の対象とした議決権の数» : Ref «第十六条の四第二項ただし書の承認» → Nat
  /-- 第三項: 基準議決権数を超える部分の議決権を速やかに処分することを条件としたか。 -/
  «第二項ただし書の承認で速やかに処分することを条件とした» : Ref «第十六条の四第二項ただし書の承認» → Bool
  /-- 第四項第一号: 当該銀行がその会社を子会社としたことが内閣府令で定める場合に該当するか（委任事項）。 -/
  «第十六条の四第四項第一号の内閣府令で定める場合に該当する» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第四項第二号・第三号: 当該銀行がした合併（当該銀行が当事者である合併、又は当該銀行を設立した合併。すべてを
  挙げる。当該銀行との関係は第三十条の `«合併の当事者である会社»`・`«合併後存続し又は合併により設立される会社»` で判断する。）。 -/
  «第十六条の四_当該銀行に係る合併» : Ref «民法».«人» → List (Ref «合併»)
  /-- 第四項第二号: その合併が合併により会社を設立するもの（新設合併）であるか。 -/
  «第十六条の四_合併により設立する» : Ref «合併» → Bool
  /-- 第四項第二号・第三号: その合併をした日（合併により設立された日）。 -/
  «第十六条の四_合併をした日» : Ref «合併» → Date
  /-- 第四項第二号・第三号: その合併について金融機関の合併及び転換に関する法律第五条第一項の認可を受けたか。 -/
  «第十六条の四_合併転換法第五条第一項の認可を受けた» : Ref «合併» → Bool
  /-- 第四項第四号から第六号まで: 当該銀行に係る会社分割又は事業の譲受け（すべてを挙げる。）。 -/
  «第十六条の四_当該銀行に係る会社分割等» : Ref «民法».«人» → List (Ref «銀行法施行令».«会社分割等»)
  /-- 第四項第四号: その会社分割が共同新設分割（二以上の会社が共同してする新設分割）であるか（会社分割である
  場合に限つて問う。）。 -/
  «第十六条の四_共同新設分割» : Ref «銀行法施行令».«会社分割等» → Bool
  /-- 第四項第五号: その会社分割が吸収分割であるか（会社分割である場合に限つて問う。）。 -/
  «第十六条の四_吸収分割» : Ref «銀行法施行令».«会社分割等» → Bool
  /-- 第四項第四号・第五号: 吸収分割により事業を承継する会社、又は新設分割により設立される会社（会社分割で
  ある場合に限つて問う。）。 -/
  «第十六条の四_分割により事業を承継する会社» : Ref «銀行法施行令».«会社分割等» → Ref «民法».«人»
  /-- 第四項第五号・第六号: その吸収分割又は事業の譲受けをした日。 -/
  «第十六条の四_会社分割等をした日» : Ref «銀行法施行令».«会社分割等» → Date
  /-- 第四項第五号: その吸収分割による事業の承継が内閣府令で定める場合に該当するか（委任事項）。 -/
  «第十六条の四第四項第五号の内閣府令で定める場合に該当する» : Ref «銀行法施行令».«会社分割等» → Bool
  /-- 第四項第六号: その事業の譲受けが内閣府令で定める場合に該当するか（委任事項）。 -/
  «第十六条の四第四項第六号の内閣府令で定める場合に該当する» : Ref «銀行法施行令».«会社分割等» → Bool
  /-- 第四項: 同項各号に定める日に当該銀行又はその子会社が合算して保有することとなるその会社の議決権の数。 -/
  «第四項各号に定める日に保有することとなる議決権の数» :
    («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Nat
  /-- 第五項: 認可に際し、その会社の議決権のうち基準議決権数を超える部分の議決権を処分することが条件と
  されたか。 -/
  «第五項の条件が付された» : («銀行» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
attribute [provision "16_4/8", term "地域の活性化に資すると認められる事業活動を行う会社として内閣府令で定める会社" en "company specified by Cabinet Office Order as a company engaged in business activities recognized as contributing to regional revitalization"] «銀行法».«第十六条の四の事実».«特例対象会社として内閣府令で定める会社に該当する»
attribute [provision "16_4/8", term "内閣府令で定める特殊の関係のある会社" en "company having a special relationship specified by Cabinet Office Order"] «銀行法».«第十六条の四の事実».«内閣府令で定める特殊の関係にある»
attribute [provision "16_4/2", term "その取得し、又は保有することとなつた日" en "date on which the voting rights came to be acquired or held"] «銀行法».«第十六条の四の事実».«内閣府令で定める事由により超えることとなつた日»
attribute [provision "16_4/2", term "内閣総理大臣の承認を受け" en "receive the approval of the Prime Minister"] «銀行法».«第十六条の四の事実».«受けた第二項ただし書の承認»
attribute [provision "16_4/2", term "あらかじめ内閣総理大臣の承認を受け" en "receive the approval of the Prime Minister in advance"] «銀行法».«第十六条の四の事実».«第二項ただし書の承認をした日»
attribute [provision "16_4/3", term "同項の承認の対象" en "what the approval under that paragraph covers"] «銀行法».«第十六条の四の事実».«第二項ただし書の承認の対象とした議決権の数»
attribute [provision "16_4/3", term "速やかに処分することを条件とし" en "make prompt disposal a condition"] «銀行法».«第十六条の四の事実».«第二項ただし書の承認で速やかに処分することを条件とした»
attribute [provision "16_4/4/1", term "内閣府令で定める場合" en "case specified by Cabinet Office Order"] «銀行法».«第十六条の四の事実».«第十六条の四第四項第一号の内閣府令で定める場合に該当する»
attribute [provision "16_4/4/3", term "合併をした" context "認可を受けて合併をしたとき" en "has merged (the mergers the bank made or was established by)"] «銀行法».«第十六条の四の事実».«第十六条の四_当該銀行に係る合併»
attribute [provision "16_4/4/2", term "合併により設立された" en "established by the merger"] «銀行法».«第十六条の四の事実».«第十六条の四_合併により設立する»
attribute [provision "16_4/4/3", term "合併をした日" en "date of the merger"] «銀行法».«第十六条の四の事実».«第十六条の四_合併をした日»
attribute [provision "16_4/4/2", term "金融機関の合併及び転換に関する法律第五条第一項（認可）" en "Article 5(1) (Authorization) of the Act on Mergers and Conversions of Financial Institutions"] «銀行法».«第十六条の四の事実».«第十六条の四_合併転換法第五条第一項の認可を受けた»
attribute [provision "16_4/4/5", term "吸収分割により事業を承継" en "succeed to a business by absorption-type company split"] «銀行法».«第十六条の四の事実».«第十六条の四_当該銀行に係る会社分割等»
attribute [provision "16_4/4/4", term "共同新設分割" en "joint incorporation-type company split"] «銀行法».«第十六条の四の事実».«第十六条の四_共同新設分割»
attribute [provision "16_4/4/5", term "吸収分割" context "吸収分割により事業を承継" en "absorption-type company split"] «銀行法».«第十六条の四の事実».«第十六条の四_吸収分割»
attribute [provision "16_4/4/4", term "共同新設分割により設立された会社" en "company established by the joint incorporation-type company split"] «銀行法».«第十六条の四の事実».«第十六条の四_分割により事業を承継する会社»
attribute [provision "16_4/4/5", term "吸収分割をした日" en "date of the absorption-type company split"] «銀行法».«第十六条の四の事実».«第十六条の四_会社分割等をした日»
attribute [provision "16_4/4/5", term "内閣府令で定める場合" en "case specified by Cabinet Office Order"] «銀行法».«第十六条の四の事実».«第十六条の四第四項第五号の内閣府令で定める場合に該当する»
attribute [provision "16_4/4/6", term "内閣府令で定める場合" en "case specified by Cabinet Office Order"] «銀行法».«第十六条の四の事実».«第十六条の四第四項第六号の内閣府令で定める場合に該当する»
attribute [provision "16_4/4", term "当該各号に定める日に保有することとなる国内の会社の議決権" en "voting rights in a domestic company to be held on the date specified in each item"] «銀行法».«第十六条の四の事実».«第四項各号に定める日に保有することとなる議決権の数»
attribute [provision "16_4/5", term "同日から五年を経過する日までに内閣総理大臣が定める基準に従つて処分することを条件とし" en "make disposal in accordance with the standards set by the Prime Minister by the day on which five years elapse from that date a condition"] «銀行法».«第十六条の四の事実».«第五項の条件が付された»

/-! ## 内閣総理大臣の権限 -/

/-- 第二項ただし書: 基準議決権数を超えて一年を超えて保有することを承認する権限。 -/
@[provision "16_4/2", term "内閣総理大臣の承認"
    en "approval of the Prime Minister (Article 16-4(2))"]
def «第十六条の四第二項の承認の権限» : Ref «権限» := named% "銀行法第十六条の四第二項の承認"

/-! ## 第九項・第一項 議決権の数と基準議決権数 -/

/-- 第九項: 第二条第十一項の規定は、前各項の場合において銀行又はその子会社が取得し、又は保有する議決権に
ついて準用する。 -/
@[provision "16_4/9", term "第二条第十一項の規定は、前各項の場合において銀行又はその子会社が取得し、又は保有する議決権について準用する"
    en "Article 2(11) applies mutatis mutandis to the voting rights acquired or held by a bank or its subsidiary companies in the cases under the preceding paragraphs", entity]
structure «第十六条の四第九項の準用» where
  deriving Repr, DecidableEq

/-- 第九項: 第二条第十一項の規定は、前各項の場合において銀行又はその子会社が取得し、又は保有する
議決権について準用する。「保有者たち」が会社 c について保有する議決権の数。 -/
@[provision "16_4/9", term "銀行又はその子会社が取得し、又は保有する議決権"
    en "voting rights acquired or held by a bank or its subsidiary companies", applies "2/11"]
def «第十六条の四の議決権の数» (w : «子会社の事実») («保有者たち» : List (Ref «民法».«人»))
    (c : Ref «民法».«人») : Nat :=
  «保有する議決権の数の合計» w «保有者たち» c

/-- 第一項括弧書: 基準議決権数（国内の会社の総株主等の議決権に百分の五を乗じて得た議決権の数）。 -/
@[provision "16_4/1", term "基準議決権数（国内の会社の総株主等の議決権に百分の五を乗じて得た議決権の数をいう。以下この条及び第六十五条第六号において同じ。）"
    en "base number of voting rights (the number obtained by multiplying the voting rights of all shareholders, etc. of the domestic company by five percent)"]
def «基準議決権数» (w : «人及び法人の事実») (c : Ref «民法».«人») : Rat :=
  («総株主等の議決権» w c : Rat) * (5 / 100)

/-- 第一項: 「保有者たち」が、会社 c の議決権を、合算してその基準議決権数を超えて保有する。 -/
@[provision "16_4/1", term "合算して、その基準議決権数（国内の会社の総株主等の議決権に百分の五を乗じて得た議決権の数をいう。以下この条及び第六十五条第六号において同じ。）を超える"
    en "exceeding, in aggregate, its base number of voting rights"]
def «合算してその基準議決権数を超える» (w : «子会社の事実») («保有者たち» : List (Ref «民法».«人»))
    (c : Ref «民法».«人») : Prop :=
  «第十六条の四の議決権の数» w «保有者たち» c * 100 > «総株主等の議決権» w.«to人及び法人の事実» c * 5

instance (w : «子会社の事実») (hs : List (Ref «民法».«人»)) (c : Ref «民法».«人») :
    Decidable («合算してその基準議決権数を超える» w hs c) := by
  unfold «合算してその基準議決権数を超える»; infer_instance

/-- 第三項・第四項ただし書: 会社 c の議決権 n 個が、その総株主等の議決権の百分の五十を超える。 -/
@[provision "16_4/4", term "その総株主等の議決権の百分の五十を超え" en "exceed fifty percent of the voting rights of all its shareholders, etc."]
def «総株主等の議決権の百分の五十を超える» (w : «人及び法人の事実») (n : Nat) (c : Ref «民法».«人») : Prop :=
  n * 100 > «総株主等の議決権» w c * 50

instance (w : «人及び法人の事実») (n : Nat) (c : Ref «民法».«人») :
    Decidable («総株主等の議決権の百分の五十を超える» w n c) := by
  unfold «総株主等の議決権の百分の五十を超える»; infer_instance

/-! ## 第七項 特定子会社のみなし -/

/-- 第七項: 第十六条の二第一項第十二号に掲げる会社、特別事業再生会社又は同項第十四号に掲げる会社の議決権の
取得又は保有である（会社の類型による。）。 -/
@[provision "16_4/7", term "第十六条の二第一項第十二号に掲げる会社、特別事業再生会社又は同項第十四号に掲げる会社の議決権の取得又は保有"
    en "acquisition or holding of voting rights in a company listed in Article 16-2(1)(xii), a special business revitalization company or a company listed in item (xiv) of that paragraph"]
def «第七項の会社の議決権» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  «新たな事業分野を開拓する会社» «判断の日» w «当該銀行» c ∨ «特別事業再生会社» «判断の日» w «当該銀行» c ∨
  «地域の活性化に資する事業活動を行う会社» «判断の日» w «当該銀行» c

instance (d : Date) (w : «第十六条の二の事実») (b c : Ref «民法».«人») : Decidable («第七項の会社の議決権» d w b c) := by
  unfold «第七項の会社の議決権»; infer_instance

/-- 第一項・第七項: 会社 c の議決権について合算する当該銀行又はその子会社。第七項の会社の議決権に
ついては、特定子会社は銀行の子会社に該当しないものとみなす。 -/
@[provision "16_4/7", term "前各項の場合において、第十六条の二第一項第十二号に掲げる会社、特別事業再生会社又は同項第十四号に掲げる会社の議決権の取得又は保有については、特定子会社は、銀行の子会社に該当しないものとみなす"
    en "in the cases under the preceding paragraphs, with regard to the acquisition or holding of voting rights in a company listed in Article 16-2(1)(xii), a special business revitalization company or a company listed in item (xiv) of that paragraph, a specified subsidiary company is deemed not to be a subsidiary company of the bank"]
def «合算する銀行又はその子会社» («判断の日» : Date) (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人») : List (Ref «民法».«人») :=
  if «第七項の会社の議決権» «判断の日» w «当該銀行» «当該会社» then «当該銀行又はその特定子会社以外の子会社» w «当該銀行»
  else «当該銀行又はその子会社» w.«to子会社の事実» «当該銀行»

/-! ## 第八項 特例対象会社 -/

/-- 第八項: 当該銀行について、会社 c が判断の日に地域の活性化に資すると認められる事業活動を行う会社として内閣府令で
定める会社である（委任事項。内閣府令の定めは当該銀行又はその子会社との関係と日付つきの事実によるので、当該銀行と
判断の日を受け取る。）。 -/
@[provision "16_4/8", term "地域の活性化に資すると認められる事業活動を行う会社として内閣府令で定める会社" en "company specified by Cabinet Office Order as a company engaged in business activities recognized as contributing to regional revitalization" status "delegated"]
def «特例対象会社として内閣府令で定める会社» («判断の日» : Date) (w : «第十六条の四の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  w.«特例対象会社として内閣府令で定める会社に該当する» «当該銀行» c «判断の日» = true

instance (t : Date) (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («特例対象会社として内閣府令で定める会社» t w b c) := by
  unfold «特例対象会社として内閣府令で定める会社»; infer_instance

/-- 第八項: 当該銀行について、会社 c が判断の日に会社 d と内閣府令で定める特殊の関係にある（委任事項。内閣府令の定めは
当該銀行又はその子会社の保有によるので、当該銀行と判断の日を受け取る。）。 -/
@[provision "16_4/8", term "内閣府令で定める特殊の関係" en "special relationship specified by Cabinet Office Ordinance"
    status "delegated"]
def «内閣府令で定める特殊の関係のある» («判断の日» : Date) (w : «第十六条の四の事実») («当該銀行» c d : Ref «民法».«人») : Prop :=
  w.«内閣府令で定める特殊の関係にある» «当該銀行» c d «判断の日» = true

instance (t : Date) (w : «第十六条の四の事実») (b c d : Ref «民法».«人») :
    Decidable («内閣府令で定める特殊の関係のある» t w b c d) := by
  unfold «内閣府令で定める特殊の関係のある»; infer_instance

/-- 第八項: 「特例対象会社」とは、地域の活性化に資すると認められる事業活動を行う会社として内閣府令で定める
会社（第十六条の二第一項第十四号に掲げる会社に該当しないものであつて、当該銀行又はその特定子会社以外の
子会社が、合算してその基準議決権数を超える議決権を保有していないものに限る。）及び同条第一項第十二号から
第十四号までに掲げる会社（当該銀行の子会社であるものに限る。）と内閣府令で定める特殊の関係のある会社をいう。 -/
@[provision "16_4/8", term "第一項の「特例対象会社」とは、地域の活性化に資すると認められる事業活動を行う会社として内閣府令で定める会社（第十六条の二第一項第十四号に掲げる会社に該当しないものであつて、当該銀行又はその特定子会社以外の子会社が、合算してその基準議決権数を超える議決権を保有していないものに限る。）及び同条第一項第十二号から第十四号までに掲げる会社（当該銀行の子会社であるものに限る。）と内閣府令で定める特殊の関係のある会社をいう"
    en "\"special eligible company\" in paragraph (1) means a company specified by Cabinet Office Order as engaged in business activities recognized as contributing to regional revitalization (limited to one not falling under Article 16-2(1)(xiv) whose voting rights the bank or its subsidiary companies other than specified subsidiary companies do not hold in aggregate in excess of the base number) or a company having a special relationship specified by Cabinet Office Order with a company listed in items (xii) to (xiv) of that paragraph (limited to a subsidiary company of the bank)"]
def «特例対象会社» («判断の日» : Date) (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  («特例対象会社として内閣府令で定める会社» «判断の日» w «当該銀行» «当該会社» ∧
    ¬ «第十六条の二第一項第十四号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行» «当該会社» ∧
    ¬ «特定子会社以外の子会社が合算して基準議決権数を超えて保有する» w.«to第十六条の二の事実»
      «当該銀行» «当該会社») ∨
  ∃ d ∈ «子会社の一覧» w.«to子会社の事実» «当該銀行»,
    «内閣府令で定める特殊の関係のある» «判断の日» w «当該銀行» «当該会社» d ∧ «子会社» w.«to子会社の事実» «当該銀行» d ∧
    («第十六条の二第一項第十二号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行» d ∨
      «第十六条の二第一項第十三号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行» d ∨
      «第十六条の二第一項第十四号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行» d)

instance (t : Date) (w : «第十六条の四の事実») (b c : Ref «民法».«人») : Decidable («特例対象会社» t w b c) := by
  unfold «特例対象会社»; infer_instance

/-! ## 第一項 国内の会社 -/

/-- 第一項括弧書: 国内の会社から除かれる会社。第十六条の二第一項第一号から第六号まで、第十一号、第十三号
（特別事業再生会社を除く。）、第十五号及び第十六号に掲げる会社、特例持株会社（当該銀行が子会社としている
ものに限る。）並びに特例対象会社。 -/
@[provision "16_4/1", term "第十六条の二第一項第一号から第六号まで、第十一号、第十三号、第十五号及び第十六号に掲げる会社（同項第十三号に掲げる会社にあつては、特別事業再生会社を除く。）、特例持株会社（当該銀行が子会社としているものに限る。）並びに特例対象会社を除く"
    en "excluding companies listed in Article 16-2(1)(i) to (vi), (xi), (xiii), (xv) and (xvi) (excluding special business revitalization companies for (xiii)), special holding companies (limited to subsidiary companies of the bank) and special eligible companies"]
def «第一項の国内の会社から除かれる会社» («判断の日» : Date) (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  let x := w.«to第十六条の二の事実»
  «第十六条の二第一項第一号に掲げる会社» w.«to銀行の事実» «当該会社» ∨ «長期信用銀行» x «当該会社» ∨
  «資金移動専門会社» x «当該銀行» «当該会社» ∨ «証券専門会社» x «当該銀行» «当該会社» ∨
  «証券仲介専門会社» x «当該銀行» «当該会社» ∨
  «第十六条の二第一項第四号の二に掲げる会社» x «当該銀行» «当該会社» ∨ «保険会社» x «当該会社» ∨
  «少額短期保険業者» x «当該会社» ∨ «信託専門会社» x «当該会社» ∨
  «第十六条の二第一項第十一号に掲げる会社» x «当該銀行» «当該会社» ∨
  («第十六条の二第一項第十三号に掲げる会社» «判断の日» x «当該銀行» «当該会社» ∧
    ¬ «特別事業再生会社» «判断の日» x «当該銀行» «当該会社») ∨
  «第十六条の二第一項第十五号に掲げる会社» «判断の日» x «当該銀行» «当該会社» ∨
  «第十六条の二第一項第十六号に掲げる会社» «判断の日» x «当該銀行» «当該会社» ∨
  («特例持株会社» «判断の日» x «当該銀行» «当該会社» ∧ «子会社» w.«to子会社の事実» «当該銀行» «当該会社») ∨
  «特例対象会社» «判断の日» w «当該銀行» «当該会社»

instance (t : Date) (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («第一項の国内の会社から除かれる会社» t w b c) := by
  unfold «第一項の国内の会社から除かれる会社»; infer_instance

/-- 第一項: 国内の会社（括弧書の会社を除く。第二項から第六項までにおいて同じ。）。 -/
@[provision "16_4/1", term "国内の会社（第十六条の二第一項第一号から第六号まで、第十一号、第十三号、第十五号及び第十六号に掲げる会社（同項第十三号に掲げる会社にあつては、特別事業再生会社を除く。）、特例持株会社（当該銀行が子会社としているものに限る。）並びに特例対象会社を除く。次項から第六項までにおいて同じ。）"
    en "domestic company (excluding the companies listed; the same applies in the following paragraph to paragraph (6))"]
def «第十六条の四の国内の会社» («判断の日» : Date) (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «国内の会社» w.«to人及び法人の事実» «当該会社» ∧
  ¬ «第一項の国内の会社から除かれる会社» «判断の日» w «当該銀行» «当該会社»

instance (t : Date) (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («第十六条の四の国内の会社» t w b c) := by
  unfold «第十六条の四の国内の会社»; infer_instance

/-! ## 第二項・第三項 内閣府令で定める事由 -/

/-- 第二項: 担保権の実行による株式等の取得その他の内閣府令で定める事由により、基準議決権数を超えて取得し、
又は保有することとなつた（委任事項）。 -/
@[provision "16_4/2", term "担保権の実行による株式等の取得その他の内閣府令で定める事由により、国内の会社の議決権をその基準議決権数を超えて取得し、又は保有することとなる"
    en "come to acquire or hold voting rights in a domestic company in excess of its base number by reason of acquisition of shares, etc. through enforcement of a security interest or other cause specified by Cabinet Office Order"
    status "delegated"]
def «内閣府令で定める事由により超えることとなつた» (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  (w.«内閣府令で定める事由により超えることとなつた日» «当該銀行» «当該会社»).isSome = true

instance (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («内閣府令で定める事由により超えることとなつた» w b c) := by
  unfold «内閣府令で定める事由により超えることとなつた»; infer_instance

/-- 第二項ただし書: 取得し、又は保有することとなつた日から一年を超えて保有してはならない。その一年の
末日（初日不算入）。 -/
@[provision "16_4/2", term "その取得し、又は保有することとなつた日から一年" en "one year from the date of the acquisition or holding"]
def «第二項ただし書の保有期間の末日» (d : Date) : Date :=
  «民法».«期間の末日» { «期間» := .years 1, «期間の初日» := d, «午前零時から始まる» := false }

/-- 第二項ただし書: 当該銀行があらかじめ（一年の期間の末日までに）内閣総理大臣の承認を受けた。 -/
@[provision "16_4/2", term "当該銀行があらかじめ内閣総理大臣の承認を受けた" en "the bank has received the approval of the Prime Minister in advance"]
def «第二項ただし書の承認を受けた» (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  ∃ a ∈ (w.«受けた第二項ただし書の承認» «当該銀行» «当該会社»).toList,
    ∀ d ∈ (w.«内閣府令で定める事由により超えることとなつた日» «当該銀行» «当該会社»).toList,
      w.«第二項ただし書の承認をした日» a ≤ «第二項ただし書の保有期間の末日» d

instance (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («第二項ただし書の承認を受けた» w b c) := by
  unfold «第二項ただし書の承認を受けた»; infer_instance

/-- 第二項: 前項の規定は、内閣府令で定める事由により基準議決権数を超えて取得し、又は保有することとなる
場合には、適用しない。ただし、当該銀行があらかじめ内閣総理大臣の承認を受けた場合を除き、その日から一年を
超えて保有してはならない。基準日に前項の適用が除かれる。 -/
@[provision "16_4/2", term "前項の規定は、銀行又はその子会社が、担保権の実行による株式等の取得その他の内閣府令で定める事由により、国内の会社の議決権をその基準議決権数を超えて取得し、又は保有することとなる場合には、適用しない。ただし、当該銀行又はその子会社は、合算してその基準議決権数を超えて取得し、又は保有することとなつた部分の議決権については、当該銀行があらかじめ内閣総理大臣の承認を受けた場合を除き、その取得し、又は保有することとなつた日から一年を超えてこれを保有してはならない"
    en "paragraph (1) does not apply where the voting rights exceed the base number by reason of a cause specified by Cabinet Office Order; provided that the excess may not be held beyond one year without prior approval"]
def «第二項により第一項を適用しない» («基準日» : Date) (w : «第十六条の四の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «内閣府令で定める事由により超えることとなつた» w «当該銀行» «当該会社» ∧
  ∀ d ∈ (w.«内閣府令で定める事由により超えることとなつた日» «当該銀行» «当該会社»).toList,
    «第二項ただし書の承認を受けた» w «当該銀行» «当該会社» ∨ «基準日» ≤ «第二項ただし書の保有期間の末日» d

instance («基準日» : Date) (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («第二項により第一項を適用しない» «基準日» w b c) := by
  unfold «第二項により第一項を適用しない»; infer_instance

/-- 第二項ただし書: 当該銀行又はその子会社が、承認を受けずに、事由が生じた日から一年を超えて、当該会社の
議決権を合算して基準議決権数を超えて保有している。 -/
@[provision "16_4/2", term "ただし、当該銀行又はその子会社は、合算してその基準議決権数を超えて取得し、又は保有することとなつた部分の議決権については、当該銀行があらかじめ内閣総理大臣の承認を受けた場合を除き、その取得し、又は保有することとなつた日から一年を超えてこれを保有してはならない"
    en "provided, however, that the bank or its subsidiary companies must not hold the voting rights in excess of the base number for more than one year from the date of acquisition or holding, unless the bank has received the approval of the Prime Minister in advance"]
def «第二項ただし書に違反して保有している» («基準日» : Date) (w : «第十六条の四の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ «第十六条の四の国内の会社» «基準日» w «当該銀行» «当該会社» ∧
  «合算してその基準議決権数を超える» w.«to子会社の事実»
    («合算する銀行又はその子会社» «基準日» w.«to第十六条の二の事実» «当該銀行» «当該会社») «当該会社» ∧
  ¬ «第二項ただし書の承認を受けた» w «当該銀行» «当該会社» ∧
  ∃ d ∈ (w.«内閣府令で定める事由により超えることとなつた日» «当該銀行» «当該会社»).toList,
    «基準日» > «第二項ただし書の保有期間の末日» d

instance («基準日» : Date) (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («第二項ただし書に違反して保有している» «基準日» w b c) := by
  unfold «第二項ただし書に違反して保有している»; infer_instance

/-- 第三項: 承認の対象に、総株主等の議決権の百分の五十を超える部分の議決権が含まれている（基準議決権数に
承認の対象とした議決権の数を加えた数が百分の五十を超える。）。 -/
@[provision "16_4/3", term "内閣総理大臣がする同項の承認の対象には、銀行又はその子会社が国内の会社の議決権を合算してその総株主等の議決権の百分の五十を超えて取得し、又は保有することとなつた議決権のうち当該百分の五十を超える部分の議決権は含まれ"
    en "what the approval by the Prime Minister covers includes the part of the voting rights exceeding fifty percent of the voting rights of all shareholders, etc."]
def «承認の対象に百分の五十を超える部分が含まれる» (w : «第十六条の四の事実») («当該会社» : Ref «民法».«人»)
    (a : Ref «第十六条の四第二項ただし書の承認») : Prop :=
  w.«第二項ただし書の承認の対象とした議決権の数» a * 100 + «総株主等の議決権» w.«to人及び法人の事実» «当該会社» * 5 >
    «総株主等の議決権» w.«to人及び法人の事実» «当該会社» * 50

instance (w : «第十六条の四の事実») (c : Ref «民法».«人») (a : Ref «第十六条の四第二項ただし書の承認») :
    Decidable («承認の対象に百分の五十を超える部分が含まれる» w c a) := by
  unfold «承認の対象に百分の五十を超える部分が含まれる»; infer_instance

/-- 第三項: 前項ただし書の場合において、内閣総理大臣がする同項の承認の対象には、百分の五十を超える部分の議決権は
含まれないものとする。受けた承認のいずれもその部分を含まない。 -/
@[provision "16_4/3", term "前項ただし書の場合において、内閣総理大臣がする同項の承認の対象には、銀行又はその子会社が国内の会社の議決権を合算してその総株主等の議決権の百分の五十を超えて取得し、又は保有することとなつた議決権のうち当該百分の五十を超える部分の議決権は含まれないものとし"
    en "in the case of the proviso to the preceding paragraph, what the approval by the Prime Minister covers does not include the part of the voting rights exceeding fifty percent"]
def «第三項_承認の対象に百分の五十を超える部分が含まれない» (w : «第十六条の四の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «内閣府令で定める事由により超えることとなつた» w «当該銀行» «当該会社» →
    ∀ a ∈ (w.«受けた第二項ただし書の承認» «当該銀行» «当該会社»).toList,
      ¬ «承認の対象に百分の五十を超える部分が含まれる» w «当該会社» a

instance (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («第三項_承認の対象に百分の五十を超える部分が含まれない» w b c) := by
  unfold «第三項_承認の対象に百分の五十を超える部分が含まれない»; infer_instance

/-- 第三項: 内閣総理大臣が前項ただし書の承認をするときは、基準議決権数を超える部分の議決権を速やかに処分する
ことを条件としなければならない。承認に際して（あらかじめ）条件を付する。義務を負うのは、第五十九条により
承認の権限を行う行政機関であり、特定の者に対して負うものではない。 -/
@[provision "16_4/3", term "内閣総理大臣が当該承認をするときは、銀行又はその子会社が合算してその基準議決権数を超えて取得し、又は保有することとなつた議決権のうちその基準議決権数を超える部分の議決権を速やかに処分することを条件としなければならない"
    en "when the Prime Minister gives the approval, the Prime Minister must make prompt disposal of the voting rights exceeding the base number a condition"]
def «第三項の条件を付する義務» (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «内閣府令で定める事由により超えることとなつた» w «当該銀行» «当該会社» then
    (w.«受けた第二項ただし書の承認» «当該銀行» «当該会社»).map fun a =>
      { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第十六条の四第二項の承認の権限» «当該銀行»)
        owedTo := .none, deadline := .inAdvanceOf (w.«第二項ただし書の承認をした日» a) }
  else none

/-- 第三項: 前項ただし書の場合において、内閣総理大臣がする同項の承認の対象には、百分の五十を超える部分の議決権は
含まれないものとし、内閣総理大臣が当該承認をするときは、基準議決権数を超える部分の議決権を速やかに処分することを
条件としなければならない。承認が百分の五十を超える部分を含まず、処分の条件を付したことで、この項を満たす。 -/
@[provision "16_4/3"]
def «第三項の条件を付する義務を満たす» (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «第三項_承認の対象に百分の五十を超える部分が含まれない» w «当該銀行» «当該会社» ∧
  ∀ _d ∈ («第三項の条件を付する義務» w «当該銀行» «当該会社»).toList,
    ∀ a ∈ (w.«受けた第二項ただし書の承認» «当該銀行» «当該会社»).toList,
      w.«第二項ただし書の承認で速やかに処分することを条件とした» a = true

instance (w : «第十六条の四の事実») (b c : Ref «民法».«人») : Decidable («第三項の条件を付する義務を満たす» w b c) := by
  unfold «第三項の条件を付する義務を満たす»; infer_instance

/-! ## 第四項・第五項 合併等の場合 -/

/-- 第四項第一号: 内閣府令で定める場合（委任事項）。 -/
@[provision "16_4/4/1", term "内閣府令で定める場合"
    en "case specified by Cabinet Office Ordinance (Article 16-4(4)(i))" status "delegated"]
def «第四項第一号の内閣府令で定める場合» (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  w.«第十六条の四第四項第一号の内閣府令で定める場合に該当する» «当該銀行» «当該会社» = true

instance (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («第四項第一号の内閣府令で定める場合» w b c) := by
  unfold «第四項第一号の内閣府令で定める場合»; infer_instance

/-- 第四項第一号: 第十六条の二第四項の認可を受けて当該銀行が子会社対象銀行等を子会社としたとき（内閣府令で
定める場合に限る。）。 -/
@[provision "16_4/4/1", term "第十六条の二第四項の認可を受けて当該銀行が子会社対象銀行等を子会社としたとき（内閣府令で定める場合に限る。）"
    en "where the bank has made a bank, etc. eligible to be a subsidiary its subsidiary company with authorization under Article 16-2(4) (limited to cases specified by Cabinet Office Order)"]
def «第四項第一号の場合» (w : «第十六条の四の事実») («当該銀行» «子会社対象銀行等» : Ref «民法».«人») : Prop :=
  «第四項第一号の内閣府令で定める場合» w «当該銀行» «子会社対象銀行等» ∧
  «子会社» w.«to子会社の事実» «当該銀行» «子会社対象銀行等» ∧
  (∃ d ∈ (w.«子会社となつた日» «当該銀行» «子会社対象銀行等»).toList,
    «銀行法».«子会社対象銀行等» d w.«to第十六条の二の事実» «当該銀行» «子会社対象銀行等») ∧
  (w.«第四項の認可を受けた日» «当該銀行» «子会社対象銀行等»).isSome = true

instance (w : «第十六条の四の事実») (b c : Ref «民法».«人») : Decidable («第四項第一号の場合» w b c) := by
  unfold «第四項第一号の場合»; infer_instance

/-- 第四項第一号に定める日: その子会社とした日。 -/
@[provision "16_4/4/1", term "その子会社とした日" en "the date on which it was made a subsidiary company"]
def «第四項第一号に定める日» (w : «第十六条の四の事実») («当該銀行» «子会社対象銀行等» : Ref «民法».«人») : Option Date :=
  w.«子会社となつた日» «当該銀行» «子会社対象銀行等»

/-- 第四項第二号・第三号: 第三十条第一項の認可を受けた（同条の定義による。）。 -/
@[provision "16_4/4/2", term "第三十条第一項" en "Article 30(1)"]
def «第四項の第三十条第一項の認可» (w : «第十六条の四の事実») («合併» : Ref «合併») : Prop :=
  «第三十条第一項の認可を受けた» w.«to第三十条第一項の合併の事実» «合併»

instance (w : «第十六条の四の事実») (m : Ref «合併») : Decidable («第四項の第三十条第一項の認可» w m) := by
  unfold «第四項の第三十条第一項の認可»; infer_instance

-- PLACEHOLDER 343AC0000000086:5/1 «第四項の合併転換法第五条第一項の認可»
/-- 第四項第二号・第三号: 金融機関の合併及び転換に関する法律第五条第一項の認可を受けた（同法が符号化されるまでは
入力）。 -/
@[provision "16_4/4/2", term "金融機関の合併及び転換に関する法律第五条第一項（認可）"
    en "Article 5(1) (Authorization) of the Act on Mergers and Conversions of Financial Institutions"
    status "external"]
def «第四項の合併転換法第五条第一項の認可» (w : «第十六条の四の事実») («合併» : Ref «合併») : Prop :=
  w.«第十六条の四_合併転換法第五条第一項の認可を受けた» «合併» = true

instance (w : «第十六条の四の事実») (m : Ref «合併») : Decidable («第四項の合併転換法第五条第一項の認可» w m) := by
  unfold «第四項の合併転換法第五条第一項の認可»; infer_instance

/-- 第四項第二号: 第三十条第一項又は金融機関の合併及び転換に関する法律第五条第一項の認可を受けて当該銀行が
合併により設立されたとき。 -/
@[provision "16_4/4/2", term "第三十条第一項又は金融機関の合併及び転換に関する法律第五条第一項（認可）の認可を受けて当該銀行が合併により設立されたとき"
    en "where the bank has been established by a merger with authorization under Article 30(1) or Article 5(1) of the Act on Mergers and Conversions of Financial Institutions"]
def «第四項第二号の場合» (w : «第十六条の四の事実») («当該銀行» : Ref «民法».«人») («合併» : Ref «合併») : Prop :=
  w.«第十六条の四_合併により設立する» «合併» = true ∧
  w.«合併後存続し又は合併により設立される会社» «合併» = «当該銀行» ∧
  («第四項の第三十条第一項の認可» w «合併» ∨ «第四項の合併転換法第五条第一項の認可» w «合併»)

instance (w : «第十六条の四の事実») (b : Ref «民法».«人») (m : Ref «合併») :
    Decidable («第四項第二号の場合» w b m) := by
  unfold «第四項第二号の場合»; infer_instance

/-- 第四項第二号に定める日: その設立された日。 -/
@[provision "16_4/4/2", term "その設立された日" en "the date of its establishment"]
def «第四項第二号に定める日» (w : «第十六条の四の事実») («合併» : Ref «合併») : Date :=
  w.«第十六条の四_合併をした日» «合併»

/-- 第四項第三号: 当該銀行が第三十条第一項又は金融機関の合併及び転換に関する法律第五条第一項の認可を受けて
合併をしたとき（当該銀行が存続する場合に限る。）。 -/
@[provision "16_4/4/3", term "当該銀行が第三十条第一項又は金融機関の合併及び転換に関する法律第五条第一項の認可を受けて合併をしたとき（当該銀行が存続する場合に限る。）"
    en "where the bank has merged with authorization under Article 30(1) or Article 5(1) of the Act on Mergers and Conversions of Financial Institutions (limited to cases where the bank survives)"]
def «第四項第三号の場合» (w : «第十六条の四の事実») («当該銀行» : Ref «民法».«人») («合併» : Ref «合併») : Prop :=
  w.«第十六条の四_合併により設立する» «合併» = false ∧
  «当該銀行» ∈ w.«合併の当事者である会社» «合併» ∧
  w.«合併後存続し又は合併により設立される会社» «合併» = «当該銀行» ∧
  («第四項の第三十条第一項の認可» w «合併» ∨ «第四項の合併転換法第五条第一項の認可» w «合併»)

instance (w : «第十六条の四の事実») (b : Ref «民法».«人») (m : Ref «合併») :
    Decidable («第四項第三号の場合» w b m) := by
  unfold «第四項第三号の場合»; infer_instance

/-- 第四項第三号に定める日: その合併をした日。 -/
@[provision "16_4/4/3", term "その合併をした日" en "the date of the merger"]
def «第四項第三号に定める日» (w : «第十六条の四の事実») («合併» : Ref «合併») : Date :=
  w.«第十六条の四_合併をした日» «合併»

/-- 第四項第四号・第五号: 第三十条第二項の認可を受けた（同条の定義による。）。 -/
@[provision "16_4/4/4", term "第三十条第二項の認可" en "authorization under Article 30(2)"]
def «第四項の第三十条第二項の認可» (w : «第十六条の四の事実») («会社分割» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第三十条第二項の認可を受けた» w.«to第三十条の会社分割等の事実» «会社分割»

instance (w : «第十六条の四の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第四項の第三十条第二項の認可» w x) := by
  unfold «第四項の第三十条第二項の認可»; infer_instance

/-- 第四項第四号: 第三十条第二項の認可を受けて共同新設分割により設立された会社が第四条第一項の免許を受けて当該
銀行になつたとき。 -/
@[provision "16_4/4/4", term "第三十条第二項の認可を受けて共同新設分割により設立された会社が第四条第一項の免許を受けて当該銀行になつたとき"
    en "where a company established by a joint incorporation-type company split with authorization under Article 30(2) has become the bank by obtaining a license under Article 4(1)"]
def «第四項第四号の場合» (w : «第十六条の四の事実») («当該銀行» : Ref «民法».«人»)
    («会社分割» : Ref «銀行法施行令».«会社分割等») : Prop :=
  w.«会社分割等の別» «会社分割» = .«会社分割» ∧
  w.«第十六条の四_共同新設分割» «会社分割» = true ∧
  w.«第十六条の四_分割により事業を承継する会社» «会社分割» = «当該銀行» ∧
  «第四項の第三十条第二項の認可» w «会社分割» ∧
  «銀行» w.«to銀行の事実» «当該銀行»

instance (w : «第十六条の四の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第四項第四号の場合» w b x) := by
  unfold «第四項第四号の場合»; infer_instance

/-- 第四項第四号に定める日: その免許を受けた日。 -/
@[provision "16_4/4/4", term "その免許を受けた日" en "the date on which it obtained the license"]
def «第四項第四号に定める日» (w : «第十六条の四の事実») («当該銀行» : Ref «民法».«人») : Date :=
  w.«第四条第一項の免許を受けた日» «当該銀行»

/-- 第四項第五号: 内閣府令で定める場合（委任事項）。 -/
@[provision "16_4/4/5", term "内閣府令で定める場合"
    en "case specified by Cabinet Office Ordinance (Article 16-4(4)(v))" status "delegated"]
def «第四項第五号の内閣府令で定める場合» (w : «第十六条の四の事実») («会社分割» : Ref «銀行法施行令».«会社分割等») :
    Prop :=
  w.«第十六条の四第四項第五号の内閣府令で定める場合に該当する» «会社分割» = true

instance (w : «第十六条の四の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第四項第五号の内閣府令で定める場合» w x) := by
  unfold «第四項第五号の内閣府令で定める場合»; infer_instance

/-- 第四項第五号: 当該銀行が第三十条第二項の認可を受けて吸収分割により事業を承継したとき（内閣府令で定める
場合に限る。）。 -/
@[provision "16_4/4/5", term "当該銀行が第三十条第二項の認可を受けて吸収分割により事業を承継したとき（内閣府令で定める場合に限る。）"
    en "where the bank has succeeded to a business by an absorption-type company split with authorization under Article 30(2) (limited to cases specified by Cabinet Office Order)"]
def «第四項第五号の場合» (w : «第十六条の四の事実») («当該銀行» : Ref «民法».«人»)
    («会社分割» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第四項第五号の内閣府令で定める場合» w «会社分割» ∧
  w.«会社分割等の別» «会社分割» = .«会社分割» ∧
  w.«第十六条の四_吸収分割» «会社分割» = true ∧
  w.«第十六条の四_分割により事業を承継する会社» «会社分割» = «当該銀行» ∧
  «第四項の第三十条第二項の認可» w «会社分割»

instance (w : «第十六条の四の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第四項第五号の場合» w b x) := by
  unfold «第四項第五号の場合»; infer_instance

/-- 第四項第五号に定める日: その吸収分割をした日。 -/
@[provision "16_4/4/5", term "その吸収分割をした日" en "the date of the absorption-type company split"]
def «第四項第五号に定める日» (w : «第十六条の四の事実») («会社分割» : Ref «銀行法施行令».«会社分割等») : Date :=
  w.«第十六条の四_会社分割等をした日» «会社分割»

/-- 第四項第六号: 第三十条第三項の認可を受けた（同条の定義による。）。 -/
@[provision "16_4/4/6", term "第三十条第三項の認可" en "authorization under Article 30(3)"]
def «第四項の第三十条第三項の認可» (w : «第十六条の四の事実») («事業の譲受け» : Ref «銀行法施行令».«会社分割等») :
    Prop :=
  «第三十条第三項の認可を受けた» w.«to第三十条の会社分割等の事実» «事業の譲受け»

instance (w : «第十六条の四の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第四項の第三十条第三項の認可» w x) := by
  unfold «第四項の第三十条第三項の認可»; infer_instance

/-- 第四項第六号: 内閣府令で定める場合（委任事項）。 -/
@[provision "16_4/4/6", term "内閣府令で定める場合"
    en "case specified by Cabinet Office Ordinance (Article 16-4(4)(vi))" status "delegated"]
def «第四項第六号の内閣府令で定める場合» (w : «第十六条の四の事実») («事業の譲受け» : Ref «銀行法施行令».«会社分割等») :
    Prop :=
  w.«第十六条の四第四項第六号の内閣府令で定める場合に該当する» «事業の譲受け» = true

instance (w : «第十六条の四の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第四項第六号の内閣府令で定める場合» w x) := by
  unfold «第四項第六号の内閣府令で定める場合»; infer_instance

/-- 第四項第六号: 当該銀行が第三十条第三項の認可を受けて事業の譲受けをしたとき（内閣府令で定める場合に
限る。）。 -/
@[provision "16_4/4/6", term "当該銀行が第三十条第三項の認可を受けて事業の譲受けをしたとき（内閣府令で定める場合に限る。）"
    en "where the bank has acquired a business with authorization under Article 30(3) (limited to cases specified by Cabinet Office Order)"]
def «第四項第六号の場合» (w : «第十六条の四の事実») («当該銀行» : Ref «民法».«人»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第四項第六号の内閣府令で定める場合» w «事業の譲受け» ∧
  w.«会社分割等の別» «事業の譲受け» = .«事業の譲渡又は譲受け» ∧
  w.«事業を譲り受ける者» «事業の譲受け» = «当該銀行» ∧
  «第四項の第三十条第三項の認可» w «事業の譲受け»

instance (w : «第十六条の四の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第四項第六号の場合» w b x) := by
  unfold «第四項第六号の場合»; infer_instance

/-- 第四項第六号に定める日: その事業の譲受けをした日。 -/
@[provision "16_4/4/6", term "その事業の譲受けをした日" en "the date of the business acquisition"]
def «第四項第六号に定める日» (w : «第十六条の四の事実») («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Date :=
  w.«第十六条の四_会社分割等をした日» «事業の譲受け»

/-- 第四項各号に掲げる場合のいずれかである（当該銀行について）。 -/
@[provision "16_4/4", term "次の各号に掲げる場合" context "次の各号に掲げる場合には" en "the cases listed in the following items"]
def «第四項各号に掲げる場合» (w : «第十六条の四の事実») («当該銀行» : Ref «民法».«人») : Prop :=
  (∃ c ∈ w.«この状況の人», «第四項第一号の場合» w «当該銀行» c) ∨
  (∃ m ∈ w.«第十六条の四_当該銀行に係る合併» «当該銀行»,
    «第四項第二号の場合» w «当該銀行» m ∨ «第四項第三号の場合» w «当該銀行» m) ∨
  (∃ x ∈ w.«第十六条の四_当該銀行に係る会社分割等» «当該銀行»,
    «第四項第四号の場合» w «当該銀行» x ∨ «第四項第五号の場合» w «当該銀行» x ∨ «第四項第六号の場合» w «当該銀行» x)

instance (w : «第十六条の四の事実») (b : Ref «民法».«人») : Decidable («第四項各号に掲げる場合» w b) := by
  unfold «第四項各号に掲げる場合»; infer_instance

/-- 第四項各号に掲げる場合ごとの、当該各号に定める日（第一号: 子会社とした日、第二号: 設立された日、第三号:
合併をした日、第四号: 免許を受けた日、第五号: 吸収分割をした日、第六号: 事業の譲受けをした日）と、当該各号に
規定する認可（第四号は免許）の権限を行う行政機関。第五項の「前項各号に規定する認可をするときは、当該各号に
定める日」による。 -/
@[provision "16_4/5", term "前項各号に規定する認可をするときは、当該各号に定める日"
    en "when giving the authorization under the items of the preceding paragraph, the date specified in those items"]
def «第四項各号に定める日と認可をする行政機関» (w : «第十六条の四の事実») («当該銀行» : Ref «民法».«人») :
    List (Date × Ref «国家行政組織法».«行政機関») :=
  let «機関» := fun k => «権限を行う行政機関» w.«to権限の委任の事実» k «当該銀行»
  (w.«この状況の人».filterMap fun c =>
    if «第四項第一号の場合» w «当該銀行» c then
      («第四項第一号に定める日» w «当該銀行» c).map fun d => (d, «機関» «第十六条の二第四項の認可の権限»)
    else none) ++
  (w.«第十六条の四_当該銀行に係る合併» «当該銀行»).filterMap (fun m =>
    let «認可をする機関» :=
      if «第四項の第三十条第一項の認可» w m then «機関» «第三十条第一項の認可の権限» else «内閣法».«内閣総理大臣»
    if «第四項第二号の場合» w «当該銀行» m then some («第四項第二号に定める日» w m, «認可をする機関»)
    else if «第四項第三号の場合» w «当該銀行» m then some («第四項第三号に定める日» w m, «認可をする機関»)
    else none) ++
  (w.«第十六条の四_当該銀行に係る会社分割等» «当該銀行»).filterMap (fun x =>
    if «第四項第四号の場合» w «当該銀行» x then
      some («第四項第四号に定める日» w «当該銀行», «機関» «第四条第一項の免許の権限»)
    else if «第四項第五号の場合» w «当該銀行» x then
      some («第四項第五号に定める日» w x, «機関» «第三十条第二項の認可の権限»)
    else if «第四項第六号の場合» w «当該銀行» x then
      some («第四項第六号に定める日» w x, «機関» «第三十条第三項の認可の権限»)
    else none)

/-- 第四項各号に定める日（当該銀行について生じた各号の場合ごと）。 -/
@[provision "16_4/4", term "当該各号に定める日" en "the date specified in each item"]
def «第四項各号に定める日» (w : «第十六条の四の事実») («当該銀行» : Ref «民法».«人») : List Date :=
  («第四項各号に定める日と認可をする行政機関» w «当該銀行»).map Prod.fst

/-- 第四項: 各号に定める日に保有することとなる当該会社の議決権がその基準議決権数を超える。 -/
@[provision "16_4/4", term "当該各号に定める日に保有することとなる国内の会社の議決権がその基準議決権数を超える"
    en "the voting rights in a domestic company to be held on the date specified in each item exceed its base number"]
def «各号に定める日に基準議決権数を超える» (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  w.«第四項各号に定める日に保有することとなる議決権の数» «当該銀行» «当該会社» * 100 >
    «総株主等の議決権» w.«to人及び法人の事実» «当該会社» * 5

instance (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («各号に定める日に基準議決権数を超える» w b c) := by
  unfold «各号に定める日に基準議決権数を超える»; infer_instance

/-- 第四項本文: 銀行又はその子会社は、各号に掲げる場合には、第一項の規定にかかわらず、各号に定める日に保有
することとなる国内の会社の議決権がその基準議決権数を超える場合であつても、同日以後、当該議決権をその基準
議決権数を超えて保有することができる（基準日に保有する数が同日に保有することとなつた数以下である。）。 -/
@[provision "16_4/4", term "銀行又はその子会社は、次の各号に掲げる場合には、第一項の規定にかかわらず、当該各号に定める日に保有することとなる国内の会社の議決権がその基準議決権数を超える場合であつても、同日以後、当該議決権をその基準議決権数を超えて保有することができる"
    en "notwithstanding paragraph (1), in the cases listed in the following items a bank or its subsidiary companies may, on and after the date specified in each item, hold voting rights in a domestic company in excess of its base number even if those to be held on that date exceed it"]
def «第四項により保有することができる» («基準日» : Date) (w : «第十六条の四の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  (∃ d ∈ «第四項各号に定める日» w «当該銀行», d ≤ «基準日») ∧
  «各号に定める日に基準議決権数を超える» w «当該銀行» «当該会社» ∧
  «第十六条の四の議決権の数» w.«to子会社の事実»
      («合算する銀行又はその子会社» «基準日» w.«to第十六条の二の事実» «当該銀行» «当該会社») «当該会社» ≤
    w.«第四項各号に定める日に保有することとなる議決権の数» «当該銀行» «当該会社»

instance («基準日» : Date) (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («第四項により保有することができる» «基準日» w b c) := by
  unfold «第四項により保有することができる»; infer_instance

/-- 第四項ただし書: 内閣総理大臣は、銀行又はその子会社が、各号に掲げる場合に国内の会社の議決権を合算して
その総株主等の議決権の百分の五十を超えて保有することとなるときは、当該各号に規定する認可（第四号に該当する
場合には、免許）をしてはならない。 -/
@[provision "16_4/4", term "ただし、内閣総理大臣は、銀行又はその子会社が、次の各号に掲げる場合に国内の会社の議決権を合算してその総株主等の議決権の百分の五十を超えて保有することとなるときは、当該各号に規定する認可（第四号に該当する場合には、免許。次項において同じ。）をしてはならない"
    en "provided, however, that the Prime Minister must not give the authorization under each item (or, for item (iv), the license) where a bank or its subsidiary companies would hold in aggregate more than fifty percent of the voting rights of all shareholders, etc. of a domestic company in the cases listed in the items"]
def «第四項ただし書により認可をしてはならない» (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  (∃ d ∈ «第四項各号に定める日» w «当該銀行», «第十六条の四の国内の会社» d w «当該銀行» «当該会社») ∧
  «第四項各号に掲げる場合» w «当該銀行» ∧
  «総株主等の議決権の百分の五十を超える» w.«to人及び法人の事実»
    (w.«第四項各号に定める日に保有することとなる議決権の数» «当該銀行» «当該会社») «当該会社»

instance (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («第四項ただし書により認可をしてはならない» w b c) := by
  unfold «第四項ただし書により認可をしてはならない»; infer_instance

/-- 第五項: 処分の期限（各号に定める日から五年を経過する日。初日不算入）。 -/
@[provision "16_4/5", term "同日から五年を経過する日" en "the day on which five years elapse from that date"]
def «第五項の処分の期限» («各号に定める日» : Date) : Date :=
  «民法».«期間の末日» { «期間» := .years 5, «期間の初日» := «各号に定める日», «午前零時から始まる» := false }

/-- 第五項: 内閣総理大臣は、前項各号に規定する認可をするときは、当該各号に定める日に銀行又はその子会社が
合算してその基準議決権数を超えて保有することとなる国内の会社の議決権のうちその基準議決権数を超える部分の
議決権を、同日から五年を経過する日までに内閣総理大臣が定める基準に従つて処分することを条件としなければ
ならない。認可に際して（各号に定める日に先立つて）条件を付する。国内の会社であるかは当該各号に定める日について
判断する。義務を負うのは当該認可の権限を行う行政機関であり、特定の者に対して負うものではない。 -/
@[provision "16_4/5", term "内閣総理大臣は、前項各号に規定する認可をするときは、当該各号に定める日に銀行又はその子会社が合算してその基準議決権数を超えて保有することとなる国内の会社の議決権のうちその基準議決権数を超える部分の議決権を、同日から五年を経過する日までに内閣総理大臣が定める基準に従つて処分することを条件としなければならない"
    en "when giving the authorization under the items of the preceding paragraph, must make disposal of the voting rights exceeding the base number by the day on which five years elapse from the date specified in those items, in accordance with standards set by the Prime Minister, a condition"]
def «第五項の条件を付する義務» (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行» w.«to銀行の事実» «当該銀行» ∧ «各号に定める日に基準議決権数を超える» w «当該銀行» «当該会社» then
    («第四項各号に定める日と認可をする行政機関» w «当該銀行»).head?.bind fun e =>
      if «第十六条の四の国内の会社» e.1 w «当該銀行» «当該会社» then
        some { obligor := .organ e.2, owedTo := .none, deadline := .inAdvanceOf e.1 }
      else none
  else none

/-- 第五項: 内閣総理大臣は、前項各号に規定する認可をするときは、処分することを条件としなければならない。
処分の条件が付されたことで、この項を満たす。 -/
@[provision "16_4/5"]
def «第五項の条件を付する義務を満たす» (w : «第十六条の四の事実») («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第五項の条件を付する義務» w «当該銀行» «当該会社»).toList,
    w.«第五項の条件が付された» «当該銀行» «当該会社» = true

instance (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («第五項の条件を付する義務を満たす» w b c) := by
  unfold «第五項の条件を付する義務を満たす»; infer_instance

/-! ## 第六項 みなし -/

/-- 第六項: 銀行又はその子会社が、国内の会社の議決権を合算してその基準議決権数を超えて保有することとなつた
場合には、その超える部分の議決権は、当該銀行が取得し、又は保有するものとみなす。基準日におけるその数（超えなければ
零）。 -/
@[provision "16_4/6", term "銀行又はその子会社が、国内の会社の議決権を合算してその基準議決権数を超えて保有することとなつた場合には、その超える部分の議決権は、当該銀行が取得し、又は保有するものとみなす"
    en "where a bank or its subsidiary companies come to hold in aggregate voting rights in a domestic company in excess of its base number, the excess voting rights are deemed to be acquired or held by the bank"]
def «当該銀行が保有するものとみなされる議決権の数» («基準日» : Date) (w : «第十六条の四の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Rat :=
  if «第十六条の四の国内の会社» «基準日» w «当該銀行» «当該会社» ∧
      «合算してその基準議決権数を超える» w.«to子会社の事実»
    («合算する銀行又はその子会社» «基準日» w.«to第十六条の二の事実» «当該銀行» «当該会社») «当該会社» then
    («第十六条の四の議決権の数» w.«to子会社の事実»
        («合算する銀行又はその子会社» «基準日» w.«to第十六条の二の事実» «当該銀行» «当該会社») «当該会社» : Rat) -
      «基準議決権数» w.«to人及び法人の事実» «当該会社»
  else 0

/-! ## 第一項 禁止 -/

/-- 第一項: 銀行又はその子会社は、国内の会社の議決権については、合算して、その基準議決権数を超える議決権を
取得し、又は保有してはならない（第二項本文・第四項の場合を除く。）。基準日にこれに違反している。 -/
@[provision "16_4/1", term "銀行又はその子会社は、国内の会社（第十六条の二第一項第一号から第六号まで、第十一号、第十三号、第十五号及び第十六号に掲げる会社（同項第十三号に掲げる会社にあつては、特別事業再生会社を除く。）、特例持株会社（当該銀行が子会社としているものに限る。）並びに特例対象会社を除く。次項から第六項までにおいて同じ。）の議決権については、合算して、その基準議決権数（国内の会社の総株主等の議決権に百分の五を乗じて得た議決権の数をいう。以下この条及び第六十五条第六号において同じ。）を超える議決権を取得し、又は保有してはならない"
    en "a bank or its subsidiary companies must not acquire or hold, in aggregate, voting rights in a domestic company in excess of its base number of voting rights"]
def «第一項に違反して取得し又は保有している» («基準日» : Date) (w : «第十六条の四の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  «第十六条の四の国内の会社» «基準日» w «当該銀行» «当該会社» ∧
  «合算してその基準議決権数を超える» w.«to子会社の事実»
    («合算する銀行又はその子会社» «基準日» w.«to第十六条の二の事実» «当該銀行» «当該会社») «当該会社» ∧
  ¬ «第二項により第一項を適用しない» «基準日» w «当該銀行» «当該会社» ∧
  ¬ «第四項により保有することができる» «基準日» w «当該銀行» «当該会社»

instance («基準日» : Date) (w : «第十六条の四の事実») (b c : Ref «民法».«人») :
    Decidable («第一項に違反して取得し又は保有している» «基準日» w b c) := by
  unfold «第一項に違反して取得し又は保有している»; infer_instance

end «銀行法»
