import Horei
import Law.L129AC0000000089.Art141
import Law.L129AC0000000089.Persons

/-!
# 割賦販売法 第二条（定義） — 割賦販売・ローン提携販売・包括信用購入あつせん・個別信用購入あつせん・指定商品等・前払式特定取引

第一項から第六項までの全定義を符号化する。この法律のほぼすべての条文が本条の定義を
用いるので、後続の条文は次の状況（`@[situation]`）を拡張し、同じ事実を二度問わないこと。

関係による符号化（`Horei.Relation`）:
* 人（販売業者又は役務提供事業者、購入者又は役務の提供を受ける者、カード等を交付する者、
  代金に相当する額を交付する者）はすべて `Ref «民法».«人»` であり、役割（利用者、役務提供
  事業者）はその人について判断する定義である。
* 実体の種類: `«カードその他の物又は符号»`（一のカード等）、`«カード等の交付又は付与»`
  （一回の交付又は付与）、`«取引»`（一の売買契約又は役務提供契約とその代金の支払の仕組み）、
  `«前払式の取引»`（第六項）。
* `«カード等の交付の事実»` — カード等についての事実（提示等により購入等ができるか、特定の販売業者等から購入等ができるか）と、
  交付又は付与についての事実（交付又は付与をした者、受けた者、交付した物又は符号、受けた者が
  これにより購入等をしようとする者であるか）。カード等を交付し又は付与する時の義務
  （第三条第三項、第三十条等）はこれを拡張する。
* `«取引の事実»`（`«カード等の交付の事実»` を拡張する。）— 取引の販売業者等、購入者等、
  目的物、契約を締結した日、代金の支払の仕組み、取引において利用したカード等の交付又は付与、
  代金に相当する額の交付をする者、及び人が役務の提供の事業を営むか。後続の条文が必要とする
  事実（代金の額、現金販売価格、手数料、引渡しの時期等）は、これを拡張する状況に取引の事実
  として置く。
* `«前払式の取引の事実»` — 第六項。
* 目的物（商品・権利・役務）と代金の支払の仕組みは、他の人を含まない値（取引の事実の値）と
  する。指定商品等の該当性はその値について問う。

同じ語が範囲を異にして二度定義される。後続の条文は、その条文に適用される定義を使う。
* カード等: `«第一項のカード等»`（第一項・第二項・第三条・第二十九条の二）、
  `«第三項のカード等»`（第三項・第四項・第三章第一節・第三十五条の十六）。
* 利用者: `«第一項の利用者»`（第一項・第二項・第三条・第四条の二（第二十九条の四第一項
  で準用する場合を含む。）・第二十九条の二・第三十八条）、`«第三項の利用者»`（第三項、
  第三章第一節・第三節、第三十五条の十六、第三章の四第二節、第四十一条、第四十一条の二）。
  いずれも、ある人が、ある交付又は付与について利用者であるかを判断する。
* 指定役務: `«指定役務»`（第五項。下記を除くこの法律全体）、`«第六項の指定役務»`
  （第六項・第三十五条の三の六十一・第三十五条の三の六十二・第四十一条・第四十一条の二）。

読み方の判断:
* 「次に掲げるもの」は各号のいずれかであるので選言とする。
* 「二月以上の期間にわたり、かつ、三回以上に分割して」は、各回の支払（預金、返還）の
  時期の最初のものから最後のものまでが二月以上にわたり（最初の時期から民法第百四十条・
  第百四十三条により計算した二月の期間の末日以後に最後の時期がある）、回数が三以上で
  あることと読む。頭金も一回に数える。
* 「契約を締結した時から二月を超えない範囲内においてあらかじめ定められた時期までに受領する
  こと」は、定められた時期のすべてが契約締結日から起算する二月の期間（初日不算入）の末日
  以前にあることと読む（第三項第一号・第四項）。リボルビング方式の受領は第四項の
  「あらかじめ定められた時期までに当該金額を受領すること」に当たらない（第三項第二号に
  当たる場合を除き、本条の定義に入らない）。
* 指定商品・指定権利・指定役務の「定型的な条件で販売するのに適する」「国民の日常生活に
  係る取引において」は政令が定めるものの範囲を画する基準であり、別に問わない。各語は
  政令（割賦販売法施行令）の定めを読む一つの入力の `status "delegated"` の定義とする。
* 第三項の「代金…に相当する額の交付」は代金の全部に相当する額の交付、第四項は全部又は
  一部と読む（`«交付する金額»`）。
* 木構造の符号化からの変更: 取引に用いたカード等が「主体が交付したもの」か「他の者が交付
  したもの」かを列挙で問うていたのを、カード等の交付又は付与をした者が販売業者等（第一項・
  第二項）又は代金に相当する額の交付をする者（第三項）と同一の人であるかで判断する。また、
  第一項第二号・第二項・第三項の「当該利用者が」を、そのカード等の交付又は付与を受けた
  利用者が当該取引の購入者等であることとして判断する（木構造では問えなかった。）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 目的物 -/

/-- 販売の目的である商品に関する事実。 -/
@[provision "2/5", term "商品" en "goods" context "適する商品であつて"]
structure «商品» where
  /-- 第五項: 定型的な条件で販売するのに適する商品であつて政令（割賦販売法施行令）で
  定めるものに該当するか。政令が符号化されるまでは入力とする。 -/
  «政令で定める指定商品に該当する» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/5", term "この法律において「指定商品」とは、定型的な条件で販売するのに適する商品であつて政令で定めるものをいい" en "falls under the goods specified by Cabinet Order as designated goods"] «割賦販売法».«商品».«政令で定める指定商品に該当する»

/-- 販売の目的である権利に関する事実。 -/
@[provision "2/5", term "権利" en "rights" context "受ける権利のうち"]
structure «権利» where
  /-- 第五項: 施設を利用し又は役務の提供を受ける権利のうち国民の日常生活に係る取引に
  おいて販売されるものであつて政令（割賦販売法施行令）で定めるものに該当するか。 -/
  «政令で定める指定権利に該当する» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/5", term "「指定権利」とは、施設を利用し又は役務の提供を受ける権利のうち国民の日常生活に係る取引において販売されるものであつて政令で定めるものをいい" en "falls under the rights specified by Cabinet Order as designated rights"] «割賦販売法».«権利».«政令で定める指定権利に該当する»

/-- 提供の目的である役務に関する事実。 -/
@[provision "2/5", term "役務" en "services" context "提供される役務であつて"]
structure «役務» where
  /-- 第五項: 国民の日常生活に係る取引において有償で提供される役務であつて政令
  （割賦販売法施行令）で定めるものに該当するか。 -/
  «第五項の政令で定める役務に該当する» : Bool
  /-- 第六項: 前払式特定取引について政令（割賦販売法施行令）で定める役務に該当するか。 -/
  «第六項の政令で定める役務に該当する» : Bool
  deriving Repr, DecidableEq
attribute [provision "2/5", term "「指定役務」とは、次項、第三十五条の三の六十一、第三十五条の三の六十二、第四十一条及び第四十一条の二を除き、国民の日常生活に係る取引において有償で提供される役務であつて政令で定めるものをいう" en "falls under the services specified by Cabinet Order as designated services"] «割賦販売法».«役務».«第五項の政令で定める役務に該当する»
attribute [provision "2/6", term "政令で定める役務（以下この項、第三十五条の三の六十一、第三十五条の三の六十二、第四十一条及び第四十一条の二において「指定役務」という" en "falls under the services specified by Cabinet Order for paragraph 6"] «割賦販売法».«役務».«第六項の政令で定める役務に該当する»

/-- 取引の目的物。商品、権利、役務のいずれか一つ。 -/
@[provision "2/1/1", term "商品若しくは権利" "役務" en "goods or rights, or services" context "購入者から商品若しくは権利の代金を、又は役務の提供を受ける者"]
inductive «目的物» where
  /-- 商品の販売。 -/
  | «商品» («商品» : «商品»)
  /-- 権利の販売。 -/
  | «権利» («権利» : «権利»)
  /-- 役務の提供。 -/
  | «役務» («役務» : «役務»)
  deriving Repr, DecidableEq
attribute [provision "2/1/1", term "商品" en "goods" context "購入者から商品若しくは権利"] «割賦販売法».«目的物».«商品»
attribute [provision "2/1/1", term "権利" en "rights" context "商品若しくは権利の代金を、"] «割賦販売法».«目的物».«権利»
attribute [provision "2/1/1", term "役務" en "services" context "又は役務の提供を受ける者から"] «割賦販売法».«目的物».«役務»

