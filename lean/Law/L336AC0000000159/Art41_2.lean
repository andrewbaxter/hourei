import Horei
import Law.L336AC0000000159.Art2
import Law.L322AC0000000005.Organs
import Law.L411AC0000000099.Organs

/-!
# 割賦販売法 第四十一条の二（内閣総理大臣への資料提供等） — 内閣総理大臣の経済産業大臣に対する協力の求め

内閣総理大臣は、利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者の利益の
保護を図るため必要があると認めるときは、経済産業大臣に対し、資料の提供、説明その他必要な協力を求める
ことができる。

関係による符号化（`Horei.Relation`）:
* 一の求めは実体（`«第四十一条の二の求め»`）であり、それをした行政機関（`«求めをした行政機関»`）、
  求めを受けた行政機関（`«求めを受けた行政機関»`）、その求めにより利益の保護を図る者（`«保護の対象»`）及び
  内閣総理大臣が必要があると認めたか（評価を要する概念、`status "open"`）を、その求めについての事実
  （`«第四十一条の二の求めの事実»`）として問う。
* 本条が名指す内閣総理大臣と経済産業大臣は行政機関の定数（`«内閣法».«内閣総理大臣»`、
  `«経済産業省設置法».«経済産業大臣»`）である。求めをしたのが内閣総理大臣であり、求めを受けたのが
  経済産業大臣であることを要件とする。内閣総理大臣の権限は第四十八条第二項により（政令で定めるものを除き）
  消費者庁長官に委任されるが、同条は未移行であり、委任を受けた行政機関による求めの扱いは同条の移行の際に
  同条が定める。
* 利益の保護を図る者は、その者を定める実体で示す（`«第四十一条の二の保護の対象»`。人はその実体についての
  第二条の事実で定まる。）:
  - 利用者: カード等の交付又は付与（`Ref «カード等の交付又は付与»`）。それを受けた者がその交付又は付与に
    ついて第二条第三項第一号の利用者（`«第三項の利用者»`、同号は第四十一条の二に及ぶと定める。）であるかで
    判断する。
  - 購入者若しくは役務の提供を受ける者: 取引（`Ref «取引»`）の購入者等（`«購入者等»`）。定義された語では
    ないので、取引の購入者等であれば足りる。
  - 指定役務の提供を受ける者: 前払式の取引（`Ref «前払式の取引»`）の相手方。その取引が第二条第六項第二号の
    取引（第六項の指定役務の提供又はその取次ぎ。`«第六項第二号»`）であるかで判断する。
* 木構造の符号化からの変更: 指定役務の提供を受ける者を、役務の値だけでなく、その役務の提供を受ける取引と
  その相手方（人）によって示す。第六項の「当該指定役務の提供を受ける者」は第二号の取引の相手方であり、
  同号で判断する。また、求めをした行政機関と求めを受けた行政機関を問う（木構造では問えなかった。）。
* 求める内容（資料の提供、説明その他必要な協力）はいずれも求めることができるので区別しない。
* 本条は内閣総理大臣の権限（「できる」）を定めるだけで義務を課さないので、義務（`Duty`）は置かない。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 第四十一条の二 -/

/-- 第四十一条の二: 内閣総理大臣が経済産業大臣に対してする一の資料の提供、説明その他必要な協力の求め。 -/
@[provision "41_2/1", term "資料の提供、説明その他必要な協力を求める" en "request for the provision of materials, explanations or other necessary cooperation", entity]
structure «第四十一条の二の求め» where
  deriving Repr, DecidableEq

/-- 第四十一条の二: 求めによりその利益の保護を図る者（その者を定める実体で示す。）。 -/
@[provision "41_2/1", term "利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者"
    en "users, purchasers or service recipients, or recipients of designated services"]
inductive «第四十一条の二の保護の対象» where
  /-- カード等の交付又は付与を受けた者（利用者に当たるかは第二条第三項第一号で判断する。）。 -/
  | «カード等の交付又は付与を受けた者» («交付又は付与» : Ref «カード等の交付又は付与»)
  /-- 取引の購入者若しくは役務の提供を受ける者。 -/
  | «購入者又は役務の提供を受ける者» («取引» : Ref «取引»)
  /-- 前払式の取引の相手方（その取引が指定役務の提供又はその取次ぎであるかは第二条第六項第二号で
  判断する。）。 -/
  | «指定役務の提供を受ける者» («前払式の取引» : Ref «前払式の取引»)
  deriving Repr, DecidableEq
attribute [provision "41_2/1", term "利用者" en "user"] «割賦販売法».«第四十一条の二の保護の対象».«カード等の交付又は付与を受けた者»
attribute [provision "41_2/1", term "購入者若しくは役務の提供を受ける者" en "purchaser or service recipient"] «割賦販売法».«第四十一条の二の保護の対象».«購入者又は役務の提供を受ける者»
attribute [provision "41_2/1", term "指定役務の提供を受ける者" en "recipient of designated services"] «割賦販売法».«第四十一条の二の保護の対象».«指定役務の提供を受ける者»

