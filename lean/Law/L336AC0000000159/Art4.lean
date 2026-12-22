import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art3

/-!
# 割賦販売法 第四条（書面の交付） — 割賦販売の契約の締結時の書面と弁済金の請求の書面、賦払金の定義

第一項（第二条第一項第一号の割賦販売の契約の締結時の書面と第一号〜第七号の事項）、第二項
（同項第二号の割賦販売の契約の締結時の書面と第一号〜第六号の事項）、第三項（同号の割賦販売に
係る弁済金の支払を請求するときにあらかじめ交付する書面と第一号・第二号の事項）を符号化する。
罰則は本条の外にある。

第二章第一節の後続の条文（第五条〜第十条）のための状況と定義語:
* `«割賦販売の契約の内容の事実»` — 第二条の取引（`Ref «取引»`）についての、各回の賦払金の額と、
  所有権の移転に関する定めがあるかの事実（第二条の `«取引の事実»` を拡張する。）。
* `«賦払金»`（第一項第二号「割賦販売に係る各回ごとの代金の支払分をいう。以下同じ。」）は、
  支払（第三条第一項第三号により預金の預入れを含む。）の各回の時期を早い順に並べ、各回の賦払金の
  額と組にした一覧とする。

関係による符号化（`Horei.Relation`）:
* 割賦販売の契約は第二条の取引（`Ref «取引»`）であり、本条の規定は割賦販売業者と購入者又は役務の
  提供を受ける者を人として受け取る。取引の販売業者等が割賦販売業者（第三条の `«割賦販売業者»`）であり、
  購入者等がその者であることを判断する。義務は割賦販売業者がその者に対して負う。木構造の
  `«割賦販売の契約の内容»`（第三条の `«割賦販売の契約»` と賦払金の額等の組）と `«契約の締結»` は廃し、
  取引についての事実とした。
* 交付した書面は第二十九条の二の書面の実体（`«第二十九条の二の書面»`。第三条と同じく、交付した一の
  書面を表し、割賦販売のものを含む。）であり、書面を交付した日と省令で定めるところにより交付したかは
  同条の `«第二十九条の二の書面の事実»` の事実を用いる。木構造の `«割賦販売の書面»`（記載事項の型を
  引数とする書面）は廃した。書面に記載した各号の事項は、他の人を含まない記録（`«第一項各号の事項の記載»`
  等）を書面の事実として問う。契約について交付した書面は取引についての事実（すべてを挙げる。）とする。
* 第三項の弁済金の支払の請求は実体（`«第四条第三項の弁済金の支払の請求»`）であり、請求に係る取引、
  請求する日、あらかじめ交付した書面をその事実とする。木構造は請求の記録に取引と第八条の事実を
  含めていたが、第八条の事実は取引ごとの事実であるので、請求に係る取引について判断する。

読み方の判断:
* 第一項・第二項の「契約を締結したときは、遅滞なく」は `.withoutDelay`（遅滞なく交付したかは
  書面ごとの入力）。第三項の「あらかじめ」は、支払を請求する日までに書面を交付すること（`.inAdvanceOf`）。
* 書面に各号の事項を記載したかは入力とする（第三条と同じ）。第一項第六号・第二項第五号は所有権の
  移転に関する定めがあるときに限り記載を要する。「経済産業省令・内閣府令で定めるところにより」・
  第一項第七号・第二項第六号の「経済産業省令・内閣府令で定める事項」は委任事項。
* スケルトンの「次の事項について」の曖昧さは、書面の記載事項を定めるもの（読み 0）とした。
  第一項第三号の「賦払金の支払の」は「時期」と「方法」の両方にかかる（読み 0）。
* 第三項の「指定商品、指定権利又は指定役務に係る」は第二条第一項第二号の定義が含む。
* 書面の交付に代えて電磁的方法により提供する場合（第四条の二）は第四条の二が扱う。
* 参照符号化の `lint: allow duplicate-field 4/1/2`（第二十九条の三との区別）は、移行木で報告されないので削除した。
* 第八条（適用除外）: 本条の各項は特定の割賦販売の契約（第三項は弁済金に係る割賦販売）について
  書面の交付を義務付けるので、各項を取引ごとに `¬ «第八条の適用除外»` で限定する。
-/

open Horei

-- lint: allow duplicate-definition 4/1 本条第一項の「経済産業省令・内閣府令で定めるところ」は第三条・第二十九条の二の委任とは別の委任事項で、同条の書面の事実（その書面を省令で定めるところにより交付したか）を再利用して読むので本体が同じになる
-- lint: allow duplicate-definition 4/2 本条第二項の「経済産業省令・内閣府令で定めるところ」は別の委任事項で、第二十九条の二の書面の事実を再利用して読むので本体が同じになる
-- lint: allow duplicate-definition 4/3 本条第三項の「経済産業省令・内閣府令で定めるところ」は別の委任事項で、第二十九条の二の書面の事実を再利用して読むので本体が同じになる

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 割賦販売の契約の内容（第二章第一節に共通） -/

/-- 割賦販売の契約（取引）の内容のうち、賦払金と所有権の移転に関する定めについての事実。 -/
@[provision "4/1", situation]
structure «割賦販売の契約の内容の事実» extends «取引の事実» where
  /-- 各回の賦払金の額（円）。支払（預金の預入れを含む。）の時期の早い順。 -/
  «各回の賦払金の額» : Ref «取引» → List Nat
  /-- 所有権の移転に関する定めがあるか。 -/
  «所有権の移転に関する定めがある» : Ref «取引» → Bool
