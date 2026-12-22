import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art12_2
import Law.L356AC0000000059.Art13_4

/-! # 銀行法施行規則 第十四条の十一の四（特定預金等）

法第十三条の四に規定する内閣府令で定めるもの（金利、通貨の価格、金融商品市場における相場その他の指標に係る
変動によりその元本について損失が生ずるおそれがある預金又は定期積金等）は、次の各号に掲げるものとする。

* 第一号: 中途解約時に違約金等を支払うこととなる預金等で、違約金等を控除した金額が指標の変動により預入金額を
  下回ることとなるおそれがあるもの。違約金等を支払うこととなるかと「おそれ」の判断をそれぞれ Bool の入力とする。
  「おそれがある」は判断を要するので `status "open"` とする。
* 第二号: 外国通貨で表示される預金等。
* 第三号: その受入れを内容とする取引に金融商品取引法第二条第二十二項第三号（ロを除く。）に掲げる取引（通貨の
  売買に係るものに限る。）が付随する預金等。金融商品取引法第二条第二十二項第三号は未符号化なので PLACEHOLDER
  `«第十四条の十一の四_金融商品取引法第二条第二十二項第三号ロを除く取引»` とする。
* 「預金等」は法第十二条の二第一項の `«第十二条の二第一項の預金等»`（預金又は定期積金等）による。
* 法第十三条の四は本条の判断を `«第十三条の四の内閣府令で定める元本割れのおそれがあるもの»`
  （入力を読む委任の定義）として置いている。本条の `«第十四条の十一の四_特定預金等»` がその答えである（defines）。

読み方（関係による符号化。`Horei.Relation`）:

* 預金等は法第二条の実体（`«銀行法».«受け入れる金銭»`）であり、預金又は定期積金等であるかは同条の事実
  （`«銀行法».«金銭の受入れの事実»`）で判断する。本条の事実（違約金等を支払うこととなるか、外国通貨で表示されるか、付随する
  取引）はその金銭の事実（`«第十四条の十一の四の預金等の事実»`）とする。参照符号化は一の預金等について一つの記録を
  問うていた。
* 第三号の付随する取引は実体（`«第十四条の十一の四_付随する取引»`）であり、預金等の事実
  （`«第十四条の十一の四_受入れに付随する取引»`）が挙げる。取引が金融商品取引法の取引に当たるか、通貨の売買に係る
  かはその取引の事実である。各号の定義は状況と金銭を受け取る。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第三号: 預金等の受入れを内容とする取引に付随する一の取引。 -/
@[provision "14_11_4/1/3", term "金融商品取引法第二条第二十二項第三号（ロを除く。）に掲げる取引（通貨の売買に係るものに限る。）" en "transaction listed in Article 2(22)(iii) (excluding (b)) of the Financial Instruments and Exchange Act (limited to those relating to the purchase and sale of currency)", entity]
structure «第十四条の十一の四_付随する取引» where
  deriving Repr, DecidableEq

/-- 特定預金等であるかの判断に必要な、受け入れる金銭（預金等）とそれに付随する取引に関する事実。 -/
@[provision "14_11_4/1", situation]
structure «第十四条の十一の四の預金等の事実» extends «銀行法».«金銭の受入れの事実» where
  /-- 第一号: 預金者等が預入期間の中途で解約をした場合に違約金その他これに準ずるもの（違約金等）を支払うこととなるか。 -/
  «第十四条の十一の四_違約金等を支払うこととなる» : Ref «銀行法».«受け入れる金銭» → Bool
  /-- 第一号: 当該違約金等の額を当該解約の時における当該預金等の残高から控除した金額が、金利、通貨の価格、金融商品
  市場における相場その他の指標に係る変動により預入金額を下回ることとなるおそれがあるか（判断を要する。）。 -/
  «第十四条の十一の四_違約金等控除後の金額が指標の変動により預入金額を下回るおそれがある» :
    Ref «銀行法».«受け入れる金銭» → Bool
  /-- 第二号: 外国通貨で表示されるか。 -/
  «第十四条の十一の四_外国通貨で表示される» : Ref «銀行法».«受け入れる金銭» → Bool
  /-- 第三号: その受入れを内容とする取引に付随する取引（すべてを挙げる。）。 -/
  «第十四条の十一の四_受入れに付随する取引» :
    Ref «銀行法».«受け入れる金銭» → List (Ref «第十四条の十一の四_付随する取引»)
  /-- 第三号: 金融商品取引法第二条第二十二項第三号（ロを除く。）に掲げる取引（当事者の一方の意思表示により当事者
  間において金融商品の売買（同項第一号に掲げる取引を除く。）を成立させることができる権利を相手方が当事者の一方に
  付与し、当事者の一方がこれに対して対価を支払うことを約する取引）に該当するか（同法は未符号化）。 -/
  «第十四条の十一の四_金融商品取引法第二条第二十二項第三号ロを除く取引に該当する» :
    Ref «第十四条の十一の四_付随する取引» → Bool
  /-- 第三号: 当該取引が通貨の売買に係るものであるか。 -/
  «第十四条の十一の四_通貨の売買に係る» : Ref «第十四条の十一の四_付随する取引» → Bool
