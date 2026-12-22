import Horei
import Law.L129AC0000000089.Persons
import Law.L322AC0000000005.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art10
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の二（外国銀行代理業務に係る認可等）

第一項（所属外国銀行ごとの外国銀行代理業務の認可）、第二項（外国銀行グループごとの認可）、第三項（子会社
である外国銀行その他の内閣府令で定める外国銀行を所属外国銀行とする場合の第一項の適用除外と事前届出）を
符号化する。

* 第二項の外国銀行グループ（外国銀行及びその子会社である外国銀行その他の内閣府令で定める者の集団）は、
  その中心となる外国銀行と、内閣府令で定める者（委任事項）で定まる。
* 第三項の「当該銀行の子会社である外国銀行その他の内閣府令で定める外国銀行」は、子会社である外国銀行を例示
  とする内閣府令で定める外国銀行（委任事項。施行規則第三十四条の二の二第一項が定める。）とする。
* 第一項の認可及び第三項の届出は「あらかじめ」の義務（`.inAdvanceOf` 外国銀行代理業務を営もうとする日）
  とし、「内閣府令で定めるところにより」したかは委任事項の入力とする。第二項の認可は、営もうとする日
  までに受けていれば第一項の認可に代わる（「前項の規定にかかわらず」）。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行と外国銀行は人（`Ref «民法».«人»`）であり、銀行であるかは第二条の `«銀行»`、外国銀行であるかは第十条の
  `«外国銀行»`、子会社であるかは第二条第八項の `«子会社»` でその人について判断する。
* 銀行が営もうとする一の外国銀行代理業務は第二条第二十五項の実体 `«業務»` であり、それを営む者は第二条の
  `«業務を営む者»`、外国銀行代理業務（第十条第二項第八号の二に掲げる業務）であるかは第十条の
  `«第二項第八号の二の業務»` で判断する。状況 `«第五十二条の二の外国銀行代理業務の事実»` は第十条の
  `«第十条の事実»`、第二条の `«銀行業務等の事実»`・`«子会社の事実»` と第五十九条の `«権限の委任の事実»` を拡張する。
* 「所属外国銀行」（外国銀行代理業務の委託を受ける旨の契約の相手方である外国銀行）は、その業務により代理又は
  媒介をする業務を営む外国銀行（第十条の `«代理又は媒介に係る業務を営む者»`）とする。外国銀行の業務の代理又は
  媒介の委託をするのはその業務を営む外国銀行であり、旧符号化のように契約の相手方を別に問うと、業務の本人と
  食い違う入力ができてしまう（旧符号化は業務の本人を記録に持てず、相手方を別に問うていた。）。
* 認可・届出は銀行と所属外国銀行の組ごとの事実であり（「所属外国銀行ごとに」）、同じ外国銀行を所属外国銀行と
  する複数の外国銀行代理業務に共通する。外国銀行グループは実体（`«第五十二条の二第二項の外国銀行グループ»`）で
  あり、中心となる外国銀行と内閣府令で定める者はグループの事実、銀行が認可を受けたグループとその日は銀行の
  事実である（旧符号化はグループを番号の記録として持っていた。）。グループの中心となる外国銀行の子会社は、
  旧符号化では銀行の関係者の一覧から探したが、第二条の議決権の保有の事実で判断する。
* 第一項の認可と第三項の届出の義務は、銀行が、その認可又は届出の受理の権限
  （`«第五十二条の二第一項の認可の権限»`・`«第五十二条の二第三項の届出の受理の権限»`）を行う行政機関（第五十九条の
  `«権限を行う行政機関»`）に対して負う（旧符号化は `Option Deadline` を返していた。）。
-/

-- lint: allow party 52_2/3 「当該銀行」は同項前段の「銀行が」の銀行を指し（第三十七条の「事項に係る銀行」ではない。）、その銀行であることは «第五十二条の二_銀行が外国銀行代理業務を営もうとする» が «銀行法».«銀行» で確かめている。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 実体と事実 -/

/-- 第二項: 外国銀行グループ（外国銀行及びその子会社である外国銀行その他の内閣府令で定める者の集団）。 -/
@[provision "52_2/2", term "外国銀行グループ（外国銀行及びその子会社である外国銀行その他の内閣府令で定める者の集団をいう"
    en "foreign bank group (meaning a group of a foreign bank, its subsidiary foreign banks and other persons specified by Cabinet Office Ordinance)", entity]