/-- 第五項: 「指定商品」とは、定型的な条件で販売するのに適する商品であつて政令で定める
ものをいう。政令（割賦販売法施行令）が定める。 -/
@[provision "2/5", term "この法律において「指定商品」とは、定型的な条件で販売するのに適する商品であつて政令で定めるものをいい" en "in this Act, \"designated goods\" means goods suitable for sale under standardized terms and specified by Cabinet Order" status "delegated"]
def «指定商品» (g : «商品») : Prop := g.«政令で定める指定商品に該当する»

instance (g : «商品») : Decidable («指定商品» g) := by
  unfold «指定商品»; infer_instance

/-- 第五項: 「指定権利」とは、施設を利用し又は役務の提供を受ける権利のうち国民の日常生活に
係る取引において販売されるものであつて政令で定めるものをいう。 -/
@[provision "2/5", term "「指定権利」とは、施設を利用し又は役務の提供を受ける権利のうち国民の日常生活に係る取引において販売されるものであつて政令で定めるものをいい" en "\"designated rights\" means rights to use facilities or receive services that are sold in transactions relating to the daily life of the public and specified by Cabinet Order" status "delegated"]
def «指定権利» (r : «権利») : Prop := r.«政令で定める指定権利に該当する»

instance (r : «権利») : Decidable («指定権利» r) := by
  unfold «指定権利»; infer_instance

/-- 第五項: 「指定役務」とは、次項、第三十五条の三の六十一、第三十五条の三の六十二、
第四十一条及び第四十一条の二を除き、国民の日常生活に係る取引において有償で提供される役務
であつて政令で定めるものをいう。 -/
@[provision "2/5", term "「指定役務」とは、次項、第三十五条の三の六十一、第三十五条の三の六十二、第四十一条及び第四十一条の二を除き、国民の日常生活に係る取引において有償で提供される役務であつて政令で定めるものをいう" en "\"designated services\" means, except in the next paragraph, Articles 35-3-61 and 35-3-62, 41 and 41-2, services provided for consideration in transactions relating to the daily life of the public and specified by Cabinet Order" status "delegated"]
def «指定役務» (s : «役務») : Prop := s.«第五項の政令で定める役務に該当する»

instance (s : «役務») : Decidable («指定役務» s) := by
  unfold «指定役務»; infer_instance

/-- 第六項: 政令で定める役務（第六項、第三十五条の三の六十一、第三十五条の三の六十二、
第四十一条及び第四十一条の二において「指定役務」という。）。 -/
@[provision "2/6", term "政令で定める役務（以下この項、第三十五条の三の六十一、第三十五条の三の六十二、第四十一条及び第四十一条の二において「指定役務」という" en "services specified by Cabinet Order (referred to as \"designated services\" in this paragraph, Articles 35-3-61, 35-3-62, 41 and 41-2)"
  status "delegated"]
def «第六項の指定役務» (s : «役務») : Prop := s.«第六項の政令で定める役務に該当する»

instance (s : «役務») : Decidable («第六項の指定役務» s) := by
  unfold «第六項の指定役務»; infer_instance

/-- 第一項・第二項: 目的物が指定商品若しくは指定権利又は指定役務である。 -/
@[provision "2/1/1", term "指定商品若しくは指定権利を販売し、又は指定役務を提供する" en "sells designated goods or designated rights, or provides designated services"]
def «指定商品若しくは指定権利又は指定役務» (m : «目的物») : Prop :=
  match m with
  | .«商品» g => «指定商品» g
  | .«権利» r => «指定権利» r
  | .«役務» s => «指定役務» s

instance (m : «目的物») : Decidable («指定商品若しくは指定権利又は指定役務» m) := by
  unfold «指定商品若しくは指定権利又は指定役務»; split <;> infer_instance

/-- 第四項: 目的物が商品若しくは指定権利又は役務である。 -/
@[provision "2/4", term "商品若しくは指定権利の販売又は特定の役務提供事業者が行う役務の提供を受ける者への役務の提供" en "sale of goods or designated rights, or provision of services by a specific service provider to a service recipient"]
def «商品若しくは指定権利又は役務» (m : «目的物») : Prop :=
  match m with
  | .«商品» _ => True
  | .«権利» r => «指定権利» r
  | .«役務» _ => True

instance (m : «目的物») : Decidable («商品若しくは指定権利又は役務» m) := by
  unfold «商品若しくは指定権利又は役務»; split <;> infer_instance

/-! ## カード等と利用者 -/

/-- 一のカードその他の物又は番号、記号その他の符号。 -/
@[provision "2/1/2", term "カードその他の物又は番号、記号その他の符号" en "card or other object, or number, mark or other code", entity]
structure «カードその他の物又は符号» where
  deriving Repr, DecidableEq

/-- カード等の一回の交付又は付与。 -/
@[provision "2/1/2", term "交付し又は付与し" en "issuance or grant", entity]
structure «カード等の交付又は付与» where
  deriving Repr, DecidableEq

/-- カード等とその交付又は付与に関する事実。 -/
@[provision "2", situation]
structure «カード等の交付の事実» where
  /-- それを提示し若しくは通知して、又はそれと引換えに、商品若しくは権利を購入し、又は
  有償で役務の提供を受けることができるか（第一項第二号）。 -/
  «提示等により購入等ができる» : Ref «カードその他の物又は符号» → Bool
  /-- それを提示し若しくは通知して、又はそれと引換えに、特定の販売業者から商品若しくは権利を
  購入し、又は特定の役務提供事業者から有償で役務の提供を受けることができるか（第三項第一号）。
  これが真であれば前の事実も真である。 -/
  «提示等により特定の販売業者等から購入等ができる» : Ref «カードその他の物又は符号» → Bool
  /-- その交付又は付与により交付し又は付与した物又は符号。 -/
  «交付し又は付与した物又は符号» :
    Ref «カード等の交付又は付与» → Ref «カードその他の物又は符号»
  /-- その交付又は付与をした者。 -/
  «交付し又は付与した者» : Ref «カード等の交付又は付与» → Ref «民法».«人»
  /-- その交付又は付与を受けた者。 -/
  «交付又は付与を受けた者» : Ref «カード等の交付又は付与» → Ref «民法».«人»
  /-- 交付又は付与を受けた者が、これにより商品若しくは権利を購入しようとする者又は役務の
  提供を受けようとする者であるか。 -/
  «これにより購入等をしようとする者である» : Ref «カード等の交付又は付与» → Bool
attribute [provision "2/1/2", term "商品若しくは権利を購入し、又は有償で役務の提供を受けることができる" en "with which goods or rights can be purchased or services received for consideration"] «割賦販売法».«カード等の交付の事実».«提示等により購入等ができる»
attribute [provision "2/3/1", term "特定の販売業者から商品若しくは権利を購入し、又は特定の役務提供事業者から有償で役務の提供を受けることができる" en "with which goods or rights can be purchased from specific sellers or services received from specific service providers for consideration"] «割賦販売法».«カード等の交付の事実».«提示等により特定の販売業者等から購入等ができる»
attribute [provision "2/3/2", term "カード等" en "the card, etc. issued or granted" context "カード等を利用者に交付し又は付与し"] «割賦販売法».«カード等の交付の事実».«交付し又は付与した物又は符号»
attribute [provision "2/1/2", term "交付し又は付与し" en "issuer of the card, etc."] «割賦販売法».«カード等の交付の事実».«交付し又は付与した者»
attribute [provision "2/2/1", term "利用者に交付し又は付与し" en "recipient of the card, etc."] «割賦販売法».«カード等の交付の事実».«交付又は付与を受けた者»
attribute [provision "2/1/2", term "これにより商品若しくは権利を購入しようとする者又は役務の提供を受けようとする者" en "a person who intends to purchase goods or rights or receive services with it"] «割賦販売法».«カード等の交付の事実».«これにより購入等をしようとする者である»

/-- 第一項第二号: 「カード等」とは、それを提示し若しくは通知して、又はそれと引換えに、
商品若しくは権利を購入し、又は有償で役務の提供を受けることができるカードその他の物又は
番号、記号その他の符号をいう（第一項、第二項、第三条及び第二十九条の二において）。 -/
@[provision "2/1/2", term "それを提示し若しくは通知して、又はそれと引換えに、商品若しくは権利を購入し、又は有償で役務の提供を受けることができるカードその他の物又は番号、記号その他の符号（以下この項及び次項、次条並びに第二十九条の二において「カード等」という" en "a card or other object, or number, mark or other code, by presenting or notifying which or in exchange for which goods or rights can be purchased or services received for consideration (\"card, etc.\")"]
def «第一項のカード等» (w : «カード等の交付の事実») (c : Ref «カードその他の物又は符号») : Prop :=
  w.«提示等により購入等ができる» c = true

