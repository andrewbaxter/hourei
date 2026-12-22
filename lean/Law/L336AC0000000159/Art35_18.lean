import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art3
import Law.L336AC0000000159.Art29_2
import Law.L336AC0000000159.Art30
import Law.L336AC0000000159.Art35_3_2
import Law.L336AC0000000159.Art35_16
import Law.L336AC0000000159.Art35_17_2
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第三十五条の十八（認定割賦販売協会の認定及び業務） — 割賦販売業者等・認定割賦販売協会・会員・認定業務、認定の要件、協会の業務

第一項（認定）と第二項（協会の業務）を符号化する。第四章（第三十五条の十八から第三十五条の
二十四まで）の各条が使う語と状況をここに置く。

読み方（関係による符号化。`Horei.Relation`）:

* 割賦販売業者等（第一項の総称）に当たるかは、その人（`Ref «民法».«人»`）について、各条の定義で判断する:
  第三条の `«割賦販売業者»`、第二十九条の二の `«ローン提携販売業者»`、第三十条の `«包括信用購入あつせん業者»`、
  第三十五条の三の二の `«個別信用購入あつせん業者»`、第三十五条の十六の `«クレジットカード等購入あつせん業者»` と
  同条第一項第三号から第七号まで、第三十五条の十七の二の `«クレジットカード番号等取扱契約締結事業者»`。状況
  `«割賦販売業者等の事実»` はこれらの条の状況を拡張する。参照符号化の `«割賦販売業者等に当たるかを判断される者»`
  （各条の記録を値として持つ記録）はなくなつた。
* 認定割賦販売協会に当たるかを判断される者（一般社団法人）、それを設立した者及びその社員は人である。参照符号化の
  `«協会の事実»`（その者の `«民法».«人»` と、設立した者・社員の記録の一覧を持つ記録）はなくなり、一般社団法人で
  あるか、設立した者、社員、認定されているかはその人の事実（状況 `«認定割賦販売協会の事実»`）となつた。
  `«認定割賦販売協会»`・`«会員»` は人についての定義である。
* 認定の申請は実体（`«認定割賦販売協会の認定の申請»`）であり、申請をした者と政令で定めるところによる申請で
  あるかはその申請の事実、第一項各号の要件は申請者（一般社団法人）の事実とする（銀行法第五十二条の六十一の
  十九の符号化と同じ。参照符号化では申請の記録の欄だつた。）。認定は経済産業大臣の権限であり、定数
  `«第三十五条の十八第一項の認定の権限»`（第四十八条の権限）として名指す。
* `«割賦販売等に係る取引»`（第一項第一号）は第二条の取引（`Ref «取引»`）についての定義、`«利用者等»`（同号）は
  人についての定義で、その人が利用者等であることの根拠（カード等の交付又は付与を受けたこと（第二条の利用者として
  判断する。）、又は割賦販売等に係る取引の購入者等であること）を実体で示して判断する
  （`«利用者等であることの根拠»`）。
* `«認定業務»`（第一項括弧書: 次項に規定する業務）は協会の行う一の業務（実体 `«協会の行う業務»`）について、
  それが次項に規定する業務であるかの事実で判断する（参照符号化は第二項各号の業務の別と「その他の業務」の列挙だつた
  が、各号の文言は協会が行つているかの事実の語であり、「その他の業務」は本文にない。）。
* 第二項の業務は「行うものとする」であり、認定割賦販売協会が負う期限の定めのない継続的な一の義務
  （`.continuing`、特定の者に対して負うものではない。）とした。各号の業務を行つているかは号ごとの協会の事実
  （判断を要する）で、義務を満たすのはそのすべてを行つているとき。

借用概念: 一般社団法人（一般社団法人及び一般財団法人に関する法律）は符号化されておらず、`«民法»` にも置き場が
ないので、一つの事実を読む `status "external"` の定義とした（PLACEHOLDER 行を付す。）。一般社団法人を設立した者・
社員・一般社団法人であるかの事実は銀行法第五十二条の六十の二十五・第二条が同じものを置いているが、銀行法の
状況を割賦販売法が拡張するのは適当でないので、ここで置く（共有の置き場（一般社団法人法のプレースホルダー）が
できればそれに移す。）。

読み方の判断:
* 第一項の括弧書（包括信用購入あつせん業者を除く。）はクレジットカード等購入あつせん業者を限定する
  （スケルトンの既定の読み）。
