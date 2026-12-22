import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_9
import Law.L356AC0000000059.Art52_17

/-! # 銀行法 第五十五条（認可の失効）

第一項（この法律の規定による認可を受けた日から六月以内に認可を受けた事項を実行しなかつたときの失効と、
やむを得ない理由がある場合にあらかじめ内閣総理大臣の承認を受けたときの例外）、第二項（主要株主認可の失効）、
第三項（銀行持株会社に係る第五十二条の十七の認可の失効）を符号化する。

* 第一項の主体（銀行、銀行主要株主、銀行持株会社）は第二条の `«銀行»`・`«銀行主要株主»`・`«銀行持株会社»` で
  判断する。
* 「六月以内」は認可を受けた日の翌日から起算する（`Period.lastDay`）。ただし書の「あらかじめ」は、その期間の
  末日までに承認を受けたこととする。「やむを得ない理由」は判断を要する事項（`status "open"`）とする。
* 第二項の、当該銀行を子会社とすることについての第五十二条の十七第一項若しくは第三項ただし書又は第五十二条の
  二十三第三項若しくは第四項ただし書の認可は、その認可を受けた日を入力とする。
* 効力を失つているかは、判断の日 `asOf` において判定する。

読み方（関係による符号化。`Horei.Relation`）:

* 一の認可は実体（`«第五十五条の認可»`）であり、認可を受けた者（人）、根拠、認可を受けた日、実行した日、
  やむを得ない理由、承認を受けた日、第二項の子会社とすることについての認可を受けた日は、その認可の事実
  （`«第五十五条の事実»`）とする。参照符号化は一件の認可を一つの記録とし、根拠の列挙が第五十二条の九・第五十二条の
  十七の事実の記録を持つていた。
* 根拠の列挙 `«第五十五条_認可の根拠»` は、主要株主認可（第五十二条の九第一項又は第二項ただし書の認可）には
  同条の取引等（`«主要株主となる取引等»`）を、第五十二条の十七第一項又は第三項ただし書の認可には同条の取引等
  （`«持株会社となる取引等»`）を持たせ、その取引等の事実（同条の状況）で判断する。本条の状況は両条の状況を
  拡張する。
* 第一項括弧書の「第五十二条の九第一項の認可のうち設立に係るものを受けた者」は、根拠の取引等が同条の設立であり、
  認可を受けた者がその設立をしようとする者として挙げられ、同条第一項の認可を受けた日があることとする（認可を
  受けたかを問うので、同項括弧書の認可を要しない者の除外は判断しない。）。「第五十二条の十七第一項の認可を受けた
  者」は、根拠の取引等について同条第一項の認可を受けた日があることとする。
* 第一項の銀行主要株主は、認可を受けた者がこの状況の人（`«この状況の人»`）のいずれかの銀行の銀行主要株主で
  あることとする（参照符号化は関係者の一覧を探していた。）。
* 第二項の「保有者でなくなつた」は第五十二条の九の取引等の事実の保有者でなくなつた日で、第三項の「銀行を子会社と
  する持株会社でなくなつた」は第五十二条の十七の取引等の事実の持株会社でなくなつた日で判断する。
-/

-- lint: allow party 55/2 「当該主要株主認可に係る銀行」は第五十二条の九の認可（取引等）で特定される銀行であり、失効は銀行主要株主が保有者でなくなつた日又はその銀行を子会社とすることについての認可を受けた日で決まる。銀行の地位は同条の認可の判断で尽きている。

-- lint: allow party 55/3 「当該認可に係る銀行持株会社」は第五十二条の十七の認可の取引等で特定され、「銀行を子会社とする持株会社でなくなつた」ときはもはや銀行持株会社ではない。失効は同条の取引等の持株会社でなくなつた日（同条が銀行・持株会社の定義で判断する事由）で決まる。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第五十五条: この法律の規定による一の認可。 -/
@[provision "55/1", term "この法律の規定による認可" en "authorization under this Act", entity]
structure «第五十五条の認可» where
  deriving Repr, DecidableEq

