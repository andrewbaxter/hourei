import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art8
import Law.L336AC0000000159.Art11
import Law.L336AC0000000159.Art29_2

/-!
# 割賦販売法 第三条（割賦販売条件の表示） — 割賦販売業者、価格の定義、取引条件の表示・書面・広告

第一項（第二条第一項第一号の割賦販売（カード等によるものを除く。）をしようとするときに相手方に
示す義務と第一号〜第五号の事項）、第二項（同号の割賦販売のためカード等を交付し又は付与するとき
の書面）、第三項（同項第二号の割賦販売のためのカード等の交付時の書面）、第四項（広告の表示）を
符号化する。罰則は本条の外（第五十三条等）にある。

関係による符号化（`Horei.Relation`）:
* 「割賦販売業者」（割賦販売を業とする者）は人についての事実 `«割賦販売を業とする»`（状況
  `«割賦販売業者の事実»`）の上の定義とする。第二章第一節の後続の条文（第四条〜第十条）、第三十八条、
  第三十九条はこの状況を拡張する（木構造の符号化の同名の構造は、この状況になった。）。
* 割賦販売の契約は第二条の取引（`Ref «取引»`）である。木構造の `«割賦販売の契約»`（第十一条の
  `«前払式割賦販売の契約»` と価格の組）は廃し、第一項第一号・第二号の価格は取引についての事実
  （状況 `«割賦販売の価格の事実»`。第二条の `«取引の事実»` を拡張する。）とした。`«現金販売価格»`・
  `«現金提供価格»`・`«割賦販売価格»`・`«割賦提供価格»`（各号の「以下同じ」）はこの上の定義で、
  目的物が商品又は権利か役務かにより一方だけが値を持つ（他方は none）。第六条等はこの状況を拡張する。
* 本条の規定は割賦販売業者と相手方（第一項）又は利用者（第二項・第三項）を人として受け取り、
  取引、カード等の交付又は付与、広告をそれぞれの実体として受け取る。取引の販売業者等が割賦販売業者
  であり、購入者等が相手方であること、交付又は付与をした者が割賦販売業者であり、利用者がその交付又は
  付与について第二条第一項の利用者であること、広告をした者が割賦販売業者であることを判断する。義務は
  割賦販売業者が相手方又は利用者に対して負う（第四項は特定の者に対して負うものでない。）。
* 第二十九条の二（ローン提携販売条件の表示）と同じ事実の再利用: カード等の交付又は付与の日
  （`«交付又は付与の日»`）、そのカード等の提示等によつて行う販売条件（取引の一覧。
  `«カード等の提示等によつて行う販売条件»`）、交付又は付与に際して交付した書面
  （`«カード等の交付又は付与に際して交付した書面»`）、書面を交付した日と省令で定めるところにより
  交付したか（`«第二十九条の二の書面の事実»`）、広告をした者と広告に係る販売条件は、同条の状況
  `«第二十九条の二の事実»` の事実であり、本条の状況はこれを拡張する（同じ事実を二度問わない。）。
  書面と広告の実体の種類も同条の `«第二十九条の二の書面»`・`«第二十九条の二の広告»` を用いる（名は
  同条のものであるが、交付した一の書面・一の広告であり、割賦販売のものを含む。共通の実体として
  まとめる余地がある。）。木構造の `«割賦販売の書面»`（記載事項の型を引数とする書面）、
  `«カード等による割賦販売の仕組み»`・`«カード等による販売条件»`・`«仕組みの取引»`・
  `«カード等の交付»`・`«広告»` は廃した。仕組みの販売条件は取引そのものとなり、組み立ては不要と
  なった。その目的物と受領の方法の語（木構造の `«カード等による販売条件»` の欄の語）は第二条の
  `«取引の目的物»`・`«代金の支払»` の語に、カード等を交付し又は付与した日・書面を交付した日の語は
  第二十九条の二の同じ事実の語による。
* 書面に記載した各号の事項、相手方に示し広告に表示した各号の事項は、他の人を含まない記録
  （`«第一項各号の事項の表示»` 等）を、取引・書面・広告の事実として問う。

読み方の判断:
* 第一項の括弧書（カード等によるものを除く。）は直前の「前条第一項第一号に規定する割賦販売」を
  限定する（スケルトンの既定の読み）。カード等を利用者に交付し、その提示等により当該利用者に販売
  するものは、第二条の `«第一項の利用者が主体の交付したカード等を利用する»`（主体は取引の販売業者等）
  に当たる取引とする。第二項の括弧書（それに限る。）も同じ。
* 「販売しようとするとき」に示す義務は契約を締結するまでに示すこと（`.inAdvanceOf` 契約を締結
  した日）とする（第三十五条の三の二と同じ）。第二項・第三項の「交付し又は付与するときは」は
  交付又は付与の日までに書面を交付すること（`.onOrBefore`、第二十九条の二と同じ）、第四項の表示は
  広告をする間の常時の義務（`.continuing`）とする。
* 第二項・第三項は、そのカード等の提示等によつて行う販売条件（取引）のいずれかが第二条第一項第一号
  （カード等によるもの。第三項は同項第二号）に当たることと読む（第二十九条の二と同じ）。
* 示し、記載し又は表示した各号の事項は、示したか（記載したか）の入力とする。第一項第四号は前払式
  割賦販売（第十一条）以外の割賦販売の場合、第五号は前払式割賦販売の場合に限り示すことを要する。
  第四項の広告では、広告に係る販売条件（取引）ごとに判断する。
* 第一項第三号の「支払（その支払に充てるための預金の預入れを含む。…）」は、示す事項の範囲を定める
  もので、別に問わない。手数料の料率の算定方法、各号の「経済産業省令・内閣府令で定める事項」、
  柱書の「経済産業省令・内閣府令で定めるところにより」は委任事項（`status "delegated"`）で、各一つの
  入力を読む定義とする。書面を省令で定めるところにより交付したかは第二十九条の二の書面の事実を読む。
  広告に省令で定めるところにより表示したかは、第二十九条の二第三項の省令とは別の定めであるので、
  本条の事実（`«第三条第四項の省令で定めるところにより表示した»`）とする。
* 第四項の「それぞれ」は、第一項の方法による販売条件の広告には第一項各号、第二項の方法によるもの
  には第二項各号、第三項の方法によるものには第三項各号の事項を表示することと読む。
* 第八条（適用除外）: 第二章の規定は第八条各号の割賦販売に適用されない。本条の各項はいずれも
  特定の割賦販売について義務を課すので、取引ごとに `¬ «第八条の適用除外»` で限定する（第一項は
  販売しようとする取引、第二項・第三項はカード等の提示等によつて行う販売条件のいずれか、第四項は
  広告に係る販売条件ごと）。木構造の符号化は第二項・第三項の適用除外の事実を仕組みに一つ置いたが、
  第八条の事実は取引ごと・人ごとの事実であるので、販売条件（取引）ごとに判断する。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 割賦販売業者と価格（第二章第一節に共通） -/

/-- 第一項: 割賦販売を業とする者であるかの判断に用いる、人についての事実。 -/
@[provision "3/1", situation]
structure «割賦販売業者の事実» where
  /-- その者が割賦販売を業とするか。 -/
  «割賦販売を業とする» : Ref «民法».«人» → Bool