* 第一項第一号の「及び」は「割賦販売等に係る取引の健全な発達」と「利用者等の利益の保護」を結ぶ
  （定義括弧書の位置から明らか）。目的の定めは一つの事実とする。
* 「割賦販売業者等が設立した一般社団法人」は、設立した者が一以上あり、そのいずれもが割賦販売業者等
  であることと読む（銀行法第五十二条の六十一の十九の符号化と同じ）。
* 「会員」は本条の文言では定義されていない（第一項第二号の定款の定めにより割賦販売業者等が社員と
  なる。）。認定割賦販売協会の社員である割賦販売業者等とし、第二項第二号の「会員」に定義を置く。
* 認定は裁量（「できる」）であり、認定することができる場合を定める。「政令で定めるところにより」は
  割賦販売法施行令への委任（`status "delegated"`）。
-/

open Horei

-- lint: allow reference 35_18/1/3 「次項に規定する業務」は判断の対象（認定業務）を示すだけで、業務の実施の方法が適正かつ確実に行うに必要なものかは次項の定義では決まらない評価事項（status "open"）。
-- lint: allow reference 35_18/1/4 「次項に規定する業務」は判断の対象（認定業務）を示すだけで、知識及び能力並びに財産的基礎が足りるかは次項の定義では決まらない評価事項（status "open"）。

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 割賦販売業者等 -/

/-- 第一項: 割賦販売業者等（割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者、個別信用購入
あつせん業者、クレジットカード等購入あつせん業者（包括信用購入あつせん業者を除く。）、第三十五条の十六
第一項第三号から第七号までに掲げる者又はクレジットカード番号等取扱契約締結事業者）に当たるかの判断に必要な、
人についての事実（各条の状況を拡張する。）。 -/
@[provision "35_18/1", situation]
structure «割賦販売業者等の事実» extends «第三十五条の十七の二の事実», «割賦販売業者の事実»,
    «ローン提携販売業者の事実», «個別信用購入あつせん業者の事実», «民法».«人の事実»

namespace «第三十五条の十八»

/-- 第一項: クレジットカード等購入あつせん業者（包括信用購入あつせん業者を除く。）。 -/
@[provision "35_18/1", term "クレジットカード等購入あつせん業者（包括信用購入あつせん業者を除く。）"
    en "credit card purchase intermediaries (excluding comprehensive credit purchase intermediaries)"]
def «包括信用購入あつせん業者を除くクレジットカード等購入あつせん業者» (w : «割賦販売業者等の事実»)
    (p : Ref «民法».«人») : Prop :=
  ¬ «包括信用購入あつせん業者» w.«to包括信用購入あつせん業者の事実» p ∧
    «クレジットカード等購入あつせん業者» w.«to第三十五条の十六の事実» p

instance (w : «割賦販売業者等の事実») (p : Ref «民法».«人») :
    Decidable («包括信用購入あつせん業者を除くクレジットカード等購入あつせん業者» w p) := by
  unfold «包括信用購入あつせん業者を除くクレジットカード等購入あつせん業者»; infer_instance

/-- 第一項: 第三十五条の十六第一項第三号から第七号までに掲げる者。 -/
@[provision "35_18/1", term "第三十五条の十六第一項第三号から第七号までに掲げる者"
    en "persons listed in Article 35-16(1)(iii) to (vii)"]
def «第三十五条の十六第一項第三号から第七号までに掲げる者» (w : «割賦販売業者等の事実»)
    (p : Ref «民法».«人») : Prop :=
  «割賦販売法».«立替払取次業者» w.«to第三十五条の十六の事実» p ∨
    «第三十五条の十六».«第一項第四号» w.«to第三十五条の十六の事実» p ∨
    «第三十五条の十六».«第一項第五号» w.«to第三十五条の十六の事実» p ∨
    «第三十五条の十六».«第一項第六号» w.«to第三十五条の十六の事実» p ∨
    «第三十五条の十六».«第一項第七号» w.«to第三十五条の十六の事実» p

instance (w : «割賦販売業者等の事実») (p : Ref «民法».«人») :
    Decidable («第三十五条の十六第一項第三号から第七号までに掲げる者» w p) := by
  unfold «第三十五条の十六第一項第三号から第七号までに掲げる者»; infer_instance

end «第三十五条の十八»

