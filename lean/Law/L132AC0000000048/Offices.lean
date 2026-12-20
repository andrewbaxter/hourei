import Horei
import Law.L129AC0000000089.Persons

/-!
# 商法 — 営業所: placeholder

商法 is not encoded yet and has no pinned snapshot. Other instruments refer to a person's 営業所 (or 事務所) —
the places from which a business is carried on — as individuals: the bank's 営業所, the agent's 事務所. This module
declares the kind `«営業所»` and the shared fact of which 営業所 a person has, so every instrument refers to the
same entities. Facts about an office (its kind, its hours, what is displayed there) are declared by the provisions
that need them, as facts of `Ref «営業所»`. The article (第五百二条 / 第二十条, 営業所) has not been checked
against a snapshot.
-/

open Horei

namespace «商法»

instrument "132AC0000000048" "" "法律" "商法"

/-- 営業所又は事務所（ある者が業を営む場所）。 -/
@[provision "20", entity, term "営業所" en "business office" status "external"]
structure «営業所» where
  deriving Repr, DecidableEq

/-- 営業所の所在地（都道府県又は外国）。財務局等の管轄その他の所在地による定めは、これから定める。 -/
@[provision "20"]
inductive «所在地» where
  | «北海道»
  | «青森県»
  | «岩手県»
  | «宮城県»
  | «秋田県»
  | «山形県»
  | «福島県»
  | «茨城県»
  | «栃木県»
  | «群馬県»
  | «埼玉県»
  | «千葉県»
  | «東京都»
  | «神奈川県»
  | «新潟県»
  | «富山県»
  | «石川県»
  | «福井県»
  | «山梨県»
  | «長野県»
  | «岐阜県»
  | «静岡県»
  | «愛知県»
  | «三重県»
  | «滋賀県»
  | «京都府»
  | «大阪府»
  | «兵庫県»
  | «奈良県»
  | «和歌山県»
  | «鳥取県»
  | «島根県»
  | «岡山県»
  | «広島県»
  | «山口県»
  | «徳島県»
  | «香川県»
  | «愛媛県»
  | «高知県»
  | «福岡県»
  | «佐賀県»
  | «長崎県»
  | «熊本県»
  | «大分県»
  | «宮崎県»
  | «鹿児島県»
  | «沖縄県»
  /-- 外国（本邦外）。 -/
  | «外国»
  deriving Repr, DecidableEq

/-- 営業所に関する事実。 -/
@[provision "20", situation]
structure «営業所の事実» where
  /-- その者の営業所又は事務所（挙げたものがすべてである。）。 -/
  «置く営業所» : Ref «民法».«人» → List (Ref «営業所») := fun _ => []
  /-- その者の主たる営業所又は事務所（ないときは none）。外国法人等の「国内における主たる営業所」は各法令が定める。 -/
  «主たる営業所» : Ref «民法».«人» → Option (Ref «営業所») := fun _ => none
  /-- その営業所の所在地。 -/
  «営業所の所在地» : Ref «営業所» → «所在地» := fun _ => .«東京都»
  /-- その営業所が無人の営業所（その業務に従事する者を置かない営業所）であるか。 -/
  «無人である» : Ref «営業所» → Bool := fun _ => false


/-- その者の主たる営業所が外国にある（主たる営業所がないときは該当しない。）。 -/
@[provision "20", term "外国に主たる営業所を有する" en "has its principal place of business in a foreign country" status "external"]
def «外国に主たる営業所を有する» (w : «営業所の事実») (p : Ref «民法».«人») : Prop :=
  ∃ o ∈ (w.«主たる営業所» p).toList, w.«営業所の所在地» o = .«外国»

instance (w : «営業所の事実») (p : Ref «民法».«人») : Decidable («外国に主たる営業所を有する» w p) := by
  unfold «外国に主たる営業所を有する»; infer_instance

end «商法»
