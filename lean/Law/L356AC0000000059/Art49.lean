import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art47

/-! # 銀行法 第四十九条（外国銀行支店の届出）

第一項（外国銀行支店に係る外国銀行に生じた事由の届出、第一号〜第七号）と第二項（外国銀行支店が
しようとする変更の届出、第一号〜第四号）を符号化する。

* 第一項の届出には法律上の期限の定めがない（期限は「内閣府令で定めるところにより」に委ねられて
  いる）ので `Deadline.continuing` とし、内閣府令で定めるところにより届け出たかを入力として問う。
* 第二項は「しようとするとき」の届出であり、変更をする日に対する `Deadline.inAdvanceOf` とする。
* 「内閣府令で定める場合」（第一項第七号、第二項第一号括弧書・第四号）は `status "delegated"` の
  入力とする。
* 「内閣府令で定めるところにより」届け出たか（`«第四十九条第一項_内閣府令で定めるところにより届け出た»`・
  `«第四十九条第二項_内閣府令で定めるところにより届け出た»`）も `status "delegated"` の入力であり、施行規則第三十三条
  第四項の提出義務を満たすかの定義が `defines` で答える。同項の義務は外国銀行支店（その外国銀行から定まる。）が負うので、
  この事実は外国銀行と事由（変更）を受け取る。

読み方（関係による符号化。`Horei.Relation`）:

* 外国銀行は人（`Ref «民法».«人»`）であり、規定はこれを `«外国銀行»` として受け取る。「外国銀行支店」は第四十七条
  第二項の外国銀行支店（外国銀行の営業所）であり、その外国銀行が外国銀行支店を有することを `«外国銀行支店»`
  （第四十七条の `«第四十七条第二項_外国銀行支店»` を呼ぶ。）で判断する（旧符号化は届出をする者の記録が
  第四十七条の事実の記録と営業所の番号を持つていた。）。
* 届出の義務者「外国銀行支店」は、第四十七条第二項により一の銀行とみなされる外国銀行支店（一体として一の者。
  `«第四十七条第二項_一の銀行とみなされる外国銀行支店»`）とする。届出は内閣総理大臣に対するものであり、本条の
  届出の受理の権限（`«第四十九条第一項の届出の受理の権限»`・`«第四十九条第二項の届出の受理の権限»`）を第五十九条に
  より行う行政機関に対して負う。
* 第一項の外国銀行に生じた事由は実体（`«第四十九条第一項の事由»`）であり、その外国銀行に生じた事由をすべて挙げ
  （`«外国銀行に生じた事由»`）、種類、生じた日、届出の日、内閣府令で定めるところによるかをその事由の事実とする。
  第二項の外国銀行支店がしようとする変更も実体（`«第四十九条第二項の変更»`）である。
* 第二項第一号の位置の変更は位置を変更する営業所を、第二号の変更は新たに主たる外国銀行支店とする営業所を持ち、
  それが外国銀行支店であるか、従たる外国銀行支店であるか、支店であるか（支店でない営業所を除く。）は第四十七条の
  定義と事実で判断する（旧符号化は「支店でない営業所であるか」を変更の真偽値としていた。）。第一号括弧書の内閣府令
  で定める場合は変更についての事実とする。
* 旧符号化の `lint: allow party 49/1`（当該外国銀行支店に係る外国銀行は事由が生じた者として現れるにとどまる）は、
  規定が外国銀行を `«外国銀行»` として受け取り第四十七条の定義で確かめるようになつたため削除した。
  届出義務は、その者が「外国銀行支店に係る外国銀行」であることを施行規則第三十四条の二の定義
  `«第四十七条第二項_外国銀行支店を一の銀行とみなす»`（第四十七条第二項により外国銀行支店が一の銀行とみなされる外国銀行）で
  確かめる。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項各号: 当該外国銀行支店に係る外国銀行に生じた事由の種類。 -/