attribute [provision "3/1", term "割賦販売を業とする" en "engages in installment sales as a business"] «割賦販売法».«割賦販売業者の事実».«割賦販売を業とする»

/-- 第一項: 割賦販売を業とする者（以下「割賦販売業者」という。）。 -/
@[provision "3/1", term "割賦販売を業とする者（以下「割賦販売業者」という" en "a person who engages in installment sales as a business (hereinafter \"installment seller\")"]
def «割賦販売業者» (w : «割賦販売業者の事実») («割賦販売業者» : Ref «民法».«人») : Prop :=
  w.«割賦販売を業とする» «割賦販売業者» = true

instance (w : «割賦販売業者の事実») (p : Ref «民法».«人») : Decidable («割賦販売業者» w p) := by
  unfold «割賦販売業者»; infer_instance

/-- 第一項第一号・第二号: 割賦販売の契約（締結しようとするものを含む。第二条の取引）の価格に関する
事実（取引ごと）。 -/
@[provision "3/1", situation]
structure «割賦販売の価格の事実» extends «取引の事実» where
  /-- 第一項第一号: 現金販売価格の額（商品の引渡し又は権利の移転と同時にその代金の全額を受領する場合の
  価格。円。商品又は権利の取引について読む。）。 -/
  «現金販売価格の額» : Ref «取引» → Nat
  /-- 第一項第一号: 現金提供価格の額（役務を提供する契約の締結と同時にその対価の全額を受領する場合の
  価格。円。役務の取引について読む。）。 -/
  «現金提供価格の額» : Ref «取引» → Nat
  /-- 第一項第二号: 割賦販売価格の額（割賦販売の方法により商品又は権利を販売する場合の価格。円。商品又は
  権利の取引について読む。）。 -/
  «割賦販売価格の額» : Ref «取引» → Nat
  /-- 第一項第二号: 割賦提供価格の額（割賦販売の方法により役務を提供する場合の価格。円。役務の取引に
  ついて読む。）。 -/
  «割賦提供価格の額» : Ref «取引» → Nat
attribute [provision "3/1/1", term "商品の引渡し又は権利の移転と同時にその代金の全額を受領する場合の価格" en "the price when the full price is received at the same time as delivery of the goods or transfer of the right"] «割賦販売法».«割賦販売の価格の事実».«現金販売価格の額»
attribute [provision "3/1/1", term "役務を提供する契約の締結と同時にその対価の全額を受領する場合の価格" en "the price when the full consideration is received at the same time as conclusion of the contract to provide the services"] «割賦販売法».«割賦販売の価格の事実».«現金提供価格の額»
attribute [provision "3/1/2", term "割賦販売の方法により商品又は権利を販売する場合の価格" en "the price when selling goods or rights by the installment sale method"] «割賦販売法».«割賦販売の価格の事実».«割賦販売価格の額»
attribute [provision "3/1/2", term "割賦販売の方法により役務を提供する場合の価格" en "the price when providing services by the installment sale method"] «割賦販売法».«割賦販売の価格の事実».«割賦提供価格の額»

/-- 第一項第一号・第二号: 取引の目的物が（商品若しくは権利でなく）役務である。 -/
@[provision "3/1/1", term "役務" en "services" context "又は役務の現金提供価格"]
def «割賦販売の目的物が役務である» (w : «取引の事実») (t : Ref «取引») : Prop :=
  match w.«取引の目的物» t with
  | .«役務» _ => True
  | _ => False

instance (w : «取引の事実») (t : Ref «取引») : Decidable («割賦販売の目的物が役務である» w t) := by
  unfold «割賦販売の目的物が役務である»; split <;> infer_instance

/-- 第一項第一号: 商品若しくは権利の現金販売価格（商品の引渡し又は権利の移転と同時にその代金の
全額を受領する場合の価格をいう。以下同じ。）。役務の取引では none。 -/
@[provision "3/1/1", term "現金販売価格" en "cash sale price"]
def «現金販売価格» (w : «割賦販売の価格の事実») (t : Ref «取引») : Option Nat :=
  if «割賦販売の目的物が役務である» w.«to取引の事実» t then none
  else some (w.«現金販売価格の額» t)

/-- 第一項第一号: 役務の現金提供価格（役務を提供する契約の締結と同時にその対価の全額を受領する
場合の価格をいう。以下同じ。）。商品又は権利の取引では none。 -/
@[provision "3/1/1", term "現金提供価格" en "cash service price"]
def «現金提供価格» (w : «割賦販売の価格の事実») (t : Ref «取引») : Option Nat :=
  if «割賦販売の目的物が役務である» w.«to取引の事実» t then
    some (w.«現金提供価格の額» t)
  else none

/-- 第一項第二号: 商品若しくは権利の割賦販売価格（割賦販売の方法により商品又は権利を販売する場合
の価格をいう。以下同じ。）。役務の取引では none。 -/
@[provision "3/1/2", term "割賦販売価格" en "installment sale price"]
def «割賦販売価格» (w : «割賦販売の価格の事実») (t : Ref «取引») : Option Nat :=
  if «割賦販売の目的物が役務である» w.«to取引の事実» t then none
  else some (w.«割賦販売価格の額» t)

/-- 第一項第二号: 役務の割賦提供価格（割賦販売の方法により役務を提供する場合の価格をいう。以下
同じ。）。商品又は権利の取引では none。 -/
@[provision "3/1/2", term "割賦提供価格" en "installment service price"]
def «割賦提供価格» (w : «割賦販売の価格の事実») (t : Ref «取引») : Option Nat :=
  if «割賦販売の目的物が役務である» w.«to取引の事実» t then
    some (w.«割賦提供価格の額» t)
  else none

namespace «第三条»

/-! ## 各号の事項の表示（他の人を含まない記録） -/

/-- 第一項各号の事項を示した（第四項では広告に表示した）か。 -/
@[provision "3/1", term "次の事項" en "the following matters (a record of which were shown)"]
structure «第一項各号の事項の表示» where
  /-- 第一号: 商品若しくは権利の現金販売価格又は役務の現金提供価格を示したか。 -/
  «現金販売価格又は現金提供価格を示した» : Bool
  /-- 第二号: 商品若しくは権利の割賦販売価格又は役務の割賦提供価格を示したか。 -/
  «割賦販売価格又は割賦提供価格を示した» : Bool
  /-- 第三号: 割賦販売に係る代金又は対価の支払（その支払に充てるための預金の預入れを含む。）の
  期間及び回数を示したか。 -/
  «割賦販売に係る支払の期間及び回数を示した» : Bool
  /-- 第四号: 経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率を示したか。 -/
  «割賦販売の手数料の料率を示した» : Bool
  /-- 第五号: 商品の引渡時期を示したか。 -/
  «商品の引渡時期を示した» : Bool
  deriving Repr, DecidableEq