/-- 第五十五条: 認可の根拠となつた規定（この法律の規定のうち、第二項・第三項が掲げるもの）。 -/
@[provision "55/1", term "この法律の規定による" en "under the provisions of this Act"]
inductive «第五十五条_認可の根拠» where
  /-- 第二項: 第五十二条の九第一項又は第二項ただし書の認可（主要株主認可）。同条の取引等を伴う。 -/
  | «主要株主認可» («主要株主認可に係る取引等» : Ref «主要株主となる取引等»)
  /-- 第三項: 第五十二条の十七第一項又は第三項ただし書の認可。同条の取引等を伴う。 -/
  | «第五十二条の十七の認可» («第五十二条の十七の認可に係る取引等» : Ref «持株会社となる取引等»)
  deriving Repr, DecidableEq
attribute [provision "55/2", term "第五十二条の九第一項又は第二項ただし書の認可（以下この項において「主要株主認可」という" en "authorization under Article 52-9(1) or the proviso to (2) (\"major shareholder authorization\")"] «銀行法».«第五十五条_認可の根拠».«主要株主認可»
attribute [provision "55/3", term "第五十二条の十七第一項又は第三項ただし書の認可" en "authorization under Article 52-17(1) or the proviso to (3)"] «銀行法».«第五十五条_認可の根拠».«第五十二条の十七の認可»

/-- 第五十五条の判断に必要な、認可に関する事実（第五十二条の九・第五十二条の十七の状況を拡張する。）。 -/
@[provision "55", situation]
structure «第五十五条の事実» extends «第五十二条の九の事実», «第五十二条の十七の事実» where
  /-- 認可を受けた者。 -/
  «第五十五条_認可を受けた者» : Ref «第五十五条の認可» → Ref «民法».«人»
  /-- 認可の根拠となつた規定（第二項・第三項が掲げる規定のいずれでもなければ none）。 -/
  «第五十五条_認可の根拠となつた規定» : Ref «第五十五条の認可» → Option «第五十五条_認可の根拠»
  /-- 第一項: 当該認可を受けた日。 -/
  «第五十五条_認可を受けた日» : Ref «第五十五条の認可» → Date
  /-- 第一項: 当該認可を受けた事項を実行した日（実行していなければ none）。 -/
  «第五十五条_認可を受けた事項を実行した日» : Ref «第五十五条の認可» → Option Date
  /-- 第一項ただし書: 六月以内に実行しないことについてやむを得ない理由があるか（判断を要する事項）。 -/
  «第五十五条_実行しないことについてやむを得ない理由がある» : Ref «第五十五条の認可» → Bool
  /-- 第一項ただし書: 内閣総理大臣の承認を受けた日（受けていなければ none）。 -/
  «第五十五条第一項ただし書の承認を受けた日» : Ref «第五十五条の認可» → Option Date
  /-- 第二項: 当該主要株主認可に係る銀行を子会社とすることについて、第五十二条の十七第一項若しくは第三項
  ただし書又は第五十二条の二十三第三項若しくは第四項ただし書の認可を受けた日（受けていなければ none）。
  主要株主認可である場合に限つて問う。 -/
  «第五十五条_主要株主認可に係る銀行を子会社とすることについての認可を受けた日» :
    Ref «第五十五条の認可» → Option Date
attribute [provision "55/1", term "この法律の規定による認可を受け" en "receive an authorization under this Act (the person who received it)"] «銀行法».«第五十五条の事実».«第五十五条_認可を受けた者»
attribute [provision "55/1", term "この法律の規定による" en "under the provisions of this Act (the provision under which it was granted)"] «銀行法».«第五十五条の事実».«第五十五条_認可の根拠となつた規定»
attribute [provision "55/1", term "この法律の規定による認可を受けた日" en "date of receiving the authorization under this Act"] «銀行法».«第五十五条の事実».«第五十五条_認可を受けた日»
attribute [provision "55/1", term "当該認可を受けた事項を実行し" en "implement the authorized matter (date)"] «銀行法».«第五十五条の事実».«第五十五条_認可を受けた事項を実行した日»
attribute [provision "55/1", term "やむを得ない理由" en "unavoidable reason"] «銀行法».«第五十五条の事実».«第五十五条_実行しないことについてやむを得ない理由がある»
attribute [provision "55/1", term "内閣総理大臣の承認を受け" actor "内閣総理大臣" en "obtain the approval of the Prime Minister (date)"] «銀行法».«第五十五条の事実».«第五十五条第一項ただし書の承認を受けた日»
attribute [provision "55/2", term "当該主要株主認可に係る銀行を子会社とすることについて第五十二条の十七第一項若しくは第三項ただし書若しくは第五十二条の二十三第三項若しくは第四項ただし書の認可を受け" en "receive an authorization under Article 52-17(1) or the proviso to (3) or Article 52-23(3) or the proviso to (4) for making the bank concerned a subsidiary (date)"] «銀行法».«第五十五条の事実».«第五十五条_主要株主認可に係る銀行を子会社とすることについての認可を受けた日»