attribute [provision "4/1/2", term "各回ごとの代金の支払分" en "the portion of the price paid each time"] «割賦販売法».«割賦販売の契約の内容の事実».«各回の賦払金の額»
attribute [provision "4/1/6", term "所有権の移転に関する定めがある" en "has a provision on the transfer of ownership"] «割賦販売法».«割賦販売の契約の内容の事実».«所有権の移転に関する定めがある»

/-- 第一項第二号: 賦払金（割賦販売に係る各回ごとの代金の支払分をいう。以下同じ。）。割賦販売に係る
代金の支払（その支払に充てるための預金の預入れを含む。第三条第一項第三号）の各回の時期（早い順。
第二条第一項第一号の方式で時期を定めて受領するものでなければ空）とその額の組の一覧。 -/
@[provision "4/1/2", term "賦払金（割賦販売に係る各回ごとの代金の支払分をいう。以下同じ。）" en "installment payment (meaning the portion of the price under the installment sale paid each time; the same applies hereinafter)"]
def «賦払金» (w : «割賦販売の契約の内容の事実») (t : Ref «取引») : List (Date × Nat) :=
  let ds : List Date :=
    match w.«代金の支払» t with
    | .«販売業者等が受領する» (.«直接受領する» (.«時期を定めて支払う» ds)) => ds
    | .«販売業者等が受領する» (.«預金させた後その預金のうちから受領する» ds) => ds
    | _ => []
  -- 早い順に並べる（各時期を、それより遅くない最初の時期の前に入れる。）
  let sorted := ds.foldr
    (fun d es => es.takeWhile (fun e => !decide (d ≤ e)) ++ d :: es.dropWhile (fun e => !decide (d ≤ e))) []
  sorted.zip (w.«各回の賦払金の額» t)

namespace «第四条»

/-! ## 書面と記載事項 -/

/-- 第一項の書面に各号の事項を記載したか。 -/
@[provision "4/1", term "次の事項" en "the following matters (a record of which were stated)"]
structure «第一項各号の事項の記載» where
  /-- 第一号: 商品若しくは権利の割賦販売価格又は役務の割賦提供価格を記載したか。 -/
  «割賦販売価格又は割賦提供価格を記載した» : Bool
  /-- 第二号: 賦払金の額を記載したか。 -/
  «賦払金の額を記載した» : Bool
  /-- 第三号: 賦払金の支払の時期及び方法を記載したか。 -/
  «賦払金の支払の時期及び方法を記載した» : Bool
  /-- 第四号: 商品の引渡時期若しくは権利の移転時期又は役務の提供時期を記載したか。 -/
  «引渡時期若しくは移転時期又は提供時期を記載した» : Bool
  /-- 第五号: 契約の解除に関する事項を記載したか。 -/
  «契約の解除に関する事項を記載した» : Bool
  /-- 第六号: 所有権の移転に関する定めの内容を記載したか。 -/
  «所有権の移転に関する定めの内容を記載した» : Bool
  /-- 第七号: 前各号に掲げるもののほか、経済産業省令・内閣府令で定める事項を記載したか。 -/
  «第一項第七号の省令で定める事項を記載した» : Bool
  deriving Repr, DecidableEq
