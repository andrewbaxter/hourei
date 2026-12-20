import Horei
import Law.L129AC0000000089.Persons

/-!
# 会社法 — 会社の種類と機関設計: placeholder

会社法 is not encoded yet. Other instruments use its defined terms for the kind
of company and its organs (株式会社, 公開会社, 取締役会設置会社, 監査等委員会設置会社,
指名委員会等設置会社 …) without defining them. They are declared here, where their
encoding belongs, as `status "external"` definitions over the facts of one
`«会社»`. A rule in another instrument takes a `«会社法».«会社»` (usually as a
field of its own facts, guarded by the case that the person is a company) and
calls these definitions; it never holds a "公開会社である" input of its own.

When 会社法 is encoded, `«会社»` gains the facts those definitions turn on
(the articles of incorporation, the share classes, the balance sheet) and the
bodies below become the real definitions.
-/

open Horei

namespace «会社法»

instrument "417AC0000000086" "" "法律" "会社法"

/-- 第二条第一号: 会社の種類（株式会社、合名会社、合資会社又は合同会社）。 -/
@[provision "2/1"]
inductive «会社の種類» where
  /-- 株式会社。 -/
  | «株式会社»
  /-- 合名会社。 -/
  | «合名会社»
  /-- 合資会社。 -/
  | «合資会社»
  /-- 合同会社。 -/
  | «合同会社»
  deriving Repr, DecidableEq

/-- 第二条第十一号の二・第十二号: 監査役（会）、監査等委員会又は指名委員会等の別。
株式会社はこのうち一つの体制をとる（監査等委員会設置会社及び指名委員会等設置会社は
監査役を置くことができない。第三百二十七条第四項）。 -/
@[provision "2/12"]
inductive «監査の体制» where
  /-- 監査等委員会も指名委員会等も置かない（監査役、監査役会を置き、又はいずれも置かない）。 -/
  | «監査役型»
  /-- 監査等委員会を置く。 -/
  | «監査等委員会»
  /-- 指名委員会、監査委員会及び報酬委員会を置く。 -/
  | «指名委員会等»
  deriving Repr, DecidableEq

/-- 一の会社に関する事実（会社の種類及び機関設計）。会社法が符号化されるまでは、
各定義の判断をそのまま問う。 -/
@[provision "2/1"]
structure «会社» where
  /-- 株式会社、合名会社、合資会社又は合同会社の別。 -/
  «種類» : «会社の種類»
  /-- 第二条第五号: その発行する全部又は一部の株式の内容として譲渡による当該株式の取得について
  株式会社の承認を要する旨の定款の定めを設けていない株式会社であるか。株式会社でなければ問わない。 -/
  «譲渡制限のない株式を発行している» : Bool
  /-- 第二条第六号: 最終事業年度に係る貸借対照表に資本金として計上した額が五億円以上であるか、
  又は負債の部に計上した額の合計額が二百億円以上であるか。株式会社でなければ問わない。 -/
  «資本金五億円以上又は負債二百億円以上» : Bool
  /-- 第二条第七号: 取締役会を置いているか。 -/
  «取締役会を置いている» : Bool
  /-- 第二条第八号: 会計参与を置いているか。 -/
  «会計参与を置いている» : Bool
  /-- 第二条第九号・第十号: 監査役を置いているか（監査の範囲を会計に関するものに限定する
  旨の定款の定めがあるものを除く。）。 -/
  «業務監査権限のある監査役を置いている» : Bool
  /-- 第二条第十号: 監査役会を置いているか。 -/
  «監査役会を置いている» : Bool
  /-- 第二条第十一号: 会計監査人を置いているか。 -/
  «会計監査人を置いている» : Bool
  /-- 監査等委員会、指名委員会等の別。 -/
  «監査の体制» : «監査の体制»
  deriving Repr, DecidableEq

/-- 第二条第一号: 株式会社である。 -/
@[provision "2/1", term "株式会社" en "stock company" status "external"]
def «株式会社» (c : «会社») : Prop := c.«種類» = .«株式会社»

instance (c : «会社») : Decidable («株式会社» c) := by unfold «株式会社»; infer_instance

/-- 第五百七十五条第一項: 持分会社（合名会社、合資会社又は合同会社）である。 -/
@[provision "2/1", term "持分会社" en "membership company" status "external"]
def «持分会社» (c : «会社») : Prop := c.«種類» ≠ .«株式会社»