instance (w : «カード等の交付の事実») (c : Ref «カードその他の物又は符号») :
    Decidable («第一項のカード等» w c) := by
  unfold «第一項のカード等»; infer_instance

/-- 第三項第一号: 「カード等」とは、それを提示し若しくは通知して、又はそれと引換えに、
特定の販売業者から商品若しくは権利を購入し、又は特定の役務提供事業者から有償で役務の提供を
受けることができるカードその他の物又は番号、記号その他の符号をいう（第三項、第四項、
第三章第一節及び第三十五条の十六において）。 -/
@[provision "2/3/1", term "それを提示し若しくは通知して、又はそれと引換えに、特定の販売業者から商品若しくは権利を購入し、又は特定の役務提供事業者から有償で役務の提供を受けることができるカードその他の物又は番号、記号その他の符号（以下この項及び次項、第三章第一節並びに第三十五条の十六において「カード等」という" en "a card or other object, or number, mark or other code, by presenting or notifying which or in exchange for which goods or rights can be purchased from specific sellers or services received from specific service providers for consideration (\"card, etc.\")"]
def «第三項のカード等» (w : «カード等の交付の事実») (c : Ref «カードその他の物又は符号») : Prop :=
  w.«提示等により特定の販売業者等から購入等ができる» c = true

instance (w : «カード等の交付の事実») (c : Ref «カードその他の物又は符号») :
    Decidable («第三項のカード等» w c) := by
  unfold «第三項のカード等»; infer_instance

/-- 第一項第二号: 「利用者」とは、カード等の交付又は付与を受けた、これにより商品若しくは
権利を購入しようとする者又は役務の提供を受けようとする者をいう（第一項、第二項、第三条、
第四条の二（第二十九条の四第一項において準用する場合を含む。）、第二十九条の二及び
第三十八条において）。その者が、その交付又は付与（`k`）について利用者であるか。 -/
@[provision "2/1/2", term "これにより商品若しくは権利を購入しようとする者又は役務の提供を受けようとする者（以下この項及び次項、次条、第四条の二（第二十九条の四第一項において準用する場合を含む。）、第二十九条の二並びに第三十八条において「利用者」という" en "a person who intends to purchase goods or rights or receive services with it (\"user\")"]
def «第一項の利用者» (w : «カード等の交付の事実») («利用者» : Ref «民法».«人»)
    (k : Ref «カード等の交付又は付与») : Prop :=
  w.«交付又は付与を受けた者» k = «利用者» ∧
  «第一項のカード等» w (w.«交付し又は付与した物又は符号» k) ∧
  w.«これにより購入等をしようとする者である» k = true

instance (w : «カード等の交付の事実») (p : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第一項の利用者» w p k) := by
  unfold «第一項の利用者»; infer_instance

/-- 第三項第一号: 「利用者」とは、第三項のカード等の交付又は付与を受けた、これにより商品
若しくは権利を購入しようとする者又は役務の提供を受けようとする者をいう（第三項、第三章
第一節・第三節、第三十五条の十六、第三章の四第二節、第四十一条及び第四十一条の二において）。
その者が、その交付又は付与（`k`）について利用者であるか。 -/
@[provision "2/3/1", term "これにより商品若しくは権利を購入しようとする者又は役務の提供を受けようとする者（以下この項、同節、同章第三節、同条、第三章の四第二節、第四十一条及び第四十一条の二において「利用者」という" en "a person who intends to purchase goods or rights or receive services with it (\"user\", comprehensive credit purchase intermediation)"]
def «第三項の利用者» (w : «カード等の交付の事実») («利用者» : Ref «民法».«人»)
    (k : Ref «カード等の交付又は付与») : Prop :=
  w.«交付又は付与を受けた者» k = «利用者» ∧
  «第三項のカード等» w (w.«交付し又は付与した物又は符号» k) ∧
  w.«これにより購入等をしようとする者である» k = true

instance (w : «カード等の交付の事実») (p : Ref «民法».«人») (k : Ref «カード等の交付又は付与») :
    Decidable («第三項の利用者» w p k) := by
  unfold «第三項の利用者»; infer_instance

/-! ## 代金の支払の仕組み -/

/-- 代金若しくは対価又は借入金の支払（受領する側から見れば受領）の条件。 -/
@[provision "2/1/1", term "条件" en "conditions of payment"]
inductive «支払の条件» where
  /-- あらかじめ定められた時期に支払う。分割払のときは各回の時期を、一括払のときはその
  時期を一つ並べる（順序は問わない。頭金も一回に数える。）。 -/
  | «時期を定めて支払う» («時期» : List Date)
  /-- あらかじめ定められた時期ごとに、代金若しくは対価又は借入金の合計額を基礎として
  あらかじめ定められた方法により算定して得た金額を支払う。 -/
  | «合計額を基礎として算定した金額を時期ごとに支払う»
  deriving Repr, DecidableEq
attribute [provision "2/4", term "あらかじめ定められた時期" en "at times fixed in advance" context "あらかじめ定められた時期までに当該金額を受領する"] «割賦販売法».«支払の条件».«時期を定めて支払う»
attribute [provision "2/3/2", term "合計額を基礎としてあらかじめ定められた方法により算定して得た金額を受領する" en "receives amounts calculated by a method fixed in advance on the basis of the total"] «割賦販売法».«支払の条件».«合計額を基礎として算定した金額を時期ごとに支払う»

/-- 第一項第一号: 販売業者等が代金又は対価を受領する方法。 -/
@[provision "2/1/1", term "受領" en "receipt of the price" context "分割して受領すること"]
inductive «販売業者等による受領» where
  /-- 購入者等から直接受領する。 -/
  | «直接受領する» («条件» : «支払の条件»)
  /-- 第一項第一号括弧書: 購入者等をして販売業者等の指定する銀行その他預金の受入れを業と
  する者に対し預金させた後、その預金のうちから代金又は対価を受領する。各回の預金の時期。 -/
  | «預金させた後その預金のうちから受領する» («預金の時期» : List Date)
  deriving Repr, DecidableEq
attribute [provision "2/1/1", term "購入者から商品若しくは権利の代金を、又は役務の提供を受ける者から役務の対価を" en "from the purchaser, the price of goods or rights, or from the service recipient, the consideration for services"] «割賦販売法».«販売業者等による受領».«直接受領する»
attribute [provision "2/1/1", term "預金させた後、その預金のうちから商品若しくは権利の代金又は役務の対価を受領する" en "after having them make deposits, receives the price or consideration out of the deposits"] «割賦販売法».«販売業者等による受領».«預金させた後その預金のうちから受領する»

/-- 第二項: 購入者等の債務の保証の方法。保証がないときは `none`。 -/
@[provision "2/2/1", term "債務の保証" en "guarantee of the debt" context "役務の提供を受ける者の債務の保証"]
inductive «債務の保証» where
  /-- 販売業者等が自ら債務の保証をする。 -/
  | «販売業者等が保証する»
  /-- 販売業者等が業として保証を行う者に当該債務の保証を委託する。 -/
  | «業として保証を行う者に保証を委託する»
  deriving Repr, DecidableEq
attribute [provision "2/2/2", term "当該利用者の債務の保証" en "guarantees the user's debt"] «割賦販売法».«債務の保証».«販売業者等が保証する»
attribute [provision "2/2/1", term "業として保証を行う者に当該債務の保証を委託する" en "entrusts the guarantee of the debt to a person who provides guarantees as a business"] «割賦販売法».«債務の保証».«業として保証を行う者に保証を委託する»

/-- 第二項: 購入者等が購入した商品若しくは権利の代金又は提供を受ける役務の対価に充てる
ためにする金銭の借入れ。 -/
@[provision "2/2/1", term "金銭の借入れ" en "borrowing of money"]
structure «金銭の借入れ» where
  /-- 借入金の返還（返済）の条件。 -/
  «返還の条件» : «支払の条件»
  /-- 借入れに係る購入者等の債務についての販売業者等の保証（保証をしないときは `none`）。 -/
  «債務の保証» : Option «債務の保証»
  deriving Repr, DecidableEq