structure «第五十二条の二第二項の外国銀行グループ» where
  deriving Repr, DecidableEq

/-- 第五十二条の二の判断に必要な、銀行が営もうとする外国銀行代理業務と、その認可・届出及び外国銀行グループに
関する事実。 -/
@[provision "52_2", situation]
structure «第五十二条の二の外国銀行代理業務の事実» extends «第十条の事実», «銀行業務等の事実», «子会社の事実»,
    «権限の委任の事実» where
  /-- その外国銀行代理業務を営もうとする日。 -/
  «外国銀行代理業務を営もうとする日» : Ref «業務» → Date
  /-- 第一項: 銀行がその所属外国銀行について内閣総理大臣の認可を受けた日（受けていなければ none）。 -/
  «第五十二条の二第一項の認可を受けた日» : («銀行» : Ref «民法».«人») → («所属外国銀行» : Ref «民法».«人») →
    Option Date
  /-- 第一項: その認可を内閣府令で定めるところにより受けたか（委任事項）。 -/
  «第五十二条の二第一項の認可を内閣府令で定めるところにより受けた» : («銀行» : Ref «民法».«人») →
    («所属外国銀行» : Ref «民法».«人») → Bool
  /-- 第二項: 銀行が認可を受けた外国銀行グループ（すべてを挙げる。受けていなければ空）。 -/
  «第五十二条の二第二項の認可を受けた外国銀行グループ» : Ref «民法».«人» → List (Ref «第五十二条の二第二項の外国銀行グループ»)
  /-- 第二項: 銀行がその外国銀行グループについて内閣総理大臣の認可を受けた日。 -/
  «外国銀行グループについて認可を受けた日» : («銀行» : Ref «民法».«人») →
    («外国銀行グループ» : Ref «第五十二条の二第二項の外国銀行グループ») → Date
  /-- 第二項: 外国銀行グループの中心となる外国銀行（その子会社である外国銀行とともに集団をなす外国銀行）。 -/
  «外国銀行グループの中心となる外国銀行» : Ref «第五十二条の二第二項の外国銀行グループ» → Ref «民法».«人»
  /-- 第二項: その者が外国銀行グループに属する者として内閣府令で定める者に該当するか（委任事項）。 -/
  «外国銀行グループに属する内閣府令で定める者に該当する» :
    («外国銀行グループ» : Ref «第五十二条の二第二項の外国銀行グループ») → («者» : Ref «民法».«人») → Bool
  /-- 第三項: その外国銀行が、銀行にとつて内閣府令で定める外国銀行（当該銀行の子会社である外国銀行を例示とし、
  範囲は内閣府令で定める。）に該当するか（委任事項）。 -/
  «第五十二条の二第三項の内閣府令で定める外国銀行に該当する» : («銀行» : Ref «民法».«人») →
    («外国銀行» : Ref «民法».«人») → Bool
  /-- 第三項: 銀行がその所属外国銀行について内閣総理大臣に届け出た日（届け出ていなければ none）。 -/
  «第五十二条の二第三項の届出をした日» : («銀行» : Ref «民法».«人») → («所属外国銀行» : Ref «民法».«人») →
    Option Date
  /-- 第三項: その届出を内閣府令で定めるところによりしたか（委任事項）。 -/
  «第五十二条の二第三項の届出を内閣府令で定めるところによりした» : («銀行» : Ref «民法».«人») →
    («所属外国銀行» : Ref «民法».«人») → Bool
