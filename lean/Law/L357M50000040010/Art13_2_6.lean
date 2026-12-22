import Horei
import Law.L356AC0000000059.Art11

/-! # 銀行法施行規則 第十三条の二の六（国際協力排出削減量の取得等）

法第十一条第四号の「内閣府令で定めるもの」を、国際協力排出削減量を取得し、若しくは譲渡することを内容と
する契約の締結又はその媒介、取次ぎ若しくは代理を行う業務とする。

関係による符号化（`Horei.Relation`）:

* 一の業務は法第二条の実体 `«銀行法».«業務»`（`Ref «業務»`）であり、法第十一条第四号の文言に当たるかは
  同条の業務の事実 `«国際協力排出削減量の契約の締結等を行う業務である»`（`«第十一条の事実»`）で問う。本条の業務は
  その業務そのものである（旧符号化は業務の記録の類型を読んだ。）。
* 本条は法第十一条の委任事項 `«銀行法».«第四号の内閣府令で定めるもの»`（同じく状況と業務を受け取る。）に答える
  （`defines` 属性）。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第十三条の二の六 -/

/-- 第十三条の二の六: 法第十一条第四号に規定する内閣府令で定めるものは、国際協力排出削減量を取得し、若しくは
譲渡することを内容とする契約の締結又はその媒介、取次ぎ若しくは代理を行う業務とする。 -/
@[provision "13_2_6/1", term "法第十一条第四号に規定する内閣府令で定めるものは、国際協力排出削減量を取得し、若しくは譲渡することを内容とする契約の締結又はその媒介、取次ぎ若しくは代理を行う業務とする" en "what is specified by Cabinet Office Order under Article 11(iv) of the Act is the business of concluding, or intermediating, brokering or acting as agent for, contracts for acquiring or transferring internationally cooperative emission reductions", defines «銀行法».«第四号の内閣府令で定めるもの»]
def «第十三条の二の六_法第十一条第四号の内閣府令で定めるもの» (w : «第十一条の事実») (u : Ref «業務») : Prop :=
  w.«国際協力排出削減量の契約の締結等を行う業務である» u = true

instance (w : «第十一条の事実») (u : Ref «業務») :
    Decidable («第十三条の二の六_法第十一条第四号の内閣府令で定めるもの» w u) := by
  unfold «第十三条の二の六_法第十一条第四号の内閣府令で定めるもの»; infer_instance

end «銀行法施行規則»