attribute [provision "2/2/1", term "返還することを条件とする" en "conditions for repayment"] «割賦販売法».«金銭の借入れ».«返還の条件»
attribute [provision "2/2/1", term "債務の保証" en "guarantee of the debt" context "役務の提供を受ける者の債務の保証"] «割賦販売法».«金銭の借入れ».«債務の保証»

/-- 第三項・第四項: 販売業者等に交付する金額が代金若しくは対価の全部に相当するか一部に
相当するか。 -/
@[provision "2/4", term "全部又は一部に相当する金額" en "amount equivalent to all or part"]
inductive «交付する金額» where
  /-- 代金又は対価の全部に相当する額。 -/
  | «全部に相当する額»
  /-- 代金又は対価の一部に相当する額。 -/
  | «一部に相当する額»
  deriving Repr, DecidableEq
attribute [provision "2/4", term "全部" en "all"] «割賦販売法».«交付する金額».«全部に相当する額»
attribute [provision "2/4", term "一部" en "part"] «割賦販売法».«交付する金額».«一部に相当する額»

/-- 第三項・第四項: 販売業者等以外の者による販売業者等への代金相当額の交付（当該販売業者等
以外の者を通じた交付を含む。）と、購入者等からの受領。 -/
@[provision "2/3/1", term "相当する額の交付" en "delivery of the equivalent amount"]
structure «代金相当額の交付» where
  /-- 販売業者等に交付する金額。 -/
  «交付する金額» : «交付する金額»
  /-- 購入者等から当該金額を受領する条件。 -/
  «受領の条件» : «支払の条件»
  deriving Repr, DecidableEq
attribute [provision "2/4", term "全部又は一部に相当する金額" en "amount delivered to the seller or service provider"] «割賦販売法».«代金相当額の交付».«交付する金額»
attribute [provision "2/4", term "あらかじめ定められた時期までに当該金額を受領すること" en "receiving the amount by times fixed in advance"] «割賦販売法».«代金相当額の交付».«受領の条件»

/-- 代金又は対価の支払の仕組み。排他的な三つの方式のいずれか。 -/
@[provision "2", term "代金" en "payment of the price" context "商品若しくは権利の代金を、又は役務の提供を受ける者から"]
inductive «代金の支払の仕組み» where
  /-- 販売業者等が購入者等から代金又は対価を受領する（第一項）。 -/
  | «販売業者等が受領する» («受領» : «販売業者等による受領»)
  /-- 購入者等が代金又は対価に充てるために金銭の借入れをする（第二項）。 -/
  | «借入金により支払う» («借入れ» : «金銭の借入れ»)
  /-- 販売業者等以外の者が販売業者等に代金又は対価に相当する額を交付し、購入者等から受領
  する（第三項・第四項）。交付をする者は取引の事実 `«代金に相当する額の交付をする者»`。 -/
  | «販売業者等以外の者が交付する» («交付» : «代金相当額の交付»)
  deriving Repr, DecidableEq
attribute [provision "2/1/1", term "受領すること" en "the seller receives the price" context "三回以上に分割して受領すること"] «割賦販売法».«代金の支払の仕組み».«販売業者等が受領する»
attribute [provision "2/2/1", term "対価に充てるためにする金銭の借入れ" en "borrowing of money to pay the price"] «割賦販売法».«代金の支払の仕組み».«借入金により支払う»
attribute [provision "2/3/1", term "当該販売業者又は当該役務提供事業者に当該商品若しくは当該権利の代金又は当該役務の対価に相当する額の交付（当該販売業者又は当該役務提供事業者以外の者を通じた当該販売業者又は当該役務提供事業者への交付を含む。）をする" en "delivers to the seller or service provider an amount equivalent to the price (including delivery through another person)"] «割賦販売法».«代金の支払の仕組み».«販売業者等以外の者が交付する»

/-- 一の売買契約（商品・権利）又は役務提供契約とその代金（対価）の支払の仕組み。 -/
@[provision "2", term "契約" en "contract" context "当該販売業者から商品若しくは権利を購入する契約", entity]
structure «取引» where
  deriving Repr, DecidableEq

/-- 第二条の判断に必要な、取引とその当事者に関する事実。 -/
@[provision "2", situation]
structure «取引の事実» extends «カード等の交付の事実» where
  /-- その者が役務の提供の事業を営む者であるか（第一項第一号括弧書）。 -/
  «役務の提供の事業を営む» : Ref «民法».«人» → Bool
  /-- 取引の販売業者又は役務提供事業者（商品若しくは権利を販売し、又は役務を提供する者）。 -/
  «販売業者等» : Ref «取引» → Ref «民法».«人»
  /-- 取引の購入者又は役務の提供を受ける者。 -/
  «購入者等» : Ref «取引» → Ref «民法».«人»
  /-- 販売する商品若しくは権利又は提供する役務。 -/
  «取引の目的物» : Ref «取引» → «目的物»
  /-- 購入者等が販売業者等から購入する契約又は役務の提供を受ける契約を締結した日。 -/
  «契約を締結した日» : Ref «取引» → Date
  /-- 代金又は対価の支払の仕組み。 -/
  «代金の支払» : Ref «取引» → «代金の支払の仕組み»
  /-- 購入者等がそのカード等を提示し若しくは通知して、又はそれと引換えに購入し又は役務の
  提供を受けたときは、そのカード等の交付又は付与（カード等を利用しないときは none）。 -/
  «利用したカード等の交付又は付与» : Ref «取引» → Option (Ref «カード等の交付又は付与»)
  /-- 第三項・第四項: 販売業者等に代金又は対価に相当する額の交付をし、購入者等から受領する
  者（代金の支払の仕組みが販売業者等以外の者による交付であるときに限り問う。）。 -/
  «代金に相当する額の交付をする者» : Ref «取引» → Ref «民法».«人»
attribute [provision "2/1/1", term "役務の提供の事業を営む" en "engages in the business of providing services"] «割賦販売法».«取引の事実».«役務の提供の事業を営む»
attribute [provision "2/1/1", term "販売業者" en "seller or service provider"] «割賦販売法».«取引の事実».«販売業者等»
attribute [provision "2/1/1", term "購入者又は役務の提供を受ける者" en "purchaser or service recipient"] «割賦販売法».«取引の事実».«購入者等»
attribute [provision "2/1/1", term "商品若しくは権利" "役務" en "goods or rights, or services (subject matter)" context "購入者から商品若しくは権利の代金を、又は役務の提供を受ける者"] «割賦販売法».«取引の事実».«取引の目的物»
attribute [provision "2/3/1", term "契約を締結した時" en "date of concluding the contract"] «割賦販売法».«取引の事実».«契約を締結した日»
attribute [provision "2/1/1", term "代金" en "payment of the price" context "購入者から商品若しくは権利の代金を"] «割賦販売法».«取引の事実».«代金の支払»
attribute [provision "2/2/1", term "そのカード等を提示し若しくは通知して、又はそれと引換えに" en "card, etc. presented in the transaction"] «割賦販売法».«取引の事実».«利用したカード等の交付又は付与»
attribute [provision "2/3/1", term "当該役務の対価に相当する額の交付" en "person delivering the amount to the seller or service provider"] «割賦販売法».«取引の事実».«代金に相当する額の交付をする者»

/-- 第一項第一号括弧書: 「役務提供事業者」とは、役務の提供の事業を営む者をいう。 -/
@[provision "2/1/1", term "役務の提供の事業を営む者（以下「役務提供事業者」という" en "a person engaged in the business of providing services (\"service provider\")"]
def «役務提供事業者» (w : «取引の事実») («役務提供事業者» : Ref «民法».«人») : Prop :=
  w.«役務の提供の事業を営む» «役務提供事業者» = true

instance (w : «取引の事実») (p : Ref «民法».«人») : Decidable («役務提供事業者» w p) := by
  unfold «役務提供事業者»; infer_instance

/-- 第一項第二号・第二項: 主体（`«主体»`）がカード等を利用者に交付し又は付与し、当該利用者が
そのカード等を提示し若しくは通知して、又はそれと引換えに購入等をする（取引 `t` において
利用したカード等の交付又は付与を主体がし、その交付又は付与について取引の購入者等が第一項の
利用者である。）。 -/
@[provision "2/1/2", term "そのカード等の提示若しくは通知を受けて、又はそれと引換えに" en "upon presentation or notification of the card, etc. or in exchange for it"]
def «第一項の利用者が主体の交付したカード等を利用する» (w : «取引の事実»)
    («主体» : Ref «民法».«人») (t : Ref «取引») : Prop :=
  ∃ k ∈ (w.«利用したカード等の交付又は付与» t).toList,
    w.«交付し又は付与した者» k = «主体» ∧
    «第一項の利用者» w.«toカード等の交付の事実» (w.«購入者等» t) k