/-! ## 第一項 六月以内に実行しなかつたときの失効 -/

/-- 第一項括弧書: 第五十二条の九第一項の認可のうち設立に係るものを受けた者（銀行の主要株主基準値以上の数の
議決権の保有者である会社その他の法人の設立をしようとする者として同項の認可を受けた。）。 -/
@[provision "55/1", term "第五十二条の九第一項の認可のうち設立に係るものを受けた者" en "a person who received an authorization under Article 52-9(1) relating to an incorporation"]
def «第五十五条_第五十二条の九第一項の認可のうち設立に係るものを受けた者» (w : «第五十五条の事実»)
    («認可» : Ref «第五十五条の認可») : Prop :=
  match w.«第五十五条_認可の根拠となつた規定» «認可» with
  | some (.«主要株主認可» t) =>
    «主要株主基準値以上の議決権の保有者である法人の設立» w.«to第五十二条の九の事実» t ∧
    w.«第五十五条_認可を受けた者» «認可» ∈ w.«主要株主である法人の設立をしようとする者» t ∧
    (w.«主要株主に係る第一項の認可を受けた日» t).isSome = true
  | _ => False

instance (w : «第五十五条の事実») (x : Ref «第五十五条の認可») :
    Decidable («第五十五条_第五十二条の九第一項の認可のうち設立に係るものを受けた者» w x) := by
  unfold «第五十五条_第五十二条の九第一項の認可のうち設立に係るものを受けた者»
  split <;> infer_instance

/-- 第一項括弧書: 第五十二条の十七第一項の認可を受けた者。 -/
@[provision "55/1", term "第五十二条の十七第一項の認可を受けた者" en "a person who received an authorization under Article 52-17(1)"]
def «第五十五条_第五十二条の十七第一項の認可を受けた者» (w : «第五十五条の事実»)
    («認可» : Ref «第五十五条の認可») : Prop :=
  match w.«第五十五条_認可の根拠となつた規定» «認可» with
  | some (.«第五十二条の十七の認可» t) => (w.«第一項の認可を受けた日» t).isSome = true
  | _ => False

instance (w : «第五十五条の事実») (x : Ref «第五十五条の認可») :
    Decidable («第五十五条_第五十二条の十七第一項の認可を受けた者» w x) := by
  unfold «第五十五条_第五十二条の十七第一項の認可を受けた者»
  split <;> infer_instance

/-- 第一項: 銀行、銀行主要株主（第五十二条の九第一項の認可のうち設立に係るものを受けた者を含む。）又は
銀行持株会社（第五十二条の十七第一項の認可を受けた者を含む。）である（認可を受けた者について判断する。）。 -/
@[provision "55/1", term "銀行、銀行主要株主（第五十二条の九第一項の認可のうち設立に係るものを受けた者を含む。）又は銀行持株会社（第五十二条の十七第一項の認可を受けた者を含む。）" en "a bank, a bank's major shareholder (including a person who received an authorization under Article 52-9(1) relating to an incorporation) or a bank holding company (including a person who received an authorization under Article 52-17(1))"]
def «第五十五条_銀行銀行主要株主又は銀行持株会社» (w : «第五十五条の事実») («認可» : Ref «第五十五条の認可») :
    Prop :=
  «銀行» w.«to銀行の事実» (w.«第五十五条_認可を受けた者» «認可») ∨
  (∃ b ∈ w.«この状況の人», «銀行主要株主» w.«to銀行主要株主の事実» (w.«第五十五条_認可を受けた者» «認可») b) ∨
  «第五十五条_第五十二条の九第一項の認可のうち設立に係るものを受けた者» w «認可» ∨
  «銀行持株会社» w.«to持株会社の事実» (w.«第五十五条_認可を受けた者» «認可») ∨
  «第五十五条_第五十二条の十七第一項の認可を受けた者» w «認可»