@[provision "49/1", term "次の各号" en "the following items (kinds of event concerning the foreign bank)"]
inductive «外国銀行の事由の種類» where
  /-- 第一号: 資本金又は出資の額を変更した。 -/
  | «資本金又は出資の額の変更»
  /-- 第二号: 商号又は本店の所在地を変更した。 -/
  | «商号又は本店の所在地の変更»
  /-- 第三号: 合併をした。 -/
  | «合併»
  /-- 第三号: 会社分割により事業を承継させ、又は承継した。 -/
  | «会社分割による事業の承継»
  /-- 第三号: 事業の全部又は重要な一部の譲渡又は譲受けをした。 -/
  | «事業の全部又は重要な一部の譲渡又は譲受け»
  /-- 第四号: 解散をした。 -/
  | «解散»
  /-- 第四号: 銀行業の廃止をした。 -/
  | «銀行業の廃止»
  /-- 第五号: 銀行業に係る免許（当該免許に類する許可、登録その他の行政処分を含む。）を取り消された。 -/
  | «銀行業に係る免許の取消し»
  /-- 第六号: 破産手続開始の決定があつた。 -/
  | «破産手続開始の決定»
  /-- 第七号: その他内閣府令で定める場合に該当する事由。 -/
  | «その他の事由»
  deriving Repr, DecidableEq
attribute [provision "49/1/1", term "資本金又は出資の額を変更したとき" en "when it has changed the amount of its stated capital or contributions"] «銀行法».«外国銀行の事由の種類».«資本金又は出資の額の変更»
attribute [provision "49/1/2", term "商号又は本店の所在地を変更したとき" en "when it has changed its trade name or the location of its head office"] «銀行法».«外国銀行の事由の種類».«商号又は本店の所在地の変更»
attribute [provision "49/1/3", term "合併をし" en "effected a merger"] «銀行法».«外国銀行の事由の種類».«合併»
attribute [provision "49/1/3", term "会社分割により事業を承継させ、若しくは承継し" en "caused a business to be succeeded to, or succeeded to a business, through a company split"] «銀行法».«外国銀行の事由の種類».«会社分割による事業の承継»
attribute [provision "49/1/3", term "事業の全部若しくは重要な一部の譲渡若しくは譲受け" en "transfer or acceptance of transfer of the whole or a material part of its business"] «銀行法».«外国銀行の事由の種類».«事業の全部又は重要な一部の譲渡又は譲受け»
attribute [provision "49/1/4", term "解散" en "dissolution"] «銀行法».«外国銀行の事由の種類».«解散»
attribute [provision "49/1/4", term "銀行業の廃止" en "discontinuance of the banking business"] «銀行法».«外国銀行の事由の種類».«銀行業の廃止»
attribute [provision "49/1/5", term "銀行業に係る免許（当該免許に類する許可、登録その他の行政処分を含む。）を取り消されたとき" en "when its licence for banking business (including permissions, registrations and other administrative dispositions similar to such a licence) has been revoked"] «銀行法».«外国銀行の事由の種類».«銀行業に係る免許の取消し»
attribute [provision "49/1/6", term "破産手続開始の決定があつたとき" en "when an order commencing bankruptcy proceedings has been made"] «銀行法».«外国銀行の事由の種類».«破産手続開始の決定»
attribute [provision "49/1/7", term "その他内閣府令で定める場合" en "other cases specified by Cabinet Office Order"] «銀行法».«外国銀行の事由の種類».«その他の事由»

/-- 第一項: 当該外国銀行支店に係る外国銀行に生じた一の事由（「その旨」として届け出られるもの）。 -/
@[provision "49/1", term "当該外国銀行支店に係る外国銀行が次の各号のいずれかに該当するとき" en "when the foreign bank to which the foreign bank branch pertains falls under any of the following items (one such event)", entity]
structure «第四十九条第一項の事由» where
  deriving Repr, DecidableEq

/-- 第二項各号: 外国銀行支店がしようとする変更の種類。 -/
@[provision "49/2", term "次の各号" en "the following items (kinds of change of the foreign bank branch)"]
inductive «外国銀行支店の変更の種類» where
  /-- 第一号: 主たる外国銀行支店又は従たる外国銀行支店の位置の変更。位置を変更する営業所を伴う。 -/
  | «位置の変更» («位置を変更する営業所» : Ref «商法».«営業所»)
  /-- 第二号: 従たる外国銀行支店を主たる外国銀行支店とし、主たる外国銀行支店を従たる外国銀行支店とする。新たに
  主たる外国銀行支店とする営業所を伴う。 -/
  | «主たる外国銀行支店の変更» («新たに主たる外国銀行支店とする営業所» : Ref «商法».«営業所»)
  /-- 第三号: 外国銀行支店の事業年度の変更。 -/
  | «事業年度の変更»
  /-- 第四号: その他内閣府令で定める場合に該当する変更。 -/
  | «その他の変更»
  deriving Repr, DecidableEq