instance (w : «取引の事実») (p : Ref «民法».«人») (t : Ref «取引») :
    Decidable («第一項の利用者が主体の交付したカード等を利用する» w p t) := by
  unfold «第一項の利用者が主体の交付したカード等を利用する»; infer_instance

/-- 第三項: 主体（`«主体»`）がカード等を利用者に交付し又は付与し、当該利用者がそのカード等を
提示し若しくは通知して、又はそれと引換えに特定の販売業者から購入し、又は特定の役務提供
事業者から役務の提供を受ける（取引 `t` において利用したカード等の交付又は付与を主体がし、
その交付又は付与について取引の購入者等が第三項の利用者である。）。 -/
@[provision "2/3/1", term "当該利用者がそのカード等を提示し若しくは通知して、又はそれと引換えに" en "the user presents or notifies the card, etc. or in exchange for it"]
def «第三項の利用者が主体の交付したカード等を利用する» (w : «取引の事実»)
    («主体» : Ref «民法».«人») (t : Ref «取引») : Prop :=
  ∃ k ∈ (w.«利用したカード等の交付又は付与» t).toList,
    w.«交付し又は付与した者» k = «主体» ∧
    «第三項の利用者» w.«toカード等の交付の事実» (w.«購入者等» t) k

instance (w : «取引の事実») (p : Ref «民法».«人») (t : Ref «取引») :
    Decidable («第三項の利用者が主体の交付したカード等を利用する» w p t) := by
  unfold «第三項の利用者が主体の交付したカード等を利用する»; infer_instance

/-- 第四項: カード等（第三項のカード等）を利用することなく（取引において利用した物又は符号が
あれば、それは第三項のカード等でない。）。 -/
@[provision "2/4", term "カード等を利用することなく" en "without using a card, etc."]
def «カード等を利用することなく» (w : «取引の事実») (t : Ref «取引») : Prop :=
  ∀ k ∈ (w.«利用したカード等の交付又は付与» t).toList,
    ¬ «第三項のカード等» w.«toカード等の交付の事実» (w.«交付し又は付与した物又は符号» k)

instance (w : «取引の事実») (t : Ref «取引») : Decidable («カード等を利用することなく» w t) := by
  unfold «カード等を利用することなく»; infer_instance

/-! ## 期間 -/

/-- 第一項第一号: 二月以上の期間にわたり、かつ、三回以上に分割して（支払の各回の時期の
一覧について）。最初の時期から二月の期間（民法第百四十条・第百四十三条）の末日以後に最後の
時期があり、回数が三以上である。 -/
@[provision "2/1/1", term "二月以上の期間にわたり三回以上" en "three or more times over a period of two months or more"]
def «二月以上の期間にわたり三回以上に分割» (ds : List Date) : Prop :=
  3 ≤ ds.length ∧ ∃ f ∈ ds, ∃ l ∈ ds, «民法».«期間の末日» { «期間» := .months 2, «期間の初日» := f, «午前零時から始まる» := false } ≤ l

instance (ds : List Date) : Decidable («二月以上の期間にわたり三回以上に分割» ds) := by
  unfold «二月以上の期間にわたり三回以上に分割»; infer_instance

/-- 第一項第一号・第二項第一号: 二月以上の期間にわたり、かつ、三回以上に分割して支払う
条件である。 -/
@[provision "2/1/1", term "二月以上の期間にわたり、かつ、三回以上に分割して" en "in three or more instalments over a period of two months or more"]
def «二月以上の期間にわたり三回以上に分割して支払う» (c : «支払の条件») : Prop :=
  match c with
  | .«時期を定めて支払う» ds => «二月以上の期間にわたり三回以上に分割» ds
  | .«合計額を基礎として算定した金額を時期ごとに支払う» => False

instance (c : «支払の条件») : Decidable («二月以上の期間にわたり三回以上に分割して支払う» c) := by
  unfold «二月以上の期間にわたり三回以上に分割して支払う»; split <;> infer_instance

/-- 第一項第二号・第二項第二号・第三項第二号: あらかじめ定められた時期ごとに、合計額を基礎
としてあらかじめ定められた方法により算定して得た金額を支払う条件である。 -/
@[provision "2/1/2", term "合計額を基礎としてあらかじめ定められた方法により算定して得た金額" en "amounts calculated by a method fixed in advance on the basis of the total"]
def «合計額を基礎として算定した金額を時期ごとに支払う» (c : «支払の条件») : Prop :=
  c = .«合計額を基礎として算定した金額を時期ごとに支払う»

instance (c : «支払の条件») :
    Decidable («合計額を基礎として算定した金額を時期ごとに支払う» c) := by
  unfold «合計額を基礎として算定した金額を時期ごとに支払う»; infer_instance

/-- 第三項第一号・第四項: あらかじめ定められた時期までに受領する条件である。 -/
@[provision "2/3/1", term "あらかじめ定められた時期までに受領すること" en "receiving by times fixed in advance" context "に相当する額をあらかじめ定められた時期までに受領すること"]
def «あらかじめ定められた時期までに受領する» (c : «支払の条件») : Prop :=
  match c with
  | .«時期を定めて支払う» ds => ds ≠ []
  | .«合計額を基礎として算定した金額を時期ごとに支払う» => False

instance (c : «支払の条件») : Decidable («あらかじめ定められた時期までに受領する» c) := by
  unfold «あらかじめ定められた時期までに受領する»; split <;> infer_instance

/-- 第三項第一号括弧書・第四項括弧書: 契約を締結した時から二月を超えない範囲内において
あらかじめ定められた時期までに受領する。定められた時期のすべてが、契約締結日から起算する
二月の期間（初日不算入）の末日以前にある。 -/
@[provision "2/3/1", term "契約を締結した時から二月を超えない範囲内においてあらかじめ定められた時期までに受領すること" en "receiving by times fixed in advance within two months from concluding the contract"]
def «契約を締結した時から二月を超えない範囲内において受領する»
    («締結日» : Date) (c : «支払の条件») : Prop :=
  match c with
  | .«時期を定めて支払う» ds => ∀ d ∈ ds, d ≤ «民法».«期間の末日» { «期間» := .months 2, «期間の初日» := «締結日», «午前零時から始まる» := false }
  | .«合計額を基礎として算定した金額を時期ごとに支払う» => False

instance («締結日» : Date) (c : «支払の条件») :
    Decidable («契約を締結した時から二月を超えない範囲内において受領する» «締結日» c) := by
  unfold «契約を締結した時から二月を超えない範囲内において受領する»; split <;> infer_instance

/-! ## 第一項 割賦販売 -/

/-- 第一項第一号: 販売業者等が、代金又は対価を、二月以上の期間にわたり、かつ、三回以上に
分割して受領すること（指定する預金の受入れを業とする者に二月以上の期間にわたり三回以上預金
させた後、その預金のうちから受領することを含む。）。 -/
@[provision "2/1/1", term "二月以上の期間にわたり、かつ、三回以上に分割して受領すること（購入者又は役務の提供を受ける者をして販売業者又は役務の提供の事業を営む者（以下「役務提供事業者」という。）の指定する銀行その他預金の受入れを業とする者に対し、二月以上の期間にわたり三回以上預金させた後、その預金のうちから商品若しくは権利の代金又は役務の対価を受領することを含む。）" en "receiving in three or more instalments over two months or more (including receiving out of deposits made three or more times over two months or more with a designated deposit-taking institution)"]
def «二月以上の期間にわたり三回以上に分割して受領する» (r : «販売業者等による受領») : Prop :=
  match r with
  | .«直接受領する» c => «二月以上の期間にわたり三回以上に分割して支払う» c
  | .«預金させた後その預金のうちから受領する» ds => «二月以上の期間にわたり三回以上に分割» ds

instance (r : «販売業者等による受領») :
    Decidable («二月以上の期間にわたり三回以上に分割して受領する» r) := by
  unfold «二月以上の期間にわたり三回以上に分割して受領する»; split <;> infer_instance