instance (w : «第五十五条の事実») (x : Ref «第五十五条の認可») :
    Decidable («第五十五条_銀行銀行主要株主又は銀行持株会社» w x) := by
  unfold «第五十五条_銀行銀行主要株主又は銀行持株会社»; infer_instance

/-- 第一項: 認可を受けた日から六月。 -/
@[provision "55/1", term "この法律の規定による認可を受けた日から六月" en "six months from the day of receiving the authorization under this Act"]
def «第五十五条_認可を受けた事項を実行すべき期間» : Period := .months 6

/-- 第一項: 認可を受けた日から六月以内に当該認可を受けた事項を実行しなかつた（判断の日 asOf において
六月の期間が経過しており、その期間内に実行していない。）。 -/
@[provision "55/1", term "この法律の規定による認可を受けた日から六月以内に当該認可を受けた事項を実行しなかつた" en "did not implement the authorized matter within six months from the day of receiving the authorization"]
def «第五十五条_六月以内に認可を受けた事項を実行しなかつた» (w : «第五十五条の事実»)
    («認可» : Ref «第五十五条の認可») (asOf : Date) : Prop :=
  let «末日» := Period.lastDay (w.«第五十五条_認可を受けた日» «認可») «第五十五条_認可を受けた事項を実行すべき期間»
  «末日» < asOf ∧
  ¬ (∃ e ∈ (w.«第五十五条_認可を受けた事項を実行した日» «認可»).toList,
      w.«第五十五条_認可を受けた日» «認可» ≤ e ∧ e ≤ «末日»)

instance (w : «第五十五条の事実») (x : Ref «第五十五条の認可») (asOf : Date) :
    Decidable («第五十五条_六月以内に認可を受けた事項を実行しなかつた» w x asOf) := by
  unfold «第五十五条_六月以内に認可を受けた事項を実行しなかつた»; infer_instance

/-- 第一項ただし書: やむを得ない理由（判断を要する事項）。 -/
@[provision "55/1", term "やむを得ない理由がある" en "there is an unavoidable reason" status "open"]
def «第五十五条_やむを得ない理由がある» (w : «第五十五条の事実») («認可» : Ref «第五十五条の認可») : Prop :=
  w.«第五十五条_実行しないことについてやむを得ない理由がある» «認可» = true

instance (w : «第五十五条の事実») (x : Ref «第五十五条の認可») :
    Decidable («第五十五条_やむを得ない理由がある» w x) := by
  unfold «第五十五条_やむを得ない理由がある»; infer_instance

/-- 第一項ただし書: やむを得ない理由がある場合において、あらかじめ（実行すべき期間の末日までに）内閣総理
大臣の承認を受けた。 -/
@[provision "55/1", term "やむを得ない理由がある場合において、あらかじめ内閣総理大臣の承認を受けた" en "where there is an unavoidable reason, has obtained the Prime Minister's approval in advance"]
def «第五十五条第一項ただし書の承認を受けた» (w : «第五十五条の事実») («認可» : Ref «第五十五条の認可») : Prop :=
  «第五十五条_やむを得ない理由がある» w «認可» ∧
  ∃ a ∈ (w.«第五十五条第一項ただし書の承認を受けた日» «認可»).toList,
    (Deadline.inAdvanceOf (Period.lastDay (w.«第五十五条_認可を受けた日» «認可») «第五十五条_認可を受けた事項を実行すべき期間»)).metBy a false = true

instance (w : «第五十五条の事実») (x : Ref «第五十五条の認可») :
    Decidable («第五十五条第一項ただし書の承認を受けた» w x) := by
  unfold «第五十五条第一項ただし書の承認を受けた»; infer_instance