/-- 第一項: 割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者、
クレジットカード等購入あつせん業者（包括信用購入あつせん業者を除く。）、第三十五条の十六第一項第三号から
第七号までに掲げる者又はクレジットカード番号等取扱契約締結事業者（以下この章において「割賦販売業者等」と
総称する。）。 -/
@[provision "35_18/1", term "割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者、クレジットカード等購入あつせん業者（包括信用購入あつせん業者を除く。）、第三十五条の十六第一項第三号から第七号までに掲げる者又はクレジットカード番号等取扱契約締結事業者（以下この章において「割賦販売業者等」と総称する。）"
    en "installment sellers, loan-tie-up sellers, comprehensive credit purchase intermediaries, individual credit purchase intermediaries, credit card purchase intermediaries (excluding comprehensive credit purchase intermediaries), persons listed in Article 35-16(1)(iii) to (vii) or credit card number handling contract concluding business operators (hereinafter in this Chapter collectively \"installment sellers, etc.\")"]
def «割賦販売業者等» (w : «割賦販売業者等の事実») («割賦販売業者等» : Ref «民法».«人») : Prop :=
  «割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者等» ∨
    «ローン提携販売業者» w.«toローン提携販売業者の事実» «割賦販売業者等» ∨
    «包括信用購入あつせん業者» w.«to包括信用購入あつせん業者の事実» «割賦販売業者等» ∨
    «個別信用購入あつせん業者» w.«to個別信用購入あつせん業者の事実» «割賦販売業者等» ∨
    «第三十五条の十八».«包括信用購入あつせん業者を除くクレジットカード等購入あつせん業者» w «割賦販売業者等» ∨
    «第三十五条の十八».«第三十五条の十六第一項第三号から第七号までに掲げる者» w «割賦販売業者等» ∨
    «クレジットカード番号等取扱契約締結事業者» w.«to第三十五条の十七の二の事実» «割賦販売業者等»

instance (w : «割賦販売業者等の事実») (p : Ref «民法».«人») : Decidable («割賦販売業者等» w p) := by
  unfold «割賦販売業者等»; infer_instance

/-! ## 割賦販売等に係る取引・利用者等 -/

/-- 第一項第一号: 割賦販売、ローン提携販売、包括信用購入あつせん又は個別信用購入あつせんに係る取引
（以下この章において「割賦販売等に係る取引」という。）。 -/
@[provision "35_18/1/1", term "割賦販売、ローン提携販売、包括信用購入あつせん又は個別信用購入あつせんに係る取引（以下この章において「割賦販売等に係る取引」という。）"
    en "transactions related to installment sales, loan-tie-up sales, comprehensive credit purchase intermediation or individual credit purchase intermediation (hereinafter in this Chapter \"transactions related to installment sales, etc.\")"]
def «割賦販売等に係る取引» (w : «取引の事実») (t : Ref «取引») : Prop :=
  «割賦販売» w t ∨ «ローン提携販売» w t ∨ «包括信用購入あつせん» w t ∨ «個別信用購入あつせん» w t

instance (w : «取引の事実») (t : Ref «取引») : Decidable («割賦販売等に係る取引» w t) := by
  unfold «割賦販売等に係る取引»; infer_instance

/-- 第一項第一号: ある人が利用者等であることの根拠。利用者（第二条第一項第二号・第三項第一号）として判断される、
その人が受けたカード等の交付又は付与か、その人が購入者又は役務の提供を受ける者である取引（割賦販売等に係る
取引であるかは本条の定義による。）か。 -/
@[provision "35_18/1/1", term "利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者をいう。）又は購入者若しくは役務の提供を受ける者"
    en "users (as defined) or purchasers or recipients of services"]
inductive «利用者等であることの根拠» where
  /-- その人が受けたカード等の交付又は付与（利用者であるかは第二条の定義による。）。 -/
  | «カード等の交付又は付与» («交付又は付与» : Ref «カード等の交付又は付与»)
  /-- その人が購入者又は役務の提供を受ける者である取引。 -/
  | «取引» («取引» : Ref «取引»)
  deriving Repr, DecidableEq
attribute [provision "35_18/1/1", term "利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者をいう。）" en "users (as prescribed in Article 2(1)(ii) and Article 2(3)(i))"] «割賦販売法».«利用者等であることの根拠».«カード等の交付又は付与»
attribute [provision "35_18/1/1", term "購入者若しくは役務の提供を受ける者" en "purchasers or recipients of services"] «割賦販売法».«利用者等であることの根拠».«取引»

