import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art8

/-!
# 割賦販売法 第二十九条の二（ローン提携販売条件の表示） — カード等の交付時の書面と広告の表示

第一項（第二条第二項第一号の方法によるローン提携販売のためのカード等の交付時の書面）、
第二項（同項第二号の方法による場合の書面）、第三項（広告の表示）を符号化する。罰則は
本条の外（第五十三条等）にあり、ここでは扱わない。

関係による符号化（`Horei.Relation`）:
* 「ローン提携販売業者」（ローン提携販売を業とする者）は人についての事実
  `«ローン提携販売を業とする»`（状況 `«ローン提携販売業者の事実»`）の上の定義とする。第二十九条の三
  以下の条文はこの状況を拡張する（木構造の符号化の同名の構造は、この状況になった。）。
* カード等の交付又は付与は第二条の実体（`Ref «カード等の交付又は付与»`）であり、交付し又は付与した者・
  受けた者は第二条の事実で問う。本条の規定は、ローン提携販売業者、利用者（いずれも人）と交付又は
  付与を受け取り、交付又は付与をした者がローン提携販売業者であること、利用者がその交付又は付与に
  ついて第二条第一項の利用者であることを判断する。
* 「当該ローン提携販売をする場合における販売条件又は提供条件」は、そのカード等を提示し若しくは
  通知して、又はそれと引換えに行う販売又は提供であり、販売条件又は提供条件ごとに第二条の取引
  （`Ref «取引»`）とする（`«カード等の提示等によつて行う販売条件»`）。その目的物・借入れの返還の
  条件・債務の保証・利用するカード等は第二条の取引の事実であり、「第二条第二項第一号（第二号）に
  規定するローン提携販売の方法により」は、そのいずれかの取引が第二条の `«第二項第一号»`
  （`«第二項第二号»`）に当たることと読む。木構造の符号化は条件ごとに取引の値を組み立て
  （`«第二十九条の二_取引»`）、その契約を締結した日に交付の日・広告をした日を置いたが、取引が実体と
  なったので組み立ては不要となり、広告をした日（他に用いられない。）も問わない。仕組み・条件の
  構造（`«ローン提携販売の仕組み»`・`«ローン提携販売の条件»`）は廃し、条件の目的物の語は第二条の
  `«取引の目的物»` の語による。
* 書面（`«第二十九条の二の書面»`）と広告（`«第二十九条の二の広告»`）は実体とする。書面を交付した日と
  省令で定めるところにより交付したかは書面の事実（状況 `«第二十九条の二の書面の事実»`。第二十九条の三
  等の書面もこの実体と事実を用いる。）、交付した書面はカード等の交付又は付与ごとの一覧
  （交付又は付与をした者がそれを受けた者に交付したもの）とする。書面に記載した各号の事項、広告に
  表示した各号の事項は、他の人を含まない記録（`«第二十九条の二第一項各号の事項の表示»` 等）を
  その書面・広告の事実として問う。広告の事実は広告をした者と広告に係る販売条件（取引）の一覧。
* 第一項・第二項の「交付し又は付与するときは」は、カード等を交付し又は付与する日までに
  書面を交付すること（`Deadline.onOrBefore`）と読む。義務はローン提携販売業者が利用者に対して
  負う。第三項の表示は広告をする間の常時の義務（`.continuing`）で、特定の者に対して負うものでない。
* 書面の各号の事項を記載したか、広告に各号の事項を表示したかは入力とする。第二号の
  「経済産業省令・内閣府令で定める方法により算定した」料率、第三号の「経済産業省令・内閣府令
  で定める事項」、柱書の「経済産業省令・内閣府令で定めるところにより」は委任事項
  （`status "delegated"`）で、各一つの入力を読む定義とする。
* 第三項の「それぞれ」は、第一項の方法による販売条件の広告には第一項各号、前項の方法による
  ものには前項各号の事項を表示することと読む（両方の方法を広告するときは両方）。
* 第八条（適用除外）: 第二十九条の四第一項は第八条（第六号を除く。）をローン提携販売に準用し、
  第二章の二の規定は第八条第一号〜第五号に当たるローン提携販売に適用されない。第二十九条の四は
  本条と次条を import するので、本条の「第二条第二項第一号（第二号）に規定するローン提携販売の方法
  により」の定義の本体がその適用除外（ローン提携販売の取引について第八条第一号〜第五号）を直接除く
  （本条に名のない補助の定義は置かない。第二十九条の四第一項の準用の定義も同じ判断を本体に持つ。）。
  木構造の符号化は適用除外の事実を仕組みに一つ置いたが、第八条の事実は取引ごと・人ごとの事実である
  ので、販売条件（取引）ごとに判断する（一の条件だけが適用除外に当たるときは、他の条件について義務が
  生じる。）。
* 木構造の符号化の `lint: allow duplicate-field`（第三十条の交付等・書面・広告の事実との区別）は、
  第三十条が移行されていないので外した。第三十条の書面・広告は包括信用購入あつせん業者のもので、
  別の委任による別の定めであり、同じ事実ではない。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## ローン提携販売業者 -/