attribute [provision "49/2/1", term "主たる外国銀行支店又は従たる外国銀行支店の位置の変更" en "change of location of the principal or a subordinate foreign bank branch"] «銀行法».«外国銀行支店の変更の種類».«位置の変更»
attribute [provision "49/2/2", term "従たる外国銀行支店（支店でない営業所を除く。以下この号において同じ。）を主たる外国銀行支店とし、主たる外国銀行支店を従たる外国銀行支店としようとする" en "intends to make a subordinate foreign bank branch (excluding business offices that are not branches) the principal foreign bank branch and the principal foreign bank branch a subordinate one"] «銀行法».«外国銀行支店の変更の種類».«主たる外国銀行支店の変更»
attribute [provision "49/2/3", term "外国銀行支店の事業年度の変更をしようとするとき" en "when it intends to change the business year of the foreign bank branch"] «銀行法».«外国銀行支店の変更の種類».«事業年度の変更»
attribute [provision "49/2/4", term "その他内閣府令で定める場合" en "other cases specified by Cabinet Office Order"] «銀行法».«外国銀行支店の変更の種類».«その他の変更»

/-- 第二項: 外国銀行支店がしようとする一の変更（「その旨」として届け出られるもの）。 -/
@[provision "49/2", term "外国銀行支店は、次の各号のいずれかに該当するとき" en "when the foreign bank branch falls under any of the following items (one such intended change)", entity]
structure «第四十九条第二項の変更» where
  deriving Repr, DecidableEq

/-- 第四十九条の判断に必要な、外国銀行とその外国銀行支店（第四十七条の事実）、外国銀行に生じた事由及び外国銀行
支店がしようとする変更とその届出に関する事実。 -/
@[provision "49", situation]
structure «第四十九条の事実» extends «第四十七条の外国銀行の事実» where
  /-- 第一項: その外国銀行に生じた事由（すべてを挙げる。）。 -/
  «外国銀行に生じた事由» : («外国銀行» : Ref «民法».«人») → List (Ref «第四十九条第一項の事由»)
  /-- 第一項: 事由の種類。 -/
  «第四十九条第一項_事由の種類» : Ref «第四十九条第一項の事由» → «外国銀行の事由の種類»
  /-- 第一項: 事由が生じた日。 -/
  «第四十九条第一項_事由が生じた日» : Ref «第四十九条第一項の事由» → Date
  /-- 第一項第三号括弧書: その事業の譲渡又は譲受けが当該外国銀行支店のみに係るものであるか。 -/
  «第四十九条第一項第三号_当該外国銀行支店のみに係るものである» : Ref «第四十九条第一項の事由» → Bool
  /-- 第一項第四号括弧書: その解散が合併によるものであるか。 -/
  «第四十九条第一項第四号_合併によるものである» : Ref «第四十九条第一項の事由» → Bool
  /-- 第一項第七号: その事由が内閣府令で定める場合に該当するか（委任事項）。 -/
  «第四十九条第一項第七号の内閣府令で定める場合に該当する» : Ref «第四十九条第一項の事由» → Bool
  /-- 第一項: その事由を内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «第四十九条第一項_届出の日» : Ref «第四十九条第一項の事由» → Option Date
  /-- 第一項: その外国銀行の外国銀行支店が、その事由を内閣府令で定めるところにより（その定める方法・期限に従つて）
  届け出たか（委任事項。施行規則第三十三条第四項が、届出をする外国銀行支店をその外国銀行から定めて答えるので、
  外国銀行を受け取る。）。 -/
  «第四十九条第一項_内閣府令で定めるところにより届け出た» :
    («外国銀行» : Ref «民法».«人») → Ref «第四十九条第一項の事由» → Bool
  /-- 第二項: その外国銀行の外国銀行支店がしようとする変更（すべてを挙げる。）。 -/
  «外国銀行支店がしようとする変更» : («外国銀行» : Ref «民法».«人») → List (Ref «第四十九条第二項の変更»)
  /-- 第二項: 変更の種類。 -/
  «第四十九条第二項_変更の種類» : Ref «第四十九条第二項の変更» → «外国銀行支店の変更の種類»
  /-- 第二項: 変更をしようとする日。 -/
  «第四十九条第二項_変更をしようとする日» : Ref «第四十九条第二項の変更» → Date
  /-- 第二項第一号括弧書: その位置の変更が内閣府令で定める場合に該当するか（委任事項。位置の変更である場合に
  限つて問う。）。 -/
  «第四十九条第二項第一号の内閣府令で定める場合に該当する» : Ref «第四十九条第二項の変更» → Bool
  /-- 第二項第四号: その変更が内閣府令で定める場合に該当するか（委任事項）。 -/
  «第四十九条第二項第四号の内閣府令で定める場合に該当する» : Ref «第四十九条第二項の変更» → Bool
  /-- 第二項: その変更を内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «第四十九条第二項_届出の日» : Ref «第四十九条第二項の変更» → Option Date
  /-- 第二項: その外国銀行の外国銀行支店が、その変更を内閣府令で定めるところにより届け出たか（委任事項。施行規則
  第三十三条第四項が答える。第一項の事実と同じく外国銀行を受け取る。）。 -/
  «第四十九条第二項_内閣府令で定めるところにより届け出た» :
    («外国銀行» : Ref «民法».«人») → Ref «第四十九条第二項の変更» → Bool