/-- 第一項第一号: 購入者から商品若しくは権利の代金を、又は役務の提供を受ける者から役務の
対価を二月以上の期間にわたり、かつ、三回以上に分割して受領すること（購入者等をして販売業者
等の指定する銀行その他預金の受入れを業とする者に対し、二月以上の期間にわたり三回以上預金
させた後、その預金のうちから受領することを含む。）を条件として指定商品若しくは指定権利を
販売し、又は指定役務を提供すること。 -/
@[provision "2/1/1", term "購入者から商品若しくは権利の代金を、又は役務の提供を受ける者から役務の対価を二月以上の期間にわたり、かつ、三回以上に分割して受領すること（購入者又は役務の提供を受ける者をして販売業者又は役務の提供の事業を営む者（以下「役務提供事業者」という。）の指定する銀行その他預金の受入れを業とする者に対し、二月以上の期間にわたり三回以上預金させた後、その預金のうちから商品若しくは権利の代金又は役務の対価を受領することを含む。）を条件として指定商品若しくは指定権利を販売し、又は指定役務を提供すること" en "selling designated goods or rights, or providing designated services, on condition of receiving the price in three or more instalments over two months or more"]
def «第一項第一号» (w : «取引の事実») (t : Ref «取引») : Prop :=
  match w.«代金の支払» t with
  | .«販売業者等が受領する» r =>
      «二月以上の期間にわたり三回以上に分割して受領する» r ∧
      «指定商品若しくは指定権利又は指定役務» (w.«取引の目的物» t)
  | _ => False

instance (w : «取引の事実») (t : Ref «取引») : Decidable («第一項第一号» w t) := by
  unfold «第一項第一号»; split <;> infer_instance

/-- 第一項第二号: カード等を利用者に交付し又は付与し、あらかじめ定められた時期ごとに、
そのカード等の提示若しくは通知を受けて、又はそれと引換えに当該利用者に販売した商品若しくは
権利の代金又は当該利用者に提供する役務の対価の合計額を基礎としてあらかじめ定められた方法に
より算定して得た金額を当該利用者から受領することを条件として、指定商品若しくは指定権利を
販売し又は指定役務を提供すること（カード等を交付し又は付与するのは販売業者等）。 -/
@[provision "2/1/2", term "それを提示し若しくは通知して、又はそれと引換えに、商品若しくは権利を購入し、又は有償で役務の提供を受けることができるカードその他の物又は番号、記号その他の符号（以下この項及び次項、次条並びに第二十九条の二において「カード等」という。）をこれにより商品若しくは権利を購入しようとする者又は役務の提供を受けようとする者（以下この項及び次項、次条、第四条の二（第二十九条の四第一項において準用する場合を含む。）、第二十九条の二並びに第三十八条において「利用者」という。）に交付し又は付与し、あらかじめ定められた時期ごとに、そのカード等の提示若しくは通知を受けて、又はそれと引換えに当該利用者に販売した商品若しくは権利の代金又は当該利用者に提供する役務の対価の合計額を基礎としてあらかじめ定められた方法により算定して得た金額を当該利用者から受領することを条件として、指定商品若しくは指定権利を販売し又は指定役務を提供すること" en "issuing a card, etc. to a user and selling designated goods or rights or providing designated services on condition of receiving periodic amounts calculated on the basis of the total"]
def «第一項第二号» (w : «取引の事実») (t : Ref «取引») : Prop :=
  match w.«代金の支払» t with
  | .«販売業者等が受領する» (.«直接受領する» c) =>
      «第一項の利用者が主体の交付したカード等を利用する» w (w.«販売業者等» t) t ∧
      «合計額を基礎として算定した金額を時期ごとに支払う» c ∧
      «指定商品若しくは指定権利又は指定役務» (w.«取引の目的物» t)
  | _ => False

instance (w : «取引の事実») (t : Ref «取引») : Decidable («第一項第二号» w t) := by
  unfold «第一項第二号»; split <;> infer_instance

/-- 第一項: 「割賦販売」とは、次に掲げるもの（第一号又は第二号）をいう。 -/
@[provision "2/1", term "この法律において「割賦販売」とは、次に掲げるものをいう" en "in this Act, \"installment sale\" means any of the following"]
def «割賦販売» (w : «取引の事実») (t : Ref «取引») : Prop := «第一項第一号» w t ∨ «第一項第二号» w t

instance (w : «取引の事実») (t : Ref «取引») : Decidable («割賦販売» w t) := by
  unfold «割賦販売»; infer_instance

/-! ## 第二項 ローン提携販売 -/

/-- 第二項: 購入者等の債務の保証（業として保証を行う者に当該債務の保証を委託することを
含む。）をする。 -/
@[provision "2/2/1", term "債務の保証（業として保証を行う者に当該債務の保証を委託することを含む。）をして" en "guaranteeing the debt (including entrusting the guarantee to a person who provides guarantees as a business)"]
def «債務の保証をする» (g : Option «債務の保証») : Prop :=
  match g with
  | some _ => True
  | none => False

instance (g : Option «債務の保証») : Decidable («債務の保証をする» g) := by
  unfold «債務の保証をする»; split <;> infer_instance

/-- 第二項第一号: カード等を利用者に交付し又は付与し、当該利用者がそのカード等を提示し
若しくは通知して、又はそれと引換えに購入した商品若しくは権利の代金又は提供を受ける役務の
対価に充てるためにする金銭の借入れで、二月以上の期間にわたり、かつ、三回以上に分割して
返還することを条件とするものに係る購入者又は役務の提供を受ける者の債務の保証（業として保証
を行う者に当該債務の保証を委託することを含む。）をして、指定商品若しくは指定権利を販売し、
又は指定役務を提供すること。 -/
@[provision "2/2/1", term "カード等を利用者に交付し又は付与し、当該利用者がそのカード等を提示し若しくは通知して、又はそれと引換えに購入した商品若しくは権利の代金又は提供を受ける役務の対価に充てるためにする金銭の借入れで、二月以上の期間にわたり、かつ、三回以上に分割して返還することを条件とするものに係る購入者又は役務の提供を受ける者の債務の保証（業として保証を行う者に当該債務の保証を委託することを含む。）をして、指定商品若しくは指定権利を販売し、又は指定役務を提供すること" en "guaranteeing the user's debt on borrowing repayable in three or more instalments over two months or more, and selling designated goods or rights or providing designated services"]
def «第二項第一号» (w : «取引の事実») (t : Ref «取引») : Prop :=
  match w.«代金の支払» t with
  | .«借入金により支払う» l =>
      «第一項の利用者が主体の交付したカード等を利用する» w (w.«販売業者等» t) t ∧
      «二月以上の期間にわたり三回以上に分割して支払う» l.«返還の条件» ∧
      «債務の保証をする» l.«債務の保証» ∧
      «指定商品若しくは指定権利又は指定役務» (w.«取引の目的物» t)
  | _ => False

instance (w : «取引の事実») (t : Ref «取引») : Decidable («第二項第一号» w t) := by
  unfold «第二項第一号»; split <;> infer_instance

/-- 第二項第二号: カード等を利用者に交付し又は付与し、当該利用者がそのカード等を提示し
若しくは通知して、又はそれと引換えに購入した商品若しくは権利の代金又は提供を受ける役務の
対価に充てるためにする金銭の借入れで、あらかじめ定められた時期ごとに、その借入金の合計額を
基礎としてあらかじめ定められた方法により算定して得た金額を返済することを条件とするものに
係る当該利用者の債務の保証（業として保証を行う者に当該債務の保証を委託することを含む。）を
して、そのカード等の提示若しくは通知を受けて、又はそれと引換えに指定商品若しくは指定権利を
販売し又は指定役務を提供すること。 -/
@[provision "2/2/2", term "カード等を利用者に交付し又は付与し、当該利用者がそのカード等を提示し若しくは通知して、又はそれと引換えに購入した商品若しくは権利の代金又は提供を受ける役務の対価に充てるためにする金銭の借入れで、あらかじめ定められた時期ごとに、その借入金の合計額を基礎としてあらかじめ定められた方法により算定して得た金額を返済することを条件とするものに係る当該利用者の債務の保証（業として保証を行う者に当該債務の保証を委託することを含む。）をして、そのカード等の提示若しくは通知を受けて、又はそれと引換えに指定商品若しくは指定権利を販売し又は指定役務を提供すること" en "guaranteeing the user's debt on borrowing repayable in periodic amounts calculated on the basis of the total, and selling designated goods or rights or providing designated services upon presentation of the card, etc."]
def «第二項第二号» (w : «取引の事実») (t : Ref «取引») : Prop :=
  match w.«代金の支払» t with
  | .«借入金により支払う» l =>
      «第一項の利用者が主体の交付したカード等を利用する» w (w.«販売業者等» t) t ∧
      «合計額を基礎として算定した金額を時期ごとに支払う» l.«返還の条件» ∧
      «債務の保証をする» l.«債務の保証» ∧
      «指定商品若しくは指定権利又は指定役務» (w.«取引の目的物» t)
  | _ => False