/-- 第四十一条の二の判断に必要な、求めに関する事実。利益の保護を図る者は第二条の事実で定まる。 -/
@[provision "41_2/1", situation]
structure «第四十一条の二の求めの事実» extends «取引の事実», «前払式の取引の事実» where
  /-- その求めをした行政機関。 -/
  «求めをした行政機関» : Ref «第四十一条の二の求め» → Ref «国家行政組織法».«行政機関»
  /-- その求めを受けた行政機関。 -/
  «求めを受けた行政機関» : Ref «第四十一条の二の求め» → Ref «国家行政組織法».«行政機関»
  /-- その求めにより利益の保護を図る者。 -/
  «保護の対象» : Ref «第四十一条の二の求め» → «第四十一条の二の保護の対象»
  /-- 内閣総理大臣が、その者の利益の保護を図るため必要があると認めたか（評価を要する。）。 -/
  «内閣総理大臣が必要があると認めた» : Ref «第四十一条の二の求め» → Bool
attribute [provision "41_2/1", term "協力を求める" actor "内閣総理大臣" en "organ that made the request for cooperation"] «割賦販売法».«第四十一条の二の求めの事実».«求めをした行政機関»
attribute [provision "41_2/1", term "経済産業大臣に対し" en "organ to which the request is made"] «割賦販売法».«第四十一条の二の求めの事実».«求めを受けた行政機関»
attribute [provision "41_2/1", term "利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者の利益の保護を図るため必要があると認めるとき" actor "内閣総理大臣" en "when deemed necessary for protecting the interests of users, purchasers or service recipients, or recipients of designated services" status "open"] «割賦販売法».«第四十一条の二の求めの事実».«内閣総理大臣が必要があると認めた»
attribute [provision "41_2/1", term "利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者の利益" en "the interests of users, purchasers or service recipients, or recipients of designated services (whose interests the request protects)"] «割賦販売法».«第四十一条の二の求めの事実».«保護の対象»

/-- 第四十一条の二: 利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者
（その求めにより利益の保護を図る者が、そのいずれかである。）。 -/
@[provision "41_2/1", term "利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者の利益の保護を図る"
    en "protect the interests of users, purchasers or service recipients, or recipients of designated services"]
def «第四十一条の二_利用者又は購入者等» (w : «第四十一条の二の求めの事実»)
    («求め» : Ref «第四十一条の二の求め») : Prop :=
  match w.«保護の対象» «求め» with
  | .«カード等の交付又は付与を受けた者» k =>
    «第三項の利用者» w.«toカード等の交付の事実» (w.«交付又は付与を受けた者» k) k
  | .«購入者又は役務の提供を受ける者» _ => True
  | .«指定役務の提供を受ける者» x => «第六項第二号» w.«to前払式の取引の事実» x

instance (w : «第四十一条の二の求めの事実») (x : Ref «第四十一条の二の求め») :
    Decidable («第四十一条の二_利用者又は購入者等» w x) := by
  unfold «第四十一条の二_利用者又は購入者等»; split <;> infer_instance

/-- 第四十一条の二: 内閣総理大臣が、それらの者の利益の保護を図るため必要があると認めるとき（評価を
要する概念）。 -/
@[provision "41_2/1", term "利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者の利益の保護を図るため必要があると認めるとき"
    actor "内閣総理大臣"
    en "when deemed necessary for protecting the interests of users, purchasers or service recipients, or recipients of designated services" status "open"]
def «第四十一条の二_必要があると認める» (w : «第四十一条の二の求めの事実»)
    («求め» : Ref «第四十一条の二の求め») : Prop :=
  w.«内閣総理大臣が必要があると認めた» «求め» = true

instance (w : «第四十一条の二の求めの事実») (x : Ref «第四十一条の二の求め») :
    Decidable («第四十一条の二_必要があると認める» w x) := by
  unfold «第四十一条の二_必要があると認める»; infer_instance

/-- 第四十一条の二: 内閣総理大臣は、利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を
受ける者の利益の保護を図るため必要があると認めるときは、経済産業大臣に対し、資料の提供、説明その他必要な
協力を求めることができる。 -/
@[provision "41_2/1", term "内閣総理大臣は、利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者の利益の保護を図るため必要があると認めるときは、経済産業大臣に対し、資料の提供、説明その他必要な協力を求めることができる"
    en "the Prime Minister may, when deeming it necessary for protecting the interests of users, purchasers or service recipients, or recipients of designated services, request the Minister of Economy, Trade and Industry to provide materials, explanations or other necessary cooperation"]
def «第四十一条の二_協力を求めることができる» (w : «第四十一条の二の求めの事実»)
    («求め» : Ref «第四十一条の二の求め») : Prop :=
  w.«求めをした行政機関» «求め» = «内閣法».«内閣総理大臣» ∧
  w.«求めを受けた行政機関» «求め» = «経済産業省設置法».«経済産業大臣» ∧
  «第四十一条の二_利用者又は購入者等» w «求め» ∧
  «第四十一条の二_必要があると認める» w «求め»

instance (w : «第四十一条の二の求めの事実») (x : Ref «第四十一条の二の求め») :
    Decidable («第四十一条の二_協力を求めることができる» w x) := by
  unfold «第四十一条の二_協力を求めることができる»; infer_instance

end «割賦販売法»