instance (c : «会社») : Decidable («持分会社» c) := by unfold «持分会社»; infer_instance

/-- 第二条第五号: 公開会社。 -/
@[provision "2/5", term "公開会社" en "public company" status "external"]
def «公開会社» (c : «会社») : Prop := «株式会社» c ∧ c.«譲渡制限のない株式を発行している»

instance (c : «会社») : Decidable («公開会社» c) := by unfold «公開会社»; infer_instance

/-- 第二条第六号: 大会社。 -/
@[provision "2/6", term "大会社" en "large company" status "external"]
def «大会社» (c : «会社») : Prop := «株式会社» c ∧ c.«資本金五億円以上又は負債二百億円以上»

instance (c : «会社») : Decidable («大会社» c) := by unfold «大会社»; infer_instance

/-- 第二条第七号: 取締役会設置会社（取締役会を置く株式会社又はこの法律の規定により
取締役会を置かなければならない株式会社）。 -/
@[provision "2/7", term "取締役会設置会社" en "company with a board of directors" status "external"]
def «取締役会設置会社» (c : «会社») : Prop := «株式会社» c ∧ c.«取締役会を置いている»

instance (c : «会社») : Decidable («取締役会設置会社» c) := by
  unfold «取締役会設置会社»; infer_instance

/-- 第二条第八号: 会計参与設置会社。 -/
@[provision "2/8", term "会計参与設置会社" en "company with an accounting advisor" status "external"]
def «会計参与設置会社» (c : «会社») : Prop := «株式会社» c ∧ c.«会計参与を置いている»

instance (c : «会社») : Decidable («会計参与設置会社» c) := by
  unfold «会計参与設置会社»; infer_instance

/-- 第二条第九号: 監査役設置会社。 -/
@[provision "2/9", term "監査役設置会社" en "company with company auditors" status "external"]
def «監査役設置会社» (c : «会社») : Prop := «株式会社» c ∧ c.«業務監査権限のある監査役を置いている»

instance (c : «会社») : Decidable («監査役設置会社» c) := by
  unfold «監査役設置会社»; infer_instance

/-- 第二条第十号: 監査役会設置会社。 -/
@[provision "2/10", term "監査役会設置会社" en "company with a board of company auditors"
    status "external"]
def «監査役会設置会社» (c : «会社») : Prop := «株式会社» c ∧ c.«監査役会を置いている»

instance (c : «会社») : Decidable («監査役会設置会社» c) := by
  unfold «監査役会設置会社»; infer_instance

/-- 第二条第十一号: 会計監査人設置会社。 -/
@[provision "2/11", term "会計監査人設置会社" en "company with an accounting auditor"
    status "external"]
def «会計監査人設置会社» (c : «会社») : Prop := «株式会社» c ∧ c.«会計監査人を置いている»

instance (c : «会社») : Decidable («会計監査人設置会社» c) := by
  unfold «会計監査人設置会社»; infer_instance

/-- 第二条第十一号の二: 監査等委員会設置会社。 -/
@[provision "2/11_2", term "監査等委員会設置会社" en "company with an audit and supervisory committee"
    status "external"]
def «監査等委員会設置会社» (c : «会社») : Prop :=
  «株式会社» c ∧ c.«監査の体制» = .«監査等委員会»

instance (c : «会社») : Decidable («監査等委員会設置会社» c) := by
  unfold «監査等委員会設置会社»; infer_instance

/-- 第二条第十二号: 指名委員会等設置会社。 -/
@[provision "2/12", term "指名委員会等設置会社" en "company with nominating committee, etc."
    status "external"]
def «指名委員会等設置会社» (c : «会社») : Prop :=
  «株式会社» c ∧ c.«監査の体制» = .«指名委員会等»

instance (c : «会社») : Decidable («指名委員会等設置会社» c) := by
  unfold «指名委員会等設置会社»; infer_instance


/-- 会社に関する事実（人ごと）。他の法令の規律は、ある者の会社の種類及び機関設計をこの状況で問い、自らは問わない
（その状況がこれを `extends` する。）。 -/
@[provision "2/1", situation]
structure «会社の事実» where
  /-- その者（会社）の種類及び機関設計。 -/
  «会社としての事実» : Ref «民法».«人» → «会社»
  /-- その者（第二引数）がその株式会社（第一引数）の社外取締役（第二条第十五号）であるか。 -/
  «社外取締役である» : («会社» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool := fun _ _ => false

end «会社法»