instance (w : «取引の事実») (t : Ref «取引») : Decidable («第二項第二号» w t) := by
  unfold «第二項第二号»; split <;> infer_instance

/-- 第二項: 「ローン提携販売」とは、次に掲げるもの（第一号又は第二号）をいう。 -/
@[provision "2/2", term "この法律において「ローン提携販売」とは、次に掲げるものをいう" en "in this Act, \"loan-tie-up sale\" means any of the following"]
def «ローン提携販売» (w : «取引の事実») (t : Ref «取引») : Prop :=
  «第二項第一号» w t ∨ «第二項第二号» w t

instance (w : «取引の事実») (t : Ref «取引») : Decidable («ローン提携販売» w t) := by
  unfold «ローン提携販売»; infer_instance

/-! ## 第三項 包括信用購入あつせん・第四項 個別信用購入あつせん -/

/-- 第三項・第四項: 特定の販売業者から商品若しくは権利を購入し、又は特定の役務提供事業者
から役務の提供を受ける（役務にあつては、提供する者が役務提供事業者である。）。 -/
@[provision "2/3/1", term "特定の販売業者から商品若しくは権利を購入し、又は特定の役務提供事業者から役務の提供を受けるときは" en "when purchasing goods or rights from a specific seller or receiving services from a specific service provider"]
def «役務にあつては役務提供事業者が提供する» (w : «取引の事実») (t : Ref «取引») : Prop :=
  match w.«取引の目的物» t with
  | .«役務» _ => «役務提供事業者» w (w.«販売業者等» t)
  | _ => True

instance (w : «取引の事実») (t : Ref «取引») :
    Decidable («役務にあつては役務提供事業者が提供する» w t) := by
  unfold «役務にあつては役務提供事業者が提供する»; split <;> infer_instance

/-- 第三項第一号: カード等を利用者に交付し又は付与し、当該利用者がそのカード等を提示し
若しくは通知して、又はそれと引換えに特定の販売業者から商品若しくは権利を購入し、又は特定の
役務提供事業者から役務の提供を受けるときは、当該販売業者又は当該役務提供事業者に当該代金又は
当該対価に相当する額の交付（他の者を通じた交付を含む。）をするとともに、当該利用者から当該
代金又は当該対価に相当する額をあらかじめ定められた時期までに受領すること（契約を締結した時
から二月を超えない範囲内においてあらかじめ定められた時期までに受領することを除く。）。
カード等を交付し又は付与するのは、代金に相当する額の交付をする者。 -/
@[provision "2/3/1", term "それを提示し若しくは通知して、又はそれと引換えに、特定の販売業者から商品若しくは権利を購入し、又は特定の役務提供事業者から有償で役務の提供を受けることができるカードその他の物又は番号、記号その他の符号（以下この項及び次項、第三章第一節並びに第三十五条の十六において「カード等」という。）をこれにより商品若しくは権利を購入しようとする者又は役務の提供を受けようとする者（以下この項、同節、同章第三節、同条、第三章の四第二節、第四十一条及び第四十一条の二において「利用者」という。）に交付し又は付与し、当該利用者がそのカード等を提示し若しくは通知して、又はそれと引換えに特定の販売業者から商品若しくは権利を購入し、又は特定の役務提供事業者から役務の提供を受けるときは、当該販売業者又は当該役務提供事業者に当該商品若しくは当該権利の代金又は当該役務の対価に相当する額の交付（当該販売業者又は当該役務提供事業者以外の者を通じた当該販売業者又は当該役務提供事業者への交付を含む。）をするとともに、当該利用者から当該代金又は当該対価に相当する額をあらかじめ定められた時期までに受領すること（当該利用者が当該販売業者から商品若しくは権利を購入する契約を締結し、又は当該役務提供事業者から役務の提供を受ける契約を締結した時から二月を超えない範囲内においてあらかじめ定められた時期までに受領することを除く。）" en "issuing a card, etc. to a user, delivering to the seller or service provider an amount equivalent to the price when the user uses it, and receiving that amount from the user by times fixed in advance (excluding receipt within two months)"]
def «第三項第一号» (w : «取引の事実») (t : Ref «取引») : Prop :=
  match w.«代金の支払» t with
  | .«販売業者等以外の者が交付する» a =>
      «第三項の利用者が主体の交付したカード等を利用する» w (w.«代金に相当する額の交付をする者» t) t ∧
      «役務にあつては役務提供事業者が提供する» w t ∧
      a.«交付する金額» = .«全部に相当する額» ∧
      «あらかじめ定められた時期までに受領する» a.«受領の条件» ∧
      ¬ «契約を締結した時から二月を超えない範囲内において受領する»
          (w.«契約を締結した日» t) a.«受領の条件»
  | _ => False

instance (w : «取引の事実») (t : Ref «取引») : Decidable («第三項第一号» w t) := by
  unfold «第三項第一号»; split <;> infer_instance

/-- 第三項第二号: カード等を利用者に交付し又は付与し、当該利用者がそのカード等を提示し
若しくは通知して、又はそれと引換えに特定の販売業者から商品若しくは権利を購入し、又は特定の
役務提供事業者から役務の提供を受けるときは、当該販売業者又は当該役務提供事業者に当該代金又は
当該対価に相当する額の交付（他の者を通じた交付を含む。）をするとともに、当該利用者から
あらかじめ定められた時期ごとに当該代金又は当該対価の合計額を基礎としてあらかじめ定められた
方法により算定して得た金額を受領すること。 -/
@[provision "2/3/2", term "カード等を利用者に交付し又は付与し、当該利用者がそのカード等を提示し若しくは通知して、又はそれと引換えに特定の販売業者から商品若しくは権利を購入し、又は特定の役務提供事業者から役務の提供を受けるときは、当該販売業者又は当該役務提供事業者に当該商品若しくは当該権利の代金又は当該役務の対価に相当する額の交付（当該販売業者又は当該役務提供事業者以外の者を通じた当該販売業者又は当該役務提供事業者への交付を含む。）をするとともに、当該利用者からあらかじめ定められた時期ごとに当該商品若しくは当該権利の代金又は当該役務の対価の合計額を基礎としてあらかじめ定められた方法により算定して得た金額を受領すること" en "issuing a card, etc. to a user, delivering to the seller or service provider an amount equivalent to the price when the user uses it, and receiving periodic amounts calculated on the basis of the total from the user"]
def «第三項第二号» (w : «取引の事実») (t : Ref «取引») : Prop :=
  match w.«代金の支払» t with
  | .«販売業者等以外の者が交付する» a =>
      «第三項の利用者が主体の交付したカード等を利用する» w (w.«代金に相当する額の交付をする者» t) t ∧
      «役務にあつては役務提供事業者が提供する» w t ∧
      a.«交付する金額» = .«全部に相当する額» ∧
      «合計額を基礎として算定した金額を時期ごとに支払う» a.«受領の条件»
  | _ => False

instance (w : «取引の事実») (t : Ref «取引») : Decidable («第三項第二号» w t) := by
  unfold «第三項第二号»; split <;> infer_instance

/-- 第三項: 「包括信用購入あつせん」とは、次に掲げるもの（第一号又は第二号）をいう。 -/
@[provision "2/3", term "この法律において「包括信用購入あつせん」とは、次に掲げるものをいう" en "in this Act, \"comprehensive credit purchase intermediation\" means any of the following"]
def «包括信用購入あつせん» (w : «取引の事実») (t : Ref «取引») : Prop :=
  «第三項第一号» w t ∨ «第三項第二号» w t

instance (w : «取引の事実») (t : Ref «取引») : Decidable («包括信用購入あつせん» w t) := by
  unfold «包括信用購入あつせん»; infer_instance