attribute [provision "4/1/1", term "商品若しくは権利の割賦販売価格又は役務の割賦提供価格" en "the installment sale price of goods or rights or the installment provision price of services"] «割賦販売法».«第四条».«第一項各号の事項の記載».«割賦販売価格又は割賦提供価格を記載した»
attribute [provision "4/1/2", term "賦払金（割賦販売に係る各回ごとの代金の支払分をいう。以下同じ。）の額" en "the amount of the installment payments (the portion of the price under the installment sale paid each time; the same applies hereinafter)"] «割賦販売法».«第四条».«第一項各号の事項の記載».«賦払金の額を記載した»
attribute [provision "4/1/3", term "賦払金の支払の時期及び方法" en "the time and method of paying the installment payments"] «割賦販売法».«第四条».«第一項各号の事項の記載».«賦払金の支払の時期及び方法を記載した»
attribute [provision "4/1/4", term "商品の引渡時期若しくは権利の移転時期又は役務の提供時期" en "the time of delivery of the goods, transfer of the right or provision of the services"] «割賦販売法».«第四条».«第一項各号の事項の記載».«引渡時期若しくは移転時期又は提供時期を記載した»
attribute [provision "4/1/5", term "契約の解除に関する事項" en "matters concerning cancellation of the contract"] «割賦販売法».«第四条».«第一項各号の事項の記載».«契約の解除に関する事項を記載した»
attribute [provision "4/1/6", term "その内容" en "its contents (of the provision on the transfer of ownership)"] «割賦販売法».«第四条».«第一項各号の事項の記載».«所有権の移転に関する定めの内容を記載した»
attribute [provision "4/1/7", term "前各号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "beyond what is listed in the preceding items, matters specified by ordinance"] «割賦販売法».«第四条».«第一項各号の事項の記載».«第一項第七号の省令で定める事項を記載した»

/-- 第二項の書面に各号の事項を記載したか。 -/
@[provision "4/2", term "次の事項" en "the following matters (a record of which were stated)"]
structure «第二項各号の事項の記載» where
  /-- 第一号: 商品若しくは権利の現金販売価格又は役務の現金提供価格を記載したか。 -/
  «現金販売価格又は現金提供価格を記載した» : Bool
  /-- 第二号: 弁済金の支払の方法を記載したか。 -/
  «弁済金の支払の方法を記載した» : Bool
  /-- 第三号: 商品の引渡時期若しくは権利の移転時期又は役務の提供時期を記載したか。 -/
  «引渡時期若しくは移転時期又は提供時期を記載した» : Bool
  /-- 第四号: 契約の解除に関する事項を記載したか。 -/
  «契約の解除に関する事項を記載した» : Bool
  /-- 第五号: 所有権の移転に関する定めの内容を記載したか。 -/
  «所有権の移転に関する定めの内容を記載した» : Bool
  /-- 第六号: 前各号に掲げるもののほか、経済産業省令・内閣府令で定める事項を記載したか。 -/
  «第二項第六号の省令で定める事項を記載した» : Bool
  deriving Repr, DecidableEq
attribute [provision "4/2/1", term "商品若しくは権利の現金販売価格又は役務の現金提供価格" en "the cash sale price of goods or rights or the cash provision price of services"] «割賦販売法».«第四条».«第二項各号の事項の記載».«現金販売価格又は現金提供価格を記載した»
attribute [provision "4/2/2", term "弁済金の支払の方法" en "the method of paying the repayment money"] «割賦販売法».«第四条».«第二項各号の事項の記載».«弁済金の支払の方法を記載した»
attribute [provision "4/2/3", term "商品の引渡時期若しくは権利の移転時期又は役務の提供時期" en "the time of delivery of the goods, transfer of the right or provision of the services"] «割賦販売法».«第四条».«第二項各号の事項の記載».«引渡時期若しくは移転時期又は提供時期を記載した»
attribute [provision "4/2/4", term "契約の解除に関する事項" en "matters concerning cancellation of the contract"] «割賦販売法».«第四条».«第二項各号の事項の記載».«契約の解除に関する事項を記載した»
attribute [provision "4/2/5", term "その内容" en "its contents (of the provision on the transfer of ownership)"] «割賦販売法».«第四条».«第二項各号の事項の記載».«所有権の移転に関する定めの内容を記載した»
attribute [provision "4/2/6", term "前各号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "beyond what is listed in the preceding items, matters specified by ordinance"] «割賦販売法».«第四条».«第二項各号の事項の記載».«第二項第六号の省令で定める事項を記載した»

/-- 第三項の書面に各号の事項を記載したか。 -/
@[provision "4/3", term "次の事項" en "the following matters (a record of which were stated)"]
structure «第三項各号の事項の記載» where
  /-- 第一号: 弁済金を支払うべき時期を記載したか。 -/
  «弁済金を支払うべき時期を記載した» : Bool
  /-- 第二号: 前号の時期に支払われるべき弁済金の額及びその算定根拠を記載したか。 -/
  «弁済金の額及びその算定根拠を記載した» : Bool
  deriving Repr, DecidableEq
attribute [provision "4/3/1", term "弁済金を支払うべき時期" en "the time at which the repayment money is to be paid"] «割賦販売法».«第四条».«第三項各号の事項の記載».«弁済金を支払うべき時期を記載した»
attribute [provision "4/3/2", term "前号の時期に支払われるべき弁済金の額及びその算定根拠" en "the amount of repayment money to be paid at that time and the basis for its calculation"] «割賦販売法».«第四条».«第三項各号の事項の記載».«弁済金の額及びその算定根拠を記載した»

end «第四条»

/-- 第三項: 割賦販売に係る弁済金の支払の一の請求。 -/
@[provision "4/3", term "弁済金の支払を請求する" en "claiming payment of the repayment money", entity]
structure «第四条第三項の弁済金の支払の請求» where
  deriving Repr, DecidableEq

/-- 第四条の判断に必要な、契約について交付した書面と弁済金の支払の請求に関する事実。 -/
@[provision "4", situation]
structure «第四条の事実» extends «割賦販売業者の事実», «割賦販売の契約の内容の事実», «適用除外に係る事実»,
    «第二十九条の二の書面の事実» where
  /-- 第一項・第二項: その契約（取引）について交付した、当該契約の内容を明らかにする書面（すべてを挙げる。）。 -/
  «第四条_契約の内容を明らかにする書面» : Ref «取引» → List (Ref «第二十九条の二の書面»)
  /-- 第一項・第二項: その書面を遅滞なく交付したか（判断を要する事実）。 -/
  «第四条_遅滞なく交付した» : Ref «第二十九条の二の書面» → Bool
  /-- 第一項: その書面に記載した第一項各号の事項。 -/
  «記載した第四条第一項各号の事項» : Ref «第二十九条の二の書面» → «第四条».«第一項各号の事項の記載»
  /-- 第二項: その書面に記載した第二項各号の事項。 -/
  «記載した第四条第二項各号の事項» : Ref «第二十九条の二の書面» → «第四条».«第二項各号の事項の記載»
  /-- 第三項: その請求に係る割賦販売（取引）。 -/
  «弁済金の支払の請求に係る取引» : Ref «第四条第三項の弁済金の支払の請求» → Ref «取引»
  /-- 第三項: 弁済金の支払を請求する日。 -/
  «弁済金の支払を請求する日» : Ref «第四条第三項の弁済金の支払の請求» → Date
  /-- 第三項: その請求に際して交付した書面（すべてを挙げる。）。 -/
  «弁済金の支払の請求に際して交付した書面» :
    Ref «第四条第三項の弁済金の支払の請求» → List (Ref «第二十九条の二の書面»)
  /-- 第三項: その書面に記載した第三項各号の事項。 -/
  «記載した第四条第三項各号の事項» : Ref «第二十九条の二の書面» → «第四条».«第三項各号の事項の記載»
attribute [provision "4/1", term "書面" en "document (delivered for the contract)"] «割賦販売法».«第四条の事実».«第四条_契約の内容を明らかにする書面»
attribute [provision "4/1", term "遅滞なく" en "without delay"] «割賦販売法».«第四条の事実».«第四条_遅滞なく交付した»
attribute [provision "4/1", term "当該契約の内容を明らかにする" en "clarifying the contents of the contract (the matters stated in the document)"] «割賦販売法».«第四条の事実».«記載した第四条第一項各号の事項»
attribute [provision "4/2", term "当該契約の内容を明らかにする" en "clarifying the contents of the contract (the matters stated in the document)"] «割賦販売法».«第四条の事実».«記載した第四条第二項各号の事項»
attribute [provision "4/3", term "指定商品、指定権利又は指定役務に係る第二条第一項第二号に規定する割賦販売に係る弁済金の支払を請求する" en "claiming payment of repayment money under an installment sale under Article 2(1)(ii) relating to designated goods, rights or services"] «割賦販売法».«第四条の事実».«弁済金の支払の請求に係る取引»
attribute [provision "4/3", term "請求する" en "claim (the date of claiming)"] «割賦販売法».«第四条の事実».«弁済金の支払を請求する日»
attribute [provision "4/3", term "書面" en "document (delivered for the claim)"] «割賦販売法».«第四条の事実».«弁済金の支払の請求に際して交付した書面»
attribute [provision "4/3", term "次の事項を記載した" en "stating the following matters (the matters stated in the document)"] «割賦販売法».«第四条の事実».«記載した第四条第三項各号の事項»

namespace «第四条»

/-! ## 第一項 -/

/-- 第一項第一号: 商品若しくは権利の割賦販売価格又は役務の割賦提供価格。 -/
@[provision "4/1/1", term "商品若しくは権利の割賦販売価格又は役務の割賦提供価格" en "the installment sale price of goods or rights or the installment provision price of services"]
def «第一項第一号» (x : «第一項各号の事項の記載») : Prop :=
  x.«割賦販売価格又は割賦提供価格を記載した» = true

instance (x : «第一項各号の事項の記載») : Decidable («第一項第一号» x) := by
  unfold «第一項第一号»; infer_instance

/-- 第一項第二号: 賦払金（割賦販売に係る各回ごとの代金の支払分）の額。 -/
@[provision "4/1/2", term "賦払金（割賦販売に係る各回ごとの代金の支払分をいう。以下同じ。）の額" en "the amount of the installment payments (the portion of the price under the installment sale paid each time; the same applies hereinafter)"]
def «第一項第二号» (x : «第一項各号の事項の記載») : Prop :=
  x.«賦払金の額を記載した» = true

instance (x : «第一項各号の事項の記載») : Decidable («第一項第二号» x) := by
  unfold «第一項第二号»; infer_instance

/-- 第一項第三号: 賦払金の支払の時期及び方法。 -/
@[provision "4/1/3", term "賦払金の支払の時期及び方法" en "the time and method of paying the installment payments"]
def «第一項第三号» (x : «第一項各号の事項の記載») : Prop :=
  x.«賦払金の支払の時期及び方法を記載した» = true

instance (x : «第一項各号の事項の記載») : Decidable («第一項第三号» x) := by
  unfold «第一項第三号»; infer_instance

/-- 第一項第四号: 商品の引渡時期若しくは権利の移転時期又は役務の提供時期。 -/
@[provision "4/1/4", term "商品の引渡時期若しくは権利の移転時期又は役務の提供時期" en "the time of delivery of the goods, transfer of the right or provision of the services"]
def «第一項第四号» (x : «第一項各号の事項の記載») : Prop :=
  x.«引渡時期若しくは移転時期又は提供時期を記載した» = true

instance (x : «第一項各号の事項の記載») : Decidable («第一項第四号» x) := by
  unfold «第一項第四号»; infer_instance

/-- 第一項第五号: 契約の解除に関する事項。 -/
@[provision "4/1/5", term "契約の解除に関する事項" en "matters concerning cancellation of the contract"]
def «第一項第五号» (x : «第一項各号の事項の記載») : Prop :=
  x.«契約の解除に関する事項を記載した» = true

instance (x : «第一項各号の事項の記載») : Decidable («第一項第五号» x) := by
  unfold «第一項第五号»; infer_instance

/-- 第一項第六号: 所有権の移転に関する定めがあるときは、その内容。 -/
@[provision "4/1/6", term "所有権の移転に関する定めがあるときは、その内容" en "where there is a provision on the transfer of ownership, its contents"]
def «第一項第六号» (w : «割賦販売の契約の内容の事実») (t : Ref «取引») (x : «第一項各号の事項の記載») :
    Prop :=
  w.«所有権の移転に関する定めがある» t = true → x.«所有権の移転に関する定めの内容を記載した» = true

instance (w : «割賦販売の契約の内容の事実») (t : Ref «取引») (x : «第一項各号の事項の記載») :
    Decidable («第一項第六号» w t x) := by
  unfold «第一項第六号»; infer_instance

/-- 第一項第七号: 前各号に掲げるもののほか、経済産業省令・内閣府令で定める事項。 -/
@[provision "4/1/7", term "前各号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "matters specified by ordinance (Article 4(1)(vii))" status "delegated"]
def «第一項第七号» (x : «第一項各号の事項の記載») : Prop :=
  x.«第一項第七号の省令で定める事項を記載した» = true

instance (x : «第一項各号の事項の記載») : Decidable («第一項第七号» x) := by
  unfold «第一項第七号»; infer_instance

/-- 第一項: 次の事項（第一号から第七号まで）について当該契約の内容を明らかにした。 -/
@[provision "4/1", term "次の事項について当該契約の内容を明らかにする" en "clarifying the contents of the contract as to the following matters"]
def «第一項各号の事項» (w : «割賦販売の契約の内容の事実») (t : Ref «取引») (x : «第一項各号の事項の記載») :
    Prop :=
  «第一項第一号» x ∧ «第一項第二号» x ∧ «第一項第三号» x ∧ «第一項第四号» x ∧
  «第一項第五号» x ∧ «第一項第六号» w t x ∧ «第一項第七号» x

instance (w : «割賦販売の契約の内容の事実») (t : Ref «取引») (x : «第一項各号の事項の記載») :
    Decidable («第一項各号の事項» w t x) := by
  unfold «第一項各号の事項»; infer_instance

/-- 第一項: 経済産業省令・内閣府令で定めるところにより（書面を交付する）。 -/
@[provision "4/1", term "経済産業省令・内閣府令で定めるところ" en "manner specified by ordinance (Article 4(1))" status "delegated"]
def «第一項の省令で定めるところによる» (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Prop :=
  w.«経済産業省令・内閣府令で定めるところにより交付した» s = true

instance (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Decidable («第一項の省令で定めるところによる» w s) := by
  unfold «第一項の省令で定めるところによる»; infer_instance

/-- 第一項: 割賦販売業者が、第二条第一項第一号に規定する割賦販売の方法により指定商品若しくは指定
権利を販売する契約又は指定役務を提供する契約を締結したとき
（第八条の適用除外に当たる割賦販売を除く。）。 -/
@[provision "4/1", term "割賦販売業者は、第二条第一項第一号に規定する割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約を締結したときは" en "where an installment seller concludes a contract to sell designated goods or rights or to provide designated services by the method of installment sale under Article 2(1)(i)"]
def «第一項の契約を締結したとき» (w : «第四条の事実»)
    («割賦販売業者» «購入者又は役務の提供を受ける者» : Ref «民法».«人») (t : Ref «取引») : Prop :=
  w.«販売業者等» t = «割賦販売業者» ∧ w.«購入者等» t = «購入者又は役務の提供を受ける者» ∧
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  ¬ «第八条の適用除外» w.«to適用除外に係る事実» t ∧
  «割賦販売法».«第一項第一号» w.«to取引の事実» t

instance (w : «第四条の事実») (p q : Ref «民法».«人») (t : Ref «取引») :
    Decidable («第一項の契約を締結したとき» w p q t) := by
  unfold «第一項の契約を締結したとき»; infer_instance

/-- 第一項: 割賦販売業者は、第二条第一項第一号に規定する割賦販売の方法により指定商品若しくは
指定権利を販売する契約又は指定役務を提供する契約を締結したときは、遅滞なく、経済産業省令・内閣府令
で定めるところにより、次の事項について当該契約の内容を明らかにする書面を購入者又は役務の提供を
受ける者に交付しなければならない。割賦販売業者がその者に対して負う。 -/
@[provision "4/1", term "割賦販売業者は、第二条第一項第一号に規定する割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約を締結したときは、遅滞なく、経済産業省令・内閣府令で定めるところにより、次の事項について当該契約の内容を明らかにする書面を購入者又は役務の提供を受ける者に交付しなければならない" en "where an installment seller concludes a contract by the method of installment sale under Article 2(1)(i), it shall deliver without delay, in the manner specified by ordinance, a document clarifying the contents of the contract as to the following matters to the purchaser or service recipient"]
def «第一項の義務» (w : «第四条の事実») («割賦販売業者» «購入者又は役務の提供を受ける者» : Ref «民法».«人»)
    (t : Ref «取引») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一項の契約を締結したとき» w «割賦販売業者» «購入者又は役務の提供を受ける者» t then
    some { obligor := .person «割賦販売業者», owedTo := .person «購入者又は役務の提供を受ける者»,
           deadline := .withoutDelay }
  else none

/-- 第一項の義務が生じているときは、遅滞なく、各号の事項について契約の内容を明らかにする書面を
交付した。 -/
@[provision "4/1"]
def «第一項の義務を満たす» (w : «第四条の事実»)
    («割賦販売業者» «購入者又は役務の提供を受ける者» : Ref «民法».«人») (t : Ref «取引») : Prop :=
  ∀ d ∈ («第一項の義務» w «割賦販売業者» «購入者又は役務の提供を受ける者» t).toList,
    ∃ s ∈ w.«第四条_契約の内容を明らかにする書面» t,
      d.deadline.metBy (w.«書面を交付した日» s) (w.«第四条_遅滞なく交付した» s) = true ∧
      «第一項各号の事項» w.«to割賦販売の契約の内容の事実» t (w.«記載した第四条第一項各号の事項» s) ∧
      «第一項の省令で定めるところによる» w.«to第二十九条の二の書面の事実» s

instance (w : «第四条の事実») (p q : Ref «民法».«人») (t : Ref «取引») :
    Decidable («第一項の義務を満たす» w p q t) := by
  unfold «第一項の義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号: 商品若しくは権利の現金販売価格又は役務の現金提供価格。 -/
@[provision "4/2/1", term "商品若しくは権利の現金販売価格又は役務の現金提供価格" en "the cash sale price of goods or rights or the cash provision price of services"]
def «第二項第一号» (x : «第二項各号の事項の記載») : Prop :=
  x.«現金販売価格又は現金提供価格を記載した» = true

instance (x : «第二項各号の事項の記載») : Decidable («第二項第一号» x) := by
  unfold «第二項第一号»; infer_instance

/-- 第二項第二号: 弁済金の支払の方法。 -/
@[provision "4/2/2", term "弁済金の支払の方法" en "the method of paying the repayment money"]
def «第二項第二号» (x : «第二項各号の事項の記載») : Prop :=
  x.«弁済金の支払の方法を記載した» = true

instance (x : «第二項各号の事項の記載») : Decidable («第二項第二号» x) := by
  unfold «第二項第二号»; infer_instance

/-- 第二項第三号: 商品の引渡時期若しくは権利の移転時期又は役務の提供時期。 -/
@[provision "4/2/3", term "商品の引渡時期若しくは権利の移転時期又は役務の提供時期" en "the time of delivery of the goods, transfer of the right or provision of the services"]
def «第二項第三号» (x : «第二項各号の事項の記載») : Prop :=
  x.«引渡時期若しくは移転時期又は提供時期を記載した» = true

instance (x : «第二項各号の事項の記載») : Decidable («第二項第三号» x) := by
  unfold «第二項第三号»; infer_instance

/-- 第二項第四号: 契約の解除に関する事項。 -/
@[provision "4/2/4", term "契約の解除に関する事項" en "matters concerning cancellation of the contract"]
def «第二項第四号» (x : «第二項各号の事項の記載») : Prop :=
  x.«契約の解除に関する事項を記載した» = true

instance (x : «第二項各号の事項の記載») : Decidable («第二項第四号» x) := by
  unfold «第二項第四号»; infer_instance

/-- 第二項第五号: 所有権の移転に関する定めがあるときは、その内容。 -/
@[provision "4/2/5", term "所有権の移転に関する定めがあるときは、その内容" en "where there is a provision on the transfer of ownership, its contents"]
def «第二項第五号» (w : «割賦販売の契約の内容の事実») (t : Ref «取引») (x : «第二項各号の事項の記載») :
    Prop :=
  w.«所有権の移転に関する定めがある» t = true → x.«所有権の移転に関する定めの内容を記載した» = true

instance (w : «割賦販売の契約の内容の事実») (t : Ref «取引») (x : «第二項各号の事項の記載») :
    Decidable («第二項第五号» w t x) := by
  unfold «第二項第五号»; infer_instance

/-- 第二項第六号: 前各号に掲げるもののほか、経済産業省令・内閣府令で定める事項。 -/
@[provision "4/2/6", term "前各号に掲げるもののほか、経済産業省令・内閣府令で定める事項" en "matters specified by ordinance (Article 4(2)(vi))" status "delegated"]
def «第二項第六号» (x : «第二項各号の事項の記載») : Prop :=
  x.«第二項第六号の省令で定める事項を記載した» = true

instance (x : «第二項各号の事項の記載») : Decidable («第二項第六号» x) := by
  unfold «第二項第六号»; infer_instance

/-- 第二項: 次の事項（第一号から第六号まで）について当該契約の内容を明らかにした。 -/
@[provision "4/2", term "次の事項について当該契約の内容を明らかにする" en "clarifying the contents of the contract as to the following matters"]
def «第二項各号の事項» (w : «割賦販売の契約の内容の事実») (t : Ref «取引») (x : «第二項各号の事項の記載») :
    Prop :=
  «第二項第一号» x ∧ «第二項第二号» x ∧ «第二項第三号» x ∧ «第二項第四号» x ∧
  «第二項第五号» w t x ∧ «第二項第六号» x

instance (w : «割賦販売の契約の内容の事実») (t : Ref «取引») (x : «第二項各号の事項の記載») :
    Decidable («第二項各号の事項» w t x) := by
  unfold «第二項各号の事項»; infer_instance

/-- 第二項: 経済産業省令・内閣府令で定めるところにより（書面を交付する）。 -/
@[provision "4/2", term "経済産業省令・内閣府令で定めるところ" en "manner specified by ordinance (Article 4(2))" status "delegated"]
def «第二項の省令で定めるところによる» (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Prop :=
  w.«経済産業省令・内閣府令で定めるところにより交付した» s = true

instance (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Decidable («第二項の省令で定めるところによる» w s) := by
  unfold «第二項の省令で定めるところによる»; infer_instance

/-- 第二項: 割賦販売業者が、第二条第一項第二号に規定する割賦販売の方法により指定商品若しくは指定
権利を販売する契約又は指定役務を提供する契約を締結したとき
（第八条の適用除外に当たる割賦販売を除く。）。 -/
@[provision "4/2", term "割賦販売業者は、第二条第一項第二号に規定する割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約を締結したときは" en "where an installment seller concludes a contract to sell designated goods or rights or to provide designated services by the method of installment sale under Article 2(1)(ii)"]
def «第二項の契約を締結したとき» (w : «第四条の事実»)
    («割賦販売業者» «購入者又は役務の提供を受ける者» : Ref «民法».«人») (t : Ref «取引») : Prop :=
  w.«販売業者等» t = «割賦販売業者» ∧ w.«購入者等» t = «購入者又は役務の提供を受ける者» ∧
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  ¬ «第八条の適用除外» w.«to適用除外に係る事実» t ∧
  «割賦販売法».«第一項第二号» w.«to取引の事実» t

instance (w : «第四条の事実») (p q : Ref «民法».«人») (t : Ref «取引») :
    Decidable («第二項の契約を締結したとき» w p q t) := by
  unfold «第二項の契約を締結したとき»; infer_instance

/-- 第二項: 割賦販売業者は、第二条第一項第二号に規定する割賦販売の方法により指定商品若しくは
指定権利を販売する契約又は指定役務を提供する契約を締結したときは、遅滞なく、経済産業省令・内閣府令
で定めるところにより、次の事項について当該契約の内容を明らかにする書面を購入者又は役務の提供を
受ける者に交付しなければならない。割賦販売業者がその者に対して負う。 -/
@[provision "4/2", term "割賦販売業者は、第二条第一項第二号に規定する割賦販売の方法により指定商品若しくは指定権利を販売する契約又は指定役務を提供する契約を締結したときは、遅滞なく、経済産業省令・内閣府令で定めるところにより、次の事項について当該契約の内容を明らかにする書面を購入者又は役務の提供を受ける者に交付しなければならない" en "where an installment seller concludes a contract by the method of installment sale under Article 2(1)(ii), it shall deliver without delay, in the manner specified by ordinance, a document clarifying the contents of the contract as to the following matters to the purchaser or service recipient"]
def «第二項の義務» (w : «第四条の事実») («割賦販売業者» «購入者又は役務の提供を受ける者» : Ref «民法».«人»)
    (t : Ref «取引») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二項の契約を締結したとき» w «割賦販売業者» «購入者又は役務の提供を受ける者» t then
    some { obligor := .person «割賦販売業者», owedTo := .person «購入者又は役務の提供を受ける者»,
           deadline := .withoutDelay }
  else none

/-- 第二項の義務が生じているときは、遅滞なく、各号の事項について契約の内容を明らかにする書面を
交付した。 -/
@[provision "4/2"]
def «第二項の義務を満たす» (w : «第四条の事実»)
    («割賦販売業者» «購入者又は役務の提供を受ける者» : Ref «民法».«人») (t : Ref «取引») : Prop :=
  ∀ d ∈ («第二項の義務» w «割賦販売業者» «購入者又は役務の提供を受ける者» t).toList,
    ∃ s ∈ w.«第四条_契約の内容を明らかにする書面» t,
      d.deadline.metBy (w.«書面を交付した日» s) (w.«第四条_遅滞なく交付した» s) = true ∧
      «第二項各号の事項» w.«to割賦販売の契約の内容の事実» t (w.«記載した第四条第二項各号の事項» s) ∧
      «第二項の省令で定めるところによる» w.«to第二十九条の二の書面の事実» s

instance (w : «第四条の事実») (p q : Ref «民法».«人») (t : Ref «取引») :
    Decidable («第二項の義務を満たす» w p q t) := by
  unfold «第二項の義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項第一号: 弁済金を支払うべき時期。 -/
@[provision "4/3/1", term "弁済金を支払うべき時期" en "the time at which the repayment money is to be paid"]
def «第三項第一号» (x : «第三項各号の事項の記載») : Prop :=
  x.«弁済金を支払うべき時期を記載した» = true

instance (x : «第三項各号の事項の記載») : Decidable («第三項第一号» x) := by
  unfold «第三項第一号»; infer_instance

/-- 第三項第二号: 前号の時期に支払われるべき弁済金の額及びその算定根拠。 -/
@[provision "4/3/2", term "前号の時期に支払われるべき弁済金の額及びその算定根拠" en "the amount of repayment money to be paid at that time and the basis for its calculation"]
def «第三項第二号» (x : «第三項各号の事項の記載») : Prop :=
  x.«弁済金の額及びその算定根拠を記載した» = true

instance (x : «第三項各号の事項の記載») : Decidable («第三項第二号» x) := by
  unfold «第三項第二号»; infer_instance

/-- 第三項: 次の事項（第一号・第二号）を記載した。 -/
@[provision "4/3", term "次の事項を記載した" en "stating the following matters"]
def «第三項各号の事項» (w : «第四条の事実») (s : Ref «第二十九条の二の書面») : Prop :=
  «第三項第一号» (w.«記載した第四条第三項各号の事項» s) ∧ «第三項第二号» (w.«記載した第四条第三項各号の事項» s)

instance (w : «第四条の事実») (s : Ref «第二十九条の二の書面») : Decidable («第三項各号の事項» w s) := by
  unfold «第三項各号の事項»; infer_instance

/-- 第三項: 経済産業省令・内閣府令で定めるところにより（書面を交付する）。 -/
@[provision "4/3", term "経済産業省令・内閣府令で定めるところ" en "manner specified by ordinance (Article 4(3))" status "delegated"]
def «第三項の省令で定めるところによる» (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Prop :=
  w.«経済産業省令・内閣府令で定めるところにより交付した» s = true

instance (w : «第二十九条の二の書面の事実») (s : Ref «第二十九条の二の書面») :
    Decidable («第三項の省令で定めるところによる» w s) := by
  unfold «第三項の省令で定めるところによる»; infer_instance

/-- 第三項: 割賦販売業者が、指定商品、指定権利又は指定役務に係る第二条第一項第二号に規定する
割賦販売に係る弁済金の支払を請求するとき（請求に係る取引の販売業者等が割賦販売業者であり、
購入者等が購入者又は役務の提供を受ける者である。第八条の適用除外に当たる割賦販売を除く。）。 -/
@[provision "4/3", term "割賦販売業者は、指定商品、指定権利又は指定役務に係る第二条第一項第二号に規定する割賦販売に係る弁済金の支払を請求するときは" en "where an installment seller claims payment of repayment money under an installment sale under Article 2(1)(ii) relating to designated goods, rights or services"]
def «第三項の請求をするとき» (w : «第四条の事実»)
    («割賦販売業者» «購入者又は役務の提供を受ける者» : Ref «民法».«人»)
    (r : Ref «第四条第三項の弁済金の支払の請求») : Prop :=
  w.«販売業者等» (w.«弁済金の支払の請求に係る取引» r) = «割賦販売業者» ∧ w.«購入者等» (w.«弁済金の支払の請求に係る取引» r) = «購入者又は役務の提供を受ける者» ∧
  «割賦販売法».«割賦販売業者» w.«to割賦販売業者の事実» «割賦販売業者» ∧
  ¬ «第八条の適用除外» w.«to適用除外に係る事実» (w.«弁済金の支払の請求に係る取引» r) ∧
  «割賦販売法».«第一項第二号» w.«to取引の事実» (w.«弁済金の支払の請求に係る取引» r)

instance (w : «第四条の事実») (p q : Ref «民法».«人») (r : Ref «第四条第三項の弁済金の支払の請求») :
    Decidable («第三項の請求をするとき» w p q r) := by
  unfold «第三項の請求をするとき»; infer_instance

/-- 第三項: 割賦販売業者は、指定商品、指定権利又は指定役務に係る第二条第一項第二号に規定する割賦
販売に係る弁済金の支払を請求するときは、あらかじめ、経済産業省令・内閣府令で定めるところにより、
次の事項を記載した書面を購入者又は役務の提供を受ける者に交付しなければならない。割賦販売業者が
その者に対して負い、支払を請求する日までに交付する。 -/
@[provision "4/3", term "割賦販売業者は、指定商品、指定権利又は指定役務に係る第二条第一項第二号に規定する割賦販売に係る弁済金の支払を請求するときは、あらかじめ、経済産業省令・内閣府令で定めるところにより、次の事項を記載した書面を購入者又は役務の提供を受ける者に交付しなければならない" en "where an installment seller claims payment of repayment money under an installment sale under Article 2(1)(ii), it shall deliver in advance, in the manner specified by ordinance, a document stating the following matters to the purchaser or service recipient"]
def «第三項の義務» (w : «第四条の事実») («割賦販売業者» «購入者又は役務の提供を受ける者» : Ref «民法».«人»)
    (r : Ref «第四条第三項の弁済金の支払の請求») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三項の請求をするとき» w «割賦販売業者» «購入者又は役務の提供を受ける者» r then
    some { obligor := .person «割賦販売業者», owedTo := .person «購入者又は役務の提供を受ける者»,
           deadline := .inAdvanceOf (w.«弁済金の支払を請求する日» r) }
  else none

/-- 第三項の義務が生じているときは、あらかじめ、各号の事項を記載した書面を交付した。 -/
@[provision "4/3"]
def «第三項の義務を満たす» (w : «第四条の事実»)
    («割賦販売業者» «購入者又は役務の提供を受ける者» : Ref «民法».«人»)
    (r : Ref «第四条第三項の弁済金の支払の請求») : Prop :=
  ∀ d ∈ («第三項の義務» w «割賦販売業者» «購入者又は役務の提供を受ける者» r).toList,
    ∃ s ∈ w.«弁済金の支払の請求に際して交付した書面» r,
      d.deadline.metBy (w.«書面を交付した日» s) false = true ∧
      «第三項各号の事項» w s ∧
      «第三項の省令で定めるところによる» w.«to第二十九条の二の書面の事実» s

instance (w : «第四条の事実») (p q : Ref «民法».«人») (r : Ref «第四条第三項の弁済金の支払の請求») :
    Decidable («第三項の義務を満たす» w p q r) := by
  unfold «第三項の義務を満たす»; infer_instance

end «第四条»

end «割賦販売法»