/-- 第一項: ローン提携販売を業とする者であるかの判断に用いる、人についての事実。 -/
@[provision "29_2/1", situation]
structure «ローン提携販売業者の事実» where
  /-- その者がローン提携販売を業とするか。 -/
  «ローン提携販売を業とする» : Ref «民法».«人» → Bool
attribute [provision "29_2/1", term "ローン提携販売を業とする" en "engages in loan-tie-up sale as a business"] «割賦販売法».«ローン提携販売業者の事実».«ローン提携販売を業とする»

/-- 第一項: ローン提携販売を業とする者（以下「ローン提携販売業者」という。）。 -/
@[provision "29_2/1", term "ローン提携販売を業とする者（以下「ローン提携販売業者」という。）" en "a person who engages in loan-tie-up sale as a business (hereinafter a \"loan-tie-up seller\")"]
def «ローン提携販売業者» (w : «ローン提携販売業者の事実») («ローン提携販売業者» : Ref «民法».«人») :
    Prop :=
  w.«ローン提携販売を業とする» «ローン提携販売業者» = true

instance (w : «ローン提携販売業者の事実») (p : Ref «民法».«人») :
    Decidable («ローン提携販売業者» w p) := by
  unfold «ローン提携販売業者»; infer_instance

/-! ## 書面と広告 -/

/-- 第一項・第二項: ローン提携販売業者が利用者に交付した一の書面（第二十九条の三等の書面にも用いる。）。 -/
@[provision "29_2/1", term "書面" en "document", entity]
structure «第二十九条の二の書面» where
  deriving Repr, DecidableEq

/-- 第三項: ローン提携販売の方法による販売条件又は提供条件についての一の広告。 -/
@[provision "29_2/3", term "広告" en "advertisement", entity]
structure «第二十九条の二の広告» where
  deriving Repr, DecidableEq

/-- 第一項・第二項: 交付した書面についての事実（第二十九条の三等の書面にも用いる。）。 -/
@[provision "29_2/1", situation]
structure «第二十九条の二の書面の事実» where
  /-- その書面を交付した日。 -/
  «書面を交付した日» : Ref «第二十九条の二の書面» → Date
  /-- その書面を経済産業省令・内閣府令で定めるところにより交付したか（委任事項）。 -/
  «経済産業省令・内閣府令で定めるところにより交付した» : Ref «第二十九条の二の書面» → Bool
attribute [provision "29_2/1", term "経済産業省令・内閣府令で定めるところ" en "as specified by ordinance (the delivery of the document)" status "delegated"] «割賦販売法».«第二十九条の二の書面の事実».«経済産業省令・内閣府令で定めるところにより交付した»
attribute [provision "29_2/1", term "交付" en "delivery (date on which the document was delivered)"] «割賦販売法».«第二十九条の二の書面の事実».«書面を交付した日»

/-- 第一項各号の事項を記載（第三項では表示）したか。 -/
@[provision "29_2/1", term "次の事項" en "the following matters"]
structure «第二十九条の二第一項各号の事項の表示» where
  /-- 第一号: ローン提携販売に係る借入金の返還（利息の支払を含む。）の期間及び回数。 -/
  «借入金の返還の期間及び回数» : Bool
  /-- 第二号: 経済産業省令・内閣府令で定める方法により算定したローン提携販売に係る借入金の
  利息その他の手数料の料率。 -/
  «第一項第二号の手数料の料率» : Bool
  /-- 第三号: 前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項。 -/
  «第一項第三号の省令で定める事項» : Bool
  deriving Repr, DecidableEq
