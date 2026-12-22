import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art35_18

/-!
# 割賦販売法 第三十五条の二十三（定款の必要的記載事項） — 違反した社員に対する権利の停止・制限・除名の定め

認定割賦販売協会（第三十五条の十八第二項の `«認定割賦販売協会»`）が、その定款において、この法律の規定若しくは
この法律に基づく命令若しくはこれらに基づく処分又は第三十五条の十八第二項第一号の規則に違反した社員に対し、定款で
定める社員の権利の停止若しくは制限を命じ、又は除名する旨を定める義務を符号化する。

* 一般社団法人及び一般財団法人に関する法律第十一条第一項各号に掲げる事項（同法は未符号化）と第三十五条の十八
  第一項第二号の定款の定めは、「のほか」として本条の定めと並ぶ記載事項を示すだけで、本条の義務の要件ではない。
  前者は同法の規律（未符号化）、後者は第三十五条の十八の認定の要件（`«第三十五条の十八».«第一項第二号»`）である。
* 定款に定める義務であり期限の定めはないので、継続的な義務（`.continuing`）とする。特定の者に対して負うものでは
  ない。

読み方（関係による符号化。`Horei.Relation`）:

* 協会は人（`Ref «民法».«人»`）であり、認定割賦販売協会であるかは第三十五条の十八の状況 `«認定割賦販売協会の事実»`
  で判断する。定款にその旨の定めがあるかは協会の事実として、それを拡張する状況 `«第三十五条の二十三の事実»` に置く
  （旧符号化は協会の記録を値として含む定款の記録を受け取つていた。）。義務は協会が負い、特定の者に対して負わない。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"


namespace «第三十五条の二十三»

/-- 本条の判断に必要な、協会の定款に関する事実（第三十五条の十八の事実に加えて問うもの）。 -/
@[provision "35_23/1", situation]
structure «第三十五条の二十三の事実» extends «認定割賦販売協会の事実» where
  /-- その協会が、定款において、この法律の規定若しくはこの法律に基づく命令若しくはこれらに基づく処分又は第三十五条の
  十八第二項第一号の規則に違反した社員に対し、定款で定める社員の権利の停止若しくは制限を命じ、又は除名する旨を
  定めているか。 -/
  «違反した社員に対し権利の停止若しくは制限を命じ又は除名する旨の定めがある» : Ref «民法».«人» → Bool
attribute [provision "35_23/1", term "この法律の規定若しくはこの法律に基づく命令若しくはこれらに基づく処分又は同条第二項第一号の規則に違反した社員に対し、定款で定める社員の権利の停止若しくは制限を命じ、又は除名する旨" en "to the effect that a member who has violated the provisions of this Act, orders under this Act or dispositions under them, or the rules under item (i) of paragraph (2) of that Article shall be ordered to have the member's rights specified in the articles of incorporation suspended or restricted, or shall be expelled"] «割賦販売法».«第三十五条の二十三».«第三十五条の二十三の事実».«違反した社員に対し権利の停止若しくは制限を命じ又は除名する旨の定めがある»

/-- 第一項: 認定割賦販売協会は、その定款において、この法律の規定若しくはこの法律に基づく命令若しくはこれらに基づく
処分又は第三十五条の十八第二項第一号の規則に違反した社員に対し、定款で定める社員の権利の停止若しくは制限を命じ、
又は除名する旨を定めなければならない（期限の定めのない継続的な義務。特定の者に対して負うものではない。）。 -/
@[provision "35_23/1", term "一般社団法人及び一般財団法人に関する法律（平成十八年法律第四十八号）第十一条第一項各号に掲げる事項及び第三十五条の十八第一項第二号に規定する定款の定めのほか、認定割賦販売協会は、その定款において、この法律の規定若しくはこの法律に基づく命令若しくはこれらに基づく処分又は同条第二項第一号の規則に違反した社員に対し、定款で定める社員の権利の停止若しくは制限を命じ、又は除名する旨を定めなければならない"
    en "in addition to the matters listed in the items of Article 11(1) of the Act on General Incorporated Associations and General Incorporated Foundations (Act No. 48 of 2006) and the provisions of the articles of incorporation prescribed in Article 35-18(1)(ii), a certified installment sales association shall provide in its articles of incorporation that a member who has violated the provisions of this Act, orders under this Act or dispositions under them, or the rules under item (i) of paragraph (2) of that Article shall be ordered to have the member's rights specified in the articles suspended or restricted, or shall be expelled"]
def «定款に定める義務» (w : «第三十五条の二十三の事実») («認定割賦販売協会» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«認定割賦販売協会» w.«to認定割賦販売協会の事実» «認定割賦販売協会» then
    some { obligor := .person «認定割賦販売協会», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 義務が生じているときは、定款にその旨の定めがある。 -/
@[provision "35_23/1"]
def «定款に定める義務を満たす» (w : «第三十五条の二十三の事実») («認定割賦販売協会» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («定款に定める義務» w «認定割賦販売協会»).toList,
    w.«違反した社員に対し権利の停止若しくは制限を命じ又は除名する旨の定めがある» «認定割賦販売協会» = true

instance (w : «第三十五条の二十三の事実») (p : Ref «民法».«人») : Decidable («定款に定める義務を満たす» w p) := by
  unfold «定款に定める義務を満たす»; infer_instance

end «第三十五条の二十三»

end «割賦販売法»