/-- 第一項第一号: 利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者をいう。）
又は購入者若しくは役務の提供を受ける者（以下この章において「利用者等」という。）。その人が、根拠 `b`
（カード等の交付又は付与、又は取引）について利用者等であるか。 -/
@[provision "35_18/1/1", term "利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者をいう。）又は購入者若しくは役務の提供を受ける者（以下この章において「利用者等」という。）"
    en "users (as defined) or purchasers or recipients of services (hereinafter in this Chapter \"users, etc.\")"]
def «利用者等» (w : «取引の事実») («利用者等» : Ref «民法».«人») (b : «利用者等であることの根拠») : Prop :=
  match b with
  | .«カード等の交付又は付与» k =>
    «第一項の利用者» w.«toカード等の交付の事実» «利用者等» k ∨
      «第三項の利用者» w.«toカード等の交付の事実» «利用者等» k
  | .«取引» t => w.«購入者等» t = «利用者等» ∧ «割賦販売等に係る取引» w t

instance (w : «取引の事実») (p : Ref «民法».«人») (b : «利用者等であることの根拠») :
    Decidable («利用者等» w p b) := by
  unfold «利用者等»; split <;> infer_instance

/-! ## 協会 -/

/-- 第二項: 協会の行う一の業務。 -/
@[provision "35_18/2", term "業務" en "business (conducted by the association)", entity]
structure «協会の行う業務» where
  deriving Repr, DecidableEq

/-- 第一項の認定の一の申請（割賦販売業者等が設立した一般社団法人による。）。 -/
@[provision "35_18/1", term "申請" en "application for certification", entity]
structure «認定割賦販売協会の認定の申請» where
  deriving Repr, DecidableEq

/-- 第一項・第二項: 認定割賦販売協会に当たるかを判断される一般社団法人と、その設立者・社員、認定の申請及び
協会の業務に関する事実。 -/
@[provision "35_18", situation]
structure «認定割賦販売協会の事実» extends «割賦販売業者等の事実» where
  /-- その者が一般社団法人及び一般財団法人に関する法律により設立された一般社団法人であるか（同法は未符号化）。 -/
  «一般社団法人及び一般財団法人に関する法律による一般社団法人である» : Ref «民法».«人» → Bool
  /-- その一般社団法人を設立した者（すべてを挙げる。）。 -/
  «一般社団法人を設立した者» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- その一般社団法人の社員（すべてを挙げる。）。 -/
  «一般社団法人の社員» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- その者が第一項の規定により認定され、その認定が取り消されていないか。 -/
  «第三十五条の十八第一項の規定により認定されている» : Ref «民法».«人» → Bool
  /-- その申請をした者。 -/
  «認定割賦販売協会の認定の申請をした者» : Ref «認定割賦販売協会の認定の申請» → Ref «民法».«人»
  /-- その申請が政令で定めるところによるものであるか（割賦販売法施行令への委任）。 -/
  «認定割賦販売協会の認定の政令で定めるところによる申請である» : Ref «認定割賦販売協会の認定の申請» → Bool
  /-- 第一号: その者が割賦販売等に係る取引の健全な発達及び利用者等の利益の保護に資することを目的とするか。 -/
  «取引の健全な発達及び利用者等の利益の保護に資することを目的とする» : Ref «民法».«人» → Bool
  /-- 第二号: その者に割賦販売業者等を社員とする旨の定款の定めがあるか。 -/
  «割賦販売業者等を社員とする旨の定款の定めがある» : Ref «民法».«人» → Bool
  /-- 第三号: その者が認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めているか（判断を要する）。 -/
  «認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めている» : Ref «民法».«人» → Bool
  /-- 第四号: その者が認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有するか
  （判断を要する）。 -/
  «認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有する» : Ref «民法».«人» → Bool
  /-- 第一項括弧書: その業務が次項（第二項各号）に規定する業務であるか。 -/
  «次項に規定する業務である» : Ref «協会の行う業務» → Bool
  /-- 第二項第一号: その協会が割賦販売等に係る取引の公正の確保及びクレジットカード番号等の適切な管理等を図るために
  必要な規則の制定を行つているか（判断を要する）。 -/
  «規則の制定を行つている» : Ref «民法».«人» → Bool
  /-- 第二項第二号: その協会が会員のこの法律の規定若しくはこの法律に基づく命令若しくはこれらに基づく処分又は前号の
  規則の遵守の状況の調査を行つているか（判断を要する）。 -/
  «遵守の状況の調査を行つている» : Ref «民法».«人» → Bool
  /-- 第二項第三号: その協会が会員にこの法律の規定若しくはこの法律に基づく命令又は第一号の規則を遵守させるための
  会員に対する指導又は勧告その他の業務を行つているか（判断を要する）。 -/
  «会員に対する指導勧告等を行つている» : Ref «民法».«人» → Bool
  /-- 第二項第四号: その協会が利用者等の利益を保護するために必要な情報の収集、整理及び提供を行つているか
  （判断を要する）。 -/
  «情報の収集整理及び提供を行つている» : Ref «民法».«人» → Bool
  /-- 第二項第五号: その協会が会員の行う業務に関する利用者等からの苦情の処理を行つているか（判断を要する）。 -/
  «苦情の処理を行つている» : Ref «民法».«人» → Bool
  /-- 第二項第六号: その協会が利用者等に対する広報その他認定割賦販売協会の目的を達成するため必要な業務を行つて
  いるか（判断を要する）。 -/
  «広報その他目的を達成するため必要な業務を行つている» : Ref «民法».«人» → Bool
  /-- 第二項第七号: その協会が前各号に掲げるもののほか、クレジットカード番号等の適切な管理等に資する業務を行つて
  いるか（判断を要する）。 -/
  «クレジットカード番号等の適切な管理等に資する業務を行つている» : Ref «民法».«人» → Bool
