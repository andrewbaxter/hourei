import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art31
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第三十五条（廃止の届出）

登録包括信用購入あつせん業者が包括信用購入あつせんの営業を廃止したときに、遅滞なく、その旨を経済産業
大臣に届け出る義務を符号化する。罰則は罰則の条文で符号化する。

関係による符号化（`Horei.Relation`）:
* 届出をする者は人（`Ref «民法».«人»`）であり、規定はその者を `«登録包括信用購入あつせん業者»` として受け取る。
  その者が登録包括信用購入あつせん業者であるかは第三十一条の `«登録包括信用購入あつせん業者»`
  （`«包括信用購入あつせんの登録に関する事実»`。廃止の時に登録を受けていたか）で判断する。参照符号化は登録の
  事実（登録をする者の記録を持つ。）と本条の事実を別々の記録として受け取つていた。
* 営業を廃止したか、その旨を経済産業大臣に届け出たか、届出が遅滞なくされたかはその者の事実
  （`«第三十五条の事実»`）とする（参照符号化の帰納型 `«第三十五条の廃止の届出»`（届出なし／届出あり）は、「届出なし」に
  あたる文言がないので、文言のある二つの真偽値に改めた。）。「遅滞なく」は判断を要するので入力とする
  （`.withoutDelay`、`status "open"`）。届出をしなかつた場合は遅滞の有無を問わない。営業の廃止と廃止の届出はその者に
  ついての事実であり、第三十五条の三（登録少額包括信用購入あつせん業者への準用）と第三十四条の三（登録の消除）は同じ
  事実を用いる。
* 届出は経済産業大臣に対するものであり、届出を受ける権限（`«第三十五条の届出の受理の権限»`、
  `named% "割賦販売法第三十五条の届出の受理"`）を第四十八条により行使する行政機関（`«第四十八条_行使者»`）に対して
  負う（参照符号化は義務を `Option Deadline` で表し、誰が誰に負うかを問わなかつた。）。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-- 第三十五条の判断に必要な、登録包括信用購入あつせん業者の営業の廃止・届出に関する事実（人ごと）。第三十一条の
登録の事実と、届出を受ける行政機関を定める第四十八条の権限の事実を拡張する。 -/
@[provision "35/1", situation]
structure «第三十五条の事実» extends «包括信用購入あつせんの登録に関する事実», «第四十八条の権限の事実» where
  /-- その者が包括信用購入あつせんの営業を廃止したか。 -/
  «包括信用購入あつせんの営業を廃止した» : Ref «民法».«人» → Bool
  /-- その者が営業を廃止した旨を経済産業大臣に届け出たか。 -/
  «その旨を経済産業大臣に届け出た» : Ref «民法».«人» → Bool
  /-- その者の届出が遅滞なくされたか（判断を要する事項）。届け出ていなければ問わない。 -/
  «届出が遅滞なくされた» : Ref «民法».«人» → Bool
attribute [provision "35/1", term "包括信用購入あつせんの営業を廃止した" en "has discontinued its comprehensive credit purchase intermediation business"] «割賦販売法».«第三十五条の事実».«包括信用購入あつせんの営業を廃止した»
attribute [provision "35/1", term "その旨を経済産業大臣に届け出" en "notified the Minister of Economy, Trade and Industry of the discontinuance"] «割賦販売法».«第三十五条の事実».«その旨を経済産業大臣に届け出た»
attribute [provision "35/1", term "遅滞なく" en "without delay (whether the notification was made without delay)" status "open"] «割賦販売法».«第三十五条の事実».«届出が遅滞なくされた»

namespace «第三十五条»

/-- 第一項: 包括信用購入あつせんの営業の廃止の届出を受ける経済産業大臣の権限。 -/
@[provision "35/1", term "経済産業大臣に届け出"
    en "notify the Minister of Economy, Trade and Industry (authority to receive the notification of discontinuance)"]
def «第三十五条の届出の受理の権限» : Ref «第四十八条の権限» := named% "割賦販売法第三十五条の届出の受理"

/-- 第一項: 登録包括信用購入あつせん業者は、包括信用購入あつせんの営業を廃止したときは、遅滞なく、その旨を
経済産業大臣に届け出なければならない（届出を受ける権限を第四十八条により行使する行政機関に対して負う。）。 -/
@[provision "35/1", term "登録包括信用購入あつせん業者は、包括信用購入あつせんの営業を廃止したときは、遅滞なく、その旨を経済産業大臣に届け出なければならない"
    en "when a registered comprehensive credit purchase intermediary has discontinued its comprehensive credit purchase intermediation business, it must notify the Minister of Economy, Trade and Industry thereof without delay"]
def «義務» (w : «第三十五条の事実») («登録包括信用購入あつせん業者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«登録包括信用購入あつせん業者» w.«to包括信用購入あつせんの登録に関する事実»
        «登録包括信用購入あつせん業者» ∧
      w.«包括信用購入あつせんの営業を廃止した» «登録包括信用購入あつせん業者» = true then
    some { obligor := .person «登録包括信用購入あつせん業者»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十五条の届出の受理の権限»
             «登録包括信用購入あつせん業者»)
           deadline := .withoutDelay }
  else none

/-- 義務を満たす: 義務が生じているときは、遅滞なく、その旨を経済産業大臣に届け出た（届け出ていなければ満たさない。）。 -/
@[provision "35/1"]
def «義務を満たす» (w : «第三十五条の事実») («登録包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («義務» w «登録包括信用購入あつせん業者»).toList,
    w.«その旨を経済産業大臣に届け出た» «登録包括信用購入あつせん業者» = true ∧
      w.«届出が遅滞なくされた» «登録包括信用購入あつせん業者» = true

instance (w : «第三十五条の事実») (p : Ref «民法».«人») : Decidable («義務を満たす» w p) := by
  unfold «義務を満たす»; infer_instance

end «第三十五条»

end «割賦販売法»
