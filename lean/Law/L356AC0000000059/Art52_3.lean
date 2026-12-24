import Horei
import Law.L129AC0000000089.Art141
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_2_11

/-! # 銀行法 第五十二条の三（銀行議決権保有届出書に関する変更報告書の提出）

第一項（変更報告書の提出義務、議決権保有割合の百分の一以上の増減、五日以内又は内閣府令で定める日以内、
ただし書の免除）、第二項（短期大量譲渡の場合の譲渡の相手方及び対価の記載）、第三項（「提出書類」の定義と
未提出の提出書類との同時提出）、第四項（訂正報告書の提出義務）、第五項（第二条第十一項の準用）を、
関係による符号化（`Horei.Relation`）で符号化する。

読み方:

* 銀行議決権大量保有者と銀行又は銀行持株会社はいずれも人（`Ref «民法».«人»`）であり、前条（第五十二条の
  二の十一）の定義（`«銀行議決権大量保有者»`、議決権の数）をそのまま用いる。本条の事実は
  `«第五十二条の三の事実»`（前条の `«銀行議決権大量保有の事実»` を拡張する。）に置く。
* 前条第一項各号に掲げる事項の一の変更は実体（`«第五十二条の三の変更»`）であり、変更があつた日、議決権保有
  割合以外の事項の変更があつたか（保有者に適用される号の事項に限る。）、提出期限の区分、ただし書・第二項の事由、未提出の提出書類、その変更について提出した
  変更報告書（実体 `«第五十二条の三の変更報告書»`）は変更の事実である。規定は保有者、銀行又は銀行持株会社と
  変更を受け取る。
* 議決権保有割合の増減は、変更の直前の状況（`«変更の直前の状況»`）と直後の状況（`w`）とを比べて判断する（旧符号化の
  変更の前後の `«関係者»` に代わる。同じ `Ref` は両方の状況で同じ人である。）。比較は `decide` で行えるよう
  自然数の交差乗算による（a₁/T₁ − a₀/T₀ ≥ 1/100 ⇔ 100·a₁·T₀ ≥ 100·a₀·T₁ + T₀·T₁）。前条の `«議決権保有割合»` は
  銀行議決権大量保有者でなくなると none になるため、百分の五以下への減少を判断するのには用いない。
* 「保有者となつた日の後に」は、前条の `«銀行議決権大量保有者となつた日»`（保有者と銀行等の事実）が変更の日より
  前であり、変更の直前の状況において銀行議決権大量保有者であることとする（旧符号化は前条の大量保有の記録が
  「なつた」ことを満たすことも求めていたが、それは保有者となつた日より前の状況についての判断であり、その日の
  事実が答えている。）。
* 前条第一項各号のうち議決権保有割合以外の事項の変更は、変更があつた号の一覧を変更の事実とする。第三号
  （資本金の額及び代表者の氏名）は保有者が法人である場合に限る。
* 期間は「その日から五日以内」（初日不算入）。提出先は内閣総理大臣なので、末日が行政機関の休日に当たる
  ときは翌開庁日に繰り延べる（行政機関の休日に関する法律第二条）。行政機関の休日の一覧は誰についての事実でも
  ないので、規定の引数とする（前条の休日と同じ扱い）。
* 提出の義務は保有者が内閣総理大臣に対して負う（前条と同じ。）。
* 委任事項: 「内閣府令で定めるところにより」（様式、銀行法施行規則第三十四条の四第一項）、
  第一項本文の「内閣府令で定める場合」「内閣府令で定める日」（同条第二項）、ただし書の「その他の内閣府令で
  定める場合」（同条第三項）、第二項の「政令で定める基準」（銀行法施行令第十五条の三）。
* 第三項の「提出書類」は第五十二条の六（Art52_6）が前条を参照する入力
  `«第五十二条の五の提出書類に該当する»` として置いている。本条の `«第五十二条の三の提出書類の種類»` が
  その定義である。
* 第四項の提出書類は実体（`«第五十二条の三の提出書類»`）であり、その種類、提出した者、提出した日、提出した者が
  認めたことはその提出書類の事実である。義務には期限の定めがないので `.continuing` とする。
* 第三項の「当該変更報告書は…提出しなければならない」の義務を負うのは第一項の銀行議決権大量保有者である。
  第五項は議決権の数え方を定めるだけで、それを用いる第一項・第二項の宣言が `«銀行議決権大量保有者»` で
  保有者の地位を確かめる。
-/



open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 実体と列挙 -/

/-- 第一項: 銀行議決権大量保有者となつた日の後の、前条第一項各号に掲げる事項の一の変更。 -/
@[provision "52_3/1", term "前条第一項各号に掲げる事項の変更" en "change in a matter listed in the items of paragraph 1 of the preceding Article", entity]
structure «第五十二条の三の変更» where
  deriving Repr, DecidableEq

/-- 第一項・第二項: 提出した一通の変更報告書。 -/
@[provision "52_3/1", term "当該変更に係る報告書（以下この条及び次条において「変更報告書」という"
    en "report concerning the change (\"change report\" in this Article and the next)", entity]
structure «第五十二条の三の変更報告書» where
  deriving Repr, DecidableEq

/-- 第四項: 提出した一の提出書類（銀行議決権保有届出書又は変更報告書）。 -/
@[provision "52_3/4", term "提出書類" context "当該提出書類に記載された" en "submitted document", entity]
structure «第五十二条の三の提出書類» where
  deriving Repr, DecidableEq

/-- 第一項本文括弧書: 変更報告書の提出の期限の区分。 -/
@[provision "52_3/1", term "その日から五日以内（保有する議決権の数に増加がない場合その他の内閣府令で定める場合にあつては、内閣府令で定める日以内）"
    en "within five days from that date (or, in cases specified by Cabinet Office Order, by the date so specified)"]