attribute [provision "35_18/2", term "一般社団法人" en "general incorporated association (whether the person is one)"] «割賦販売法».«認定割賦販売協会の事実».«一般社団法人及び一般財団法人に関する法律による一般社団法人である»
attribute [provision "35_18/1", term "政令で定める" en "prescribed by Cabinet Order (whether the application follows it)"] «割賦販売法».«認定割賦販売協会の事実».«認定割賦販売協会の認定の政令で定めるところによる申請である»
attribute [provision "35_18/1", term "設立した" en "founder"] «割賦販売法».«認定割賦販売協会の事実».«一般社団法人を設立した者»
attribute [provision "35_18/1/2", term "社員" en "member"] «割賦販売法».«認定割賦販売協会の事実».«一般社団法人の社員»
attribute [provision "35_18/2", term "前項の規定により認定された" en "certified under the preceding paragraph"] «割賦販売法».«認定割賦販売協会の事実».«第三十五条の十八第一項の規定により認定されている»
attribute [provision "35_18/1", term "その申請" en "the applicant's own application (person who filed it)"] «割賦販売法».«認定割賦販売協会の事実».«認定割賦販売協会の認定の申請をした者»
attribute [provision "35_18/1/1", term "割賦販売、ローン提携販売、包括信用購入あつせん又は個別信用購入あつせんに係る取引（以下この章において「割賦販売等に係る取引」という。）の健全な発達及び利用者（第二条第一項第二号に規定する利用者及び同条第三項第一号に規定する利用者をいう。）又は購入者若しくは役務の提供を受ける者（以下この章において「利用者等」という。）の利益の保護に資することを目的とすること" en "having as its purpose contributing to the sound development of transactions related to installment sales, etc. and to the protection of the interests of users, etc."] «割賦販売法».«認定割賦販売協会の事実».«取引の健全な発達及び利用者等の利益の保護に資することを目的とする»
attribute [provision "35_18/1/2", term "割賦販売業者等を社員とする旨の定款の定めがあること" en "having a provision in its articles of incorporation making installment sellers, etc. its members"] «割賦販売法».«認定割賦販売協会の事実».«割賦販売業者等を社員とする旨の定款の定めがある»
attribute [provision "35_18/1/3", term "次項に規定する業務を適正かつ確実に行うに必要な業務の実施の方法を定めているものであること" en "having established methods of operation necessary to perform the business prescribed in the following paragraph properly and reliably"] «割賦販売法».«認定割賦販売協会の事実».«認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めている»
attribute [provision "35_18/1/4", term "次項に規定する業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有するものであること" en "having knowledge, ability and a financial basis sufficient to perform the business prescribed in the following paragraph properly and reliably"] «割賦販売法».«認定割賦販売協会の事実».«認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有する»
attribute [provision "35_18/1", term "次項に規定する業務" en "business prescribed in the following paragraph"] «割賦販売法».«認定割賦販売協会の事実».«次項に規定する業務である»
attribute [provision "35_18/2/1", term "割賦販売等に係る取引の公正の確保及びクレジットカード番号等の適切な管理等を図るために必要な規則の制定" en "establishes the rules necessary to ensure fair transactions related to installment sales, etc. and proper management of credit card numbers, etc."] «割賦販売法».«認定割賦販売協会の事実».«規則の制定を行つている»
attribute [provision "35_18/2/2", term "会員のこの法律の規定若しくはこの法律に基づく命令若しくはこれらに基づく処分又は前号の規則の遵守の状況の調査" en "investigates members' compliance with the provisions of this Act, orders under this Act or dispositions under them, or the rules under the preceding item"] «割賦販売法».«認定割賦販売協会の事実».«遵守の状況の調査を行つている»
attribute [provision "35_18/2/3", term "会員にこの法律の規定若しくはこの法律に基づく命令又は第一号の規則を遵守させるための会員に対する指導又は勧告その他の業務" en "guidance, recommendations and other business directed at members to have them comply with the provisions of this Act, orders under this Act or the rules under item 1"] «割賦販売法».«認定割賦販売協会の事実».«会員に対する指導勧告等を行つている»
attribute [provision "35_18/2/4", term "利用者等の利益を保護するために必要な情報の収集、整理及び提供" en "collection, organization and provision of information necessary to protect the interests of users, etc."] «割賦販売法».«認定割賦販売協会の事実».«情報の収集整理及び提供を行つている»
attribute [provision "35_18/2/5", term "会員の行う業務に関する利用者等からの苦情の処理" en "handling of complaints from users, etc. concerning the business conducted by members"] «割賦販売法».«認定割賦販売協会の事実».«苦情の処理を行つている»
attribute [provision "35_18/2/6", term "利用者等に対する広報その他認定割賦販売協会の目的を達成するため必要な業務" en "public relations for users, etc. and other business necessary to achieve the purpose of the certified installment sales association"] «割賦販売法».«認定割賦販売協会の事実».«広報その他目的を達成するため必要な業務を行つている»
attribute [provision "35_18/2/7", term "前各号に掲げるもののほか、クレジットカード番号等の適切な管理等に資する業務" en "beyond what is listed in the preceding items, business contributing to the proper management of credit card numbers, etc."] «割賦販売法».«認定割賦販売協会の事実».«クレジットカード番号等の適切な管理等に資する業務を行つている»