attribute [provision "3/1/1", term "商品若しくは権利の現金販売価格（商品の引渡し又は権利の移転と同時にその代金の全額を受領する場合の価格をいう。以下同じ。）又は役務の現金提供価格（役務を提供する契約の締結と同時にその対価の全額を受領する場合の価格をいう。以下同じ。）" en "the cash sale price of goods or rights (the price when the full price is received at the same time as delivery of the goods or transfer of the right; the same applies hereinafter) or the cash provision price of services (the price when the full consideration is received at the same time as conclusion of the contract to provide the services; the same applies hereinafter)"] «割賦販売法».«第三条».«第一項各号の事項の表示».«現金販売価格又は現金提供価格を示した»
attribute [provision "3/1/2", term "商品若しくは権利の割賦販売価格（割賦販売の方法により商品又は権利を販売する場合の価格をいう。以下同じ。）又は役務の割賦提供価格（割賦販売の方法により役務を提供する場合の価格をいう。以下同じ。）" en "the installment sale price of goods or rights (the price when selling goods or rights by the installment sale method; the same applies hereinafter) or the installment provision price of services (the price when providing services by the installment sale method; the same applies hereinafter)"] «割賦販売法».«第三条».«第一項各号の事項の表示».«割賦販売価格又は割賦提供価格を示した»
attribute [provision "3/1/3", term "割賦販売に係る商品若しくは権利の代金又は役務の対価の支払（その支払に充てるための預金の預入れを含む。次項を除き、以下同じ。）の期間及び回数" en "the period and number of payments (including deposits made to fund the payments; the same applies hereinafter except in the next paragraph) of the price of goods or rights or the consideration for services under the installment sale"] «割賦販売法».«第三条».«第一項各号の事項の表示».«割賦販売に係る支払の期間及び回数を示した»
attribute [provision "3/1/5", term "商品の引渡時期" en "the time of delivery of the goods"] «割賦販売法».«第三条».«第一項各号の事項の表示».«商品の引渡時期を示した»
attribute [provision "3/1/4", term "経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率" en "rate of installment sale fees calculated by the method specified by ordinance"] «割賦販売法».«第三条».«第一項各号の事項の表示».«割賦販売の手数料の料率を示した»

/-- 第二項各号の事項を記載（第四項では表示）したか。 -/
@[provision "3/2", term "次の事項" en "the following matters (a record of which were stated)"]
structure «第二項各号の事項の表示» where
  /-- 第一号: 割賦販売に係る代金又は対価の支払の期間及び回数を記載したか。 -/
  «割賦販売に係る支払の期間及び回数を記載した» : Bool
  /-- 第二号: 経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率を記載したか。 -/
  «割賦販売の手数料の料率を記載した» : Bool
  /-- 第三号: 前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項を記載したか。 -/
  «第二項第三号の省令で定める事項を記載した» : Bool
  deriving Repr, DecidableEq