attribute [provision "14_11_4/1/1", term "預金者等が預入期間の中途で解約をした場合に違約金その他これに準ずるもの（以下この号において「違約金等」という。）を支払うこととなる" en "a penalty or the like (penalty, etc.) becomes payable when the depositor cancels before the end of the deposit period"] «銀行法施行規則».«第十四条の十一の四の預金等の事実».«第十四条の十一の四_違約金等を支払うこととなる»
attribute [provision "14_11_4/1/1", term "当該違約金等の額を当該解約の時における当該預金等の残高から控除した金額が、金利、通貨の価格、金融商品市場における相場その他の指標に係る変動により預入金額を下回ることとなるおそれがある" en "the amount after deducting the penalty, etc. from the balance at cancellation risks falling below the deposited amount due to fluctuations in interest rates, currency values, market prices or other indicators"] «銀行法施行規則».«第十四条の十一の四の預金等の事実».«第十四条の十一の四_違約金等控除後の金額が指標の変動により預入金額を下回るおそれがある»
attribute [provision "14_11_4/1/2", term "外国通貨で表示される" en "is denominated in a foreign currency"] «銀行法施行規則».«第十四条の十一の四の預金等の事実».«第十四条の十一の四_外国通貨で表示される»
attribute [provision "14_11_4/1/3", term "金融商品取引法第二条第二十二項第三号（ロを除く。）に掲げる取引" en "is a transaction listed in Article 2(22)(iii) (excluding (b)) of the Financial Instruments and Exchange Act"] «銀行法施行規則».«第十四条の十一の四の預金等の事実».«第十四条の十一の四_金融商品取引法第二条第二十二項第三号ロを除く取引に該当する»
attribute [provision "14_11_4/1/3", term "その受入れを内容とする取引に金融商品取引法第二条第二十二項第三号（ロを除く。）に掲げる取引（通貨の売買に係るものに限る。）が付随する" en "its acceptance transaction is accompanied by a transaction listed in Article 2(22)(iii) (excluding (b)) of the Financial Instruments and Exchange Act (limited to those relating to the purchase and sale of currency)"] «銀行法施行規則».«第十四条の十一の四の預金等の事実».«第十四条の十一の四_受入れに付随する取引»
attribute [provision "14_11_4/1/3", term "通貨の売買に係る" en "relates to the purchase and sale of currency"] «銀行法施行規則».«第十四条の十一の四の預金等の事実».«第十四条の十一の四_通貨の売買に係る»

/-! ## 各号 -/

/-- 第一号: 違約金等の額を解約の時における預金等の残高から控除した金額が、金利、通貨の価格、金融商品市場における
相場その他の指標に係る変動により預入金額を下回ることとなるおそれがある（判断を要する。）。 -/
@[provision "14_11_4/1/1", term "当該違約金等の額を当該解約の時における当該預金等の残高から控除した金額が、金利、通貨の価格、金融商品市場における相場その他の指標に係る変動により預入金額を下回ることとなるおそれがある"
    en "the amount after deducting the penalty, etc. risks falling below the deposited amount due to fluctuations in indicators" status "open"]
def «第十四条の十一の四_預入金額を下回ることとなるおそれ» (w : «第十四条の十一の四の預金等の事実»)
    (r : Ref «銀行法».«受け入れる金銭») : Prop :=
  w.«第十四条の十一の四_違約金等控除後の金額が指標の変動により預入金額を下回るおそれがある» r = true

instance (w : «第十四条の十一の四の預金等の事実») (r : Ref «銀行法».«受け入れる金銭») :
    Decidable («第十四条の十一の四_預入金額を下回ることとなるおそれ» w r) := by
  unfold «第十四条の十一の四_預入金額を下回ることとなるおそれ»; infer_instance

/-- 第一号: 預金者等が預入期間の中途で解約をした場合に違約金等を支払うこととなる預金等であつて、当該違約金等の額
を当該解約の時における当該預金等の残高から控除した金額が、指標に係る変動により預入金額を下回ることとなるおそれが
あるもの。 -/
@[provision "14_11_4/1/1", term "預金者等が預入期間の中途で解約をした場合に違約金その他これに準ずるもの（以下この号において「違約金等」という。）を支払うこととなる預金等であつて、当該違約金等の額を当該解約の時における当該預金等の残高から控除した金額が、金利、通貨の価格、金融商品市場における相場その他の指標に係る変動により預入金額を下回ることとなるおそれがあるもの" en "deposits, etc. for which a penalty, etc. becomes payable on cancellation before the end of the deposit period and the amount after deducting it from the balance at cancellation risks falling below the deposited amount due to fluctuations in interest rates, currency values, market prices or other indicators"]
def «第十四条の十一の四第一号» (w : «第十四条の十一の四の預金等の事実») (r : Ref «銀行法».«受け入れる金銭») :
    Prop :=
  w.«第十四条の十一の四_違約金等を支払うこととなる» r = true ∧
  «第十四条の十一の四_預入金額を下回ることとなるおそれ» w r