-- PLACEHOLDER 418AC0000000048:2/1 «一般社団法人»
/-- 第一項: 一般社団法人（一般社団法人及び一般財団法人に関する法律）。同法が符号化されるまでは事実による。 -/
@[provision "35_18/1", term "一般社団法人" en "general incorporated association" status "external"]
def «一般社団法人» (w : «認定割賦販売協会の事実») («一般社団法人» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «一般社団法人») ∧ ¬ «民法».«外国法人» (w.«人としての事実» «一般社団法人») ∧
    w.«一般社団法人及び一般財団法人に関する法律による一般社団法人である» «一般社団法人» = true

instance (w : «認定割賦販売協会の事実») (p : Ref «民法».«人») : Decidable («一般社団法人» w p) := by
  unfold «一般社団法人»; infer_instance

/-- 第二項: 前項の規定により認定された一般社団法人（以下「認定割賦販売協会」という。）。 -/
@[provision "35_18/2", term "前項の規定により認定された一般社団法人（以下「認定割賦販売協会」という。）"
    en "a general incorporated association certified under the preceding paragraph (hereinafter a \"certified installment sales association\")"]
def «認定割賦販売協会» (w : «認定割賦販売協会の事実») («認定割賦販売協会» : Ref «民法».«人») : Prop :=
  «一般社団法人» w «認定割賦販売協会» ∧
    w.«第三十五条の十八第一項の規定により認定されている» «認定割賦販売協会» = true

instance (w : «認定割賦販売協会の事実») (p : Ref «民法».«人») : Decidable («認定割賦販売協会» w p) := by
  unfold «認定割賦販売協会»; infer_instance

/-- 第二項第二号（第一項第二号）: 会員（認定割賦販売協会の社員である割賦販売業者等）。 -/
@[provision "35_18/2/2", term "会員" en "member (of a certified installment sales association)"]
def «会員» (w : «認定割賦販売協会の事実») («認定割賦販売協会» «会員» : Ref «民法».«人») : Prop :=
  «割賦販売法».«認定割賦販売協会» w «認定割賦販売協会» ∧ «会員» ∈ w.«一般社団法人の社員» «認定割賦販売協会» ∧
    «割賦販売業者等» w.«to割賦販売業者等の事実» «会員»

