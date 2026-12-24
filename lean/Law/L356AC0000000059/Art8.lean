import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art4
import Law.L356AC0000000059.Art15
import Law.L356AC0000000059.Art59
import Law.L357CO0000000040.Art1_2
import Law.L416AC0000000075.Bankruptcy
import Law.L356AC0000000059.Art21

/-! # 銀行法 第八条（営業所の設置等）

第一項（日本における営業所の設置、位置の変更（本店の位置の変更を含む。）、種類の変更又は廃止の届出）、
第二項（外国における営業所の設置、種類の変更又は廃止の認可）、第三項（第二条第十四項各号に掲げる行為を
外国において委託する旨の契約の締結又は終了の認可）、第四項（子会社である外国銀行その他の内閣府令で定める
者との契約についての第三項の適用除外と、あらかじめの届出）を符号化する。

関係による符号化（`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）であり、銀行であるかは第二条の `«銀行»` による。規定は状況と銀行と、営業所に
  ついての一の行為（`«第八条の営業所についての行為»`）又は一の委託契約（`«第八条第三項の委託契約»`）を受け取る。
  旧符号化の行為・契約の記録と `«主体»`・`«関係者»` は廃した。
* 営業所は商法の実体 `«商法».«営業所»` である。行為の対象の営業所が日本にあるか外国にあるかは、その営業所の
  所在地（`«商法».«営業所の事実»` の `«営業所の所在地»`。設置しようとする営業所はその設置の場所）による
  （旧符号化の所在の別の事実は廃した。）。本店の位置の変更も営業所（本店）の位置の変更として同じ行為である。
* 第三項の委託する行為は第二条第十四項の `«銀行代理行為»`（各号は同項の定義）であり、その本人（`«代理又は
  媒介の本人»`）が当該銀行であるものをいう。契約の相手方（受託者）は人であり、第四項の例示（当該銀行の子会社で
  ある外国の法令に準拠して外国において銀行業を営む者）は第二条第八項の `«子会社»` と第四条第三項の
  `«外国において銀行業を営む者»` で判定する（旧符号化は受託者を施行令の記録で表していた。）。
* 各項の義務は「しようとするとき」に生じるので、その行為をしようとする日に対する
  `Deadline.inAdvanceOf` とする（第四項後段は「あらかじめ」と明記する。）。
* 届出・認可は内閣総理大臣の権限（届出の受理、認可。`«第八条第一項の届出の受理の権限»` 等）であり、義務は
  第五十九条によりその権限を行う行政機関（`«権限を行う行政機関»`）に対して負う。
* 「内閣府令で定める場合」（第一項・第二項の除外）、「内閣府令で定める者」（第四項）は
  `status "delegated"` の入力とする（第一項・第二項の場合はそれぞれの項の行為についてだけ問う。）。
  第一項の委任事項（施行規則第九条第一項）は第十五条第一項の休日（政令で定める日の一覧は第十五条と同じく
  規定の引数 `h`）と、種類の変更の変更後の状況（同じ状況の後の時点 `«変更後»`。第五十三条の事由の前後と同じ
  形）とにより定まるので、`«第八条第一項の内閣府令で定める場合»` と第一項の規定はこれらと当該銀行を受け取る。
  第四項の委任事項（施行規則第十条の二第一項）は当該銀行とその者（契約の相手方）の間の関係なので、
  `«第八条第四項_その他の内閣府令で定める者»` は銀行と者（`Ref «民法».«人»`）についての事実とする。
* 「内閣府令で定めるところにより」届け出たか、認可を受けたか（申請の手続）は入力とする。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項・第二項: 銀行が支店その他の営業所についてしようとする一の行為。 -/
@[provision "8/1", term "支店その他の営業所の設置、位置の変更（本店の位置の変更を含む。）、種類の変更又は廃止" en "establishment, change of location (including change of location of the head office), change of type or abolition of a branch or other business office", entity]
structure «第八条の営業所についての行為» where
  deriving Repr, DecidableEq

/-- 第三項・第四項: 銀行が締結し、又は終了しようとする、業務を委託する旨の一の契約。 -/
@[provision "8/3", term "契約" context "契約を締結しようとするとき" en "contract", entity]
structure «第八条第三項の委託契約» where
  deriving Repr, DecidableEq

/-- 第一項・第二項: 支店その他の営業所についてしようとする行為の種類。 -/
@[provision "8/1", term "設置、位置の変更（本店の位置の変更を含む。）、種類の変更又は廃止" en "establishment, change of location (including change of location of the head office), change of type or abolition"]
inductive «第八条_営業所についての行為の種類» where
  /-- 設置。 -/
  | «設置»
  /-- 位置の変更（本店の位置の変更を含む。）。 -/
  | «位置の変更»
  /-- 種類の変更。 -/
  | «種類の変更»
  /-- 廃止。 -/
  | «廃止»
  deriving Repr, DecidableEq
attribute [provision "8/1", term "設置" en "establishment"] «銀行法».«第八条_営業所についての行為の種類».«設置»
attribute [provision "8/1", term "位置の変更（本店の位置の変更を含む。）" en "change of location (including change of location of the head office)"] «銀行法».«第八条_営業所についての行為の種類».«位置の変更»
attribute [provision "8/1", term "種類の変更" en "change of type"] «銀行法».«第八条_営業所についての行為の種類».«種類の変更»
attribute [provision "8/1", term "廃止" en "abolition"] «銀行法».«第八条_営業所についての行為の種類».«廃止»

/-- 第八条の判断に必要な、銀行が営業所についてしようとする行為と、外国において業務を委託する旨の契約に関する
事実（行為ごと、契約ごと）。銀行・子会社・銀行代理行為は第二条、外国において銀行業を営む者は施行令第一条の二の
事実、営業所は商法、権限の委任は第五十九条の事実による。 -/
@[provision "8", situation]
structure «第八条の事実» extends «銀行代理業の事実», «銀行法施行令».«特殊関係者の判定の事実»,
    «破産法».«破産法第五条第一項の営業所の事実», «銀行法».«第二十一条第一項の営業所の事実», «権限の委任の事実» where
  /-- 第一項・第二項: その行為をしようとする者。 -/
  «第八条_営業所について行為をしようとする者» : Ref «第八条の営業所についての行為» → Ref «民法».«人»
  /-- 第一項・第二項: その行為の対象の支店その他の営業所（設置しようとするものを含む。）。 -/
  «第八条_行為の対象の営業所» : Ref «第八条の営業所についての行為» → Ref «商法».«営業所»
  /-- 第一項・第二項: しようとする行為（設置、位置の変更（本店の位置の変更を含む。）、種類の変更又は廃止）。 -/
  «第八条_営業所についてしようとする行為の種類» :
    Ref «第八条の営業所についての行為» → «第八条_営業所についての行為の種類»
  /-- 当該行為をしようとする日。 -/
  «第八条_営業所について行為をしようとする日» : Ref «第八条の営業所についての行為» → Date
  /-- 第一項: 届出を要しない内閣府令で定める場合に該当するか（委任事項。日本の営業所についてだけ問う。）。 -/
  «第八条第一項_内閣府令で定める場合に該当する» : Ref «第八条の営業所についての行為» → Bool
  /-- 第二項: 認可を要しない内閣府令で定める場合に該当するか（委任事項。外国の営業所についてだけ問う。）。 -/
  «第八条第二項_内閣府令で定める場合に該当する» : Ref «第八条の営業所についての行為» → Bool
  /-- 第一項: 内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «第八条第一項_営業所の設置等を届け出た日» : Ref «第八条の営業所についての行為» → Option Date
  /-- 第一項: 内閣府令で定めるところにより届け出たか。 -/
  «第八条第一項_内閣府令で定めるところにより届け出た» : Ref «第八条の営業所についての行為» → Bool
  /-- 第二項: 内閣総理大臣の認可を受けた日。受けていなければ none。 -/
  «第八条第二項_外国の営業所の設置等の認可を受けた日» : Ref «第八条の営業所についての行為» → Option Date
  /-- 第二項: 内閣府令で定めるところにより認可を受けたか。 -/
  «第八条第二項_内閣府令で定めるところにより認可を受けた» : Ref «第八条の営業所についての行為» → Bool
  /-- 第三項: 委託する行為（第二条第十四項の契約の締結の代理又は媒介）。 -/
  «第八条第三項_委託する行為» : Ref «第八条第三項の委託契約» → List (Ref «銀行代理行為»)
  /-- 第三項: 当該行為を外国において委託するか。 -/
  «第八条第三項_外国において委託する» : Ref «第八条第三項の委託契約» → Bool
  /-- 第三項: 契約の相手方（受託者）。 -/
  «第八条第三項_契約の相手方» : Ref «第八条第三項の委託契約» → Ref «民法».«人»
  /-- 第四項: 者（第二引数）が、当該銀行（第一引数）について、第四項の例示に掲げる者のほか内閣府令で定める者に
  該当するか（委任事項。銀行とその者の間の関係。）。 -/
  «第八条第四項_その他の内閣府令で定める者に該当する» : Ref «民法».«人» → Ref «民法».«人» → Bool
  /-- 当該契約を締結し、又は終了しようとする日。 -/
  «第八条第三項_契約を締結し又は終了しようとする日» : Ref «第八条第三項の委託契約» → Date
  /-- 第三項: 内閣総理大臣の認可を受けた日。受けていなければ none。 -/
  «第八条第三項_委託契約の認可を受けた日» : Ref «第八条第三項の委託契約» → Option Date
  /-- 第三項: 内閣府令で定めるところにより認可を受けたか。 -/
  «第八条第三項_内閣府令で定めるところにより認可を受けた» : Ref «第八条第三項の委託契約» → Bool
  /-- 第四項: 内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «第八条第四項_委託契約を届け出た日» : Ref «第八条第三項の委託契約» → Option Date
  /-- 第四項: 内閣府令で定めるところにより届け出たか。 -/
  «第八条第四項_内閣府令で定めるところにより届け出た» : Ref «第八条第三項の委託契約» → Bool
attribute [provision "8/1", term "銀行は、日本において支店その他の営業所の設置、位置の変更（本店の位置の変更を含む。）、種類の変更又は廃止をしようとする" en "the bank intends to establish, change the location (including of the head office), change the type of or abolish a business office in Japan"] «銀行法».«第八条の事実».«第八条_営業所について行為をしようとする者»
attribute [provision "8/1", term "支店その他の営業所" en "branch or other business office"] «銀行法».«第八条の事実».«第八条_行為の対象の営業所»
attribute [provision "8/1", term "設置、位置の変更（本店の位置の変更を含む。）、種類の変更又は廃止" en "establishment, change of location (including change of location of the head office), change of type or abolition"] «銀行法».«第八条の事実».«第八条_営業所についてしようとする行為の種類»
attribute [provision "8/1", term "支店その他の営業所の設置、位置の変更（本店の位置の変更を含む。）、種類の変更又は廃止をしようとする" en "intends to establish, change the location of, change the type of or abolish a branch or other business office"] «銀行法».«第八条の事実».«第八条_営業所について行為をしようとする日»
attribute [provision "8/1", term "内閣府令で定める場合" en "falls under the cases specified by Cabinet Office Order" status "delegated"] «銀行法».«第八条の事実».«第八条第一項_内閣府令で定める場合に該当する»
attribute [provision "8/2", term "内閣府令で定める場合" en "falls under the cases specified by Cabinet Office Order" status "delegated"] «銀行法».«第八条の事実».«第八条第二項_内閣府令で定める場合に該当する»
attribute [provision "8/1", term "内閣総理大臣に届け出" en "notify the Prime Minister"] «銀行法».«第八条の事実».«第八条第一項_営業所の設置等を届け出た日»
attribute [provision "8/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order" status "delegated"] «銀行法».«第八条の事実».«第八条第一項_内閣府令で定めるところにより届け出た»
attribute [provision "8/2", term "内閣総理大臣の認可を受け" en "receive the authorization of the Prime Minister"] «銀行法».«第八条の事実».«第八条第二項_外国の営業所の設置等の認可を受けた日»
attribute [provision "8/2", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order" status "delegated"] «銀行法».«第八条の事実».«第八条第二項_内閣府令で定めるところにより認可を受けた»
attribute [provision "8/3", term "第二条第十四項各号に掲げる行為" en "acts listed in the items of Article 2, paragraph 14"] «銀行法».«第八条の事実».«第八条第三項_委託する行為»
attribute [provision "8/3", term "外国において委託する" en "entrusts the acts abroad"] «銀行法».«第八条の事実».«第八条第三項_外国において委託する»
attribute [provision "8/4", term "当該銀行の子会社である外国の法令に準拠して外国において銀行業を営む者その他の内閣府令で定める者との間で同項の契約" en "contract under that paragraph with a foreign bank that is a subsidiary of the bank or another person specified by Cabinet Office Order"] «銀行法».«第八条の事実».«第八条第三項_契約の相手方»
attribute [provision "8/4", term "その他の内閣府令で定める者" en "is another person specified by Cabinet Office Order (in relation to the bank)" status "delegated"] «銀行法».«第八条の事実».«第八条第四項_その他の内閣府令で定める者に該当する»
attribute [provision "8/3", term "締結しようとするとき、又は当該契約を終了しようとする" en "intends to conclude or terminate the contract"] «銀行法».«第八条の事実».«第八条第三項_契約を締結し又は終了しようとする日»
attribute [provision "8/3", term "内閣総理大臣の認可を受け" en "receive the authorization of the Prime Minister"] «銀行法».«第八条の事実».«第八条第三項_委託契約の認可を受けた日»
attribute [provision "8/3", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order" status "delegated"] «銀行法».«第八条の事実».«第八条第三項_内閣府令で定めるところにより認可を受けた»
attribute [provision "8/4", term "内閣総理大臣に届け出" en "notify the Prime Minister"] «銀行法».«第八条の事実».«第八条第四項_委託契約を届け出た日»
attribute [provision "8/4", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order" status "delegated"] «銀行法».«第八条の事実».«第八条第四項_内閣府令で定めるところにより届け出た»

/-! ## 権限 -/

/-- 第一項: 営業所の設置等の届出を受ける権限。 -/
@[provision "8/1", term "内閣総理大臣に届け出なければならない"
    en "must notify the Prime Minister (authority to receive the notification of establishment etc. of business offices)"]
def «第八条第一項の届出の受理の権限» : Ref «権限» := named% "銀行法第八条第一項の届出の受理"

/-- 第二項: 外国の営業所の設置等の認可の権限。 -/
@[provision "8/2", term "認可"
    en "authority to authorize establishment etc. of business offices abroad"]
def «第八条第二項の認可の権限» : Ref «権限» := named% "銀行法第八条第二項の認可"

/-- 第三項: 外国における業務の委託契約の締結又は終了の認可の権限。 -/
@[provision "8/3", term "認可"
    en "authority to authorize contracts entrusting banking agency acts abroad"]
def «第八条第三項の認可の権限» : Ref «権限» := named% "銀行法第八条第三項の認可"

/-- 第四項: 子会社等との外国における業務の委託契約の届出を受ける権限。 -/
@[provision "8/4", term "内閣総理大臣に届け出なければならない"
    en "must notify the Prime Minister (authority to receive the notification of contracts entrusting banking agency acts abroad)"]
def «第八条第四項の届出の受理の権限» : Ref «権限» := named% "銀行法第八条第四項の届出の受理"

/-! ## 第一項・第二項 営業所の設置等 -/

/-- 第一項・第二項: 当該行為が当該銀行のする行為であり、その営業所が日本にある（外国にない）。 -/
@[provision "8/1", term "日本において支店その他の営業所の設置、位置の変更（本店の位置の変更を含む。）、種類の変更又は廃止をしようとする" en "intends to establish, change the location of (including of the head office), change the type of or abolish a branch or other business office in Japan"]
def «第八条_日本における営業所についての行為» (w : «第八条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Prop :=
  w.«第八条_営業所について行為をしようとする者» x = «銀行» ∧
  w.«営業所の所在地» (w.«第八条_行為の対象の営業所» x) ≠ .«外国»

instance (w : «第八条の事実») (b : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») :
    Decidable («第八条_日本における営業所についての行為» w b x) := by
  unfold «第八条_日本における営業所についての行為»; infer_instance

/-- 第二項: 当該行為が当該銀行のする行為であり、その営業所が外国にある。 -/
@[provision "8/2", term "外国において支店その他の営業所の設置、種類の変更又は廃止をしようとする" en "intends to establish, change the type of or abolish a branch or other business office abroad"]
def «第八条_外国における営業所についての行為» (w : «第八条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Prop :=
  w.«第八条_営業所について行為をしようとする者» x = «銀行» ∧
  w.«営業所の所在地» (w.«第八条_行為の対象の営業所» x) = .«外国»

instance (w : «第八条の事実») (b : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») :
    Decidable («第八条_外国における営業所についての行為» w b x) := by
  unfold «第八条_外国における営業所についての行為»; infer_instance

/-- 第一項: 届出を要しない内閣府令で定める場合（委任事項であり入力とする。）。施行規則第九条第一項は、当該銀行の
第十五条第一項の休日（政令で定める日の一覧 `h`）と、種類の変更の変更後の状況（`«変更後»`。行為をしようとする
時点の状況 `w` と同じ状況の後の時点）により定めるので、それらを受け取る。 -/
@[provision "8/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order exempt from notification of establishment etc. of offices" status "delegated"]
def «第八条第一項の内閣府令で定める場合» (w «変更後» : «第八条の事実») (h : List Date)
    («銀行» : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») : Prop :=
  w.«第八条第一項_内閣府令で定める場合に該当する» x = true

instance (w w' : «第八条の事実») (h : List Date) (b : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Decidable («第八条第一項の内閣府令で定める場合» w w' h b x) := by
  unfold «第八条第一項の内閣府令で定める場合»; infer_instance

/-- 第一項: 銀行が日本において支店その他の営業所の設置、位置の変更（本店の位置の変更を含む。）、種類の変更
又は廃止をしようとするとき（内閣府令で定める場合を除く。）。 -/
@[provision "8/1", term "銀行は、日本において支店その他の営業所の設置、位置の変更（本店の位置の変更を含む。）、種類の変更又は廃止をしようとするときは、内閣府令で定める場合を除き" en "when a bank intends to establish, change the location of, change the type of or abolish a business office in Japan, except in cases specified by Cabinet Office Order"]
def «第八条第一項の届出を要する行為» (w «変更後» : «第八条の事実») (h : List Date)
    («銀行» : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  «第八条_日本における営業所についての行為» w «銀行» x ∧
  ¬ «第八条第一項の内閣府令で定める場合» w «変更後» h «銀行» x

instance (w w' : «第八条の事実») (h : List Date) (b : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Decidable («第八条第一項の届出を要する行為» w w' h b x) := by
  unfold «第八条第一項の届出を要する行為»; infer_instance

/-- 第一項: 銀行は、日本において支店その他の営業所の設置、位置の変更（本店の位置の変更を含む。）、種類の
変更又は廃止をしようとするときは、内閣府令で定める場合を除き、内閣府令で定めるところにより、内閣総理大臣に
届け出なければならない。「しようとするとき」の届出であり、当該行為をする日までに（あらかじめ）届け出る。
届出を受ける権限を行う行政機関に対して負う。 -/
@[provision "8/1", term "銀行は、日本において支店その他の営業所の設置、位置の変更（本店の位置の変更を含む。）、種類の変更又は廃止をしようとするときは、内閣府令で定める場合を除き、内閣府令で定めるところにより、内閣総理大臣に届け出なければならない" en "when a bank intends to establish, change the location of (including of the head office), change the type of or abolish a branch or other business office in Japan, it must, except in cases specified by Cabinet Office Order, notify the Prime Minister as specified by Cabinet Office Order"]
def «第八条第一項の届出義務» (w «変更後» : «第八条の事実») (h : List Date)
    («銀行» : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第八条第一項の届出を要する行為» w «変更後» h «銀行» x then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第八条第一項の届出の受理の権限» «銀行»)
           deadline := .inAdvanceOf (w.«第八条_営業所について行為をしようとする日» x) }
  else none

/-- 第一項の届出義務を満たす: 当該行為をする日までに、内閣府令で定めるところにより届け出た。 -/
@[provision "8/1"]
def «第八条第一項の届出義務を満たす» (w «変更後» : «第八条の事実») (h : List Date)
    («銀行» : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») : Prop :=
  ∀ d ∈ («第八条第一項の届出義務» w «変更後» h «銀行» x).toList,
    ∃ f ∈ (w.«第八条第一項_営業所の設置等を届け出た日» x).toList,
      d.deadline.metBy f false = true ∧ w.«第八条第一項_内閣府令で定めるところにより届け出た» x = true

instance (w w' : «第八条の事実») (h : List Date) (b : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Decidable («第八条第一項の届出義務を満たす» w w' h b x) := by
  unfold «第八条第一項の届出義務を満たす»; infer_instance

/-- 第二項: 認可を要しない内閣府令で定める場合（委任事項であり入力とする。）。 -/
@[provision "8/2", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order exempt from authorization of establishment etc. of offices abroad" status "delegated"]
def «第八条第二項の内閣府令で定める場合» (w : «第八条の事実») (x : Ref «第八条の営業所についての行為») : Prop :=
  w.«第八条第二項_内閣府令で定める場合に該当する» x = true

instance (w : «第八条の事実») (x : Ref «第八条の営業所についての行為») :
    Decidable («第八条第二項の内閣府令で定める場合» w x) := by
  unfold «第八条第二項の内閣府令で定める場合»; infer_instance

/-- 第二項: 銀行が外国において支店その他の営業所の設置、種類の変更又は廃止をしようとするとき（内閣府令で
定める場合を除く。）。外国における位置の変更は含まない。 -/
@[provision "8/2", term "銀行は、外国において支店その他の営業所の設置、種類の変更又は廃止をしようとするときは、内閣府令で定める場合を除き" en "when a bank intends to establish, change the type of or abolish a business office abroad, except in cases specified by Cabinet Office Order"]
def «第八条第二項の認可を要する行為» (w : «第八条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  «第八条_外国における営業所についての行為» w «銀行» x ∧
  w.«第八条_営業所についてしようとする行為の種類» x ≠ .«位置の変更» ∧
  ¬ «第八条第二項の内閣府令で定める場合» w x

instance (w : «第八条の事実») (b : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») :
    Decidable («第八条第二項の認可を要する行為» w b x) := by
  unfold «第八条第二項の認可を要する行為»; infer_instance

/-- 第二項: 銀行は、外国において支店その他の営業所の設置、種類の変更又は廃止をしようとするときは、
内閣府令で定める場合を除き、内閣府令で定めるところにより、内閣総理大臣の認可を受けなければならない。
「しようとするとき」の認可であり、当該行為をする日までに（あらかじめ）受ける。認可の権限を行う行政機関に
対して負う。 -/
@[provision "8/2", term "銀行は、外国において支店その他の営業所の設置、種類の変更又は廃止をしようとするときは、内閣府令で定める場合を除き、内閣府令で定めるところにより、内閣総理大臣の認可を受けなければならない" en "when a bank intends to establish, change the type of or abolish a branch or other business office abroad, it must, except in cases specified by Cabinet Office Order, obtain the authorization of the Prime Minister as specified by Cabinet Office Order"]
def «第八条第二項の認可を受ける義務» (w : «第八条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第八条第二項の認可を要する行為» w «銀行» x then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第八条第二項の認可の権限» «銀行»)
           deadline := .inAdvanceOf (w.«第八条_営業所について行為をしようとする日» x) }
  else none

/-- 第二項の義務を満たす: 当該行為をする日までに、内閣府令で定めるところにより認可を受けた。 -/
@[provision "8/2"]
def «第八条第二項の認可を受ける義務を満たす» (w : «第八条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条の営業所についての行為») : Prop :=
  ∀ d ∈ («第八条第二項の認可を受ける義務» w «銀行» x).toList,
    ∃ f ∈ (w.«第八条第二項_外国の営業所の設置等の認可を受けた日» x).toList,
      d.deadline.metBy f false = true ∧ w.«第八条第二項_内閣府令で定めるところにより認可を受けた» x = true

instance (w : «第八条の事実») (b : Ref «民法».«人») (x : Ref «第八条の営業所についての行為») :
    Decidable («第八条第二項の認可を受ける義務を満たす» w b x) := by
  unfold «第八条第二項の認可を受ける義務を満たす»; infer_instance

/-! ## 第三項・第四項 外国における業務の委託 -/

/-- 第三項: 銀行が、第二条第十四項各号に掲げる行為（その銀行を本人とするもの）を外国において委託する旨の
契約である。 -/
@[provision "8/3", term "第二条第十四項各号に掲げる行為を外国において委託する旨の契約" en "contract to entrust the acts listed in the items of Article 2, paragraph 14 abroad"]
def «第八条第三項の契約» (w : «第八条の事実») («銀行» : Ref «民法».«人») (x : Ref «第八条第三項の委託契約») :
    Prop :=
  w.«第八条第三項_外国において委託する» x = true ∧
  ∃ a ∈ w.«第八条第三項_委託する行為» x, w.«代理又は媒介の本人» a = «銀行» ∧
    («預金等の受入れの代理又は媒介» w.«to銀行代理業の事実» a ∨
      «貸付け等の代理又は媒介» w.«to銀行代理業の事実» a ∨
      «為替取引の代理又は媒介» w.«to銀行代理業の事実» a)

instance (w : «第八条の事実») (b : Ref «民法».«人») (x : Ref «第八条第三項の委託契約») :
    Decidable («第八条第三項の契約» w b x) := by
  unfold «第八条第三項の契約»; infer_instance

/-- 第四項: 者が、当該銀行について、当該銀行の子会社である外国の法令に準拠して外国において銀行業を営む者その他の
内閣府令で定める者である（委任事項。例示の者は子会社であること及び外国において銀行業を営むことで判定し、その他の
者は入力とする。施行規則第十条の二第一項は銀行とその者（外国銀行）の間の関係で定めるので、銀行と者を受け取る。）。 -/
@[provision "8/4", term "その他の内閣府令で定める者" en "other persons specified by Cabinet Office Order" status "delegated"]
def «第八条第四項_その他の内閣府令で定める者» (w : «第八条の事実») («銀行» «者» : Ref «民法».«人») : Prop :=
  w.«第八条第四項_その他の内閣府令で定める者に該当する» «銀行» «者» = true

instance (w : «第八条の事実») (b p : Ref «民法».«人») :
    Decidable («第八条第四項_その他の内閣府令で定める者» w b p) := by
  unfold «第八条第四項_その他の内閣府令で定める者»; infer_instance

/-- 第四項: 契約の相手方が、当該銀行の子会社である外国の法令に準拠して外国において銀行業を営む者、又はその他の
内閣府令で定める者である。 -/
@[provision "8/4", term "当該銀行の子会社である外国の法令に準拠して外国において銀行業を営む者その他の内閣府令で定める者" en "a person that, under the laws of a foreign state, carries on banking business abroad and is a subsidiary of the bank, or another person specified by Cabinet Office Order"]
def «第八条第四項の内閣府令で定める者» (w : «第八条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») : Prop :=
  («子会社» w.«to子会社の事実» «銀行» (w.«第八条第三項_契約の相手方» x) ∧
    «外国において銀行業を営む者» w.«to特殊関係者の判定の事実» (w.«第八条第三項_契約の相手方» x)) ∨
  «第八条第四項_その他の内閣府令で定める者» w «銀行» (w.«第八条第三項_契約の相手方» x)

instance (w : «第八条の事実») (b : Ref «民法».«人») (x : Ref «第八条第三項の委託契約») :
    Decidable («第八条第四項の内閣府令で定める者» w b x) := by
  unfold «第八条第四項の内閣府令で定める者»; infer_instance

/-- 第四項前段: 前項の規定は、銀行が当該銀行の子会社である外国の法令に準拠して外国において銀行業を営む者
その他の内閣府令で定める者との間で同項の契約を締結しようとするとき、又は当該契約を終了しようとするときは、
適用しない。 -/
@[provision "8/4", term "前項の規定は、銀行が当該銀行の子会社である外国の法令に準拠して外国において銀行業を営む者その他の内閣府令で定める者との間で同項の契約を締結しようとするとき、又は当該契約を終了しようとするときは、適用しない" en "the preceding paragraph does not apply when a bank intends to conclude or terminate such a contract with a foreign bank that is its subsidiary or another person specified by Cabinet Office Order"]
def «第八条第四項により第三項を適用しない» (w : «第八条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») : Prop :=
  «第八条第三項の契約» w «銀行» x ∧ «第八条第四項の内閣府令で定める者» w «銀行» x

instance (w : «第八条の事実») (b : Ref «民法».«人») (x : Ref «第八条第三項の委託契約») :
    Decidable («第八条第四項により第三項を適用しない» w b x) := by
  unfold «第八条第四項により第三項を適用しない»; infer_instance

/-- 第三項: 銀行は、第二条第十四項各号に掲げる行為を外国において委託する旨の契約を締結しようとするとき、
又は当該契約を終了しようとするときは、内閣府令で定めるところにより、内閣総理大臣の認可を受けなければ
ならない（第四項前段の場合を除く。）。「しようとするとき」の認可であり、締結又は終了の日までに受ける。認可の
権限を行う行政機関に対して負う。 -/
@[provision "8/3", term "銀行は、第二条第十四項各号に掲げる行為を外国において委託する旨の契約を締結しようとするとき、又は当該契約を終了しようとするときは、内閣府令で定めるところにより、内閣総理大臣の認可を受けなければならない" en "when a bank intends to conclude a contract to entrust the acts listed in the items of Article 2, paragraph 14 abroad, or to terminate that contract, it must obtain the authorization of the Prime Minister as specified by Cabinet Office Order"]
def «第八条第三項の認可を受ける義務» (w : «第八条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «第八条第三項の契約» w «銀行» x ∧
      ¬ «第八条第四項により第三項を適用しない» w «銀行» x then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第八条第三項の認可の権限» «銀行»)
           deadline := .inAdvanceOf (w.«第八条第三項_契約を締結し又は終了しようとする日» x) }
  else none

/-- 第三項の義務を満たす: 締結又は終了の日までに、内閣府令で定めるところにより認可を受けた。 -/
@[provision "8/3"]
def «第八条第三項の認可を受ける義務を満たす» (w : «第八条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») : Prop :=
  ∀ d ∈ («第八条第三項の認可を受ける義務» w «銀行» x).toList,
    ∃ f ∈ (w.«第八条第三項_委託契約の認可を受けた日» x).toList,
      d.deadline.metBy f false = true ∧ w.«第八条第三項_内閣府令で定めるところにより認可を受けた» x = true

instance (w : «第八条の事実») (b : Ref «民法».«人») (x : Ref «第八条第三項の委託契約») :
    Decidable («第八条第三項の認可を受ける義務を満たす» w b x) := by
  unfold «第八条第三項の認可を受ける義務を満たす»; infer_instance

/-- 第四項後段: この場合において、当該銀行は、内閣府令で定めるところにより、あらかじめ、内閣総理大臣に
届け出なければならない。届出を受ける権限を行う行政機関に対して負う。 -/
@[provision "8/4", term "この場合において、当該銀行は、内閣府令で定めるところにより、あらかじめ、内閣総理大臣に届け出なければならない" en "in this case, the bank must notify the Prime Minister in advance as specified by Cabinet Office Order"]
def «第八条第四項の届出義務» (w : «第八条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ «第八条第四項により第三項を適用しない» w «銀行» x then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第八条第四項の届出の受理の権限» «銀行»)
           deadline := .inAdvanceOf (w.«第八条第三項_契約を締結し又は終了しようとする日» x) }
  else none

/-- 第四項後段の義務を満たす: あらかじめ、内閣府令で定めるところにより届け出た。 -/
@[provision "8/4"]
def «第八条第四項の届出義務を満たす» (w : «第八条の事実») («銀行» : Ref «民法».«人»)
    (x : Ref «第八条第三項の委託契約») : Prop :=
  ∀ d ∈ («第八条第四項の届出義務» w «銀行» x).toList,
    ∃ f ∈ (w.«第八条第四項_委託契約を届け出た日» x).toList,
      d.deadline.metBy f false = true ∧ w.«第八条第四項_内閣府令で定めるところにより届け出た» x = true

instance (w : «第八条の事実») (b : Ref «民法».«人») (x : Ref «第八条第三項の委託契約») :
    Decidable («第八条第四項の届出義務を満たす» w b x) := by
  unfold «第八条第四項の届出義務を満たす»; infer_instance

end «銀行法»