/-- 第一項: 銀行、銀行主要株主又は銀行持株会社がこの法律の規定による認可を受けた日から六月以内に当該認可を
受けた事項を実行しなかつたときは、当該認可は、効力を失う。ただし、やむを得ない理由がある場合において、
あらかじめ内閣総理大臣の承認を受けたときは、この限りでない。 -/
@[provision "55/1", term "銀行、銀行主要株主（第五十二条の九第一項の認可のうち設立に係るものを受けた者を含む。）又は銀行持株会社（第五十二条の十七第一項の認可を受けた者を含む。）がこの法律の規定による認可を受けた日から六月以内に当該認可を受けた事項を実行しなかつたときは、当該認可は、効力を失う。ただし、やむを得ない理由がある場合において、あらかじめ内閣総理大臣の承認を受けたときは、この限りでない" en "where a bank, a bank's major shareholder or a bank holding company has not implemented the authorized matter within six months from the day of receiving an authorization under this Act, the authorization lapses; this does not apply where there is an unavoidable reason and the Prime Minister's approval has been obtained in advance"]
def «第五十五条第一項_認可が効力を失う» (w : «第五十五条の事実») («認可» : Ref «第五十五条の認可») (asOf : Date) :
    Prop :=
  unless'
    («第五十五条_銀行銀行主要株主又は銀行持株会社» w «認可» ∧
      «第五十五条_六月以内に認可を受けた事項を実行しなかつた» w «認可» asOf)
    («第五十五条第一項ただし書の承認を受けた» w «認可»)

instance (w : «第五十五条の事実») (x : Ref «第五十五条の認可») (asOf : Date) :
    Decidable («第五十五条第一項_認可が効力を失う» w x asOf) := by
  unfold «第五十五条第一項_認可が効力を失う»; infer_instance

/-! ## 第二項 主要株主認可の失効 -/

/-- 第二項: 当該主要株主認可に係る銀行主要株主が、判断の日 asOf までに銀行の主要株主基準値以上の数の議決権の
保有者でなくなつた（第五十二条の九の取引等の事実）。 -/
@[provision "55/2", term "当該主要株主認可に係る銀行主要株主が銀行の主要株主基準値以上の数の議決権の保有者でなくなつた" en "the bank's major shareholder concerned has ceased to hold voting rights at or above the major shareholder threshold"]
def «第五十五条第二項_保有者でなくなつた» (w : «第五十五条の事実») («取引等» : Ref «主要株主となる取引等»)
    (asOf : Date) : Prop :=
  ∃ d ∈ (w.«主要株主基準値以上の議決権の保有者でなくなつた日» «取引等»).toList, d ≤ asOf

instance (w : «第五十五条の事実») (t : Ref «主要株主となる取引等») (asOf : Date) :
    Decidable («第五十五条第二項_保有者でなくなつた» w t asOf) := by
  unfold «第五十五条第二項_保有者でなくなつた»; infer_instance

/-- 第二項: 当該主要株主認可に係る銀行を子会社とすることについて、判断の日 asOf までに第五十二条の十七第一項
若しくは第三項ただし書又は第五十二条の二十三第三項若しくは第四項ただし書の認可を受けた。 -/
@[provision "55/2", term "当該主要株主認可に係る銀行を子会社とすることについて第五十二条の十七第一項若しくは第三項ただし書若しくは第五十二条の二十三第三項若しくは第四項ただし書の認可を受けた" en "has received an authorization under Article 52-17(1) or the proviso to (3) or Article 52-23(3) or the proviso to (4) for making the bank concerned a subsidiary"]
def «第五十五条第二項_銀行を子会社とすることについて認可を受けた» (w : «第五十五条の事実»)
    («認可» : Ref «第五十五条の認可») (asOf : Date) : Prop :=
  ∃ d ∈ (w.«第五十五条_主要株主認可に係る銀行を子会社とすることについての認可を受けた日» «認可»).toList,
    d ≤ asOf

instance (w : «第五十五条の事実») (x : Ref «第五十五条の認可») (asOf : Date) :
    Decidable («第五十五条第二項_銀行を子会社とすることについて認可を受けた» w x asOf) := by
  unfold «第五十五条第二項_銀行を子会社とすることについて認可を受けた»; infer_instance