instance (w : «認定割賦販売協会の事実») (a m : Ref «民法».«人») : Decidable («会員» w a m) := by
  unfold «会員»; infer_instance

/-! ## 認定業務 -/

/-- 第一項: 次項に規定する業務（以下「認定業務」という。）。第二項各号に掲げる業務である。 -/
@[provision "35_18/1", term "次項に規定する業務（以下「認定業務」という。）" en "the business prescribed in the following paragraph (hereinafter \"certified services\")"]
def «認定業務» (w : «認定割賦販売協会の事実») (g : Ref «協会の行う業務») : Prop :=
  w.«次項に規定する業務である» g = true

instance (w : «認定割賦販売協会の事実») (g : Ref «協会の行う業務») : Decidable («認定業務» w g) := by
  unfold «認定業務»; infer_instance

namespace «第三十五条の十八»

/-! ## 第一項 認定 -/

/-- 第一項: 割賦販売業者等が設立した一般社団法人を認定業務を行う者として認定する権限（経済産業大臣。第四十八条
により行使する行政機関が行う。）。 -/
@[provision "35_18/1", term "を行う者として認定することができる" actor "経済産業大臣"
    en "may certify as a person conducting (the certified services)"]
def «第三十五条の十八第一項の認定の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の十八第一項の認定"

/-- 第一項: 割賦販売業者等が設立した一般社団法人である（設立した者が一以上あり、いずれも割賦販売業者等）。 -/
@[provision "35_18/1", term "割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者、クレジットカード等購入あつせん業者（包括信用購入あつせん業者を除く。）、第三十五条の十六第一項第三号から第七号までに掲げる者又はクレジットカード番号等取扱契約締結事業者（以下この章において「割賦販売業者等」と総称する。）が設立した一般社団法人"
    en "a general incorporated association founded by installment sellers, etc."]
def «割賦販売業者等が設立した一般社団法人» (w : «認定割賦販売協会の事実») («一般社団法人» : Ref «民法».«人») :
    Prop :=
  «割賦販売法».«一般社団法人» w «一般社団法人» ∧ w.«一般社団法人を設立した者» «一般社団法人» ≠ [] ∧
    ∀ f ∈ w.«一般社団法人を設立した者» «一般社団法人», «割賦販売業者等» w.«to割賦販売業者等の事実» f

instance (w : «認定割賦販売協会の事実») (p : Ref «民法».«人») :
    Decidable («割賦販売業者等が設立した一般社団法人» w p) := by
  unfold «割賦販売業者等が設立した一般社団法人»; infer_instance

/-- 第一項: 政令で定めるところによる申請（割賦販売法施行令への委任）。 -/
@[provision "35_18/1", term "政令で定めるところにより"
    en "as prescribed by Cabinet Order (application for certification of an association)"
    status "delegated"]
def «政令で定めるところによる申請» (w : «認定割賦販売協会の事実») («申請» : Ref «認定割賦販売協会の認定の申請») :
    Prop :=
  w.«認定割賦販売協会の認定の政令で定めるところによる申請である» «申請» = true

instance (w : «認定割賦販売協会の事実») (a : Ref «認定割賦販売協会の認定の申請») :
    Decidable («政令で定めるところによる申請» w a) := by
  unfold «政令で定めるところによる申請»; infer_instance

