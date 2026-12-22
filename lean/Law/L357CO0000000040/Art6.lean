import Horei

/-! # 銀行法施行令 第六条 — 会社分割又は事業の譲渡若しくは譲受けで金融庁長官の認可を要しないもの

銀行法第三十条第二項（会社分割の認可）及び第三項（事業の譲渡又は譲受けの認可）が
「政令で定めるもの」として認可の対象から除くものを定める。次に掲げる業務のみに係る
会社分割又は事業の譲渡若しくは譲受けがそれに当たる。

関係による符号化（`Horei.Relation`）:
* 一の会社分割又は事業の譲渡若しくは譲受けは、同じ当事者の間でも繰り返されうるので実体
  （`«会社分割等»`）とし、それが係る業務はその実体についての事実（`«係る業務»`）として問う。
* 法第三十条（本令を import する。）は、その会社分割等を当事者（銀行その他の会社）と結ぶ事実を置き、
  同条第二項・第三項の「政令で定めるものを除く」の判断にこの定義（`«認可を要しない会社分割等»`）を
  その会社分割等について呼ぶ。
* 対象となる取引が会社分割か事業の譲渡か譲受けかは、この条の結論を左右しないので問わない。 -/

open Horei

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 第六条 -/

/-- 第六条第一項各号: 次に掲げる業務の別（閉じた列挙。各号以外の業務に係るかは
`«次に掲げる業務のみに係る»` で問う。）。 -/
@[provision "6/1", term "次に掲げる業務" en "the businesses listed below"]
inductive «業務» where
  /-- 第一号: 国、地方公共団体、会社等の金銭の収納その他金銭に係る事務の取扱い。 -/
  | «金銭に係る事務の取扱い»
  /-- 第二号: 有価証券、貴金属その他の物品の保護預り。 -/
  | «保護預り»
  /-- 第三号: 両替。 -/
  | «両替»
  deriving Repr, DecidableEq
attribute [provision "6/1/1", term "国、地方公共団体、会社等の金銭の収納その他金銭に係る事務の取扱い" en "handling of the receipt of money for the State, local governments, companies, etc. and other affairs related to money"] «銀行法施行令».«業務».«金銭に係る事務の取扱い»
attribute [provision "6/1/2", term "有価証券、貴金属その他の物品の保護預り" en "safe custody of securities, precious metals and other goods"] «銀行法施行令».«業務».«保護預り»
attribute [provision "6/1/3", term "両替" en "money exchange"] «銀行法施行令».«業務».«両替»

/-- 銀行を当事者とする一の会社分割又は事業の全部若しくは一部の譲渡若しくは譲受け
（銀行法第三十条第二項・第三項）。 -/
@[provision "6/1", term "会社分割又は事業の譲渡若しくは譲受け" en "company split or transfer or acquisition of business", entity]
structure «会社分割等» where
  deriving Repr, DecidableEq

/-- 第六条第一項の判断に必要な、会社分割又は事業の譲渡若しくは譲受けに関する事実。 -/
@[provision "6/1", situation]
structure «第六条の事実» where
  /-- その会社分割又は事業の譲渡若しくは譲受けが、次に掲げる業務のみに係るか（各号以外の
  業務にも係るものは当たらない。）。 -/
  «次に掲げる業務のみに係る» : Ref «会社分割等» → Bool
  /-- その会社分割又は事業の譲渡若しくは譲受けが係る各号の業務（`«次に掲げる業務のみに係る»`
  が成り立つときに限つて読む。）。 -/
  «係る業務» : Ref «会社分割等» → List «業務»
attribute [provision "6/1", term "次に掲げる業務のみに係る" en "relates only to the businesses listed below"] «銀行法施行令».«第六条の事実».«次に掲げる業務のみに係る»
attribute [provision "6/1", term "業務" en "the listed businesses to which it relates"] «銀行法施行令».«第六条の事実».«係る業務»

/-- 第六条第一項: 法第三十条第二項及び第三項に規定する政令で定めるものは、次に掲げる
業務（第一号から第三号まで）のみに係る会社分割又は事業の譲渡若しくは譲受けとする。
「のみに係る」ので、各号の業務にのみ係り、かつ、係る業務が一以上ある。 -/
@[provision "6/1", term "法第三十条第二項及び第三項に規定する政令で定めるものは、次に掲げる業務のみに係る会社分割又は事業の譲渡若しくは譲受けとする"
    en "what is specified by Cabinet Order under Article 30(2) and (3) of the Act is a company split or transfer or acquisition of business relating only to the businesses listed below"]
def «認可を要しない会社分割等» (w : «第六条の事実») («会社分割等» : Ref «会社分割等») : Prop :=
  w.«次に掲げる業務のみに係る» «会社分割等» = true ∧ w.«係る業務» «会社分割等» ≠ []

instance (w : «第六条の事実») (x : Ref «会社分割等») : Decidable («認可を要しない会社分割等» w x) := by
  unfold «認可を要しない会社分割等»; infer_instance

end «銀行法施行令»