inductive «変更報告書の提出期限の区分» where
  /-- 原則: その日から五日以内。 -/
  | «五日以内»
  /-- 保有する議決権の数に増加がない場合その他の内閣府令で定める場合: 内閣府令で定める日（その日）以内。 -/
  | «内閣府令で定める場合» («変更報告書の内閣府令で定める提出期限の日» : Date)
  deriving Repr, DecidableEq
attribute [provision "52_3/1", term "その日から五日以内" en "within five days from that date"] «銀行法».«変更報告書の提出期限の区分».«五日以内»
attribute [provision "52_3/1", term "保有する議決権の数に増加がない場合その他の内閣府令で定める場合にあつては、内閣府令で定める日以内" en "in cases such as no increase in the number of voting rights held and other cases specified by Cabinet Office Order, by the date specified by Cabinet Office Order"] «銀行法».«変更報告書の提出期限の区分».«内閣府令で定める場合»

/-- 第三項: 「提出書類」とは、銀行議決権保有届出書又は変更報告書をいう（この節において同じ。）。 -/
@[provision "52_3/3", term "銀行議決権保有届出書又は変更報告書（以下この節において「提出書類」という"
    en "notification of holding of bank voting rights or change report (\"submitted documents\" in this Section)"]
inductive «第五十二条の三の提出書類の種類» where
  /-- 銀行議決権保有届出書（第五十二条の二の十一第一項）。 -/
  | «銀行議決権保有届出書»
  /-- 変更報告書（第一項）。 -/
  | «変更報告書»
  deriving Repr, DecidableEq
attribute [provision "52_3/3", term "銀行議決権保有届出書" en "notification of holding of bank voting rights"] «銀行法».«第五十二条の三の提出書類の種類».«銀行議決権保有届出書»
attribute [provision "52_3/3", term "変更報告書" context "銀行議決権保有届出書又は変更報告書" en "change report"] «銀行法».«第五十二条の三の提出書類の種類».«変更報告書»

/-- 第三項: 変更報告書を提出しなければならない事由が生じた時に提出されていない提出書類（その種類と提出する日。
人を含まない記録。）。 -/
@[provision "52_3/3", term "提出されていない当該提出書類" en "the submitted document not yet submitted"]
structure «提出されていない提出書類» where
  /-- 提出されていない提出書類の種類。 -/
  «提出されていない提出書類の種類» : «第五十二条の三の提出書類の種類»
  /-- 当該提出書類を提出する日。 -/
  «提出されていない提出書類を提出する日» : Date
  deriving Repr, DecidableEq
attribute [provision "52_3/3", term "当該提出書類" en "which submitted document it is"] «銀行法».«提出されていない提出書類».«提出されていない提出書類の種類»
attribute [provision "52_3/3", term "銀行議決権保有届出書又は変更報告書（以下この節において「提出書類」という。）を提出する日" en "date on which the document is to be submitted"] «銀行法».«提出されていない提出書類».«提出されていない提出書類を提出する日»

/-! ## 状況 -/

/-- 第五十二条の三の判断に必要な、変更の直後の状況における、変更、変更報告書及び提出書類に関する事実
（前条の大量保有の事実を拡張する。）。 -/
@[provision "52_3", situation]
structure «第五十二条の三の事実» extends «銀行議決権大量保有の事実» where
  /-- 第一項: 前条第一項各号に掲げる事項の変更があつた日。 -/
  «前条第一項各号に掲げる事項の変更があつた日» : Ref «第五十二条の三の変更» → Date
  /-- 第一項: 前条第一項各号に掲げる事項（議決権保有割合を除く。保有者に適用される号の事項に限る。）の変更が
  あつたか。 -/
  «議決権保有割合以外に変更があつた» : Ref «第五十二条の三の変更» → Bool
  /-- 第一項本文括弧書: 提出の期限の区分（内閣府令で定める場合に当たるか。）。 -/
  «変更報告書の提出期限の区分» : Ref «第五十二条の三の変更» → «変更報告書の提出期限の区分»
  /-- 第一項ただし書: 議決権保有割合が百分の一以上減少したことによる変更報告書で当該変更報告書に記載
  された議決権保有割合が百分の五以下であるものを既に提出しているか。 -/
  «百分の五以下の議決権保有割合を記載した減少による変更報告書を既に提出している» :
    Ref «第五十二条の三の変更» → Bool
  /-- 第一項ただし書: その他の内閣府令で定める場合（銀行法施行規則第三十四条の四第三項）に該当するか
  （委任事項）。 -/
  «第五十二条の三第一項ただし書の内閣府令で定める場合に該当する» : Ref «第五十二条の三の変更» → Bool
  /-- 第二項: 短期間に大量の議決権を譲渡したものとして政令で定める基準（銀行法施行令第十五条の三）に
  該当するか（委任事項）。議決権保有割合が減少した場合に限つて問う。同令の基準は保有者がその銀行又は銀行持株会社に
  ついて保有する変更後の議決権保有割合によるので、保有者、銀行又は銀行持株会社と変更について問う。 -/
  «短期間に大量の議決権を譲渡したものとして政令で定める基準に該当する» :
    Ref «民法».«人» → Ref «民法».«人» → Ref «第五十二条の三の変更» → Bool
  /-- 第三項: 事由が生じた時に提出されていない提出書類。なければ none。 -/
  «事由が生じた時に提出されていない提出書類» : Ref «第五十二条の三の変更» → Option «提出されていない提出書類»
  /-- その変更について提出した変更報告書（すべてを挙げる。提出していなければ空。）。 -/
  «提出した変更報告書» : Ref «第五十二条の三の変更» → List (Ref «第五十二条の三の変更報告書»)
  /-- 変更報告書を内閣総理大臣に提出した日。 -/
  «変更報告書を提出した日» : Ref «第五十二条の三の変更報告書» → Date
  /-- 第一項: 内閣府令で定めるところにより（様式により）作成したか（委任事項）。 -/
  «変更報告書を内閣府令で定めるところにより作成した» : Ref «第五十二条の三の変更報告書» → Bool
  /-- 第二項: 譲渡の相手方及び対価に関する事項（内閣府令で定めるところによる。）の記載があるか。 -/
  «譲渡の相手方及び対価に関する事項の記載がある» : Ref «第五十二条の三の変更報告書» → Bool
  /-- 第四項: その提出書類の種類。 -/
  «訂正に係る提出書類の種類» : Ref «第五十二条の三の提出書類» → «第五十二条の三の提出書類の種類»
  /-- 第四項: その提出書類を提出した者。 -/
  «提出書類を提出した者» : Ref «第五十二条の三の提出書類» → Ref «民法».«人»
  /-- 第四項: 当該提出書類を提出した日。提出していなければ none。 -/
  «訂正に係る提出書類を提出した日» : Ref «第五十二条の三の提出書類» → Option Date
  /-- 第四項: 当該提出書類に記載された内容が事実と相違すると（提出した者が）認めるか。 -/
  «提出書類に記載された内容が事実と相違すると認める» : Ref «第五十二条の三の提出書類» → Bool
  /-- 第四項: 記載すべき事項若しくは誤解を生じさせないために必要な事実の記載が不十分であり、若しくは欠けていると
  （提出した者が）認めるか。 -/
  «提出書類の記載すべき事項又は必要な事実の記載が不十分であり又は欠けていると認める» :
    Ref «第五十二条の三の提出書類» → Bool
  /-- 第四項: 訂正報告書を内閣総理大臣に提出したか。 -/
  «訂正報告書を提出した» : Ref «第五十二条の三の提出書類» → Bool