/-- 第四項: 「個別信用購入あつせん」とは、カード等を利用することなく、特定の販売業者が行う
購入者への商品若しくは指定権利の販売又は特定の役務提供事業者が行う役務の提供を受ける者への
役務の提供を条件として、当該代金又は当該対価の全部又は一部に相当する金額の当該販売業者又は
当該役務提供事業者への交付（他の者を通じた交付を含む。）をするとともに、当該購入者又は当該
役務の提供を受ける者からあらかじめ定められた時期までに当該金額を受領すること（契約を締結
した時から二月を超えない範囲内においてあらかじめ定められた時期までに受領することを除く。）
をいう。 -/
@[provision "2/4", term "この法律において「個別信用購入あつせん」とは、カード等を利用することなく、特定の販売業者が行う購入者への商品若しくは指定権利の販売又は特定の役務提供事業者が行う役務の提供を受ける者への役務の提供を条件として、当該商品若しくは当該指定権利の代金又は当該役務の対価の全部又は一部に相当する金額の当該販売業者又は当該役務提供事業者への交付（当該販売業者又は当該役務提供事業者以外の者を通じた当該販売業者又は当該役務提供事業者への交付を含む。）をするとともに、当該購入者又は当該役務の提供を受ける者からあらかじめ定められた時期までに当該金額を受領すること（当該購入者又は当該役務の提供を受ける者が当該販売業者から商品若しくは指定権利を購入する契約を締結し、又は当該役務提供事業者から役務の提供を受ける契約を締結した時から二月を超えない範囲内においてあらかじめ定められた時期までに受領することを除く。）をいう" en "in this Act, \"individual credit purchase intermediation\" means, without using a card, etc., delivering to a specific seller or service provider an amount equivalent to all or part of the price on condition of the sale or provision, and receiving that amount from the purchaser or service recipient by times fixed in advance (excluding receipt within two months)"]
def «個別信用購入あつせん» (w : «取引の事実») (t : Ref «取引») : Prop :=
  match w.«代金の支払» t with
  | .«販売業者等以外の者が交付する» a =>
      «カード等を利用することなく» w t ∧
      «商品若しくは指定権利又は役務» (w.«取引の目的物» t) ∧
      «役務にあつては役務提供事業者が提供する» w t ∧
      «あらかじめ定められた時期までに受領する» a.«受領の条件» ∧
      ¬ «契約を締結した時から二月を超えない範囲内において受領する»
          (w.«契約を締結した日» t) a.«受領の条件»
  | _ => False

instance (w : «取引の事実») (t : Ref «取引») : Decidable («個別信用購入あつせん» w t) := by
  unfold «個別信用購入あつせん»; split <;> infer_instance

/-! ## 第六項 前払式特定取引 -/

/-- 第六項: 次の各号に掲げる取引の種類。いずれにも当たらない取引は `none`。 -/
@[provision "2/6", term "次の各号に掲げる取引" en "the transactions listed in the following items"]
inductive «前払式の取引の種類» where
  /-- 第一号: 商品の売買の取次ぎ（当該各号に定める者は購入者）。 -/
  | «商品の売買の取次ぎ»
  /-- 第二号: 役務の提供（当該各号に定める者は当該役務の提供を受ける者）。 -/
  | «役務の提供» («役務» : «役務»)
  /-- 第二号: 役務の提供をすることの取次ぎ。 -/
  | «役務の提供をすることの取次ぎ» («役務» : «役務»)
  /-- 第二号: 役務の提供を受けることの取次ぎ。 -/
  | «役務の提供を受けることの取次ぎ» («役務» : «役務»)
  deriving Repr, DecidableEq
attribute [provision "2/6", term "商品の売買の取次ぎ" en "brokerage of the sale of goods"] «割賦販売法».«前払式の取引の種類».«商品の売買の取次ぎ»
attribute [provision "2/6", term "指定役務の提供" en "provision of designated services" context "指定役務の提供又は"] «割賦販売法».«前払式の取引の種類».«役務の提供»
attribute [provision "2/6", term "指定役務の提供をすること" "の取次ぎ" en "brokerage of providing designated services"] «割賦販売法».«前払式の取引の種類».«役務の提供をすることの取次ぎ»
attribute [provision "2/6", term "指定役務の提供を受けることの取次ぎ" en "brokerage of receiving designated services"] «割賦販売法».«前払式の取引の種類».«役務の提供を受けることの取次ぎ»

/-- 第六項の判断の対象となる一の取引。 -/
@[provision "2/6", term "取引" en "transaction" context "次の各号に掲げる取引で", entity]
structure «前払式の取引» where
  deriving Repr, DecidableEq

/-- 第六項の判断に必要な、前払式の取引に関する事実。 -/
@[provision "2/6", situation]
structure «前払式の取引の事実» where
  /-- 取引の種類（各号のいずれにも当たらないときは none）。 -/
  «取引の種類» : Ref «前払式の取引» → Option «前払式の取引の種類»
  /-- 当該各号に定める者（購入者又は当該指定役務の提供を受ける者）。 -/
  «前払式の取引の相手方» : Ref «前払式の取引» → Ref «民法».«人»
  /-- その者に対する商品の引渡し又は役務の提供に先立つてその者から代金又は対価の全部又は
  一部を受領する各回の時期（順序は問わない。）。 -/
  «引渡し又は提供に先立つて受領する時期» : Ref «前払式の取引» → List Date
attribute [provision "2/6", term "次の各号に掲げる取引" en "type of transaction"] «割賦販売法».«前払式の取引の事実».«取引の種類»
attribute [provision "2/6", term "当該各号に定める者" en "the person specified in the item (the purchaser, or the recipient of the designated services)"] «割賦販売法».«前払式の取引の事実».«前払式の取引の相手方»
attribute [provision "2/6", term "提供に先立つてその者から当該商品の代金又は当該指定役務の対価の全部又は一部を二月以上の期間にわたり、かつ、三回以上に分割して受領する" en "times of receiving payment before the delivery or provision"] «割賦販売法».«前払式の取引の事実».«引渡し又は提供に先立つて受領する時期»

/-- 第六項第一号: 商品の売買の取次ぎ（購入者に対する商品の引渡しに先立つ受領）。 -/
@[provision "2/6/1", term "商品の売買の取次ぎ" "購入者" en "brokerage of the sale of goods; the person specified is the purchaser"]
def «第六項第一号» (w : «前払式の取引の事実») (x : Ref «前払式の取引») : Prop :=
  w.«取引の種類» x = some .«商品の売買の取次ぎ»

instance (w : «前払式の取引の事実») (x : Ref «前払式の取引») : Decidable («第六項第一号» w x) := by
  unfold «第六項第一号»; infer_instance

/-- 第六項第二号: 指定役務の提供又は指定役務の提供をすること若しくは指定役務の提供を受ける
ことの取次ぎ（当該指定役務の提供を受ける者に対する提供に先立つ受領）。 -/
@[provision "2/6/2", term "指定役務の提供又は指定役務の提供をすること若しくは指定役務の提供を受けることの取次ぎ" "当該指定役務の提供を受ける者" en "provision of designated services, or brokerage of providing or receiving designated services; the person specified is the recipient of those services"]
def «第六項第二号» (w : «前払式の取引の事実») (x : Ref «前払式の取引») : Prop :=
  match w.«取引の種類» x with
  | some (.«役務の提供» s) => «第六項の指定役務» s
  | some (.«役務の提供をすることの取次ぎ» s) => «第六項の指定役務» s
  | some (.«役務の提供を受けることの取次ぎ» s) => «第六項の指定役務» s
  | _ => False

instance (w : «前払式の取引の事実») (x : Ref «前払式の取引») : Decidable («第六項第二号» w x) := by
  unfold «第六項第二号»; split <;> infer_instance

/-- 第六項: 「前払式特定取引」とは、次の各号に掲げる取引で、当該各号に定める者に対する
商品の引渡し又は指定役務の提供に先立つてその者から当該商品の代金又は当該指定役務の対価の
全部又は一部を二月以上の期間にわたり、かつ、三回以上に分割して受領するものをいう。 -/
@[provision "2/6", term "この法律において「前払式特定取引」とは、次の各号に掲げる取引で、当該各号に定める者に対する商品の引渡し又は政令で定める役務（以下この項、第三十五条の三の六十一、第三十五条の三の六十二、第四十一条及び第四十一条の二において「指定役務」という。）の提供に先立つてその者から当該商品の代金又は当該指定役務の対価の全部又は一部を二月以上の期間にわたり、かつ、三回以上に分割して受領するものをいう" en "in this Act, \"prepaid specified transaction\" means a transaction listed in the following items in which the price is received from the specified person in three or more instalments over two months or more before delivery of goods or provision of designated services"]
def «前払式特定取引» (w : «前払式の取引の事実») (x : Ref «前払式の取引») : Prop :=
  («第六項第一号» w x ∨ «第六項第二号» w x) ∧
  «二月以上の期間にわたり三回以上に分割» (w.«引渡し又は提供に先立つて受領する時期» x)

instance (w : «前払式の取引の事実») (x : Ref «前払式の取引») : Decidable («前払式特定取引» w x) := by
  unfold «前払式特定取引»; infer_instance

end «割賦販売法»