instance (w : «第十四条の十一の四の預金等の事実») (r : Ref «銀行法».«受け入れる金銭») :
    Decidable («第十四条の十一の四第一号» w r) := by
  unfold «第十四条の十一の四第一号»; infer_instance

/-- 第二号: 預金等のうち、外国通貨で表示されるもの。 -/
@[provision "14_11_4/1/2", term "預金等のうち、外国通貨で表示されるもの" en "deposits, etc. denominated in a foreign currency"]
def «第十四条の十一の四第二号» (w : «第十四条の十一の四の預金等の事実») (r : Ref «銀行法».«受け入れる金銭») :
    Prop :=
  w.«第十四条の十一の四_外国通貨で表示される» r = true

instance (w : «第十四条の十一の四の預金等の事実») (r : Ref «銀行法».«受け入れる金銭») :
    Decidable («第十四条の十一の四第二号» w r) := by
  unfold «第十四条の十一の四第二号»; infer_instance

-- PLACEHOLDER 323AC0000000025:2/22/3 «第十四条の十一の四_金融商品取引法第二条第二十二項第三号ロを除く取引»
/-- 第三号: 金融商品取引法第二条第二十二項第三号（ロを除く。）に掲げる取引（同号イ: 金融商品の売買を成立させる
ことができる権利の付与と対価の支払を約する店頭の取引）。同法が符号化されるまでは、該当するかを入力とする。 -/
@[provision "14_11_4/1/3", term "金融商品取引法第二条第二十二項第三号（ロを除く。）に掲げる取引" en "transaction listed in Article 2(22)(iii) (excluding (b)) of the Financial Instruments and Exchange Act"]
def «第十四条の十一の四_金融商品取引法第二条第二十二項第三号ロを除く取引»
    (w : «第十四条の十一の四の預金等の事実») (t : Ref «第十四条の十一の四_付随する取引») : Prop :=
  w.«第十四条の十一の四_金融商品取引法第二条第二十二項第三号ロを除く取引に該当する» t = true

instance (w : «第十四条の十一の四の預金等の事実») (t : Ref «第十四条の十一の四_付随する取引») :
    Decidable («第十四条の十一の四_金融商品取引法第二条第二十二項第三号ロを除く取引» w t) := by
  unfold «第十四条の十一の四_金融商品取引法第二条第二十二項第三号ロを除く取引»; infer_instance

/-- 第三号: 預金等のうち、その受入れを内容とする取引に金融商品取引法第二条第二十二項第三号（ロを除く。）に掲げる
取引（通貨の売買に係るものに限る。）が付随するもの。 -/
@[provision "14_11_4/1/3", term "預金等のうち、その受入れを内容とする取引に金融商品取引法第二条第二十二項第三号（ロを除く。）に掲げる取引（通貨の売買に係るものに限る。）が付随するもの" en "deposits, etc. whose acceptance transaction is accompanied by a transaction listed in Article 2(22)(iii) (excluding (b)) of the Financial Instruments and Exchange Act (limited to those relating to the purchase and sale of currency)"]
def «第十四条の十一の四第三号» (w : «第十四条の十一の四の預金等の事実») (r : Ref «銀行法».«受け入れる金銭») :
    Prop :=
  ∃ t ∈ w.«第十四条の十一の四_受入れに付随する取引» r,
    «第十四条の十一の四_金融商品取引法第二条第二十二項第三号ロを除く取引» w t ∧
    w.«第十四条の十一の四_通貨の売買に係る» t = true

instance (w : «第十四条の十一の四の預金等の事実») (r : Ref «銀行法».«受け入れる金銭») :
    Decidable («第十四条の十一の四第三号» w r) := by
  unfold «第十四条の十一の四第三号»; infer_instance

/-! ## 柱書 -/

/-- 第一項: 法第十三条の四に規定する内閣府令で定めるもの（元本について損失が生ずるおそれがある預金又は定期積金等）
は、預金等であつて次の各号に掲げるものとする。 -/
@[provision "14_11_4/1", term "法第十三条の四に規定する内閣府令で定めるものは、次に掲げるものとする" en "what is specified by Cabinet Office Ordinance under Article 13-4 of the Act is the following", defines «銀行法».«第十三条の四の内閣府令で定める元本割れのおそれがあるもの»]
def «第十四条の十一の四_特定預金等» (w : «第十四条の十一の四の預金等の事実») (r : Ref «銀行法».«受け入れる金銭») :
    Prop :=
  «第十二条の二第一項の預金等» w.«to金銭の受入れの事実» r ∧
  («第十四条の十一の四第一号» w r ∨ «第十四条の十一の四第二号» w r ∨ «第十四条の十一の四第三号» w r)

instance (w : «第十四条の十一の四の預金等の事実») (r : Ref «銀行法».«受け入れる金銭») :
    Decidable («第十四条の十一の四_特定預金等» w r) := by
  unfold «第十四条の十一の四_特定預金等»; infer_instance

end «銀行法施行規則»