attribute [provision "3/2/1", term "割賦販売に係る商品若しくは権利の代金又は役務の対価の支払の期間及び回数" en "the period and number of payments of the price of goods or rights or the consideration for services under the installment sale"] «割賦販売法».«第三条».«第二項各号の事項の表示».«割賦販売に係る支払の期間及び回数を記載した»
attribute [provision "3/2/2", term "経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率" en "rate of installment sale fees calculated by the method specified by ordinance (card)"] «割賦販売法».«第三条».«第二項各号の事項の表示».«割賦販売の手数料の料率を記載した»
attribute [provision "3/2/3", term "前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "matters specified by ordinance (Article 3(2)(iii))"] «割賦販売法».«第三条».«第二項各号の事項の表示».«第二項第三号の省令で定める事項を記載した»

/-- 第三項各号の事項を記載（第四項では表示）したか。 -/
@[provision "3/3", term "次の事項" en "the following matters (a record of which were stated)"]
structure «第三項各号の事項の表示» where
  /-- 第一号: 利用者が弁済をすべき時期及び当該時期ごとの弁済金の額の算定方法を記載したか。 -/
  «弁済をすべき時期及び弁済金の額の算定方法を記載した» : Bool
  /-- 第二号: 経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率を記載したか。 -/
  «割賦販売の手数料の料率を記載した» : Bool
  /-- 第三号: 前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項を記載したか。 -/
  «第三項第三号の省令で定める事項を記載した» : Bool
  deriving Repr, DecidableEq
attribute [provision "3/3/1", term "利用者が弁済をすべき時期及び当該時期ごとの弁済金の額の算定方法" en "the times at which the user is to make payments and the method of calculating the amount of each payment"] «割賦販売法».«第三条».«第三項各号の事項の表示».«弁済をすべき時期及び弁済金の額の算定方法を記載した»
attribute [provision "3/3/2", term "経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率" en "rate of installment sale fees calculated by the method specified by ordinance (card)"] «割賦販売法».«第三条».«第三項各号の事項の表示».«割賦販売の手数料の料率を記載した»
attribute [provision "3/3/3", term "前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "matters specified by ordinance (Article 3(3)(iii))"] «割賦販売法».«第三条».«第三項各号の事項の表示».«第三項第三号の省令で定める事項を記載した»

/-! ## 事実 -/

/-- 第三条の判断に必要な、割賦販売業者、販売し又は提供しようとする取引、カード等の交付又は付与、
書面及び広告に関する事実。第二条の取引の事実、第八条の適用除外に係る事実、第十一条の前払式割賦販売の
事実、第二十九条の二のカード等の交付時の書面と広告の事実を含む。 -/
@[provision "3", situation]
structure «第三条の事実» extends «割賦販売業者の事実», «前払式割賦販売の事実», «第二十九条の二の事実» where
  /-- 第一項: その取引の相手方に対して示した第一項各号の事項。 -/
  «相手方に示した第三条第一項各号の事項» : Ref «取引» → «第一項各号の事項の表示»
  /-- 第一項: その取引について相手方に事項を示した日（示していなければ none）。 -/
  «第三条第一項の事項を相手方に示した日» : Ref «取引» → Option Date
  /-- 第一項: その取引について経済産業省令・内閣府令で定めるところにより相手方に示したか（委任事項）。 -/
  «第三条第一項の省令で定めるところにより相手方に示した» : Ref «取引» → Bool
  /-- 第二項: その書面に第二項各号の事項を記載したか。 -/
  «記載した第三条第二項各号の事項» : Ref «第二十九条の二の書面» → «第二項各号の事項の表示»
  /-- 第三項: その書面に第三項各号の事項を記載したか。 -/
  «記載した第三条第三項各号の事項» : Ref «第二十九条の二の書面» → «第三項各号の事項の表示»
  /-- 第四項: その広告に第一項各号の事項を表示したか。 -/
  «表示した第三条第一項各号の事項» : Ref «第二十九条の二の広告» → «第一項各号の事項の表示»
  /-- 第四項: その広告に第二項各号の事項を表示したか。 -/
  «表示した第三条第二項各号の事項» : Ref «第二十九条の二の広告» → «第二項各号の事項の表示»
  /-- 第四項: その広告に第三項各号の事項を表示したか。 -/
  «表示した第三条第三項各号の事項» : Ref «第二十九条の二の広告» → «第三項各号の事項の表示»
  /-- 第四項: その広告に経済産業省令・内閣府令で定めるところにより表示したか（委任事項）。 -/
  «第三条第四項の省令で定めるところにより表示した» : Ref «第二十九条の二の広告» → Bool
attribute [provision "3/1", term "次の事項を示さ" en "show the following matters (the matters shown to the other party)"] «割賦販売法».«第三条».«第三条の事実».«相手方に示した第三条第一項各号の事項»
attribute [provision "3/1", term "示さ" en "show (the date on which the matters were shown)"] «割賦販売法».«第三条».«第三条の事実».«第三条第一項の事項を相手方に示した日»
attribute [provision "3/2", term "次の事項を記載した" en "stating the following matters (the matters stated in the document)"] «割賦販売法».«第三条».«第三条の事実».«記載した第三条第二項各号の事項»
attribute [provision "3/3", term "次の事項を記載した" en "stating the following matters (the matters stated in the document)"] «割賦販売法».«第三条».«第三条の事実».«記載した第三条第三項各号の事項»
attribute [provision "3/4", term "第一項各号" en "the matters listed in the items of paragraph (1) (as displayed in the advertisement)"] «割賦販売法».«第三条».«第三条の事実».«表示した第三条第一項各号の事項»
attribute [provision "3/4", term "第二項各号" en "the matters listed in the items of paragraph (2) (as displayed in the advertisement)"] «割賦販売法».«第三条».«第三条の事実».«表示した第三条第二項各号の事項»
attribute [provision "3/4", term "前項各号" en "the matters listed in the items of the preceding paragraph (as displayed in the advertisement)"] «割賦販売法».«第三条».«第三条の事実».«表示した第三条第三項各号の事項»
attribute [provision "3/1", term "経済産業省令・内閣府令で定めるところ" en "showed in the manner specified by ordinance"] «割賦販売法».«第三条».«第三条の事実».«第三条第一項の省令で定めるところにより相手方に示した»
attribute [provision "3/4", term "経済産業省令・内閣府令で定めるところ" en "displayed in the manner specified by ordinance"] «割賦販売法».«第三条».«第三条の事実».«第三条第四項の省令で定めるところにより表示した»

/-! ## 割賦販売の方法 -/

/-- 第一項・第二項: カード等を利用者に交付し又は付与し、そのカード等の提示若しくは通知を受けて、
又はそれと引換えに当該利用者に商品若しくは権利を販売し、又は役務を提供するものである（取引において
利用したカード等の交付又は付与を販売業者等がし、購入者等がその交付又は付与について利用者である。）。 -/
@[provision "3/1", term "カード等を利用者に交付し又は付与し、そのカード等の提示若しくは通知を受けて、又はそれと引換えに当該利用者に商品若しくは権利を販売し、又は役務を提供するもの" en "one in which a card or the like is issued or granted to a user and goods or rights are sold or services are provided to that user upon presentation or notification of the card, or in exchange for it"]
def «カード等の提示等により利用者に販売するもの» (w : «取引の事実») (t : Ref «取引») : Prop :=
  «第一項の利用者が主体の交付したカード等を利用する» w (w.«販売業者等» t) t

instance (w : «取引の事実») (t : Ref «取引») :
    Decidable («カード等の提示等により利用者に販売するもの» w t) := by
  unfold «カード等の提示等により利用者に販売するもの»; infer_instance

/-- 第一項: 前条第一項第一号に規定する割賦販売（カード等を利用者に交付し又は付与し、その
カード等の提示等により当該利用者に販売し又は役務を提供するものを除く。）の方法により、指定商品
若しくは指定権利を販売し又は指定役務を提供する（指定商品等であることは同号が含む。）。 -/
@[provision "3/1", term "前条第一項第一号に規定する割賦販売（カード等を利用者に交付し又は付与し、そのカード等の提示若しくは通知を受けて、又はそれと引換えに当該利用者に商品若しくは権利を販売し、又は役務を提供するものを除く。）の方法により" en "by the method of installment sale under Article 2(1)(i) (excluding one by card)"]
def «第一項の方法による» (w : «取引の事実») (t : Ref «取引») : Prop :=
  «割賦販売法».«第一項第一号» w t ∧ ¬ «カード等の提示等により利用者に販売するもの» w t

instance (w : «取引の事実») (t : Ref «取引») : Decidable («第一項の方法による» w t) := by
  unfold «第一項の方法による»; infer_instance

/-- 第二項: 前条第一項第一号に規定する割賦販売（カード等を利用者に交付し又は付与し、その
カード等の提示等により当該利用者に販売し又は役務を提供するものに限る。）の方法による。 -/
@[provision "3/2", term "前条第一項第一号に規定する割賦販売（カード等を利用者に交付し又は付与し、そのカード等の提示若しくは通知を受けて、又はそれと引換えに当該利用者に商品若しくは権利を販売し、又は役務を提供するものに限る。）の方法により" en "by the method of installment sale under Article 2(1)(i) (limited to one by card)"]
def «第二項の方法による» (w : «取引の事実») (t : Ref «取引») : Prop :=
  «割賦販売法».«第一項第一号» w t ∧ «カード等の提示等により利用者に販売するもの» w t

instance (w : «取引の事実») (t : Ref «取引») : Decidable («第二項の方法による» w t) := by
  unfold «第二項の方法による»; infer_instance

/-- 第三項: 前条第一項第二号に規定する割賦販売の方法による。 -/
@[provision "3/3", term "前条第一項第二号に規定する割賦販売の方法により" en "by the method of installment sale under Article 2(1)(ii)"]
def «第三項の方法による» (w : «取引の事実») (t : Ref «取引») : Prop :=
  «割賦販売法».«第一項第二号» w t

instance (w : «取引の事実») (t : Ref «取引») : Decidable («第三項の方法による» w t) := by
  unfold «第三項の方法による»; infer_instance

/-! ## 第一項各号の事項 -/

/-- 第一項第四号: 経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率を示した
（算定の方法は割賦販売法施行規則が定める。）。 -/
@[provision "3/1/4", term "経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率"
  en "rate of installment sale fees calculated by the method specified by ordinance"
  status "delegated"]
def «第一項第四号の料率を示した» (x : «第一項各号の事項の表示») : Prop :=
  x.«割賦販売の手数料の料率を示した» = true

instance (x : «第一項各号の事項の表示») : Decidable («第一項第四号の料率を示した» x) := by
  unfold «第一項第四号の料率を示した»; infer_instance

/-- 第一項第四号: 第十一条に規定する前払式割賦販売以外の割賦販売の場合には、経済産業省令・内閣府令
で定める方法により算定した割賦販売の手数料の料率。取引 `t` について。 -/
@[provision "3/1/4", term "第十一条に規定する前払式割賦販売以外の割賦販売の場合には、経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率" en "in the case of an installment sale other than a prepaid installment sale under Article 11, the rate of installment sale fees calculated by the method specified by ordinance"]
def «第一項第四号» (w : «前払式割賦販売の事実») (t : Ref «取引») (x : «第一項各号の事項の表示») :
    Prop :=
  ¬ «前払式割賦販売» w t → «第一項第四号の料率を示した» x

instance (w : «前払式割賦販売の事実») (t : Ref «取引») (x : «第一項各号の事項の表示») :
    Decidable («第一項第四号» w t x) := by
  unfold «第一項第四号»; infer_instance

/-- 第一項第五号: 第十一条に規定する前払式割賦販売の場合には、商品の引渡時期。取引 `t` について。 -/
@[provision "3/1/5", term "第十一条に規定する前払式割賦販売の場合には、商品の引渡時期" en "in the case of a prepaid installment sale under Article 11, the time of delivery of the goods"]
def «第一項第五号» (w : «前払式割賦販売の事実») (t : Ref «取引») (x : «第一項各号の事項の表示») :
    Prop :=
  «前払式割賦販売» w t → x.«商品の引渡時期を示した» = true

instance (w : «前払式割賦販売の事実») (t : Ref «取引») (x : «第一項各号の事項の表示») :
    Decidable («第一項第五号» w t x) := by
  unfold «第一項第五号»; infer_instance

/-- 第一項: 取引 `t` について、次の事項（第一号から第五号まで。第四号・第五号は該当する場合に
限る。）をすべて示した（表示した）。 -/
@[provision "3/1", term "当該指定商品、当該指定権利又は当該指定役務に関する次の事項を示さ" en "showing the following matters concerning the designated goods, designated rights or designated services"]
def «第一項各号の事項» (w : «前払式割賦販売の事実») (t : Ref «取引») (x : «第一項各号の事項の表示») :
    Prop :=
  x.«現金販売価格又は現金提供価格を示した» = true ∧ x.«割賦販売価格又は割賦提供価格を示した» = true ∧
  x.«割賦販売に係る支払の期間及び回数を示した» = true ∧ «第一項第四号» w t x ∧
  «第一項第五号» w t x

instance (w : «前払式割賦販売の事実») (t : Ref «取引») (x : «第一項各号の事項の表示») :
    Decidable («第一項各号の事項» w t x) := by
  unfold «第一項各号の事項»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 経済産業省令・内閣府令で定めるところにより（相手方に示す）。 -/
@[provision "3/1", term "経済産業省令・内閣府令で定めるところ" en "manner of showing installment sale terms" status "delegated"]
def «第一項の省令で定めるところによる» (w : «第三条の事実») (t : Ref «取引») : Prop :=
  w.«第三条第一項の省令で定めるところにより相手方に示した» t = true

instance (w : «第三条の事実») (t : Ref «取引») : Decidable («第一項の省令で定めるところによる» w t) := by
  unfold «第一項の省令で定めるところによる»; infer_instance

/-- 第一項: 割賦販売業者が、前条第一項第一号に規定する割賦販売（カード等によるものを除く。）の方法
により、指定商品若しくは指定権利を販売しようとするとき又は指定役務を提供しようとするとき（取引 `t`
の販売業者等が割賦販売業者であり、購入者等が相手方である。第八条の適用除外に当たる割賦販売を
除く。）。 -/
@[provision "3/1", term "割賦販売を業とする者（以下「割賦販売業者」という。）は、前条第一項第一号に規定する割賦販売（カード等を利用者に交付し又は付与し、そのカード等の提示若しくは通知を受けて、又はそれと引換えに当該利用者に商品若しくは権利を販売し、又は役務を提供するものを除く。）の方法により、指定商品若しくは指定権利を販売しようとするとき又は指定役務を提供しようとするときは" en "where an installment seller intends to sell designated goods or designated rights or to provide designated services by the method of installment sale under Article 2(1)(i) (excluding one by card)"]
def «第一項の販売しようとするとき» (w : «第三条の事実») («割賦販売業者» «相手方» : Ref «民法».«人»)
    (t : Ref «取引») : Prop :=
  w.«販売業者等» t = «割賦販売業者» ∧ w.«購入者等» t = «相手方» ∧
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  ¬ «第八条の適用除外» w.«to適用除外に係る事実» t ∧
  «第一項の方法による» w.«to取引の事実» t

instance (w : «第三条の事実») (p q : Ref «民法».«人») (t : Ref «取引») :
    Decidable («第一項の販売しようとするとき» w p q t) := by
  unfold «第一項の販売しようとするとき»; infer_instance

/-- 第一項: 割賦販売業者は、前条第一項第一号に規定する割賦販売（カード等によるものを除く。）の
方法により、指定商品若しくは指定権利を販売しようとするとき又は指定役務を提供しようとするときは、
その相手方に対して、経済産業省令・内閣府令で定めるところにより、当該指定商品、当該指定権利又は
当該指定役務に関する次の事項を示さなければならない。割賦販売業者が相手方に対して負い、契約を締結
するまでに示す。 -/
@[provision "3/1", term "割賦販売を業とする者（以下「割賦販売業者」という。）は、前条第一項第一号に規定する割賦販売（カード等を利用者に交付し又は付与し、そのカード等の提示若しくは通知を受けて、又はそれと引換えに当該利用者に商品若しくは権利を販売し、又は役務を提供するものを除く。）の方法により、指定商品若しくは指定権利を販売しようとするとき又は指定役務を提供しようとするときは、その相手方に対して、経済産業省令・内閣府令で定めるところにより、当該指定商品、当該指定権利又は当該指定役務に関する次の事項を示さなければならない" en "where an installment seller intends to sell designated goods or rights or provide designated services by installment sale (excluding by card), it shall show the other party the following matters in the manner specified by ordinance"]
def «第一項の義務» (w : «第三条の事実») («割賦販売業者» «相手方» : Ref «民法».«人»)
    (t : Ref «取引») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一項の販売しようとするとき» w «割賦販売業者» «相手方» t then
    some { obligor := .person «割賦販売業者», owedTo := .person «相手方»,
           deadline := .inAdvanceOf (w.«契約を締結した日» t) }
  else none

/-- 第一項の義務が生じているときは、契約を締結するまでに、省令で定めるところにより、各号の事項を
相手方に示した。 -/
@[provision "3/1"]
def «第一項の義務を満たす» (w : «第三条の事実») («割賦販売業者» «相手方» : Ref «民法».«人»)
    (t : Ref «取引») : Prop :=
  ∀ d ∈ («第一項の義務» w «割賦販売業者» «相手方» t).toList,
    (∃ f ∈ (w.«第三条第一項の事項を相手方に示した日» t).toList, d.deadline.metBy f false = true) ∧
    «第一項各号の事項» w.«to前払式割賦販売の事実» t (w.«相手方に示した第三条第一項各号の事項» t) ∧
    «第一項の省令で定めるところによる» w t

instance (w : «第三条の事実») (p q : Ref «民法».«人») (t : Ref «取引») :
    Decidable («第一項の義務を満たす» w p q t) := by
  unfold «第一項の義務を満たす»; infer_instance

/-! ## カード等の交付（第二項・第三項） -/

/-- 第二項・第三項: 割賦販売業者が、そのカード等を利用者に交付し又は付与する（交付又は付与をした者が
割賦販売業者であり、利用者がその交付又は付与について第二条第一項の利用者である。）。 -/
@[provision "3/2", term "カード等を利用者に交付し又は付与する" en "issuing or granting a card or the like to a user"]
def «割賦販売業者がカード等を利用者に交付する» (w : «第三条の事実»)
    («割賦販売業者» «利用者» : Ref «民法».«人») (k : Ref «カード等の交付又は付与») : Prop :=
  w.«交付し又は付与した者» k = «割賦販売業者» ∧
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  «第一項の利用者» w.«toカード等の交付の事実» «利用者» k

instance (w : «第三条の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («割賦販売業者がカード等を利用者に交付する» w p q k) := by
  unfold «割賦販売業者がカード等を利用者に交付する»; infer_instance

/-! ## 第二項 -/

/-- 第二項: そのカード等の提示等によつて行う販売条件のいずれかが、第二条第一項第一号に規定する
割賦販売（カード等によるものに限る。）の方法により販売し又は提供するものである（第八条の適用除外に
当たる割賦販売を除く。）。 -/
@[provision "3/2", term "前条第一項第一号に規定する割賦販売（カード等を利用者に交付し又は付与し、そのカード等の提示若しくは通知を受けて、又はそれと引換えに当該利用者に商品若しくは権利を販売し、又は役務を提供するものに限る。）の方法により、指定商品若しくは指定権利を販売するため又は指定役務を提供するため" en "by the method of installment sale under Article 2(1)(i) (limited to one by card), in order to sell designated goods or rights or to provide designated services"]
def «第二項の方法によるもの» (w : «第三条の事実») (k : Ref «カード等の交付又は付与») : Prop :=
  ∃ t ∈ w.«カード等の提示等によつて行う販売条件» k,
    ¬ «第八条の適用除外» w.«to適用除外に係る事実» t ∧ «第二項の方法による» w.«to取引の事実» t

instance (w : «第三条の事実») (k : Ref «カード等の交付又は付与») :
    Decidable («第二項の方法によるもの» w k) := by
  unfold «第二項の方法によるもの»; infer_instance

/-- 第二項第二号: 経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率。 -/
@[provision "3/2/2", term "経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率"
  en "rate of installment sale fees calculated by the method specified by ordinance (card)"
  status "delegated"]
def «第二項第二号» (x : «第二項各号の事項の表示») : Prop :=
  x.«割賦販売の手数料の料率を記載した» = true

instance (x : «第二項各号の事項の表示») : Decidable («第二項第二号» x) := by
  unfold «第二項第二号»; infer_instance

/-- 第二項第三号: 前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項。 -/
@[provision "3/2/3", term "前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "matters specified by ordinance (Article 3(2)(iii))" status "delegated"]
def «第二項第三号» (x : «第二項各号の事項の表示») : Prop :=
  x.«第二項第三号の省令で定める事項を記載した» = true

instance (x : «第二項各号の事項の表示») : Decidable («第二項第三号» x) := by
  unfold «第二項第三号»; infer_instance

/-- 第二項: 次の事項（第一号から第三号まで）のすべてを記載（表示）した。 -/
@[provision "3/2", term "当該割賦販売をする場合における商品若しくは権利の販売条件又は役務の提供条件に関する次の事項を記載した" en "stating the following matters concerning the conditions of sale of goods or rights or of provision of services under the installment sale"]
def «第二項各号の事項» (x : «第二項各号の事項の表示») : Prop :=
  x.«割賦販売に係る支払の期間及び回数を記載した» = true ∧ «第二項第二号» x ∧ «第二項第三号» x

instance (x : «第二項各号の事項の表示») : Decidable («第二項各号の事項» x) := by
  unfold «第二項各号の事項»; infer_instance

/-- 第二項: 経済産業省令・内閣府令で定めるところにより（書面を交付する）。 -/
@[provision "3/2", term "経済産業省令・内閣府令で定めるところ" en "manner specified by ordinance (Article 3(2))" status "delegated"]
def «第二項の省令で定めるところによる» (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Prop :=
  w.«経済産業省令・内閣府令で定めるところにより交付した» s = true

instance (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Decidable («第二項の省令で定めるところによる» w s) := by
  unfold «第二項の省令で定めるところによる»; infer_instance

/-- 第二項: 割賦販売業者が、前条第一項第一号に規定する割賦販売（カード等によるものに限る。）の
方法により、指定商品若しくは指定権利を販売するため又は指定役務を提供するため、カード等を利用者に
交付し又は付与するとき。 -/
@[provision "3/2", term "割賦販売業者は、前条第一項第一号に規定する割賦販売（カード等を利用者に交付し又は付与し、そのカード等の提示若しくは通知を受けて、又はそれと引換えに当該利用者に商品若しくは権利を販売し、又は役務を提供するものに限る。）の方法により、指定商品若しくは指定権利を販売するため又は指定役務を提供するため、カード等を利用者に交付し又は付与するときは" en "where an installment seller issues or grants a card to a user in order to sell designated goods or rights or provide designated services by installment sale under Article 2(1)(i) by card"]
def «第二項のカード等を交付するとき» (w : «第三条の事実»)
    («割賦販売業者» «利用者» : Ref «民法».«人») (k : Ref «カード等の交付又は付与») : Prop :=
  «割賦販売業者がカード等を利用者に交付する» w «割賦販売業者» «利用者» k ∧
  «第二項の方法によるもの» w k

instance (w : «第三条の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第二項のカード等を交付するとき» w p q k) := by
  unfold «第二項のカード等を交付するとき»; infer_instance

/-- 第二項: 割賦販売業者は、前条第一項第一号に規定する割賦販売（カード等によるものに限る。）の
方法により、指定商品若しくは指定権利を販売するため又は指定役務を提供するため、カード等を利用者に
交付し又は付与するときは、経済産業省令・内閣府令で定めるところにより、当該割賦販売をする場合に
おける商品若しくは権利の販売条件又は役務の提供条件に関する次の事項を記載した書面を当該利用者に
交付しなければならない。割賦販売業者が利用者に対して負い、交付又は付与の日までに交付する。 -/
@[provision "3/2", term "割賦販売業者は、前条第一項第一号に規定する割賦販売（カード等を利用者に交付し又は付与し、そのカード等の提示若しくは通知を受けて、又はそれと引換えに当該利用者に商品若しくは権利を販売し、又は役務を提供するものに限る。）の方法により、指定商品若しくは指定権利を販売するため又は指定役務を提供するため、カード等を利用者に交付し又は付与するときは、経済産業省令・内閣府令で定めるところにより、当該割賦販売をする場合における商品若しくは権利の販売条件又は役務の提供条件に関する次の事項を記載した書面を当該利用者に交付しなければならない" en "where an installment seller issues or grants a card for installment sale under Article 2(1)(i), it shall deliver to the user a document stating the following matters in the manner specified by ordinance"]
def «第二項の義務» (w : «第三条の事実») («割賦販売業者» «利用者» : Ref «民法».«人»)
    (k : Ref «カード等の交付又は付与») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二項のカード等を交付するとき» w «割賦販売業者» «利用者» k then
    some { obligor := .person «割賦販売業者», owedTo := .person «利用者»,
           deadline := .onOrBefore (w.«交付又は付与の日» k) }
  else none

/-- 第二項の義務が生じているときは、期限までに、省令で定めるところにより、各号の事項を記載した
書面を利用者に交付した（交付又は付与に際して交付した書面のいずれかが、期限までに交付され、各号の事項を
記載し、省令で定めるところにより交付したものである。）。 -/
@[provision "3/2"]
def «第二項の義務を満たす» (w : «第三条の事実») («割賦販売業者» «利用者» : Ref «民法».«人»)
    (k : Ref «カード等の交付又は付与») : Prop :=
  ∀ d ∈ («第二項の義務» w «割賦販売業者» «利用者» k).toList,
    ∃ s ∈ w.«カード等の交付又は付与に際して交付した書面» k,
      d.deadline.metBy (w.«書面を交付した日» s) false = true ∧
      «第二項各号の事項» (w.«記載した第三条第二項各号の事項» s) ∧
      «第二項の省令で定めるところによる» w.«to第二十九条の二の書面の事実» s

instance (w : «第三条の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第二項の義務を満たす» w p q k) := by
  unfold «第二項の義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: そのカード等の提示等によつて行う販売条件のいずれかが、前条第一項第二号に規定する割賦
販売の方法により販売し又は提供するものである（第八条の適用除外に販売の方法により販売し又は提供するものである（第八条の適用除外に当たる割賦販売を除く。）。 -/
@[provision "3/3", term "前条第一項第二号に規定する割賦販売の方法により、指定商品若しくは指定権利を販売するため又は指定役務を提供するため" en "by the method of installment sale under Article 2(1)(ii), in order to sell designated goods or rights or to provide designated services"]
def «第三項の方法によるもの» (w : «第三条の事実») (k : Ref «カード等の交付又は付与») : Prop :=
  ∃ t ∈ w.«カード等の提示等によつて行う販売条件» k,
    ¬ «第八条の適用除外» w.«to適用除外に係る事実» t ∧ «第三項の方法による» w.«to取引の事実» t

instance (w : «第三条の事実») (k : Ref «カード等の交付又は付与») :
    Decidable («第三項の方法によるもの» w k) := by
  unfold «第三項の方法によるもの»; infer_instance

/-- 第三項第二号: 経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率。 -/
@[provision "3/3/2", term "経済産業省令・内閣府令で定める方法により算定した割賦販売の手数料の料率"
  en "rate of installment sale fees calculated by the method specified by ordinance (revolving)"
  status "delegated"]
def «第三項第二号» (x : «第三項各号の事項の表示») : Prop :=
  x.«割賦販売の手数料の料率を記載した» = true

instance (x : «第三項各号の事項の表示») : Decidable («第三項第二号» x) := by
  unfold «第三項第二号»; infer_instance

/-- 第三項第三号: 前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項。 -/
@[provision "3/3/3", term "前二号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "matters specified by ordinance (Article 3(3)(iii))" status "delegated"]
def «第三項第三号» (x : «第三項各号の事項の表示») : Prop :=
  x.«第三項第三号の省令で定める事項を記載した» = true

instance (x : «第三項各号の事項の表示») : Decidable («第三項第三号» x) := by
  unfold «第三項第三号»; infer_instance

/-- 第三項: 次の事項（第一号から第三号まで）のすべてを記載（表示）した。 -/
@[provision "3/3", term "当該割賦販売をする場合における商品若しくは権利の販売条件又は役務の提供条件に関する次の事項を記載した" en "stating the following matters concerning the conditions of sale of goods or rights or of provision of services under the installment sale"]
def «第三項各号の事項» (x : «第三項各号の事項の表示») : Prop :=
  x.«弁済をすべき時期及び弁済金の額の算定方法を記載した» = true ∧ «第三項第二号» x ∧ «第三項第三号» x

instance (x : «第三項各号の事項の表示») : Decidable («第三項各号の事項» x) := by
  unfold «第三項各号の事項»; infer_instance

/-- 第三項: 経済産業省令・内閣府令で定めるところにより（書面を交付する）。 -/
@[provision "3/3", term "経済産業省令・内閣府令で定めるところ" en "manner specified by ordinance (Article 3(3))" status "delegated"]
def «第三項の省令で定めるところによる» (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Prop :=
  w.«経済産業省令・内閣府令で定めるところにより交付した» s = true

instance (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Decidable («第三項の省令で定めるところによる» w s) := by
  unfold «第三項の省令で定めるところによる»; infer_instance

/-- 第三項: 割賦販売業者が、前条第一項第二号に規定する割賦販売の方法により、指定商品若しくは指定
権利を販売するため又は指定役務を提供するため、カード等を利用者に交付し又は付与するとき。 -/
@[provision "3/3", term "割賦販売業者は、前条第一項第二号に規定する割賦販売の方法により、指定商品若しくは指定権利を販売するため又は指定役務を提供するため、カード等を利用者に交付し又は付与するときは" en "where an installment seller issues or grants a card to a user in order to sell designated goods or rights or provide designated services by installment sale under Article 2(1)(ii)"]
def «第三項のカード等を交付するとき» (w : «第三条の事実»)
    («割賦販売業者» «利用者» : Ref «民法».«人») (k : Ref «カード等の交付又は付与») : Prop :=
  «割賦販売業者がカード等を利用者に交付する» w «割賦販売業者» «利用者» k ∧
  «第三項の方法によるもの» w k

instance (w : «第三条の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第三項のカード等を交付するとき» w p q k) := by
  unfold «第三項のカード等を交付するとき»; infer_instance

/-- 第三項: 割賦販売業者は、前条第一項第二号に規定する割賦販売の方法により、指定商品若しくは指定
権利を販売するため又は指定役務を提供するため、カード等を利用者に交付し又は付与するときは、経済
産業省令・内閣府令で定めるところにより、次の事項を記載した書面を当該利用者に交付しなければなら
ない。割賦販売業者が利用者に対して負い、交付又は付与の日までに交付する。 -/
@[provision "3/3", term "割賦販売業者は、前条第一項第二号に規定する割賦販売の方法により、指定商品若しくは指定権利を販売するため又は指定役務を提供するため、カード等を利用者に交付し又は付与するときは、経済産業省令・内閣府令で定めるところにより、当該割賦販売をする場合における商品若しくは権利の販売条件又は役務の提供条件に関する次の事項を記載した書面を当該利用者に交付しなければならない" en "where an installment seller issues or grants a card for installment sale under Article 2(1)(ii), it shall deliver to the user a document stating the following matters in the manner specified by ordinance"]
def «第三項の義務» (w : «第三条の事実») («割賦販売業者» «利用者» : Ref «民法».«人»)
    (k : Ref «カード等の交付又は付与») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三項のカード等を交付するとき» w «割賦販売業者» «利用者» k then
    some { obligor := .person «割賦販売業者», owedTo := .person «利用者»,
           deadline := .onOrBefore (w.«交付又は付与の日» k) }
  else none

/-- 第三項の義務が生じているときは、期限までに、省令で定めるところにより、各号の事項を記載した
書面を利用者に交付した（交付又は付与に際して交付した書面のいずれかが、期限までに交付され、各号の事項を
記載し、省令で定めるところにより交付したものである。）。 -/
@[provision "3/3"]
def «第三項の義務を満たす» (w : «第三条の事実») («割賦販売業者» «利用者» : Ref «民法».«人»)
    (k : Ref «カード等の交付又は付与») : Prop :=
  ∀ d ∈ («第三項の義務» w «割賦販売業者» «利用者» k).toList,
    ∃ s ∈ w.«カード等の交付又は付与に際して交付した書面» k,
      d.deadline.metBy (w.«書面を交付した日» s) false = true ∧
      «第三項各号の事項» (w.«記載した第三条第三項各号の事項» s) ∧
      «第三項の省令で定めるところによる» w.«to第二十九条の二の書面の事実» s

instance (w : «第三条の事実») (p q : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第三項の義務を満たす» w p q k) := by
  unfold «第三項の義務を満たす»; infer_instance

/-! ## 第四項 -/

/-- 第四項: 経済産業省令・内閣府令で定めるところにより（広告に表示する）。 -/
@[provision "3/4", term "経済産業省令・内閣府令で定めるところ" en "manner specified by ordinance (Article 3(4))" status "delegated"]
def «第四項の省令で定めるところによる» (w : «第三条の事実») (a : Ref «第二十九条の二の広告») : Prop :=
  w.«第三条第四項の省令で定めるところにより表示した» a = true

instance (w : «第三条の事実») (a : Ref «第二十九条の二の広告») :
    Decidable («第四項の省令で定めるところによる» w a) := by
  unfold «第四項の省令で定めるところによる»; infer_instance

/-- 第四項: 第一項の割賦販売の方法による販売条件又は提供条件についての広告である（広告に係る販売条件の
いずれかが同項の方法による。第八条の適用除外に当たる販売条件を除く。）。 -/
@[provision "3/4", term "第一項" "の割賦販売の方法により指定商品若しくは指定権利を販売する場合の販売条件又は指定役務を提供する場合の提供条件について広告" en "an advertisement of conditions of sale or provision by the installment sale method of paragraph (1)" context "第一項、第二項又は前項の"]
def «第一項の方法による販売条件の広告» (w : «第三条の事実») (a : Ref «第二十九条の二の広告») : Prop :=
  ∃ t ∈ w.«広告に係る販売条件» a,
    ¬ «第八条の適用除外» w.«to適用除外に係る事実» t ∧ «第一項の方法による» w.«to取引の事実» t

instance (w : «第三条の事実») (a : Ref «第二十九条の二の広告») :
    Decidable («第一項の方法による販売条件の広告» w a) := by
  unfold «第一項の方法による販売条件の広告»; infer_instance

/-- 第四項: 第二項の割賦販売の方法による販売条件又は提供条件についての広告である（第八条の適用除外に
当たる販売条件を除く。）。 -/
@[provision "3/4", term "第二項" "の割賦販売の方法により指定商品若しくは指定権利を販売する場合の販売条件又は指定役務を提供する場合の提供条件について広告" en "an advertisement of conditions of sale or provision by the installment sale method of paragraph (2)" context "第二項又は前項の割賦販売"]
def «第二項の方法による販売条件の広告» (w : «第三条の事実») (a : Ref «第二十九条の二の広告») : Prop :=
  ∃ t ∈ w.«広告に係る販売条件» a,
    ¬ «第八条の適用除外» w.«to適用除外に係る事実» t ∧ «第二項の方法による» w.«to取引の事実» t

instance (w : «第三条の事実») (a : Ref «第二十九条の二の広告») :
    Decidable («第二項の方法による販売条件の広告» w a) := by
  unfold «第二項の方法による販売条件の広告»; infer_instance

/-- 第四項: 前項の割賦販売の方法による販売条件又は提供条件についての広告である（第八条の適用除外に
当たる販売条件を除く。）。 -/
@[provision "3/4", term "前項の割賦販売の方法により指定商品若しくは指定権利を販売する場合の販売条件又は指定役務を提供する場合の提供条件について広告" en "an advertisement of conditions of sale or provision by the installment sale method of the preceding paragraph"]
def «第三項の方法による販売条件の広告» (w : «第三条の事実») (a : Ref «第二十九条の二の広告») : Prop :=
  ∃ t ∈ w.«広告に係る販売条件» a,
    ¬ «第八条の適用除外» w.«to適用除外に係る事実» t ∧ «第三項の方法による» w.«to取引の事実» t

instance (w : «第三条の事実») (a : Ref «第二十九条の二の広告») :
    Decidable («第三項の方法による販売条件の広告» w a) := by
  unfold «第三項の方法による販売条件の広告»; infer_instance

/-- 第四項: 割賦販売業者が、第一項、第二項又は前項の割賦販売の方法により指定商品若しくは指定権利
を販売する場合の販売条件又は指定役務を提供する場合の提供条件について広告をするとき（広告をした者が
割賦販売業者である。）。 -/
@[provision "3/4", term "割賦販売業者は、第一項、第二項又は前項の割賦販売の方法により指定商品若しくは指定権利を販売する場合の販売条件又は指定役務を提供する場合の提供条件について広告をするときは" en "where an installment seller advertises conditions of sale or provision by the installment sale method of paragraph (1), (2) or (3)"]
def «第四項の広告をするとき» (w : «第三条の事実») («割賦販売業者» : Ref «民法».«人»)
    (a : Ref «第二十九条の二の広告») : Prop :=
  w.«広告をした者» a = «割賦販売業者» ∧
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  («第一項の方法による販売条件の広告» w a ∨ «第二項の方法による販売条件の広告» w a ∨
    «第三項の方法による販売条件の広告» w a)

instance (w : «第三条の事実») (p : Ref «民法».«人») (a : Ref «第二十九条の二の広告») :
    Decidable («第四項の広告をするとき» w p a) := by
  unfold «第四項の広告をするとき»; infer_instance

/-- 第四項: 割賦販売業者は、第一項、第二項又は前項の割賦販売の方法により指定商品若しくは指定権利
を販売する場合の販売条件又は指定役務を提供する場合の提供条件について広告をするときは、経済産業
省令・内閣府令で定めるところにより、当該広告に、それぞれ第一項各号、第二項各号又は前項各号の
事項を表示しなければならない。広告をする間の常時の義務で、特定の者に対して負うものでない。 -/
@[provision "3/4", term "割賦販売業者は、第一項、第二項又は前項の割賦販売の方法により指定商品若しくは指定権利を販売する場合の販売条件又は指定役務を提供する場合の提供条件について広告をするときは、経済産業省令・内閣府令で定めるところにより、当該広告に、それぞれ第一項各号、第二項各号又は前項各号の事項を表示しなければならない" en "where an installment seller advertises conditions of sale or provision by the installment sale method of paragraph (1), (2) or (3), it shall display in the advertisement, in the manner specified by ordinance, the matters of the items of paragraph (1), (2) or (3) respectively"]
def «第四項の義務» (w : «第三条の事実») («割賦販売業者» : Ref «民法».«人»)
    (a : Ref «第二十九条の二の広告») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第四項の広告をするとき» w «割賦販売業者» a then
    some { obligor := .person «割賦販売業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第四項の義務が生じているときは、それを守つている: 当該広告に、それぞれ第一項各号（第一項の方法による
販売条件ごとに。第八条の適用除外に当たる販売条件を除く。）、第二項各号又は前項各号の事項を、省令で定める
ところにより表示した。 -/
@[provision "3/4"]
def «第四項の義務を満たす» (w : «第三条の事実») («割賦販売業者» : Ref «民法».«人»)
    (a : Ref «第二十九条の二の広告») : Prop :=
  ∀ _d ∈ («第四項の義務» w «割賦販売業者» a).toList,
    (∀ t ∈ w.«広告に係る販売条件» a, ¬ «第八条の適用除外» w.«to適用除外に係る事実» t →
      «第一項の方法による» w.«to取引の事実» t →
      «第一項各号の事項» w.«to前払式割賦販売の事実» t (w.«表示した第三条第一項各号の事項» a)) ∧
    («第二項の方法による販売条件の広告» w a →
      «第二項各号の事項» (w.«表示した第三条第二項各号の事項» a)) ∧
    («第三項の方法による販売条件の広告» w a →
      «第三項各号の事項» (w.«表示した第三条第三項各号の事項» a)) ∧
    «第四項の省令で定めるところによる» w a

instance (w : «第三条の事実») (p : Ref «民法».«人») (a : Ref «第二十九条の二の広告») :
    Decidable («第四項の義務を満たす» w p a) := by
  unfold «第四項の義務を満たす»; infer_instance

end «第三条»

end «割賦販売法»