attribute [provision "52_2/3", term "外国銀行代理業務を営もうとするとき" en "when it intends to conduct foreign bank agency services (the date)"] «銀行法».«第五十二条の二の外国銀行代理業務の事実».«外国銀行代理業務を営もうとする日»
attribute [provision "52_2/1", term "内閣総理大臣の認可を受け" en "receive the authorization of the Prime Minister (the date)"] «銀行法».«第五十二条の二の外国銀行代理業務の事実».«第五十二条の二第一項の認可を受けた日»
attribute [provision "52_2/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Ordinance (whether the authorization complied)" status "delegated"] «銀行法».«第五十二条の二の外国銀行代理業務の事実».«第五十二条の二第一項の認可を内閣府令で定めるところにより受けた»
attribute [provision "52_2/2", term "外国銀行グループ（外国銀行及びその子会社である外国銀行その他の内閣府令で定める者の集団をいう。）ごとに、認可を受け" en "receive authorization for each foreign bank group (the groups authorized)"] «銀行法».«第五十二条の二の外国銀行代理業務の事実».«第五十二条の二第二項の認可を受けた外国銀行グループ»
attribute [provision "52_2/2", term "認可を受け" en "receive authorization (the date, for the foreign bank group)"] «銀行法».«第五十二条の二の外国銀行代理業務の事実».«外国銀行グループについて認可を受けた日»
attribute [provision "52_2/2", term "外国銀行" context "（外国銀行及び" en "foreign bank (at the core of the foreign bank group)"] «銀行法».«第五十二条の二の外国銀行代理業務の事実».«外国銀行グループの中心となる外国銀行»
attribute [provision "52_2/2", term "内閣府令で定める者" en "persons specified by Cabinet Office Ordinance (whether the person is one, for the group)" status "delegated"] «銀行法».«第五十二条の二の外国銀行代理業務の事実».«外国銀行グループに属する内閣府令で定める者に該当する»
attribute [provision "52_2/3", term "当該銀行の子会社である外国銀行その他の内閣府令で定める外国銀行" en "a foreign bank that is a subsidiary of the bank or other foreign bank specified by Cabinet Office Ordinance (whether it is one)" status "delegated"] «銀行法».«第五十二条の二の外国銀行代理業務の事実».«第五十二条の二第三項の内閣府令で定める外国銀行に該当する»
attribute [provision "52_2/3", term "内閣総理大臣に届け出" en "notify the Prime Minister (the date)"] «銀行法».«第五十二条の二の外国銀行代理業務の事実».«第五十二条の二第三項の届出をした日»
attribute [provision "52_2/3", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Ordinance (whether the notification complied)" status "delegated"] «銀行法».«第五十二条の二の外国銀行代理業務の事実».«第五十二条の二第三項の届出を内閣府令で定めるところによりした»

/-! ## 権限 -/

/-- 第一項: 所属外国銀行ごとの外国銀行代理業務の認可をする権限。 -/
@[provision "52_2/1", term "認可"
    en "authority to authorize foreign bank agency services for each principal foreign bank"]
def «第五十二条の二第一項の認可の権限» : Ref «権限» := named% "銀行法第五十二条の二第一項の認可"

/-- 第二項: 外国銀行グループごとの外国銀行代理業務の認可をする権限。 -/
@[provision "52_2/2", term "認可"
    en "authority to authorize foreign bank agency services for each foreign bank group"]
def «第五十二条の二第二項の認可の権限» : Ref «権限» := named% "銀行法第五十二条の二第二項の認可"

/-- 第三項: 外国銀行代理業務の届出を受ける権限。 -/
@[provision "52_2/3", term "届け出"
    en "notify (authority to receive the notification of foreign bank agency services)"]
def «第五十二条の二第三項の届出の受理の権限» : Ref «権限» := named% "銀行法第五十二条の二第三項の届出の受理"

/-! ## 第一項 -/

/-- 第一項: 「外国銀行代理業務」とは、第十条第二項第八号の二に掲げる業務（外国銀行の業務の代理又は媒介
（内閣府令で定めるものに限る。））をいう。 -/
@[provision "52_2/1", term "第十条第二項第八号の二に掲げる業務（次条第二号から第四号までを除き、以下「外国銀行代理業務」という"
    en "the services listed in Article 10(2)(viii-2) (hereinafter \"foreign bank agency services\", except in items (ii) to (iv) of the following Article)"]
def «第五十二条の二の外国銀行代理業務» (w : «第十条の事実») (u : Ref «業務») : Prop := «第二項第八号の二の業務» w u

instance (w : «第十条の事実») (u : Ref «業務») : Decidable («第五十二条の二の外国銀行代理業務» w u) := by
  unfold «第五十二条の二の外国銀行代理業務»; infer_instance

/-- 第一項: 銀行が業務 u（外国銀行代理業務）を営もうとする（その業務を営む者が当該銀行である。）。 -/
@[provision "52_2/1", term "銀行は、第十条第二項第八号の二に掲げる業務（次条第二号から第四号までを除き、以下「外国銀行代理業務」という。）を営もうとする"
    en "a bank intends to conduct the services listed in Article 10(2)(viii-2) (foreign bank agency services)"]
def «第五十二条の二_銀行が外国銀行代理業務を営もうとする» (w : «第五十二条の二の外国銀行代理業務の事実»)
    («銀行» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ w.«業務を営む者» u = «銀行» ∧
    «第五十二条の二の外国銀行代理業務» w.«to第十条の事実» u

instance (w : «第五十二条の二の外国銀行代理業務の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第五十二条の二_銀行が外国銀行代理業務を営もうとする» w b u) := by
  unfold «第五十二条の二_銀行が外国銀行代理業務を営もうとする»; infer_instance

/-- 第一項: 「所属外国銀行」とは、外国銀行代理業務の委託を受ける旨の契約の相手方である外国銀行をいう。
c が外国銀行代理業務 u に係る所属外国銀行である（u により代理又は媒介をする業務を営む外国銀行であり、その
外国銀行が u の委託をする。）。 -/
@[provision "52_2/1", term "当該外国銀行代理業務の委託を受ける旨の契約の相手方である外国銀行（次条第二号から第四号までを除き、以下「所属外国銀行」という"
    en "the foreign bank that is the counterparty to the contract under which the bank is entrusted with the foreign bank agency services (hereinafter \"principal foreign bank\")"]
def «第五十二条の二の所属外国銀行» (w : «第十条の事実») (u : Ref «業務») (c : Ref «民法».«人») : Prop :=
  «第五十二条の二の外国銀行代理業務» w u ∧ w.«代理又は媒介に係る業務を営む者» u = c

instance (w : «第十条の事実») (u : Ref «業務») (c : Ref «民法».«人») :
    Decidable («第五十二条の二の所属外国銀行» w u c) := by
  unfold «第五十二条の二の所属外国銀行»; infer_instance

/-! ## 第二項 -/

/-- 第二項括弧書: 外国銀行グループに属する者として内閣府令で定める者（委任事項）。 -/
@[provision "52_2/2", term "内閣府令で定める者" en "persons specified by Cabinet Office Ordinance as members of a foreign bank group" status "delegated"]
def «第五十二条の二の外国銀行グループに属する内閣府令で定める者» (w : «第五十二条の二の外国銀行代理業務の事実»)
    (g : Ref «第五十二条の二第二項の外国銀行グループ») (c : Ref «民法».«人») : Prop :=
  w.«外国銀行グループに属する内閣府令で定める者に該当する» g c = true

instance (w : «第五十二条の二の外国銀行代理業務の事実») (g : Ref «第五十二条の二第二項の外国銀行グループ»)
    (c : Ref «民法».«人») : Decidable («第五十二条の二の外国銀行グループに属する内閣府令で定める者» w g c) := by
  unfold «第五十二条の二の外国銀行グループに属する内閣府令で定める者»; infer_instance

/-- 第二項: c が外国銀行グループ g（外国銀行及びその子会社である外国銀行その他の内閣府令で定める者の集団）に
属する（中心となる外国銀行自身、その子会社である外国銀行、又は内閣府令で定める者）。 -/
@[provision "52_2/2", term "外国銀行及びその子会社である外国銀行その他の内閣府令で定める者"
    en "a foreign bank, its subsidiary foreign banks and other persons specified by Cabinet Office Ordinance (members of the foreign bank group)"]
def «第五十二条の二の外国銀行グループに属する» (w : «第五十二条の二の外国銀行代理業務の事実»)
    (g : Ref «第五十二条の二第二項の外国銀行グループ») (c : Ref «民法».«人») : Prop :=
  («外国銀行» w.«to第十条の事実» (w.«外国銀行グループの中心となる外国銀行» g) ∧
      (c = w.«外国銀行グループの中心となる外国銀行» g ∨
        («子会社» w.«to子会社の事実» (w.«外国銀行グループの中心となる外国銀行» g) c ∧
          «外国銀行» w.«to第十条の事実» c))) ∨
    «第五十二条の二の外国銀行グループに属する内閣府令で定める者» w g c

instance (w : «第五十二条の二の外国銀行代理業務の事実») (g : Ref «第五十二条の二第二項の外国銀行グループ»)
    (c : Ref «民法».«人») : Decidable («第五十二条の二の外国銀行グループに属する» w g c) := by
  unfold «第五十二条の二の外国銀行グループに属する»; infer_instance

/-- 第二項: 前項の規定にかかわらず、銀行は、外国銀行グループごとに、認可を受けて当該外国銀行グループに
属する外国銀行を所属外国銀行とする外国銀行代理業務を営むことができる（営もうとする日までに、業務 u の
所属外国銀行が属するグループについて認可を受けている。）。 -/
@[provision "52_2/2", term "前項の規定にかかわらず、銀行は、外国銀行グループ（外国銀行及びその子会社である外国銀行その他の内閣府令で定める者の集団をいう。）ごとに、認可を受けて当該外国銀行グループに属する外国銀行を所属外国銀行とする外国銀行代理業務を営むことができる"
    en "notwithstanding the preceding paragraph, a bank may, upon authorization for each foreign bank group, conduct foreign bank agency services whose principal foreign banks are foreign banks belonging to that group"]
def «第五十二条の二第二項の認可により営むことができる» (w : «第五十二条の二の外国銀行代理業務の事実»)
    («銀行» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  «第五十二条の二_銀行が外国銀行代理業務を営もうとする» w «銀行» u ∧
    ∃ g ∈ w.«第五十二条の二第二項の認可を受けた外国銀行グループ» «銀行»,
      w.«外国銀行グループについて認可を受けた日» «銀行» g ≤ w.«外国銀行代理業務を営もうとする日» u ∧
      «第五十二条の二の外国銀行グループに属する» w g (w.«代理又は媒介に係る業務を営む者» u)

instance (w : «第五十二条の二の外国銀行代理業務の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第五十二条の二第二項の認可により営むことができる» w b u) := by
  unfold «第五十二条の二第二項の認可により営むことができる»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 当該銀行の子会社である外国銀行その他の内閣府令で定める外国銀行。「その他の」により子会社である
外国銀行は内閣府令で定める外国銀行の例示であり、範囲は全部内閣府令（銀行法施行規則第三十四条の二の二第一項。
認可を受けて子会社としている外国銀行等）に委任されている（委任事項）。子会社であることだけでは該当しない。 -/
@[provision "52_2/3", term "当該銀行の子会社である外国銀行その他の内閣府令で定める外国銀行"
    en "foreign bank that is a subsidiary of the bank or otherwise specified by Cabinet Office Ordinance"
    status "delegated"]
def «第五十二条の二第三項の内閣府令で定める外国銀行» (w : «第五十二条の二の外国銀行代理業務の事実»)
    («銀行» «外国銀行» : Ref «民法».«人») : Prop :=
  w.«第五十二条の二第三項の内閣府令で定める外国銀行に該当する» «銀行» «外国銀行» = true

instance (w : «第五十二条の二の外国銀行代理業務の事実») (b c : Ref «民法».«人») :
    Decidable («第五十二条の二第三項の内閣府令で定める外国銀行» w b c) := by
  unfold «第五十二条の二第三項の内閣府令で定める外国銀行»; infer_instance

/-- 第三項前段: 銀行が当該銀行の子会社である外国銀行その他の内閣府令で定める外国銀行を所属外国銀行として
外国銀行代理業務 u を営もうとするとき（第一項は適用しない。）。 -/
@[provision "52_2/3", term "銀行が当該銀行の子会社である外国銀行その他の内閣府令で定める外国銀行を所属外国銀行として外国銀行代理業務を営もうとするとき"
    en "when a bank intends to conduct foreign bank agency services with a subsidiary foreign bank or other foreign bank specified by Cabinet Office Ordinance as the principal foreign bank"]
def «第五十二条の二第三項の場合» (w : «第五十二条の二の外国銀行代理業務の事実») («銀行» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  «第五十二条の二_銀行が外国銀行代理業務を営もうとする» w «銀行» u ∧
    «第五十二条の二の所属外国銀行» w.«to第十条の事実» u (w.«代理又は媒介に係る業務を営む者» u) ∧
    «第五十二条の二第三項の内閣府令で定める外国銀行» w «銀行» (w.«代理又は媒介に係る業務を営む者» u)

instance (w : «第五十二条の二の外国銀行代理業務の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第五十二条の二第三項の場合» w b u) := by
  unfold «第五十二条の二第三項の場合»; infer_instance

/-- 第三項前段: 第一項の規定は、第三項の場合には、適用しない。 -/
@[provision "52_2/3", term "第一項の規定は、銀行が当該銀行の子会社である外国銀行その他の内閣府令で定める外国銀行を所属外国銀行として外国銀行代理業務を営もうとするときは、適用しない"
    en "paragraph (1) does not apply when a bank intends to conduct foreign bank agency services with a subsidiary foreign bank or other foreign bank specified by Cabinet Office Ordinance as the principal foreign bank"]
def «第五十二条の二第三項_第一項の規定を適用しない» (w : «第五十二条の二の外国銀行代理業務の事実»)
    («銀行» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  «第五十二条の二第三項の場合» w «銀行» u

instance (w : «第五十二条の二の外国銀行代理業務の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第五十二条の二第三項_第一項の規定を適用しない» w b u) := by
  unfold «第五十二条の二第三項_第一項の規定を適用しない»; infer_instance

/-- 第三項後段: 当該銀行は、当該外国銀行代理業務に係る所属外国銀行ごとに、内閣府令で定めるところにより、
あらかじめ、内閣総理大臣に届け出なければならない（届出の受理の権限を行う行政機関に対して負う。）。 -/
@[provision "52_2/3", term "この場合において、当該銀行は、当該外国銀行代理業務に係る所属外国銀行ごとに、内閣府令で定めるところにより、あらかじめ、内閣総理大臣に届け出なければならない"
    en "in this case, the bank must notify the Prime Minister in advance, for each principal foreign bank of the foreign bank agency services, as specified by Cabinet Office Ordinance"]
def «第五十二条の二第三項の届出義務» (w : «第五十二条の二の外国銀行代理業務の事実») («銀行» : Ref «民法».«人»)
    (u : Ref «業務») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の二第三項の場合» w «銀行» u then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の二第三項の届出の受理の権限» «銀行»)
           deadline := .inAdvanceOf (w.«外国銀行代理業務を営もうとする日» u) }
  else none

/-- 第三項後段: 届出を内閣府令で定めるところによりした（委任事項）。 -/
@[provision "52_2/3", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Ordinance (the notification)" status "delegated"]
def «第五十二条の二第三項の内閣府令で定めるところによる届出» (w : «第五十二条の二の外国銀行代理業務の事実»)
    («銀行» «所属外国銀行» : Ref «民法».«人») : Prop :=
  w.«第五十二条の二第三項の届出を内閣府令で定めるところによりした» «銀行» «所属外国銀行» = true

instance (w : «第五十二条の二の外国銀行代理業務の事実») (b c : Ref «民法».«人») :
    Decidable («第五十二条の二第三項の内閣府令で定めるところによる届出» w b c) := by
  unfold «第五十二条の二第三項の内閣府令で定めるところによる届出»; infer_instance

/-- 第三項後段: 届出義務が果たされた（義務が生じない場合を含む。）。所属外国銀行についての届出で判断する。 -/
@[provision "52_2/3", term "内閣府令で定めるところにより、あらかじめ、内閣総理大臣に届け出"
    en "notified the Prime Minister in advance as specified by Cabinet Office Ordinance"]
def «第五十二条の二第三項の届出義務を履行した» (w : «第五十二条の二の外国銀行代理業務の事実»)
    («銀行» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  ∀ d ∈ («第五十二条の二第三項の届出義務» w «銀行» u).toList,
    «第五十二条の二第三項の内閣府令で定めるところによる届出» w «銀行» (w.«代理又は媒介に係る業務を営む者» u) ∧
    ∃ f ∈ (w.«第五十二条の二第三項の届出をした日» «銀行» (w.«代理又は媒介に係る業務を営む者» u)).toList,
      d.deadline.metBy f false = true

instance (w : «第五十二条の二の外国銀行代理業務の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第五十二条の二第三項の届出義務を履行した» w b u) := by
  unfold «第五十二条の二第三項の届出義務を履行した»; infer_instance

/-! ## 第一項の認可義務 -/

/-- 第一項: 銀行は、外国銀行代理業務を営もうとするときは、所属外国銀行ごとに、内閣府令で定めるところに
より、あらかじめ、内閣総理大臣の認可を受けなければならない（認可の権限を行う行政機関に対して負う。）。
ただし、第二項の外国銀行グループの認可により営むことができるとき、及び第三項の場合（第一項を適用しない。）を
除く。 -/
@[provision "52_2/1", term "銀行は、第十条第二項第八号の二に掲げる業務（次条第二号から第四号までを除き、以下「外国銀行代理業務」という。）を営もうとするときは、当該外国銀行代理業務の委託を受ける旨の契約の相手方である外国銀行（次条第二号から第四号までを除き、以下「所属外国銀行」という。）ごとに、内閣府令で定めるところにより、あらかじめ、内閣総理大臣の認可を受けなければならない"
    en "a bank that intends to conduct foreign bank agency services must obtain the authorization of the Prime Minister in advance, for each principal foreign bank, as specified by Cabinet Office Ordinance"]
def «第五十二条の二第一項の認可を受ける義務» (w : «第五十二条の二の外国銀行代理業務の事実»)
    («銀行» : Ref «民法».«人») (u : Ref «業務») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の二_銀行が外国銀行代理業務を営もうとする» w «銀行» u ∧
      «第五十二条の二の所属外国銀行» w.«to第十条の事実» u (w.«代理又は媒介に係る業務を営む者» u) ∧
      ¬ «第五十二条の二第三項_第一項の規定を適用しない» w «銀行» u ∧
      ¬ «第五十二条の二第二項の認可により営むことができる» w «銀行» u then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の二第一項の認可の権限» «銀行»)
           deadline := .inAdvanceOf (w.«外国銀行代理業務を営もうとする日» u) }
  else none

/-- 第一項: 認可を内閣府令で定めるところにより受けた（委任事項）。 -/
@[provision "52_2/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Ordinance (the authorization)" status "delegated"]
def «第五十二条の二第一項の内閣府令で定めるところによる認可» (w : «第五十二条の二の外国銀行代理業務の事実»)
    («銀行» «所属外国銀行» : Ref «民法».«人») : Prop :=
  w.«第五十二条の二第一項の認可を内閣府令で定めるところにより受けた» «銀行» «所属外国銀行» = true

instance (w : «第五十二条の二の外国銀行代理業務の事実») (b c : Ref «民法».«人») :
    Decidable («第五十二条の二第一項の内閣府令で定めるところによる認可» w b c) := by
  unfold «第五十二条の二第一項の内閣府令で定めるところによる認可»; infer_instance

/-- 第一項: 認可を受ける義務が果たされた（義務が生じない場合を含む。）。所属外国銀行についての認可で判断する。 -/
@[provision "52_2/1", term "内閣府令で定めるところにより、あらかじめ、内閣総理大臣の認可を受け"
    en "obtained the authorization of the Prime Minister in advance as specified by Cabinet Office Ordinance"]
def «第五十二条の二第一項の認可を受ける義務を履行した» (w : «第五十二条の二の外国銀行代理業務の事実»)
    («銀行» : Ref «民法».«人») (u : Ref «業務») : Prop :=
  ∀ d ∈ («第五十二条の二第一項の認可を受ける義務» w «銀行» u).toList,
    «第五十二条の二第一項の内閣府令で定めるところによる認可» w «銀行» (w.«代理又は媒介に係る業務を営む者» u) ∧
    ∃ f ∈ (w.«第五十二条の二第一項の認可を受けた日» «銀行» (w.«代理又は媒介に係る業務を営む者» u)).toList,
      d.deadline.metBy f false = true

instance (w : «第五十二条の二の外国銀行代理業務の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第五十二条の二第一項の認可を受ける義務を履行した» w b u) := by
  unfold «第五十二条の二第一項の認可を受ける義務を履行した»; infer_instance

end «銀行法»
