import Horei

/-! # 銀行法施行令 第二条（法第四条第三項の審査を要しない場合）

銀行法第四条第三項ただし書の「政令で定める場合」（外国銀行等を株主とする者の免許申請に
おける相互主義の審査を要しない場合）を定める。同項本文の審査が我が国が締結した条約その他の
国際約束の誠実な履行を妨げることとなる場合がそれに当たる。

関係による符号化（`Horei.Relation`）:
* 法第四条第三項本文の審査は、免許の申請ごと、その申請者を株主とする外国銀行等ごとに行われ、同じ当事者の
  間で繰り返されうるので、それ自体を実体（`«法第四条第三項の審査»`）とする。審査が国際約束の誠実な履行を
  妨げることとなるかは、その審査についての事実として問う（判断を要する事項）。
* 法第四条（本令を import する。）は、免許の申請とその審査とを結ぶ事実を置き、同項ただし書の判断に
  この定義（`«法第四条第三項の審査を要しない場合»`）をその審査について呼ぶ。 -/

open Horei

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 第二条 -/

/-- 第二条: 銀行法第四条第三項本文の規定による一の審査（外国銀行等の主たる営業所が所在する国において、
銀行に対し、この法律による取扱いと実質的に同等な取扱いが行われると認められるかどうかの審査）。 -/
@[provision "2/1", term "同項本文の規定による審査" en "examination under the main clause of that paragraph", entity]
structure «法第四条第三項の審査» where
  deriving Repr, DecidableEq

/-- 第二条の判断に必要な、法第四条第三項本文の審査に関する事実。 -/
@[provision "2/1", situation]
structure «第二条の審査の事実» where
  /-- 同項本文の規定によるその審査が、我が国が締結した条約その他の国際約束の誠実な履行を
  妨げることとなるか（判断を要する事項）。 -/
  «審査が国際約束の誠実な履行を妨げることとなる» : Ref «法第四条第三項の審査» → Bool
attribute [provision "2/1", term "我が国が締結した条約その他の国際約束の誠実な履行を妨げることとなる" en "would impede the faithful performance of treaties and other international commitments concluded by Japan"] «銀行法施行令».«第二条の審査の事実».«審査が国際約束の誠実な履行を妨げることとなる»

/-- 第二条: 同項本文の規定による審査が、我が国が締結した条約その他の国際約束の誠実な履行を
妨げることとなる（判断を要する事項）。 -/
@[provision "2/1", term "我が国が締結した条約その他の国際約束の誠実な履行を妨げることとなる"
    en "would impede the faithful performance of treaties and other international commitments concluded by Japan"
    status "open"]
def «国際約束の誠実な履行を妨げる» (w : «第二条の審査の事実»)
    («審査» : Ref «法第四条第三項の審査») : Prop :=
  w.«審査が国際約束の誠実な履行を妨げることとなる» «審査» = true

instance (w : «第二条の審査の事実») (k : Ref «法第四条第三項の審査») :
    Decidable («国際約束の誠実な履行を妨げる» w k) := by
  unfold «国際約束の誠実な履行を妨げる»; infer_instance

/-- 第二条: 法第四条第三項ただし書に規定する政令で定める場合は、同項本文の規定による審査が、
我が国が締結した条約その他の国際約束の誠実な履行を妨げることとなる場合とする。 -/
@[provision "2/1", term "法第四条第三項ただし書に規定する政令で定める場合は、同項本文の規定による審査が、我が国が締結した条約その他の国際約束の誠実な履行を妨げることとなる場合とする"
    en "the cases specified by Cabinet Order under the proviso to Article 4(3) of the Act are cases where the examination under the main clause of that paragraph would impede the faithful performance of treaties and other international commitments concluded by Japan"]
def «法第四条第三項の審査を要しない場合» (w : «第二条の審査の事実»)
    («審査» : Ref «法第四条第三項の審査») : Prop :=
  «国際約束の誠実な履行を妨げる» w «審査»

instance (w : «第二条の審査の事実») (k : Ref «法第四条第三項の審査») :
    Decidable («法第四条第三項の審査を要しない場合» w k) := by
  unfold «法第四条第三項の審査を要しない場合»; infer_instance

end «銀行法施行令»