attribute [provision "52_3/1", term "前条第一項各号に掲げる事項の変更があつた" en "date on which a matter listed in the items of paragraph 1 of the preceding Article changed"] «銀行法».«第五十二条の三の事実».«前条第一項各号に掲げる事項の変更があつた日»
attribute [provision "52_3/1", term "前条第一項各号に掲げる事項の変更" en "change in a matter listed in the items of paragraph 1 of the preceding Article (other than the voting rights holding ratio)"] «銀行法».«第五十二条の三の事実».«議決権保有割合以外に変更があつた»
attribute [provision "52_3/1", term "その日から五日以内（保有する議決権の数に増加がない場合その他の内閣府令で定める場合にあつては、内閣府令で定める日以内）" en "which submission deadline applies"] «銀行法».«第五十二条の三の事実».«変更報告書の提出期限の区分»
attribute [provision "52_3/1", term "議決権保有割合が百分の一以上減少したことによる変更報告書で当該変更報告書に記載された議決権保有割合が百分の五以下であるものを既に提出している" en "has already submitted a change report due to a decrease of one percent or more in the voting rights holding ratio that states a ratio of five percent or less"] «銀行法».«第五十二条の三の事実».«百分の五以下の議決権保有割合を記載した減少による変更報告書を既に提出している»
attribute [provision "52_3/1", term "内閣総理大臣に提出し" en "date of submission of the change report"] «銀行法».«第五十二条の三の事実».«変更報告書を提出した日»
attribute [provision "52_3/2", term "譲渡の相手方及び対価に関する事項についても当該変更報告書に記載し" en "states matters concerning the transferee and the consideration in the change report as well"] «銀行法».«第五十二条の三の事実».«譲渡の相手方及び対価に関する事項の記載がある»
attribute [provision "52_3/4", term "提出書類" context "当該提出書類に記載された" en "type of the submitted document"] «銀行法».«第五十二条の三の事実».«訂正に係る提出書類の種類»
attribute [provision "52_3/4", term "提出書類を提出した者" en "person who submitted the document"] «銀行法».«第五十二条の三の事実».«提出書類を提出した者»
attribute [provision "52_3/4", term "提出書類を提出した" en "date of submission of the document"] «銀行法».«第五十二条の三の事実».«訂正に係る提出書類を提出した日»
attribute [provision "52_3/4", term "当該提出書類に記載された内容が事実と相違し" actor "提出書類を提出した者" en "the content stated in the submitted document differs from the facts (as recognized)"] «銀行法».«第五十二条の三の事実».«提出書類に記載された内容が事実と相違すると認める»
attribute [provision "52_3/4", term "記載すべき事項若しくは誤解を生じさせないために必要な事実の記載が不十分であり、若しくは欠けていると認める" actor "提出書類を提出した者" en "recognizes that the statement of required matters or of facts necessary to avoid misunderstanding is insufficient or missing"] «銀行法».«第五十二条の三の事実».«提出書類の記載すべき事項又は必要な事実の記載が不十分であり又は欠けていると認める»
attribute [provision "52_3/4", term "訂正報告書を内閣総理大臣に提出し" actor "提出書類を提出した者" en "has submitted a correction report"] «銀行法».«第五十二条の三の事実».«訂正報告書を提出した»
attribute [provision "52_3/1", term "その他の内閣府令で定める場合" context "既に提出している場合その他の内閣府令で定める場合" en "other cases specified by Cabinet Office Order (proviso)" status "delegated"] «銀行法».«第五十二条の三の事実».«第五十二条の三第一項ただし書の内閣府令で定める場合に該当する»
attribute [provision "52_3/2", term "短期間に大量の議決権を譲渡したものとして政令で定める基準" en "criteria specified by Cabinet Order for transfer of a large volume of voting rights in a short period" status "delegated"] «銀行法».«第五十二条の三の事実».«短期間に大量の議決権を譲渡したものとして政令で定める基準に該当する»
attribute [provision "52_3/3", term "提出されていない当該提出書類" en "the submitted document not yet submitted"] «銀行法».«第五十二条の三の事実».«事由が生じた時に提出されていない提出書類»
attribute [provision "52_3/1", term "当該変更に係る報告書" en "the report concerning the change"] «銀行法».«第五十二条の三の事実».«提出した変更報告書»
attribute [provision "52_3/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十二条の三の事実».«変更報告書を内閣府令で定めるところにより作成した»

/-! ## 第五項 議決権の数え方 -/

/-- 第五項: 第二条第十一項の規定は、第一項及び第二項の場合において銀行議決権大量保有者が保有する
議決権について準用する。 -/
@[provision "52_3/5", term "第二条第十一項の規定は、第一項及び第二項の場合において銀行議決権大量保有者が保有する議決権について準用する"
    en "Article 2(11) applies mutatis mutandis to the voting rights held by a large-volume holder of bank voting rights in the cases of paragraphs 1 and 2", entity]
structure «第五十二条の三第五項の準用» where
  deriving Repr, DecidableEq

/-- 第五項: 保有者が会社について保有する議決権の数（第二条第十一項の準用）。 -/
@[provision "52_3/5", applies "2/11", term "銀行議決権大量保有者が保有する議決権"
    en "voting rights held by a large-volume holder of bank voting rights"]
def «第五十二条の三の保有する議決権の数» (w : «子会社の事実») («保有者» «会社» : Ref «民法».«人») : Nat :=
  «保有する議決権の数の合計» w [«保有者»] «会社»

/-! ## 第一項 変更報告書の提出 -/

/-- 第一項: 銀行議決権大量保有者が、一の銀行又は一の銀行持株会社の総株主の議決権の百分の五を超える
議決権の保有者となつた日の後に（変更の直前においても銀行議決権大量保有者であるものとして）。 -/
@[provision "52_3/1", term "一の銀行の総株主の議決権の百分の五を超える議決権又は一の銀行持株会社の総株主の議決権の百分の五を超える議決権の保有者となつた日の後に"
    en "after the date of becoming a holder of more than five percent of the voting rights of all shareholders of a bank or bank holding company"]
def «保有者となつた日の後の銀行議決権大量保有者» («変更の直前の状況» : «銀行議決権の保有者の事実»)
    (w : «第五十二条の三の事実») («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人»)
    («変更» : Ref «第五十二条の三の変更») : Prop :=
  «銀行法».«銀行議決権大量保有者» «変更の直前の状況» «銀行議決権大量保有者» «銀行又は銀行持株会社» ∧
  w.«銀行議決権大量保有者となつた日» «銀行議決権大量保有者» «銀行又は銀行持株会社» <
    w.«前条第一項各号に掲げる事項の変更があつた日» «変更»

instance (v : «銀行議決権の保有者の事実») (w : «第五十二条の三の事実») (h c : Ref «民法».«人»)
    (e : Ref «第五十二条の三の変更») : Decidable («保有者となつた日の後の銀行議決権大量保有者» v w h c e) := by
  unfold «保有者となつた日の後の銀行議決権大量保有者»; infer_instance

/-- 第一項括弧書: 議決権保有割合が百分の一以上増加した（変更の直前の状況における割合 a₀/T₀ に対し、
直後の状況における割合 a₁/T₁ が百分の一以上大きい。）。 -/
@[provision "52_3/1", term "百分の一以上増加し" en "increased by one percent or more"]
def «議決権保有割合が百分の一以上増加した» («変更の直前の状況» : «銀行議決権の保有者の事実»)
    (w : «第五十二条の三の事実») («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  0 < «総株主等の議決権» «変更の直前の状況».«to人及び法人の事実» «銀行又は銀行持株会社» ∧
  0 < «総株主等の議決権» w.«to人及び法人の事実» «銀行又は銀行持株会社» ∧
  100 * «第五十二条の三の保有する議決権の数» «変更の直前の状況».«to子会社の事実» «銀行議決権大量保有者»
        «銀行又は銀行持株会社» * «総株主等の議決権» w.«to人及び法人の事実» «銀行又は銀行持株会社» +
      «総株主等の議決権» «変更の直前の状況».«to人及び法人の事実» «銀行又は銀行持株会社» *
        «総株主等の議決権» w.«to人及び法人の事実» «銀行又は銀行持株会社» ≤
    100 * «第五十二条の三の保有する議決権の数» w.«to子会社の事実» «銀行議決権大量保有者» «銀行又は銀行持株会社» *
      «総株主等の議決権» «変更の直前の状況».«to人及び法人の事実» «銀行又は銀行持株会社»

instance (v : «銀行議決権の保有者の事実») (w : «第五十二条の三の事実») (h c : Ref «民法».«人») :
    Decidable («議決権保有割合が百分の一以上増加した» v w h c) := by
  unfold «議決権保有割合が百分の一以上増加した»; infer_instance

/-- 第一項括弧書・第二項: 議決権保有割合が百分の一以上減少した。 -/
@[provision "52_3/1", term "百分の一以上" "減少した" context "百分の一以上増加し又は減少した" en "decreased by one percent or more"]
def «議決権保有割合が百分の一以上減少した» («変更の直前の状況» : «銀行議決権の保有者の事実»)
    (w : «第五十二条の三の事実») («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  0 < «総株主等の議決権» «変更の直前の状況».«to人及び法人の事実» «銀行又は銀行持株会社» ∧
  0 < «総株主等の議決権» w.«to人及び法人の事実» «銀行又は銀行持株会社» ∧
  100 * «第五十二条の三の保有する議決権の数» w.«to子会社の事実» «銀行議決権大量保有者» «銀行又は銀行持株会社» *
        «総株主等の議決権» «変更の直前の状況».«to人及び法人の事実» «銀行又は銀行持株会社» +
      «総株主等の議決権» «変更の直前の状況».«to人及び法人の事実» «銀行又は銀行持株会社» *
        «総株主等の議決権» w.«to人及び法人の事実» «銀行又は銀行持株会社» ≤
    100 * «第五十二条の三の保有する議決権の数» «変更の直前の状況».«to子会社の事実» «銀行議決権大量保有者»
        «銀行又は銀行持株会社» * «総株主等の議決権» w.«to人及び法人の事実» «銀行又は銀行持株会社»

instance (v : «銀行議決権の保有者の事実») (w : «第五十二条の三の事実») (h c : Ref «民法».«人») :
    Decidable («議決権保有割合が百分の一以上減少した» v w h c) := by
  unfold «議決権保有割合が百分の一以上減少した»; infer_instance

/-- 第一項: 前条第一項各号に掲げる事項の変更があつた場合（議決権保有割合の変更の場合にあつては、
百分の一以上増加し又は減少した場合に限る。）。 -/
@[provision "52_3/1", term "前条第一項各号に掲げる事項の変更があつた場合（議決権保有割合の変更の場合にあつては、百分の一以上増加し又は減少した場合に限る。）"
    en "where a matter listed in the items of paragraph 1 of the preceding Article has changed (for the voting rights holding ratio, only where it increased or decreased by one percent or more)"]
def «前条第一項各号に掲げる事項の変更があつた» («変更の直前の状況» : «銀行議決権の保有者の事実»)
    (w : «第五十二条の三の事実») («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人»)
    («変更» : Ref «第五十二条の三の変更») : Prop :=
  «議決権保有割合が百分の一以上増加した» «変更の直前の状況» w «銀行議決権大量保有者» «銀行又は銀行持株会社» ∨
  «議決権保有割合が百分の一以上減少した» «変更の直前の状況» w «銀行議決権大量保有者» «銀行又は銀行持株会社» ∨
  w.«議決権保有割合以外に変更があつた» «変更» = true

instance (v : «銀行議決権の保有者の事実») (w : «第五十二条の三の事実») (h c : Ref «民法».«人»)
    (e : Ref «第五十二条の三の変更») : Decidable («前条第一項各号に掲げる事項の変更があつた» v w h c e) := by
  unfold «前条第一項各号に掲げる事項の変更があつた»; infer_instance

/-- 第一項ただし書: その他の内閣府令で定める場合（銀行法施行規則第三十四条の四第三項）。
委任事項であり入力とする。 -/
@[provision "52_3/1", term "その他の内閣府令で定める場合" context "既に提出している場合その他の内閣府令で定める場合" en "other cases specified by Cabinet Office Order (proviso)" status "delegated"]
def «第五十二条の三第一項ただし書の内閣府令で定める場合» (w : «第五十二条の三の事実»)
    («変更» : Ref «第五十二条の三の変更») : Prop :=
  w.«第五十二条の三第一項ただし書の内閣府令で定める場合に該当する» «変更» = true

instance (w : «第五十二条の三の事実») (e : Ref «第五十二条の三の変更») :
    Decidable («第五十二条の三第一項ただし書の内閣府令で定める場合» w e) := by
  unfold «第五十二条の三第一項ただし書の内閣府令で定める場合»; infer_instance

/-- 第一項ただし書: 議決権保有割合が百分の一以上減少したことによる変更報告書で当該変更報告書に記載された
議決権保有割合が百分の五以下であるものを既に提出している場合その他の内閣府令で定める場合については、
この限りでない。 -/
@[provision "52_3/1", term "議決権保有割合が百分の一以上減少したことによる変更報告書で当該変更報告書に記載された議決権保有割合が百分の五以下であるものを既に提出している場合その他の内閣府令で定める場合"
    en "where one has already submitted a change report due to a decrease of one percent or more in the voting rights holding ratio stating a ratio of five percent or less, and other cases specified by Cabinet Office Order"]
def «第五十二条の三第一項ただし書の場合» (w : «第五十二条の三の事実») («変更» : Ref «第五十二条の三の変更») : Prop :=
  w.«百分の五以下の議決権保有割合を記載した減少による変更報告書を既に提出している» «変更» = true ∨
  «第五十二条の三第一項ただし書の内閣府令で定める場合» w «変更»

instance (w : «第五十二条の三の事実») (e : Ref «第五十二条の三の変更») :
    Decidable («第五十二条の三第一項ただし書の場合» w e) := by
  unfold «第五十二条の三第一項ただし書の場合»; infer_instance

/-- 第一項: 変更報告書を提出しなければならない事由が生じた（銀行議決権大量保有者となつた日の後に前条
第一項各号に掲げる事項の変更があり、ただし書の場合に当たらない。）。 -/
@[provision "52_3/3", term "新たに変更報告書を提出しなければならない事由" en "a new event requiring submission of a change report"]
def «変更報告書を提出しなければならない事由» («変更の直前の状況» : «銀行議決権の保有者の事実»)
    (w : «第五十二条の三の事実») («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人»)
    («変更» : Ref «第五十二条の三の変更») : Prop :=
  «保有者となつた日の後の銀行議決権大量保有者» «変更の直前の状況» w «銀行議決権大量保有者» «銀行又は銀行持株会社»
    «変更» ∧
  «前条第一項各号に掲げる事項の変更があつた» «変更の直前の状況» w «銀行議決権大量保有者» «銀行又は銀行持株会社»
    «変更» ∧
  ¬ «第五十二条の三第一項ただし書の場合» w «変更»

instance (v : «銀行議決権の保有者の事実») (w : «第五十二条の三の事実») (h c : Ref «民法».«人»)
    (e : Ref «第五十二条の三の変更») : Decidable («変更報告書を提出しなければならない事由» v w h c e) := by
  unfold «変更報告書を提出しなければならない事由»; infer_instance

/-- 第一項本文括弧書: 保有する議決権の数に増加がない場合その他の内閣府令で定める場合であるか
（委任事項。銀行法施行規則第三十四条の四第二項）。 -/
@[provision "52_3/1", term "保有する議決権の数に増加がない場合その他の内閣府令で定める場合" en "case specified by Cabinet Office Ordinance for change reports, such as no increase in voting rights held" status "delegated"]
def «変更報告書の提出期限について内閣府令で定める場合» (w : «第五十二条の三の事実»)
    («変更» : Ref «第五十二条の三の変更») : Prop :=
  w.«変更報告書の提出期限の区分» «変更» ≠ .«五日以内»

instance (w : «第五十二条の三の事実») (e : Ref «第五十二条の三の変更») :
    Decidable («変更報告書の提出期限について内閣府令で定める場合» w e) := by
  unfold «変更報告書の提出期限について内閣府令で定める場合»; infer_instance

/-- 第一項: 五日以内（その日から）。 -/
@[provision "52_3/1", term "五日以内" en "within five days"]
def «変更報告書の提出期間» : Period := .days 5

/-- 第三項: 提出書類を提出する日の前日までに、新たに変更報告書を提出しなければならない事由が生じた。 -/
@[provision "52_3/3", term "銀行議決権保有届出書又は変更報告書（以下この節において「提出書類」という。）を提出する日の前日までに、新たに変更報告書を提出しなければならない事由が生じた"
    en "an event newly requiring a change report arises by the day before the day a submitted document is to be submitted"]
def «提出書類を提出する日の前日までに事由が生じた» (w : «第五十二条の三の事実»)
    («変更» : Ref «第五十二条の三の変更») : Prop :=
  ∃ p ∈ (w.«事由が生じた時に提出されていない提出書類» «変更»).toList,
    w.«前条第一項各号に掲げる事項の変更があつた日» «変更» < p.«提出されていない提出書類を提出する日»

instance (w : «第五十二条の三の事実») (e : Ref «第五十二条の三の変更») :
    Decidable («提出書類を提出する日の前日までに事由が生じた» w e) := by
  unfold «提出書類を提出する日の前日までに事由が生じた»; infer_instance

/-- 第一項本文: 銀行議決権大量保有者は、保有者となつた日の後に前条第一項各号に掲げる事項の変更があつた
場合には、内閣府令で定めるところにより、その日から五日以内（内閣府令で定める場合にあつては、内閣府令で
定める日以内）に、変更報告書を内閣総理大臣に提出しなければならない（内閣総理大臣に対して負う。）。第三項に
当たるときは同項による。 -/
@[provision "52_3/1", term "銀行議決権大量保有者は、一の銀行の総株主の議決権の百分の五を超える議決権又は一の銀行持株会社の総株主の議決権の百分の五を超える議決権の保有者となつた日の後に、前条第一項各号に掲げる事項の変更があつた場合（議決権保有割合の変更の場合にあつては、百分の一以上増加し又は減少した場合に限る。）には、内閣府令で定めるところにより、その日から五日以内（保有する議決権の数に増加がない場合その他の内閣府令で定める場合にあつては、内閣府令で定める日以内）に、当該変更に係る報告書（以下この条及び次条において「変更報告書」という。）を内閣総理大臣に提出しなければならない。ただし、議決権保有割合が百分の一以上減少したことによる変更報告書で当該変更報告書に記載された議決権保有割合が百分の五以下であるものを既に提出している場合その他の内閣府令で定める場合については、この限りでない"
    en "a large-volume holder of bank voting rights must, where a matter listed in the items of paragraph 1 of the preceding Article changes after it becomes a holder of more than five percent, submit a change report to the Prime Minister within five days (or by the date specified by Cabinet Office Order); except in the cases of the proviso"]
def «第一項の変更報告書の提出義務» («行政機関の休日» : List Date) («変更の直前の状況» : «銀行議決権の保有者の事実»)
    (w : «第五十二条の三の事実») («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人»)
    («変更» : Ref «第五十二条の三の変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «変更報告書を提出しなければならない事由» «変更の直前の状況» w «銀行議決権大量保有者» «銀行又は銀行持株会社»
      «変更» ∧
      ¬ «提出書類を提出する日の前日までに事由が生じた» w «変更» then
    some { obligor := .person «銀行議決権大量保有者», owedTo := .organ «内閣法».«内閣総理大臣»,
           deadline := match w.«変更報告書の提出期限の区分» «変更» with
             | .«五日以内» =>
               .between (w.«前条第一項各号に掲げる事項の変更があつた日» «変更»)
                 (Date.rollForward
                   («民法».«期間の末日»
                     { «期間» := «変更報告書の提出期間», «期間の初日» := w.«前条第一項各号に掲げる事項の変更があつた日» «変更»,
                       «午前零時から始まる» := false })
                   «行政機関の休日» true)
             | .«内閣府令で定める場合» d => .between (w.«前条第一項各号に掲げる事項の変更があつた日» «変更») d }
  else none

/-! ## 第三項 未提出の提出書類との同時提出 -/

/-- 第三項: 提出書類を提出する日の前日までに新たに変更報告書を提出しなければならない事由が生じた場合には、
当該変更報告書は、第一項本文の規定にかかわらず、提出されていない当該提出書類の提出と同時に内閣総理大臣に
提出しなければならない（当該提出書類を提出する日に提出する。）。 -/
@[provision "52_3/3", term "銀行議決権保有届出書又は変更報告書（以下この節において「提出書類」という。）を提出する日の前日までに、新たに変更報告書を提出しなければならない事由が生じた場合には、当該変更報告書は、第一項本文の規定にかかわらず、提出されていない当該提出書類の提出と同時に内閣総理大臣に提出しなければならない"
    en "where an event newly requiring a change report arises by the day before a submitted document is to be submitted, the change report must, notwithstanding the main clause of paragraph 1, be submitted to the Prime Minister simultaneously with the unsubmitted document"]
def «第三項の変更報告書の同時提出義務» («変更の直前の状況» : «銀行議決権の保有者の事実»)
    (w : «第五十二条の三の事実») («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人»)
    («変更» : Ref «第五十二条の三の変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «変更報告書を提出しなければならない事由» «変更の直前の状況» w «銀行議決権大量保有者» «銀行又は銀行持株会社»
      «変更» then
    match w.«事由が生じた時に提出されていない提出書類» «変更» with
    | some p =>
      if w.«前条第一項各号に掲げる事項の変更があつた日» «変更» < p.«提出されていない提出書類を提出する日» then
        some { obligor := .person «銀行議決権大量保有者», owedTo := .organ «内閣法».«内閣総理大臣»,
               deadline := .between p.«提出されていない提出書類を提出する日»
                 p.«提出されていない提出書類を提出する日» }
      else none
    | none => none
  else none

/-- 第一項・第三項: 変更報告書の提出義務（第三項に当たるときは同項の期限、それ以外は第一項本文の期限）。 -/
@[provision "52_3/3", term "第一項本文の規定にかかわらず" en "notwithstanding the main clause of paragraph 1 (the change report duty: under paragraph 3 where it applies, otherwise under paragraph 1)"]
def «変更報告書の提出義務» («行政機関の休日» : List Date) («変更の直前の状況» : «銀行議決権の保有者の事実»)
    (w : «第五十二条の三の事実») («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人»)
    («変更» : Ref «第五十二条の三の変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match «第三項の変更報告書の同時提出義務» «変更の直前の状況» w «銀行議決権大量保有者» «銀行又は銀行持株会社»
      «変更» with
  | some d => some d
  | none =>
    «第一項の変更報告書の提出義務» «行政機関の休日» «変更の直前の状況» w «銀行議決権大量保有者»
      «銀行又は銀行持株会社» «変更»

/-- 第一項: 内閣府令で定めるところにより（様式。銀行法施行規則第三十四条の四第一項）作成された
変更報告書であるか（委任事項）。 -/
@[provision "52_3/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order" status "delegated"]
def «変更報告書が内閣府令で定めるところにより作成された» (w : «第五十二条の三の事実»)
    (f : Ref «第五十二条の三の変更報告書») : Prop :=
  w.«変更報告書を内閣府令で定めるところにより作成した» f = true

instance (w : «第五十二条の三の事実») (f : Ref «第五十二条の三の変更報告書») :
    Decidable («変更報告書が内閣府令で定めるところにより作成された» w f) := by
  unfold «変更報告書が内閣府令で定めるところにより作成された»; infer_instance

/-- 第一項・第三項の義務を満たす: 義務が生じていれば、期限内に、内閣府令で定めるところにより作成した
変更報告書を提出している。 -/
@[provision "52_3/1"]
def «変更報告書の提出義務を満たす» («行政機関の休日» : List Date) («変更の直前の状況» : «銀行議決権の保有者の事実»)
    (w : «第五十二条の三の事実») («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人»)
    («変更» : Ref «第五十二条の三の変更») : Prop :=
  ∀ d ∈ («変更報告書の提出義務» «行政機関の休日» «変更の直前の状況» w «銀行議決権大量保有者» «銀行又は銀行持株会社»
      «変更»).toList,
    ∃ f ∈ w.«提出した変更報告書» «変更»,
      d.deadline.metBy (w.«変更報告書を提出した日» f) false = true ∧
      «変更報告書が内閣府令で定めるところにより作成された» w f

instance (hs : List Date) (v : «銀行議決権の保有者の事実») (w : «第五十二条の三の事実») (h c : Ref «民法».«人»)
    (e : Ref «第五十二条の三の変更») : Decidable («変更報告書の提出義務を満たす» hs v w h c e) := by
  unfold «変更報告書の提出義務を満たす»; infer_instance

/-! ## 第二項 短期大量譲渡の記載 -/

-- Kept as a placeholder: import cycle (銀行法施行令 Art15_3 imports this module); the answer is the definition there, linked to this one by a `-- defines` line in that module.
-- PLACEHOLDER 357CO0000000040:15_3 «短期間に大量の議決権を譲渡したものとして政令で定める基準»
/-- 第二項: 短期間に大量の議決権を譲渡したものとして政令で定める基準（銀行法施行令第十五条の三）
に該当する。同令が本条を参照するので入力とする。同令の基準は保有者がその銀行又は銀行持株会社について保有する変更後の
議決権保有割合によるので、本項の記載義務と同じく保有者、銀行又は銀行持株会社と変更を受け取る。 -/
@[provision "52_3/2", term "短期間に大量の議決権を譲渡したものとして政令で定める基準"
    en "criteria specified by Cabinet Order for transfer of a large volume of voting rights in a short period"
    status "delegated"]
def «短期間に大量の議決権を譲渡したものとして政令で定める基準» (w : «第五十二条の三の事実»)
    («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») («変更» : Ref «第五十二条の三の変更») : Prop :=
  w.«短期間に大量の議決権を譲渡したものとして政令で定める基準に該当する» «銀行議決権大量保有者» «銀行又は銀行持株会社»
    «変更» = true

instance (w : «第五十二条の三の事実») (h c : Ref «民法».«人») (e : Ref «第五十二条の三の変更») :
    Decidable («短期間に大量の議決権を譲渡したものとして政令で定める基準» w h c e) := by
  unfold «短期間に大量の議決権を譲渡したものとして政令で定める基準»; infer_instance

/-- 第二項: 議決権保有割合が減少したことにより変更報告書を提出する者は、短期間に大量の議決権を譲渡した
ものとして政令で定める基準に該当する場合においては、内閣府令で定めるところにより、譲渡の相手方及び対価に
関する事項についても当該変更報告書に記載しなければならない（期限は当該変更報告書の提出の期限）。 -/
@[provision "52_3/2", term "議決権保有割合が減少したことにより変更報告書を提出する者は、短期間に大量の議決権を譲渡したものとして政令で定める基準に該当する場合においては、内閣府令で定めるところにより、譲渡の相手方及び対価に関する事項についても当該変更報告書に記載しなければならない"
    en "a person submitting a change report due to a decrease in the voting rights holding ratio must, where the criteria specified by Cabinet Order for transfer of a large volume of voting rights in a short period are met, also state in the change report matters concerning the transferee and consideration as specified by Cabinet Office Order"]
def «譲渡の相手方及び対価に関する事項の記載義務» («行政機関の休日» : List Date)
    («変更の直前の状況» : «銀行議決権の保有者の事実») (w : «第五十二条の三の事実»)
    («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») («変更» : Ref «第五十二条の三の変更») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «議決権保有割合が百分の一以上減少した» «変更の直前の状況» w «銀行議決権大量保有者» «銀行又は銀行持株会社» ∧
      «短期間に大量の議決権を譲渡したものとして政令で定める基準» w «銀行議決権大量保有者» «銀行又は銀行持株会社» «変更» then
    «変更報告書の提出義務» «行政機関の休日» «変更の直前の状況» w «銀行議決権大量保有者» «銀行又は銀行持株会社»
      «変更»
  else none

/-- 第二項の義務を満たす: 義務が生じていれば、期限内に提出した変更報告書に譲渡の相手方及び対価に関する
事項を記載している。 -/
@[provision "52_3/2"]
def «譲渡の相手方及び対価に関する事項の記載義務を満たす» («行政機関の休日» : List Date)
    («変更の直前の状況» : «銀行議決権の保有者の事実») (w : «第五十二条の三の事実»)
    («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») («変更» : Ref «第五十二条の三の変更») : Prop :=
  ∀ d ∈ («譲渡の相手方及び対価に関する事項の記載義務» «行政機関の休日» «変更の直前の状況» w
      «銀行議決権大量保有者» «銀行又は銀行持株会社» «変更»).toList,
    ∃ f ∈ w.«提出した変更報告書» «変更»,
      d.deadline.metBy (w.«変更報告書を提出した日» f) false = true ∧
      w.«譲渡の相手方及び対価に関する事項の記載がある» f = true

instance (hs : List Date) (v : «銀行議決権の保有者の事実») (w : «第五十二条の三の事実») (h c : Ref «民法».«人»)
    (e : Ref «第五十二条の三の変更») :
    Decidable («譲渡の相手方及び対価に関する事項の記載義務を満たす» hs v w h c e) := by
  unfold «譲渡の相手方及び対価に関する事項の記載義務を満たす»; infer_instance

/-! ## 第四項 訂正報告書 -/

/-- 第四項: 提出書類を提出した者が、当該提出書類に記載された内容が事実と相違し、又は記載すべき事項若しくは
誤解を生じさせないために必要な事実の記載が不十分であり、若しくは欠けていると認める。 -/
@[provision "52_3/4", term "当該提出書類に記載された内容が事実と相違し、又は記載すべき事項若しくは誤解を生じさせないために必要な事実の記載が不十分であり、若しくは欠けていると認めるとき"
    en "when one recognizes that the content stated in the submitted document differs from the facts, or that the statement of required matters or of facts necessary to avoid misunderstanding is insufficient or missing"]
def «提出書類の訂正を要すると認める» (w : «第五十二条の三の事実») («提出書類を提出した者» : Ref «民法».«人»)
    («提出書類» : Ref «第五十二条の三の提出書類») : Prop :=
  w.«提出書類を提出した者» «提出書類» = «提出書類を提出した者» ∧
  (w.«訂正に係る提出書類を提出した日» «提出書類»).isSome ∧
  (w.«提出書類に記載された内容が事実と相違すると認める» «提出書類» = true ∨
    w.«提出書類の記載すべき事項又は必要な事実の記載が不十分であり又は欠けていると認める» «提出書類» = true)

instance (w : «第五十二条の三の事実») (p : Ref «民法».«人») (d : Ref «第五十二条の三の提出書類») :
    Decidable («提出書類の訂正を要すると認める» w p d) := by
  unfold «提出書類の訂正を要すると認める»; infer_instance

/-- 第四項: 提出書類を提出した者は、…と認めるときは、訂正報告書を内閣総理大臣に提出しなければならない
（内閣総理大臣に対して負う。）。期限の定めはないので `.continuing` とする。 -/
@[provision "52_3/4", term "提出書類を提出した者は、当該提出書類に記載された内容が事実と相違し、又は記載すべき事項若しくは誤解を生じさせないために必要な事実の記載が不十分であり、若しくは欠けていると認めるときは、訂正報告書を内閣総理大臣に提出しなければならない"
    en "a person who submitted a submitted document must, when recognizing that its content differs from the facts or that required statements are insufficient or missing, submit an amendment report to the Prime Minister"]
def «訂正報告書の提出義務» (w : «第五十二条の三の事実») («提出書類を提出した者» : Ref «民法».«人»)
    («提出書類» : Ref «第五十二条の三の提出書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «提出書類の訂正を要すると認める» w «提出書類を提出した者» «提出書類» then
    some { obligor := .person «提出書類を提出した者», owedTo := .organ «内閣法».«内閣総理大臣»,
           deadline := .continuing }
  else none

/-- 第四項の義務を満たす: 義務が生じていれば、訂正報告書を提出している。 -/
@[provision "52_3/4"]
def «訂正報告書の提出義務を満たす» (w : «第五十二条の三の事実») («提出書類を提出した者» : Ref «民法».«人»)
    («提出書類» : Ref «第五十二条の三の提出書類») : Prop :=
  ∀ _d ∈ («訂正報告書の提出義務» w «提出書類を提出した者» «提出書類»).toList,
    w.«訂正報告書を提出した» «提出書類» = true

instance (w : «第五十二条の三の事実») (p : Ref «民法».«人») (d : Ref «第五十二条の三の提出書類») :
    Decidable («訂正報告書の提出義務を満たす» w p d) := by
  unfold «訂正報告書の提出義務を満たす»; infer_instance

end «銀行法»
