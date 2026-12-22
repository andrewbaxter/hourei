import Horei
import Law.L336AC0000000159.Art37

/-!
# 割賦販売法 第五十一条の三（罰則） — 業としてのカード等の譲受け等（第三十七条違反）の罪と刑

* 「第三十七条の規定に違反して、業として、カード等を譲り受け、又は資金の融通に関してカード等の提供を受けた」は
  第三十七条の `«第三十七条の禁止に違反する»`（業として、同条のカード等を譲り受け又は資金の融通に関して提供を受けた
  こと）を呼ぶ。
* 法定刑 `«第五十一条の三».«法定刑»` は一年以下の拘禁刑又は百万円以下の罰金（併科の定めはない）。両罰規定
  （第五十四条）は同条のモジュールがこの定義を用いる。

関係による符号化（`Horei.Relation`）:
* カード等を受ける一の行為は第三十七条の実体 `«カード等を受ける行為»` であり、その行為の事実（行為をした者、
  受けたカード等、態様、業として行つたか）は同条の状況 `«第三十七条の事実»` で問う。罪と刑の規定は状況、
  処罰される者（`«違反行為をした者»`: 当該違反行為をした者）及び行為を受け取る。処罰されるのはその行為をした者
  であり、木構造の符号化で行為の値に埋め込まれていた行為者は、行為についての事実になった。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第五十一条の三»

/-- 第一項: 第三十七条の規定に違反して、業として、カード等を譲り受け、又は資金の融通に関してカード等の提供を
受けた場合（当該違反行為をした者について罪が成立する。）。 -/
@[provision "51_3/1", term "第三十七条の規定に違反して、業として、カード等を譲り受け、又は資金の融通に関してカード等の提供を受けた場合には、当該違反行為をした者"
    en "where a person, in violation of Article 37, as a business, acquires cards etc. or receives cards etc. in connection with the provision of funds, the person who committed the violation"]
def «第一項の罪» (w : «第三十七条の事実») («違反行為をした者» : Ref «民法».«人»)
    («行為» : Ref «カード等を受ける行為») : Prop :=
  «第三十七条の禁止に違反する» w «違反行為をした者» «行為»

instance (w : «第三十七条の事実») (p : Ref «民法».«人») (x : Ref «カード等を受ける行為») :
    Decidable («第一項の罪» w p x) := by
  unfold «第一項の罪»; infer_instance

/-- 第一項の法定刑: 一年以下の拘禁刑又は百万円以下の罰金に処する。両罰規定（第五十四条）もこれによる。 -/
@[provision "51_3/1", term "一年以下の拘禁刑又は百万円以下の罰金に処する"
    en "imprisonment for not more than one year or a fine of not more than one million yen"]
def «法定刑» : Sanction := .criminal (some 12) (some 1000000) false

/-- 第一項: 当該違反行為をした者は、一年以下の拘禁刑又は百万円以下の罰金に処する。その者について罪が成立しなければ
none。 -/
@[provision "51_3/1", term "第三十七条の規定に違反して、業として、カード等を譲り受け、又は資金の融通に関してカード等の提供を受けた場合には、当該違反行為をした者は、一年以下の拘禁刑又は百万円以下の罰金に処する"
    en "where a person, in violation of Article 37, as a business, acquires cards etc. or receives cards etc. in connection with the provision of funds, the person who committed the violation is punished by imprisonment for not more than one year or a fine of not more than one million yen"]
def «第一項の刑» (w : «第三十七条の事実») («違反行為をした者» : Ref «民法».«人»)
    («行為» : Ref «カード等を受ける行為») : Option Sanction :=
  if «第一項の罪» w «違反行為をした者» «行為» then some «法定刑» else none

end «第五十一条の三»

end «割賦販売法»