attribute [provision "29_2/1/2", term "経済産業省令・内閣府令で定める方法により算定したローン提携販売に係る借入金の利息その他の手数料の料率" en "rate of interest and other fees on the loan calculated by the method specified by ordinance" status "delegated"] «割賦販売法».«第二十九条の二第一項各号の事項の表示».«第一項第二号の手数料の料率»
attribute [provision "29_2/1/3", term "前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "matters specified by ordinance beyond the preceding two items" status "delegated"] «割賦販売法».«第二十九条の二第一項各号の事項の表示».«第一項第三号の省令で定める事項»
attribute [provision "29_2/1/1", term "借入金の返還（利息の支払を含む。）の期間及び回数" en "period and number of repayments of the loan (including payment of interest)"] «割賦販売法».«第二十九条の二第一項各号の事項の表示».«借入金の返還の期間及び回数»

/-- 第二項各号の事項を記載（第三項では表示）したか。 -/
@[provision "29_2/2", term "次の事項" en "the following matters"]
structure «第二十九条の二第二項各号の事項の表示» where
  /-- 第一号: 利用者が弁済をすべき時期及び当該時期ごとの弁済金の額の算定方法。 -/
  «弁済をすべき時期及び弁済金の額の算定方法» : Bool
  /-- 第二号: 経済産業省令・内閣府令で定める方法により算定したローン提携販売に係る借入金の
  利息その他の手数料の料率。 -/
  «第二項第二号の手数料の料率» : Bool
  /-- 第三号: 前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項。 -/
  «第二項第三号の省令で定める事項» : Bool
  deriving Repr, DecidableEq
attribute [provision "29_2/2/2", term "経済産業省令・内閣府令で定める方法により算定したローン提携販売に係る借入金の利息その他の手数料の料率" en "rate of interest and other fees on the loan calculated by the method specified by ordinance" status "delegated"] «割賦販売法».«第二十九条の二第二項各号の事項の表示».«第二項第二号の手数料の料率»
attribute [provision "29_2/2/3", term "前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "matters specified by ordinance beyond the preceding two items" status "delegated"] «割賦販売法».«第二十九条の二第二項各号の事項の表示».«第二項第三号の省令で定める事項»
attribute [provision "29_2/2/1", term "利用者が弁済をすべき時期及び当該時期ごとの弁済金の額の算定方法" en "times at which the user is to make payments and method of calculating the amount of each payment"] «割賦販売法».«第二十九条の二第二項各号の事項の表示».«弁済をすべき時期及び弁済金の額の算定方法»

/-- 第二十九条の二の判断に必要な、ローン提携販売業者、カード等の交付又は付与、書面及び広告に
関する事実。販売条件ごとの取引の事実（第二条）と第八条の適用除外に係る事実を含む。 -/
@[provision "29_2", situation]
structure «第二十九条の二の事実» extends «ローン提携販売業者の事実», «適用除外に係る事実»,
    «第二十九条の二の書面の事実» where
  /-- 第一項・第二項: そのカード等を交付し又は付与した日。 -/
  «交付又は付与の日» : Ref «カード等の交付又は付与» → Date
  /-- 第一項・第二項: そのカード等を提示し若しくは通知して、又はそれと引換えに行う販売又は提供
  （販売条件又は提供条件ごとに一つの取引。一つ以上。）。 -/
  «カード等の提示等によつて行う販売条件» : Ref «カード等の交付又は付与» → List (Ref «取引»)
  /-- 第一項・第二項: そのカード等の交付又は付与に当たり、交付し又は付与した者が受けた者に
  交付した書面（挙げたものがすべて）。 -/
  «カード等の交付又は付与に際して交付した書面» :
    Ref «カード等の交付又は付与» → List (Ref «第二十九条の二の書面»)
  /-- 第一項: その書面に第一項各号の事項を記載したか。 -/
  «記載した第一項各号の事項» : Ref «第二十九条の二の書面» → «第二十九条の二第一項各号の事項の表示»
  /-- 第二項: その書面に第二項各号の事項を記載したか。 -/
  «記載した第二項各号の事項» : Ref «第二十九条の二の書面» → «第二十九条の二第二項各号の事項の表示»
  /-- 第三項: その広告をした者。 -/
  «広告をした者» : Ref «第二十九条の二の広告» → Ref «民法».«人»
  /-- 第三項: その広告に係る販売条件又は提供条件（条件ごとに一つの取引。挙げたものがすべて）。 -/
  «広告に係る販売条件» : Ref «第二十九条の二の広告» → List (Ref «取引»)
  /-- 第三項: その広告に第一項各号の事項を表示したか。 -/
  «表示した第一項各号の事項» : Ref «第二十九条の二の広告» → «第二十九条の二第一項各号の事項の表示»
  /-- 第三項: その広告に第二項各号の事項を表示したか。 -/
  «表示した第二項各号の事項» : Ref «第二十九条の二の広告» → «第二十九条の二第二項各号の事項の表示»
  /-- 第三項: その広告に経済産業省令・内閣府令で定めるところにより表示したか（委任事項）。 -/
  «経済産業省令・内閣府令で定めるところにより表示した» : Ref «第二十九条の二の広告» → Bool
attribute [provision "29_2/3", term "経済産業省令・内閣府令で定めるところ" en "as specified by ordinance (the display in the advertisement)" status "delegated"] «割賦販売法».«第二十九条の二の事実».«経済産業省令・内閣府令で定めるところにより表示した»
attribute [provision "29_2/1", term "交付し又は付与する" en "issuing or granting (date on which the card was issued or granted)"] «割賦販売法».«第二十九条の二の事実».«交付又は付与の日»
attribute [provision "29_2/1", term "当該ローン提携販売をする場合における商品若しくは権利の販売条件又は役務の提供条件" en "conditions of sale or provision under the loan-tie-up sale made with the card"] «割賦販売法».«第二十九条の二の事実».«カード等の提示等によつて行う販売条件»
attribute [provision "29_2/1", term "書面を当該利用者に交付" en "documents delivered to the user"] «割賦販売法».«第二十九条の二の事実».«カード等の交付又は付与に際して交付した書面»
attribute [provision "29_2/1", term "記載した" en "matters stated (in the document)"] «割賦販売法».«第二十九条の二の事実».«記載した第一項各号の事項»
attribute [provision "29_2/2", term "記載した" en "matters stated (in the document)"] «割賦販売法».«第二十九条の二の事実».«記載した第二項各号の事項»
attribute [provision "29_2/3", term "第一項各号" "の事項を表示" en "matters of the items of paragraph (1) displayed (in the advertisement)"] «割賦販売法».«第二十九条の二の事実».«表示した第一項各号の事項»
attribute [provision "29_2/3", term "前項各号の事項を表示" en "matters of the items of the preceding paragraph displayed (in the advertisement)"] «割賦販売法».«第二十九条の二の事実».«表示した第二項各号の事項»
attribute [provision "29_2/3", term "広告をする" en "advertiser"] «割賦販売法».«第二十九条の二の事実».«広告をした者»
attribute [provision "29_2/3", term "販売条件又は指定役務を提供する場合の提供条件について広告をする" en "conditions of sale or provision advertised"] «割賦販売法».«第二十九条の二の事実».«広告に係る販売条件»

/-! ## ローン提携販売の方法 -/

/-- 第一項: 第二条第二項第一号に規定するローン提携販売の方法により指定商品若しくは指定権利を
販売し又は指定役務を提供する取引である（第二十九条の四第一項で準用する第八条の適用除外に当たる
ローン提携販売を除く。）。 -/
@[provision "29_2/1", term "第二条第二項第一号に規定するローン提携販売の方法により" en "by the method of loan-tie-up sale prescribed in Article 2(2)(i)"]
def «第二十九条の二_第二条第二項第一号の方法による» (w : «適用除外に係る事実») (t : Ref «取引») :
    Prop :=
  ¬ («ローン提携販売» w.«to取引の事実» t ∧
    («第八条第一号» w t ∨ «第八条第二号» w t ∨ «第八条第三号» w t ∨ «次の団体がその構成員等に対して行う» w (w.«販売業者等» t) (w.«購入者等» t) ∨
      «第八条第五号» w t)) ∧
  «第二項第一号» w.«to取引の事実» t

instance (w : «適用除外に係る事実») (t : Ref «取引») :
    Decidable («第二十九条の二_第二条第二項第一号の方法による» w t) := by
  unfold «第二十九条の二_第二条第二項第一号の方法による»; infer_instance

/-- 第二項: 第二条第二項第二号に規定するローン提携販売の方法により指定商品若しくは指定権利を
販売し又は指定役務を提供する取引である（第二十九条の四第一項で準用する第八条の適用除外に当たる
ローン提携販売を除く。）。 -/
@[provision "29_2/2", term "第二条第二項第二号に規定するローン提携販売の方法により" en "by the method of loan-tie-up sale prescribed in Article 2(2)(ii)"]
def «第二十九条の二_第二条第二項第二号の方法による» (w : «適用除外に係る事実») (t : Ref «取引») :
    Prop :=
  ¬ («ローン提携販売» w.«to取引の事実» t ∧
    («第八条第一号» w t ∨ «第八条第二号» w t ∨ «第八条第三号» w t ∨ «次の団体がその構成員等に対して行う» w (w.«販売業者等» t) (w.«購入者等» t) ∨
      «第八条第五号» w t)) ∧
  «第二項第二号» w.«to取引の事実» t

instance (w : «適用除外に係る事実») (t : Ref «取引») :
    Decidable («第二十九条の二_第二条第二項第二号の方法による» w t) := by
  unfold «第二十九条の二_第二条第二項第二号の方法による»; infer_instance

/-! ## 第一項 -/

/-- 第一項第一号: ローン提携販売に係る借入金の返還（利息の支払を含む。）の期間及び回数。 -/
@[provision "29_2/1/1", term "ローン提携販売に係る借入金の返還（利息の支払を含む。）の期間及び回数" en "period and number of repayments of the loan related to the loan-tie-up sale (including payment of interest)"]
def «第二十九条の二第一項第一号» (w : «第二十九条の二第一項各号の事項の表示») : Prop :=
  w.«借入金の返還の期間及び回数» = true

instance (w : «第二十九条の二第一項各号の事項の表示») :
    Decidable («第二十九条の二第一項第一号» w) := by
  unfold «第二十九条の二第一項第一号»; infer_instance

/-- 第一項第二号: 経済産業省令・内閣府令で定める方法により算定したローン提携販売に係る借入金
の利息その他の手数料の料率。算定の方法は省令（割賦販売法施行規則）が定める。 -/
@[provision "29_2/1/2", term "経済産業省令・内閣府令で定める方法により算定したローン提携販売に係る借入金の利息その他の手数料の料率" en "rate of fees calculated by the method specified by ordinance (loan-tie-up sale)" status "delegated"]
def «第二十九条の二第一項第二号» (w : «第二十九条の二第一項各号の事項の表示») : Prop :=
  w.«第一項第二号の手数料の料率» = true

instance (w : «第二十九条の二第一項各号の事項の表示») :
    Decidable («第二十九条の二第一項第二号» w) := by
  unfold «第二十九条の二第一項第二号»; infer_instance

/-- 第一項第三号: 前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項。 -/
@[provision "29_2/1/3", term "前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "beyond what is listed in the preceding two items, matters specified by ordinance (Article 29-2(1)(iii))" status "delegated"]
def «第二十九条の二第一項第三号» (w : «第二十九条の二第一項各号の事項の表示») : Prop :=
  w.«第一項第三号の省令で定める事項» = true

instance (w : «第二十九条の二第一項各号の事項の表示») :
    Decidable («第二十九条の二第一項第三号» w) := by
  unfold «第二十九条の二第一項第三号»; infer_instance

/-- 第一項: 次の事項（第一号から第三号まで）のすべてを記載（表示）した。 -/
@[provision "29_2/1", term "当該ローン提携販売をする場合における商品若しくは権利の販売条件又は役務の提供条件に関する次の事項" en "the following matters concerning the conditions of sale of goods or rights or of provision of services in that loan-tie-up sale"]
def «第二十九条の二第一項各号の事項» (w : «第二十九条の二第一項各号の事項の表示») : Prop :=
  «第二十九条の二第一項第一号» w ∧ «第二十九条の二第一項第二号» w ∧ «第二十九条の二第一項第三号» w

instance (w : «第二十九条の二第一項各号の事項の表示») :
    Decidable («第二十九条の二第一項各号の事項» w) := by
  unfold «第二十九条の二第一項各号の事項»; infer_instance

/-- 第一項: 経済産業省令・内閣府令で定めるところにより（書面を交付する）。 -/
@[provision "29_2/1", term "経済産業省令・内閣府令で定めるところ" en "manner specified by ordinance (Article 29-2(1))" status "delegated"]
def «第二十九条の二第一項の省令で定めるところによる» (w : «第二十九条の二の書面の事実»)
    (s : Ref «第二十九条の二の書面») : Prop :=
  w.«経済産業省令・内閣府令で定めるところにより交付した» s = true

instance (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Decidable («第二十九条の二第一項の省令で定めるところによる» w s) := by
  unfold «第二十九条の二第一項の省令で定めるところによる»; infer_instance

/-- 第一項・第二項: ローン提携販売業者が、そのカード等を利用者に交付し又は付与する（交付又は付与を
した者がローン提携販売業者であり、利用者がその交付又は付与について第二条第一項の利用者である。）。 -/
@[provision "29_2/1", term "カード等を利用者に交付し又は付与する" en "issues or grants a card, etc. to a user"]
def «ローン提携販売業者がカード等を利用者に交付する» (w : «第二十九条の二の事実»)
    («ローン提携販売業者» «利用者» : Ref «民法».«人») (k : Ref «カード等の交付又は付与») : Prop :=
  w.«交付し又は付与した者» k = «ローン提携販売業者» ∧
  «割賦販売法».«ローン提携販売業者» w.«toローン提携販売業者の事実» «ローン提携販売業者» ∧
  «第一項の利用者» w.«toカード等の交付の事実» «利用者» k

instance (w : «第二十九条の二の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («ローン提携販売業者がカード等を利用者に交付する» w p q k) := by
  unfold «ローン提携販売業者がカード等を利用者に交付する»; infer_instance

/-- 第一項: ローン提携販売業者が、第二条第二項第一号に規定するローン提携販売の方法により
指定商品若しくは指定権利を販売するため又は指定役務を提供するためカード等を利用者に交付し又は
付与するとき（そのカード等の提示等によつて行う販売条件のいずれかが同号の方法による。）。 -/
@[provision "29_2/1", term "第二条第二項第一号に規定するローン提携販売の方法により指定商品若しくは指定権利を販売するため又は指定役務を提供するためカード等を利用者に交付し又は付与するときは" en "when issuing or granting a card, etc. to a user in order to sell designated goods or rights or provide designated services by the method of loan-tie-up sale prescribed in Article 2(2)(i)"]
def «第二十九条の二第一項のカード等を交付するとき» (w : «第二十九条の二の事実»)
    («ローン提携販売業者» «利用者» : Ref «民法».«人») (k : Ref «カード等の交付又は付与») : Prop :=
  «ローン提携販売業者がカード等を利用者に交付する» w «ローン提携販売業者» «利用者» k ∧
  ∃ t ∈ w.«カード等の提示等によつて行う販売条件» k,
    «第二十九条の二_第二条第二項第一号の方法による» w.«to適用除外に係る事実» t

instance (w : «第二十九条の二の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第二十九条の二第一項のカード等を交付するとき» w p q k) := by
  unfold «第二十九条の二第一項のカード等を交付するとき»; infer_instance

/-- 第一項: ローン提携販売業者は、第二条第二項第一号に規定するローン提携販売の方法により
指定商品若しくは指定権利を販売するため又は指定役務を提供するためカード等を利用者に交付し又は
付与するときは、経済産業省令・内閣府令で定めるところにより、当該ローン提携販売をする場合に
おける商品若しくは権利の販売条件又は役務の提供条件に関する次の事項を記載した書面を当該利用者
に交付しなければならない。ローン提携販売業者が利用者に対して負い、交付又は付与の日までに交付する。 -/
@[provision "29_2/1", term "ローン提携販売を業とする者（以下「ローン提携販売業者」という。）は、第二条第二項第一号に規定するローン提携販売の方法により指定商品若しくは指定権利を販売するため又は指定役務を提供するためカード等を利用者に交付し又は付与するときは、経済産業省令・内閣府令で定めるところにより、当該ローン提携販売をする場合における商品若しくは権利の販売条件又は役務の提供条件に関する次の事項を記載した書面を当該利用者に交付しなければならない" en "a loan-tie-up seller that issues or grants a card, etc. to a user for a sale or provision by the method of Article 2(2)(i) shall deliver to the user, as specified by ordinance, a document stating the following matters concerning the conditions of sale or provision"]
def «第二十九条の二第一項の義務» (w : «第二十九条の二の事実»)
    («ローン提携販売業者» «利用者» : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十九条の二第一項のカード等を交付するとき» w «ローン提携販売業者» «利用者» k then
    some { obligor := .person «ローン提携販売業者», owedTo := .person «利用者»,
           deadline := .onOrBefore (w.«交付又は付与の日» k) }
  else none

/-- 第一項の義務が生じているときは、期限までに、省令で定めるところにより、第一項各号の事項
を記載した書面を利用者に交付した。 -/
@[provision "29_2/1"]
def «第二十九条の二第一項の義務を満たす» (w : «第二十九条の二の事実»)
    («ローン提携販売業者» «利用者» : Ref «民法».«人») (k : Ref «カード等の交付又は付与») : Prop :=
  ∀ d ∈ («第二十九条の二第一項の義務» w «ローン提携販売業者» «利用者» k).toList,
    ∃ s ∈ w.«カード等の交付又は付与に際して交付した書面» k,
      d.deadline.metBy (w.«書面を交付した日» s) false = true ∧
      «第二十九条の二第一項各号の事項» (w.«記載した第一項各号の事項» s) ∧
      «第二十九条の二第一項の省令で定めるところによる» w.«to第二十九条の二の書面の事実» s

instance (w : «第二十九条の二の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第二十九条の二第一項の義務を満たす» w p q k) := by
  unfold «第二十九条の二第一項の義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号: 利用者が弁済をすべき時期及び当該時期ごとの弁済金の額の算定方法。 -/
@[provision "29_2/2/1", term "利用者が弁済をすべき時期及び当該時期ごとの弁済金の額の算定方法" en "times at which the user is to make payments and method of calculating the amount of each payment"]
def «第二十九条の二第二項第一号» (w : «第二十九条の二第二項各号の事項の表示») : Prop :=
  w.«弁済をすべき時期及び弁済金の額の算定方法» = true

instance (w : «第二十九条の二第二項各号の事項の表示») :
    Decidable («第二十九条の二第二項第一号» w) := by
  unfold «第二十九条の二第二項第一号»; infer_instance

/-- 第二項第二号: 経済産業省令・内閣府令で定める方法により算定したローン提携販売に係る借入金
の利息その他の手数料の料率。 -/
@[provision "29_2/2/2", term "経済産業省令・内閣府令で定める方法により算定したローン提携販売に係る借入金の利息その他の手数料の料率" en "rate of fees calculated by the method specified by ordinance (loan-tie-up sale, revolving)" status "delegated"]
def «第二十九条の二第二項第二号» (w : «第二十九条の二第二項各号の事項の表示») : Prop :=
  w.«第二項第二号の手数料の料率» = true

instance (w : «第二十九条の二第二項各号の事項の表示») :
    Decidable («第二十九条の二第二項第二号» w) := by
  unfold «第二十九条の二第二項第二号»; infer_instance

/-- 第二項第三号: 前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項。 -/
@[provision "29_2/2/3", term "前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "beyond what is listed in the preceding two items, matters specified by ordinance (Article 29-2(2)(iii))" status "delegated"]
def «第二十九条の二第二項第三号» (w : «第二十九条の二第二項各号の事項の表示») : Prop :=
  w.«第二項第三号の省令で定める事項» = true

instance (w : «第二十九条の二第二項各号の事項の表示») :
    Decidable («第二十九条の二第二項第三号» w) := by
  unfold «第二十九条の二第二項第三号»; infer_instance

/-- 第二項: 次の事項（第一号から第三号まで）のすべてを記載（表示）した。 -/
@[provision "29_2/2", term "当該ローン提携販売をする場合における商品若しくは権利の販売条件又は役務の提供条件に関する次の事項" en "the following matters concerning the conditions of sale of goods or rights or of provision of services in that loan-tie-up sale"]
def «第二十九条の二第二項各号の事項» (w : «第二十九条の二第二項各号の事項の表示») : Prop :=
  «第二十九条の二第二項第一号» w ∧ «第二十九条の二第二項第二号» w ∧ «第二十九条の二第二項第三号» w

instance (w : «第二十九条の二第二項各号の事項の表示») :
    Decidable («第二十九条の二第二項各号の事項» w) := by
  unfold «第二十九条の二第二項各号の事項»; infer_instance

/-- 第二項: 経済産業省令・内閣府令で定めるところにより（書面を交付する）。 -/
@[provision "29_2/2", term "経済産業省令・内閣府令で定めるところ" en "manner specified by ordinance (Article 29-2(2))" status "delegated"]
def «第二十九条の二第二項の省令で定めるところによる» (w : «第二十九条の二の書面の事実»)
    (s : Ref «第二十九条の二の書面») : Prop :=
  w.«経済産業省令・内閣府令で定めるところにより交付した» s = true

instance (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Decidable («第二十九条の二第二項の省令で定めるところによる» w s) := by
  unfold «第二十九条の二第二項の省令で定めるところによる»; infer_instance

/-- 第二項: ローン提携販売業者が、第二条第二項第二号に規定するローン提携販売の方法により、
指定商品若しくは指定権利を販売するため又は指定役務を提供するため、カード等を利用者に交付し
又は付与するとき（そのカード等の提示等によつて行う販売条件のいずれかが同号の方法による。）。 -/
@[provision "29_2/2", term "第二条第二項第二号に規定するローン提携販売の方法により、指定商品若しくは指定権利を販売するため又は指定役務を提供するため、カード等を利用者に交付し又は付与するときは" en "when issuing or granting a card, etc. to a user in order to sell designated goods or rights or provide designated services by the method of loan-tie-up sale prescribed in Article 2(2)(ii)"]
def «第二十九条の二第二項のカード等を交付するとき» (w : «第二十九条の二の事実»)
    («ローン提携販売業者» «利用者» : Ref «民法».«人») (k : Ref «カード等の交付又は付与») : Prop :=
  «ローン提携販売業者がカード等を利用者に交付する» w «ローン提携販売業者» «利用者» k ∧
  ∃ t ∈ w.«カード等の提示等によつて行う販売条件» k,
    «第二十九条の二_第二条第二項第二号の方法による» w.«to適用除外に係る事実» t

instance (w : «第二十九条の二の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第二十九条の二第二項のカード等を交付するとき» w p q k) := by
  unfold «第二十九条の二第二項のカード等を交付するとき»; infer_instance

/-- 第二項: ローン提携販売業者は、第二条第二項第二号に規定するローン提携販売の方法により、
指定商品若しくは指定権利を販売するため又は指定役務を提供するため、カード等を利用者に交付し
又は付与するときは、経済産業省令・内閣府令で定めるところにより、次の事項を記載した書面を
当該利用者に交付しなければならない。ローン提携販売業者が利用者に対して負い、交付又は付与の日
までに交付する。 -/
@[provision "29_2/2", term "ローン提携販売業者は、第二条第二項第二号に規定するローン提携販売の方法により、指定商品若しくは指定権利を販売するため又は指定役務を提供するため、カード等を利用者に交付し又は付与するときは、経済産業省令・内閣府令で定めるところにより、当該ローン提携販売をする場合における商品若しくは権利の販売条件又は役務の提供条件に関する次の事項を記載した書面を当該利用者に交付しなければならない" en "a loan-tie-up seller that issues or grants a card, etc. to a user for a sale or provision by the method of Article 2(2)(ii) shall deliver to the user, as specified by ordinance, a document stating the following matters concerning the conditions of sale or provision"]
def «第二十九条の二第二項の義務» (w : «第二十九条の二の事実»)
    («ローン提携販売業者» «利用者» : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十九条の二第二項のカード等を交付するとき» w «ローン提携販売業者» «利用者» k then
    some { obligor := .person «ローン提携販売業者», owedTo := .person «利用者»,
           deadline := .onOrBefore (w.«交付又は付与の日» k) }
  else none

/-- 第二項の義務が生じているときは、期限までに、省令で定めるところにより、第二項各号の事項
を記載した書面を利用者に交付した。 -/
@[provision "29_2/2"]
def «第二十九条の二第二項の義務を満たす» (w : «第二十九条の二の事実»)
    («ローン提携販売業者» «利用者» : Ref «民法».«人») (k : Ref «カード等の交付又は付与») : Prop :=
  ∀ d ∈ («第二十九条の二第二項の義務» w «ローン提携販売業者» «利用者» k).toList,
    ∃ s ∈ w.«カード等の交付又は付与に際して交付した書面» k,
      d.deadline.metBy (w.«書面を交付した日» s) false = true ∧
      «第二十九条の二第二項各号の事項» (w.«記載した第二項各号の事項» s) ∧
      «第二十九条の二第二項の省令で定めるところによる» w.«to第二十九条の二の書面の事実» s

instance (w : «第二十九条の二の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第二十九条の二第二項の義務を満たす» w p q k) := by
  unfold «第二十九条の二第二項の義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 経済産業省令・内閣府令で定めるところにより（広告に表示する）。 -/
@[provision "29_2/3", term "経済産業省令・内閣府令で定めるところ" en "manner specified by ordinance (Article 29-2(3))" status "delegated"]
def «第二十九条の二第三項の省令で定めるところによる» (w : «第二十九条の二の事実»)
    (a : Ref «第二十九条の二の広告») : Prop :=
  w.«経済産業省令・内閣府令で定めるところにより表示した» a = true

instance (w : «第二十九条の二の事実») (a : Ref «第二十九条の二の広告») :
    Decidable («第二十九条の二第三項の省令で定めるところによる» w a) := by
  unfold «第二十九条の二第三項の省令で定めるところによる»; infer_instance

/-- 第三項: 第一項のローン提携販売の方法により指定商品若しくは指定権利を販売する場合の販売
条件又は指定役務を提供する場合の提供条件についての広告である（広告に係る販売条件のいずれかが
同項の方法による。）。 -/
@[provision "29_2/3", term "第一項" "のローン提携販売の方法により" en "by the method of loan-tie-up sale of paragraph (1)"]
def «第二十九条の二第三項_第一項の方法による販売条件の広告» (w : «第二十九条の二の事実»)
    (a : Ref «第二十九条の二の広告») : Prop :=
  ∃ t ∈ w.«広告に係る販売条件» a,
    «第二十九条の二_第二条第二項第一号の方法による» w.«to適用除外に係る事実» t

instance (w : «第二十九条の二の事実») (a : Ref «第二十九条の二の広告») :
    Decidable («第二十九条の二第三項_第一項の方法による販売条件の広告» w a) := by
  unfold «第二十九条の二第三項_第一項の方法による販売条件の広告»; infer_instance

/-- 第三項: 前項のローン提携販売の方法による販売条件又は提供条件についての広告である。 -/
@[provision "29_2/3", term "前項のローン提携販売の方法により" en "by the method of loan-tie-up sale of the preceding paragraph"]
def «第二十九条の二第三項_前項の方法による販売条件の広告» (w : «第二十九条の二の事実»)
    (a : Ref «第二十九条の二の広告») : Prop :=
  ∃ t ∈ w.«広告に係る販売条件» a,
    «第二十九条の二_第二条第二項第二号の方法による» w.«to適用除外に係る事実» t

instance (w : «第二十九条の二の事実») (a : Ref «第二十九条の二の広告») :
    Decidable («第二十九条の二第三項_前項の方法による販売条件の広告» w a) := by
  unfold «第二十九条の二第三項_前項の方法による販売条件の広告»; infer_instance

/-- 第三項: ローン提携販売業者が、第一項又は前項のローン提携販売の方法による販売条件又は
提供条件について広告をするとき（広告をした者がローン提携販売業者である。）。 -/
@[provision "29_2/3", term "第一項又は前項のローン提携販売の方法により指定商品若しくは指定権利を販売する場合の販売条件又は指定役務を提供する場合の提供条件について広告をするときは" en "when advertising the conditions of sale of designated goods or rights or of provision of designated services by the method of loan-tie-up sale of paragraph (1) or the preceding paragraph"]
def «第二十九条の二第三項の広告をするとき» (w : «第二十九条の二の事実»)
    («ローン提携販売業者» : Ref «民法».«人») (a : Ref «第二十九条の二の広告») : Prop :=
  w.«広告をした者» a = «ローン提携販売業者» ∧
  «割賦販売法».«ローン提携販売業者» w.«toローン提携販売業者の事実» «ローン提携販売業者» ∧
  («第二十九条の二第三項_第一項の方法による販売条件の広告» w a ∨
    «第二十九条の二第三項_前項の方法による販売条件の広告» w a)

instance (w : «第二十九条の二の事実») (p : Ref «民法».«人») (a : Ref «第二十九条の二の広告») :
    Decidable («第二十九条の二第三項の広告をするとき» w p a) := by
  unfold «第二十九条の二第三項の広告をするとき»; infer_instance

/-- 第三項: ローン提携販売業者は、第一項又は前項のローン提携販売の方法により指定商品若しくは
指定権利を販売する場合の販売条件又は指定役務を提供する場合の提供条件について広告をするときは、
経済産業省令・内閣府令で定めるところにより、当該広告に、それぞれ第一項各号又は前項各号の
事項を表示しなければならない。広告をする間の常時の義務で、特定の者に対して負うものでない。 -/
@[provision "29_2/3", term "ローン提携販売業者は、第一項又は前項のローン提携販売の方法により指定商品若しくは指定権利を販売する場合の販売条件又は指定役務を提供する場合の提供条件について広告をするときは、経済産業省令・内閣府令で定めるところにより、当該広告に、それぞれ第一項各号又は前項各号の事項を表示しなければならない" en "a loan-tie-up seller that advertises the conditions of sale or provision by the method of loan-tie-up sale of paragraph (1) or the preceding paragraph shall display in the advertisement, as specified by ordinance, the matters of the items of paragraph (1) or of the preceding paragraph respectively"]
def «第二十九条の二第三項の義務» (w : «第二十九条の二の事実»)
    («ローン提携販売業者» : Ref «民法».«人») (a : Ref «第二十九条の二の広告») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十九条の二第三項の広告をするとき» w «ローン提携販売業者» a then
    some { obligor := .person «ローン提携販売業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第三項の義務が生じているときは、経済産業省令・内閣府令で定めるところにより、当該広告に、
それぞれ第一項各号（第一項の方法によるもの）又は前項各号（前項の方法によるもの）の事項を表示した。 -/
@[provision "29_2/3"]
def «第二十九条の二第三項の義務を満たす» (w : «第二十九条の二の事実»)
    («ローン提携販売業者» : Ref «民法».«人») (a : Ref «第二十九条の二の広告») : Prop :=
  ∀ _d ∈ («第二十九条の二第三項の義務» w «ローン提携販売業者» a).toList,
    («第二十九条の二第三項_第一項の方法による販売条件の広告» w a →
      «第二十九条の二第一項各号の事項» (w.«表示した第一項各号の事項» a)) ∧
    («第二十九条の二第三項_前項の方法による販売条件の広告» w a →
      «第二十九条の二第二項各号の事項» (w.«表示した第二項各号の事項» a)) ∧
    «第二十九条の二第三項の省令で定めるところによる» w a

instance (w : «第二十九条の二の事実») (p : Ref «民法».«人») (a : Ref «第二十九条の二の広告») :
    Decidable («第二十九条の二第三項の義務を満たす» w p a) := by
  unfold «第二十九条の二第三項の義務を満たす»; infer_instance

end «割賦販売法»