attribute [provision "49/1", term "当該外国銀行支店に係る外国銀行が次の各号のいずれかに該当するとき" en "the foreign bank to which the foreign bank branch pertains falls under any of the following items (the events concerned)"] «銀行法».«第四十九条の事実».«外国銀行に生じた事由»
attribute [provision "49/1", term "次の各号のいずれか" en "which of the following items (kind of event)"] «銀行法».«第四十九条の事実».«第四十九条第一項_事由の種類»
attribute [provision "49/1", term "該当するとき" context "いずれかに該当するときは" en "when it falls under (date on which the event occurred)"] «銀行法».«第四十九条の事実».«第四十九条第一項_事由が生じた日»
attribute [provision "49/1/3", term "当該外国銀行支店のみに係るもの" en "relates only to the foreign bank branch"] «銀行法».«第四十九条の事実».«第四十九条第一項第三号_当該外国銀行支店のみに係るものである»
attribute [provision "49/1/4", term "合併によるもの" en "is due to a merger"] «銀行法».«第四十九条の事実».«第四十九条第一項第四号_合併によるものである»
attribute [provision "49/1/7", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order (whether the event falls under them)" status "delegated"] «銀行法».«第四十九条の事実».«第四十九条第一項第七号の内閣府令で定める場合に該当する»
attribute [provision "49/1", term "その旨を内閣総理大臣に届け出" en "notified the Prime Minister thereof (date)"] «銀行法».«第四十九条の事実».«第四十九条第一項_届出の日»
attribute [provision "49/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (whether the notification complied)" status "delegated"] «銀行法».«第四十九条の事実».«第四十九条第一項_内閣府令で定めるところにより届け出た»
attribute [provision "49/2", term "外国銀行支店は、次の各号のいずれかに該当するとき" en "the foreign bank branch falls under any of the following items (the changes concerned)"] «銀行法».«第四十九条の事実».«外国銀行支店がしようとする変更»
attribute [provision "49/2", term "次の各号のいずれか" en "which of the following items (kind of change)"] «銀行法».«第四十九条の事実».«第四十九条第二項_変更の種類»
attribute [provision "49/2", term "該当するとき" context "いずれかに該当するときは" en "when it falls under (date on which the branch intends to make the change)"] «銀行法».«第四十九条の事実».«第四十九条第二項_変更をしようとする日»
attribute [provision "49/2/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order (whether the relocation falls under them)" status "delegated"] «銀行法».«第四十九条の事実».«第四十九条第二項第一号の内閣府令で定める場合に該当する»
attribute [provision "49/2/4", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order (whether the change falls under them)" status "delegated"] «銀行法».«第四十九条の事実».«第四十九条第二項第四号の内閣府令で定める場合に該当する»
attribute [provision "49/2", term "その旨を内閣総理大臣に届け出" en "notified the Prime Minister thereof (date)"] «銀行法».«第四十九条の事実».«第四十九条第二項_届出の日»
attribute [provision "49/2", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (whether the notification complied)" status "delegated"] «銀行法».«第四十九条の事実».«第四十九条第二項_内閣府令で定めるところにより届け出た»

/-! ## 権限 -/

/-- 第一項: 外国銀行に生じた事由の届出を受理する権限。 -/
@[provision "49/1", term "内閣総理大臣に届け出"
    en "notify the Prime Minister (authority to receive notifications of events concerning the foreign bank)"]
def «第四十九条第一項の届出の受理の権限» : Ref «権限» := named% "銀行法第四十九条第一項の届出の受理"

/-- 第二項: 外国銀行支店がしようとする変更の届出を受理する権限。 -/
@[provision "49/2", term "内閣総理大臣に届け出"
    en "notify the Prime Minister (authority to receive notifications of changes to a foreign bank branch)"]
def «第四十九条第二項の届出の受理の権限» : Ref «権限» := named% "銀行法第四十九条第二項の届出の受理"

/-! ## 外国銀行支店 -/

/-- 第四十七条第二項: 外国銀行支店（第四十七条第一項の免許を受けた外国銀行の主たる外国銀行支店及び従たる外国銀行
支店）。その外国銀行の営業所のうちに、同条第二項の定義 `«第四十七条第二項_外国銀行支店»` による外国銀行支店が
ある。 -/
@[provision "49/1", term "当該外国銀行支店に係る外国銀行" en "the foreign bank to which the foreign bank branch pertains"]
def «外国銀行支店» (w : «第四十七条の外国銀行の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  ∃ o ∈ w.«置く営業所» «外国銀行», o ∈ «第四十七条第二項_外国銀行支店» w «外国銀行»

instance (w : «第四十七条の外国銀行の事実») (f : Ref «民法».«人») : Decidable («外国銀行支店» w f) := by
  unfold «外国銀行支店»; infer_instance

/-- 届出をする外国銀行支店（第四十七条第二項により一の銀行とみなされる外国銀行支店。一体として一の者）。 -/
@[provision "49/1", term "外国銀行支店" context "外国銀行支店は、" en "foreign bank branch (making the notification)"]
def «第四十九条_届出をする外国銀行支店» (w : «第四十七条の外国銀行の事実») («外国銀行» : Ref «民法».«人») :
    Ref «民法».«人» :=
  «第四十七条第二項_一の銀行とみなされる外国銀行支店» w «外国銀行»

/-! ## 第一項 -/

/-- 第一項第三号: 合併をし、会社分割により事業を承継させ、若しくは承継し、又は事業の全部若しくは
重要な一部の譲渡若しくは譲受け（当該外国銀行支店のみに係るものを除く。）をしたとき。 -/
@[provision "49/1/3", term "合併をし、会社分割により事業を承継させ、若しくは承継し、又は事業の全部若しくは重要な一部の譲渡若しくは譲受け（当該外国銀行支店のみに係るものを除く。）をしたとき" en "when it has effected a merger, caused a business to be succeeded to or succeeded to a business through a company split, or transferred or accepted the transfer of the whole or a material part of its business (excluding one relating only to the foreign bank branch)"]
def «第四十九条第一項第三号該当» (w : «第四十九条の事実») («事由» : Ref «第四十九条第一項の事由») : Prop :=
  match w.«第四十九条第一項_事由の種類» «事由» with
  | .«合併» => True
  | .«会社分割による事業の承継» => True
  | .«事業の全部又は重要な一部の譲渡又は譲受け» => w.«第四十九条第一項第三号_当該外国銀行支店のみに係るものである» «事由» = false
  | _ => False

instance (w : «第四十九条の事実») (e : Ref «第四十九条第一項の事由») : Decidable («第四十九条第一項第三号該当» w e) := by
  unfold «第四十九条第一項第三号該当»; split <;> infer_instance

/-- 第一項第四号: 解散（合併によるものを除く。）をし、又は銀行業の廃止をしたとき。 -/
@[provision "49/1/4", term "解散（合併によるものを除く。）をし、又は銀行業の廃止をしたとき" en "when it has dissolved (other than by merger) or discontinued its banking business"]
def «第四十九条第一項第四号該当» (w : «第四十九条の事実») («事由» : Ref «第四十九条第一項の事由») : Prop :=
  match w.«第四十九条第一項_事由の種類» «事由» with
  | .«解散» => w.«第四十九条第一項第四号_合併によるものである» «事由» = false
  | .«銀行業の廃止» => True
  | _ => False

instance (w : «第四十九条の事実») (e : Ref «第四十九条第一項の事由») : Decidable («第四十九条第一項第四号該当» w e) := by
  unfold «第四十九条第一項第四号該当»; split <;> infer_instance

/-- 第一項第七号: その他内閣府令で定める場合に該当するとき（内閣府令で定める場合に該当するかは委任事項の入力。）。 -/
@[provision "49/1/7", term "その他内閣府令で定める場合に該当するとき" en "when it falls under other cases specified by Cabinet Office Order"
    ]
def «第四十九条第一項第七号該当» (w : «第四十九条の事実») («事由» : Ref «第四十九条第一項の事由») : Prop :=
  w.«第四十九条第一項_事由の種類» «事由» = .«その他の事由» ∧
    w.«第四十九条第一項第七号の内閣府令で定める場合に該当する» «事由» = true

instance (w : «第四十九条の事実») (e : Ref «第四十九条第一項の事由») : Decidable («第四十九条第一項第七号該当» w e) := by
  unfold «第四十九条第一項第七号該当»; infer_instance

/-- 第一項: 外国銀行が次の各号のいずれかに該当する。 -/
@[provision "49/1", term "次の各号のいずれかに該当するとき" en "when it falls under any of the following items"]
def «第四十九条第一項各号のいずれかに該当する» (w : «第四十九条の事実») («事由» : Ref «第四十九条第一項の事由») :
    Prop :=
  w.«第四十九条第一項_事由の種類» «事由» = .«資本金又は出資の額の変更» ∨
    w.«第四十九条第一項_事由の種類» «事由» = .«商号又は本店の所在地の変更» ∨
  «第四十九条第一項第三号該当» w «事由» ∨ «第四十九条第一項第四号該当» w «事由» ∨
    w.«第四十九条第一項_事由の種類» «事由» = .«銀行業に係る免許の取消し» ∨
    w.«第四十九条第一項_事由の種類» «事由» = .«破産手続開始の決定» ∨
  «第四十九条第一項第七号該当» w «事由»

instance (w : «第四十九条の事実») (e : Ref «第四十九条第一項の事由») :
    Decidable («第四十九条第一項各号のいずれかに該当する» w e) := by
  unfold «第四十九条第一項各号のいずれかに該当する»; infer_instance

/-- 第一項: 外国銀行支店は、当該外国銀行支店に係る外国銀行が次の各号のいずれかに該当するときは、
内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない。法律に期限の定めは
ないので `.continuing` とし、期限・方法は内閣府令で定めるところによる。外国銀行支店（一の銀行とみなされる者）が、
届出の受理の権限を行う行政機関（第五十九条）に対して負う。 -/
@[provision "49/1", term "外国銀行支店は、当該外国銀行支店に係る外国銀行が次の各号のいずれかに該当するときは、内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない"
    en "when the foreign bank to which a foreign bank branch pertains falls under any of the following items, the foreign bank branch must notify the Prime Minister thereof as specified by Cabinet Office Order"]
def «第四十九条第一項の届出義務» (w : «第四十九条の事実») («外国銀行» : Ref «民法».«人»)
    («事由» : Ref «第四十九条第一項の事由») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
      «第四十七条第二項_外国銀行支店を一の銀行とみなす» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
      «事由» ∈ w.«外国銀行に生じた事由» «外国銀行» ∧
      «第四十九条第一項各号のいずれかに該当する» w «事由» then
    some { obligor := .person («第四十九条_届出をする外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第四十九条第一項の届出の受理の権限»
             («第四十九条_届出をする外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»))
           deadline := .continuing }
  else none

/-- 第一項の届出義務をその事由について満たす: 事由が生じた日以後に、内閣府令で定めるところにより届け出た
（義務が生じない場合を含む。）。 -/
@[provision "49/1", term "内閣府令で定めるところにより、その旨を内閣総理大臣に届け出" en "notified the Prime Minister thereof as specified by Cabinet Office Order"]
def «第四十九条第一項の届出義務を事由について満たす» (w : «第四十九条の事実») («外国銀行» : Ref «民法».«人»)
    («事由» : Ref «第四十九条第一項の事由») : Prop :=
  ∀ d ∈ («第四十九条第一項の届出義務» w «外国銀行» «事由»).toList,
    ∃ f ∈ (w.«第四十九条第一項_届出の日» «事由»).toList, w.«第四十九条第一項_事由が生じた日» «事由» ≤ f ∧
      d.deadline.metBy f (w.«第四十九条第一項_内閣府令で定めるところにより届け出た» «外国銀行» «事由») = true

instance (w : «第四十九条の事実») (f : Ref «民法».«人») (e : Ref «第四十九条第一項の事由») :
    Decidable («第四十九条第一項の届出義務を事由について満たす» w f e) := by
  unfold «第四十九条第一項の届出義務を事由について満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号括弧書: 内閣府令で定める場合（委任事項であり入力とする。）。 -/
@[provision "49/2/1", term "内閣府令で定める場合" en "cases specified by Cabinet Office Order exempt from notification of relocation" status "delegated"]
def «第四十九条第二項第一号の内閣府令で定める場合» (w : «第四十九条の事実») («変更» : Ref «第四十九条第二項の変更») :
    Prop :=
  w.«第四十九条第二項第一号の内閣府令で定める場合に該当する» «変更» = true

instance (w : «第四十九条の事実») (c : Ref «第四十九条第二項の変更») :
    Decidable («第四十九条第二項第一号の内閣府令で定める場合» w c) := by
  unfold «第四十九条第二項第一号の内閣府令で定める場合»; infer_instance

/-- 第二項第一号: 主たる外国銀行支店又は従たる外国銀行支店の位置の変更をしようとするとき（内閣府令で
定める場合を除く。）。位置を変更する営業所がその外国銀行の外国銀行支店である。 -/
@[provision "49/2/1", term "主たる外国銀行支店又は従たる外国銀行支店の位置の変更をしようとするとき（内閣府令で定める場合を除く。）" en "when it intends to change the location of the principal or a subordinate foreign bank branch (excluding cases specified by Cabinet Office Order)"]
def «第四十九条第二項第一号該当» (w : «第四十九条の事実») («外国銀行» : Ref «民法».«人»)
    («変更» : Ref «第四十九条第二項の変更») : Prop :=
  (match w.«第四十九条第二項_変更の種類» «変更» with
   | .«位置の変更» o => o ∈ «第四十七条第二項_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»
   | _ => False) ∧
  ¬ «第四十九条第二項第一号の内閣府令で定める場合» w «変更»

instance (w : «第四十九条の事実») (f : Ref «民法».«人») (c : Ref «第四十九条第二項の変更») :
    Decidable («第四十九条第二項第一号該当» w f c) := by
  unfold «第四十九条第二項第一号該当»; split <;> infer_instance

/-- 第二項第二号: 従たる外国銀行支店（支店でない営業所を除く。）を主たる外国銀行支店とし、主たる
外国銀行支店を従たる外国銀行支店としようとするとき。新たに主たる外国銀行支店とする営業所が従たる外国銀行支店で
あり、支店である。 -/
@[provision "49/2/2", term "従たる外国銀行支店（支店でない営業所を除く。以下この号において同じ。）を主たる外国銀行支店とし、主たる外国銀行支店を従たる外国銀行支店としようとするとき"
    en "when it intends to make a subordinate foreign bank branch (excluding business offices that are not branches) the principal foreign bank branch and the principal foreign bank branch a subordinate one"]
def «第四十九条第二項第二号該当» (w : «第四十九条の事実») («外国銀行» : Ref «民法».«人»)
    («変更» : Ref «第四十九条第二項の変更») : Prop :=
  match w.«第四十九条第二項_変更の種類» «変更» with
  | .«主たる外国銀行支店の変更» o =>
    o ∈ «第四十七条_従たる外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
    w.«第四十七条_営業所が支店である» o = true
  | _ => False

instance (w : «第四十九条の事実») (f : Ref «民法».«人») (c : Ref «第四十九条第二項の変更») :
    Decidable («第四十九条第二項第二号該当» w f c) := by
  unfold «第四十九条第二項第二号該当»; split <;> infer_instance

/-- 第二項第四号: その他内閣府令で定める場合に該当するとき（内閣府令で定める場合に該当するかは委任事項の入力。）。 -/
@[provision "49/2/4", term "その他内閣府令で定める場合に該当するとき" en "when it falls under other cases specified by Cabinet Office Order"]
def «第四十九条第二項第四号該当» (w : «第四十九条の事実») («変更» : Ref «第四十九条第二項の変更») : Prop :=
  w.«第四十九条第二項_変更の種類» «変更» = .«その他の変更» ∧
    w.«第四十九条第二項第四号の内閣府令で定める場合に該当する» «変更» = true

instance (w : «第四十九条の事実») (c : Ref «第四十九条第二項の変更») : Decidable («第四十九条第二項第四号該当» w c) := by
  unfold «第四十九条第二項第四号該当»; infer_instance

/-- 第二項: 次の各号のいずれかに該当する。 -/
@[provision "49/2", term "次の各号のいずれかに該当するとき" en "when it falls under any of the following items"]
def «第四十九条第二項各号のいずれかに該当する» (w : «第四十九条の事実») («外国銀行» : Ref «民法».«人»)
    («変更» : Ref «第四十九条第二項の変更») : Prop :=
  «第四十九条第二項第一号該当» w «外国銀行» «変更» ∨ «第四十九条第二項第二号該当» w «外国銀行» «変更» ∨
    w.«第四十九条第二項_変更の種類» «変更» = .«事業年度の変更» ∨ «第四十九条第二項第四号該当» w «変更»

instance (w : «第四十九条の事実») (f : Ref «民法».«人») (c : Ref «第四十九条第二項の変更») :
    Decidable («第四十九条第二項各号のいずれかに該当する» w f c) := by
  unfold «第四十九条第二項各号のいずれかに該当する»; infer_instance

/-- 第二項: 外国銀行支店は、次の各号のいずれかに該当するときは、内閣府令で定めるところにより、その旨を
内閣総理大臣に届け出なければならない。「しようとするとき」の届出であり、変更をする日までに
（あらかじめ）届け出る。外国銀行支店（一の銀行とみなされる者）が、届出の受理の権限を行う行政機関（第五十九条）に
対して負う。 -/
@[provision "49/2", term "外国銀行支店は、次の各号のいずれかに該当するときは、内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない"
    en "when it falls under any of the following items, a foreign bank branch must notify the Prime Minister thereof as specified by Cabinet Office Order"]
def «第四十九条第二項の届出義務» (w : «第四十九条の事実») («外国銀行» : Ref «民法».«人»)
    («変更» : Ref «第四十九条第二項の変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
      «変更» ∈ w.«外国銀行支店がしようとする変更» «外国銀行» ∧
      «第四十九条第二項各号のいずれかに該当する» w «外国銀行» «変更» then
    some { obligor := .person («第四十九条_届出をする外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第四十九条第二項の届出の受理の権限»
             («第四十九条_届出をする外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»))
           deadline := .inAdvanceOf (w.«第四十九条第二項_変更をしようとする日» «変更») }
  else none

/-- 第二項の届出義務をその変更について満たす: あらかじめ、内閣府令で定めるところにより届け出た（義務が生じない
場合を含む。）。 -/
@[provision "49/2", term "内閣府令で定めるところにより、その旨を内閣総理大臣に届け出" en "notified the Prime Minister thereof as specified by Cabinet Office Order"]
def «第四十九条第二項の届出義務を変更について満たす» (w : «第四十九条の事実») («外国銀行» : Ref «民法».«人»)
    («変更» : Ref «第四十九条第二項の変更») : Prop :=
  ∀ d ∈ («第四十九条第二項の届出義務» w «外国銀行» «変更»).toList,
    ∃ f ∈ (w.«第四十九条第二項_届出の日» «変更»).toList, d.deadline.metBy f false = true ∧
      w.«第四十九条第二項_内閣府令で定めるところにより届け出た» «外国銀行» «変更» = true

instance (w : «第四十九条の事実») (f : Ref «民法».«人») (c : Ref «第四十九条第二項の変更») :
    Decidable («第四十九条第二項の届出義務を変更について満たす» w f c) := by
  unfold «第四十九条第二項の届出義務を変更について満たす»; infer_instance

end «銀行法»