/-- 第二項: 第五十二条の九第一項又は第二項ただし書の認可（主要株主認可）については、当該主要株主認可に係る
銀行主要株主が銀行の主要株主基準値以上の数の議決権の保有者でなくなつたとき又は当該主要株主認可に係る銀行を
子会社とすることについて第五十二条の十七第一項若しくは第三項ただし書若しくは第五十二条の二十三第三項若しくは
第四項ただし書の認可を受けたときは、当該主要株主認可は、効力を失う。 -/
@[provision "55/2", term "前項に規定するもののほか、第五十二条の九第一項又は第二項ただし書の認可（以下この項において「主要株主認可」という。）については、当該主要株主認可に係る銀行主要株主が銀行の主要株主基準値以上の数の議決権の保有者でなくなつたとき又は当該主要株主認可に係る銀行を子会社とすることについて第五十二条の十七第一項若しくは第三項ただし書若しくは第五十二条の二十三第三項若しくは第四項ただし書の認可を受けたときは、当該主要株主認可は、効力を失う" en "in addition to the preceding paragraph, a major shareholder authorization lapses when the bank's major shareholder ceases to hold voting rights at or above the threshold or an authorization is received for making the bank a subsidiary"]
def «第五十五条第二項_主要株主認可が効力を失う» (w : «第五十五条の事実») («認可» : Ref «第五十五条の認可»)
    (asOf : Date) : Prop :=
  match w.«第五十五条_認可の根拠となつた規定» «認可» with
  | some (.«主要株主認可» t) =>
    «第五十五条第二項_保有者でなくなつた» w t asOf ∨
    «第五十五条第二項_銀行を子会社とすることについて認可を受けた» w «認可» asOf
  | _ => False

instance (w : «第五十五条の事実») (x : Ref «第五十五条の認可») (asOf : Date) :
    Decidable («第五十五条第二項_主要株主認可が効力を失う» w x asOf) := by
  unfold «第五十五条第二項_主要株主認可が効力を失う»
  split <;> infer_instance

/-! ## 第三項 銀行持株会社に係る認可の失効 -/

/-- 第三項: 第五十二条の十七第一項又は第三項ただし書の認可については、当該認可に係る銀行持株会社が判断の日
asOf までに銀行を子会社とする持株会社でなくなつたとき（同条の取引等の事実）は、当該認可は、効力を失う。 -/
@[provision "55/3", term "第一項に規定するもののほか、第五十二条の十七第一項又は第三項ただし書の認可については、当該認可に係る銀行持株会社が銀行を子会社とする持株会社でなくなつたときは、当該認可は、効力を失う" en "in addition to paragraph (1), an authorization under Article 52-17(1) or the proviso to (3) lapses when the bank holding company concerned ceases to be a holding company having a bank as its subsidiary"]
def «第五十五条第三項_認可が効力を失う» (w : «第五十五条の事実») («認可» : Ref «第五十五条の認可») (asOf : Date) :
    Prop :=
  match w.«第五十五条_認可の根拠となつた規定» «認可» with
  | some (.«第五十二条の十七の認可» t) =>
    ∃ d ∈ (w.«銀行を子会社とする持株会社でなくなつた日» t).toList, d ≤ asOf
  | _ => False

instance (w : «第五十五条の事実») (x : Ref «第五十五条の認可») (asOf : Date) :
    Decidable («第五十五条第三項_認可が効力を失う» w x asOf) := by
  unfold «第五十五条第三項_認可が効力を失う»
  split <;> infer_instance

/-! ## 認可の失効 -/

/-- 第一項〜第三項: 判断の日 asOf において、当該認可が効力を失つている。 -/
@[provision "55/1", term "当該認可は、効力を失う" en "the authorization lapses"]
def «第五十五条_認可が効力を失つている» (w : «第五十五条の事実») («認可» : Ref «第五十五条の認可») (asOf : Date) :
    Prop :=
  «第五十五条第一項_認可が効力を失う» w «認可» asOf ∨
  «第五十五条第二項_主要株主認可が効力を失う» w «認可» asOf ∨
  «第五十五条第三項_認可が効力を失う» w «認可» asOf

instance (w : «第五十五条の事実») (x : Ref «第五十五条の認可») (asOf : Date) :
    Decidable («第五十五条_認可が効力を失つている» w x asOf) := by
  unfold «第五十五条_認可が効力を失つている»; infer_instance

end «銀行法»