/-- 第一項第三号: 次項に規定する業務（認定業務）を適正かつ確実に行うに必要な業務の実施の方法を定めている
ものであること。 -/
@[provision "35_18/1/3", term "次項に規定する業務を適正かつ確実に行うに必要な業務の実施の方法" en "methods of operation necessary to perform the business prescribed in the following paragraph properly and reliably" status "open"]
def «第一項第三号» (w : «認定割賦販売協会の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めている» «申請者» = true

instance (w : «認定割賦販売協会の事実») (p : Ref «民法».«人») : Decidable («第一項第三号» w p) := by
  unfold «第一項第三号»; infer_instance

/-- 第一項第四号: 次項に規定する業務（認定業務）を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を
有するものであること。 -/
@[provision "35_18/1/4", term "次項に規定する業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎" en "knowledge, ability and a financial basis sufficient to perform the business prescribed in the following paragraph properly and reliably" status "open"]
def «第一項第四号» (w : «認定割賦販売協会の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有する» «申請者» = true

instance (w : «認定割賦販売協会の事実») (p : Ref «民法».«人») : Decidable («第一項第四号» w p) := by
  unfold «第一項第四号»; infer_instance

/-- 第一項: 次に掲げる要件（各号）のすべてに該当する。 -/
@[provision "35_18/1", term "次に掲げる要件に該当すると認められる" en "found to meet the following requirements"]
def «第一項各号に掲げる要件» (w : «認定割賦販売協会の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«取引の健全な発達及び利用者等の利益の保護に資することを目的とする» «申請者» = true ∧
    w.«割賦販売業者等を社員とする旨の定款の定めがある» «申請者» = true ∧ «第一項第三号» w «申請者» ∧
    «第一項第四号» w «申請者»

instance (w : «認定割賦販売協会の事実») (p : Ref «民法».«人») : Decidable («第一項各号に掲げる要件» w p) := by
  unfold «第一項各号に掲げる要件»; infer_instance

/-- 第一項: 経済産業大臣は、政令で定めるところにより、割賦販売業者等が設立した一般社団法人であつて、各号の
要件に該当すると認められるものを、その申請により、認定業務を行う者として認定することができる（認定する
かどうかは裁量）。申請はその一般社団法人がしたものであることを要する。 -/
@[provision "35_18/1", term "経済産業大臣は、政令で定めるところにより、割賦販売業者、ローン提携販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者、クレジットカード等購入あつせん業者（包括信用購入あつせん業者を除く。）、第三十五条の十六第一項第三号から第七号までに掲げる者又はクレジットカード番号等取扱契約締結事業者（以下この章において「割賦販売業者等」と総称する。）が設立した一般社団法人であつて、次に掲げる要件に該当すると認められるものを、その申請により、次項に規定する業務（以下「認定業務」という。）を行う者として認定することができる"
    en "the Minister of Economy, Trade and Industry may, as prescribed by Cabinet Order, certify a general incorporated association founded by installment sellers, etc. that is found to meet the following requirements, upon its application, as a person conducting the business prescribed in the following paragraph (certified services)"]
def «認定することができる» (w : «認定割賦販売協会の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «認定割賦販売協会の認定の申請») : Prop :=
  w.«認定割賦販売協会の認定の申請をした者» «申請» = «申請者» ∧
    «政令で定めるところによる申請» w «申請» ∧
    «割賦販売業者等が設立した一般社団法人» w «申請者» ∧
    «第一項各号に掲げる要件» w «申請者»

instance (w : «認定割賦販売協会の事実») (p : Ref «民法».«人») (a : Ref «認定割賦販売協会の認定の申請») :
    Decidable («認定することができる» w p a) := by
  unfold «認定することができる»; infer_instance

/-! ## 第二項 認定割賦販売協会の業務 -/

/-- 第二項: 認定割賦販売協会が次に掲げる業務（第一号から第七号まで）を行う義務（期限の定めのない継続的な義務。
特定の者に対して負うものではない。）。 -/
@[provision "35_18/2", term "前項の規定により認定された一般社団法人（以下「認定割賦販売協会」という。）は、次に掲げる業務を行うものとする"
    en "a general incorporated association certified under the preceding paragraph (certified installment sales association) shall conduct the following business"]
def «第二項の業務を行う義務» (w : «認定割賦販売協会の事実») («認定割賦販売協会» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«認定割賦販売協会» w «認定割賦販売協会» then
    some { obligor := .person «認定割賦販売協会», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 認定割賦販売協会は、次に掲げる業務（第一号〜第七号）を行うものとされ、そのいずれも行つている。 -/
@[provision "35_18/2"]
def «第二項の義務を満たす» (w : «認定割賦販売協会の事実») («認定割賦販売協会» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第二項の業務を行う義務» w «認定割賦販売協会»).toList,
    w.«規則の制定を行つている» «認定割賦販売協会» = true ∧ w.«遵守の状況の調査を行つている» «認定割賦販売協会» = true ∧
    w.«会員に対する指導勧告等を行つている» «認定割賦販売協会» = true ∧
    w.«情報の収集整理及び提供を行つている» «認定割賦販売協会» = true ∧ w.«苦情の処理を行つている» «認定割賦販売協会» = true ∧
    w.«広報その他目的を達成するため必要な業務を行つている» «認定割賦販売協会» = true ∧
    w.«クレジットカード番号等の適切な管理等に資する業務を行つている» «認定割賦販売協会» = true

instance (w : «認定割賦販売協会の事実») (p : Ref «民法».«人») : Decidable («第二項の義務を満たす» w p) := by
  unfold «第二項の義務を満たす»; infer_instance

end «第三十五条の十八»

end «割賦販売法»
