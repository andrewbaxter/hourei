import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art30_2
import Law.L336AC0000000159.Art35_3_36
import Law.L336AC0000000159.Art35_3_37
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第三十五条の三の五十（変更の届出）

第一項（指定信用情報機関の、第三十五条の三の三十七第一項第一号から第三号までに掲げる事項の変更の届出義務）、
第二項（商号若しくは名称又は主たる営業所若しくは事務所の所在地の変更の届出があつたときの経済産業大臣の
官報公示義務）を符号化する。

* 届出をする者が指定信用情報機関であるかは第三十条の二第三項の `«指定信用情報機関»`（変更があつた日に判断）。
* 変更があつた事項は第三十五条の三の三十七第一項各号の事項の別（同条の列挙
  `«第三十五条の三の三十七第一項各号に掲げる事項»`。第三号は役員ごと。）として問う。同項第二号の事項の変更は、
  第二項が主たる営業所又は事務所の所在地の変更に限るため、その所在地の変更であるかを別に問う。

関係による符号化（`Horei.Relation`）:

* 指定信用情報機関は人（`Ref «民法».«人»`）であり、規定はこれを `«指定信用情報機関»` として受け取る。一の変更は
  実体（`«第三十五条の三の五十の変更»`）であり、変更をした者、変更があつた日と事項、届け出た日、遅滞なく届け出たか、
  官報で公示した日はその変更の事実である（状況 `«第三十五条の三の五十の事実»`。指定と第四十八条の権限は第三十五条の
  三の三十六の状況による。）。参照符号化は変更を、機関の記録（指定を受けた日、受けた指定の取消し）と届出の記録を
  持つ値として受け取つていた。
* 届出は経済産業大臣にするが、届出を受ける権限（`«第三十五条の三の五十第一項の届出の受理の権限»`）は第四十八条
  第一項により政令で地方支分部局の長に行わせることができるので、第一項の義務はその権限を行使する行政機関
  （`«第四十八条_行使者»`）に対して負う。第二項の公示義務も、公示の権限（`«第三十五条の三の五十第二項の公示の権限»`）
  を第四十八条により行使する行政機関が負い、特定の者に対して負うものではない（第三十五条の三の五十四第二項と同じ）。
* 参照符号化の `lint: allow duplicate-field`・`field-is-defined`（他の条の変更の日、届出の日、公示の日、遅滞なく
  届け出たとの区別）は、事実の名を本条固有にしたので削除した。

読み方:
* 第一項の届出は「遅滞なく」（`.withoutDelay`）: 履行は変更の日以後に届け出たこと及び遅滞なく届け出たかの入力で
  判断する。
* 第二項の公示には期限の定めがないので `.continuing` とし、届出の日以後に官報で公示したことで履行とする。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の三の五十»

/-! ## 実体と事実 -/

/-- 第一項: 指定信用情報機関がした一の変更。 -/
@[provision "35_3_50/1", term "変更" en "change", entity]
structure «第三十五条の三の五十の変更» where
  deriving Repr, DecidableEq

/-- 第三十五条の三の五十の判断に必要な、変更、その届出と公示に関する事実。指定と第四十八条の権限は第三十五条の三の
三十六の事実による。 -/
@[provision "35_3_50", situation]
structure «第三十五条の三の五十の事実» extends «第三十五条の三の三十六の事実» where
  /-- 第一項: その変更をした者。 -/
  «第三十五条の三の五十_変更をした者» : Ref «第三十五条の三の五十の変更» → Ref «民法».«人»
  /-- 第一項: 変更があつた日。 -/
  «第三十五条の三の五十_変更があつた日» : Ref «第三十五条の三の五十の変更» → Date
  /-- 第一項: 変更があつた事項（第三十五条の三の三十七第一項各号の事項の別）。 -/
  «第三十五条の三の五十_変更があつた事項» : Ref «第三十五条の三の五十の変更» → «第三十五条の三の三十七第一項各号に掲げる事項»
  /-- 第二項: その変更が主たる営業所又は事務所の所在地の変更であるか（変更があつた事項が第三十五条の三の三十七第一項
  第二号の事項である場合に限つて問う。）。 -/
  «第三十五条の三の五十_主たる営業所又は事務所の所在地の変更» : Ref «第三十五条の三の五十の変更» → Bool
  /-- 第一項: その変更の旨を経済産業大臣に届け出た日（届け出ていなければ none）。 -/
  «第三十五条の三の五十_届け出た日» : Ref «第三十五条の三の五十の変更» → Option Date
  /-- 第一項: 遅滞なく届け出たか（判断を要する事項。届け出た場合に限つて問う。）。 -/
  «第三十五条の三の五十_遅滞なく届け出た» : Ref «第三十五条の三の五十の変更» → Bool
  /-- 第二項: 経済産業大臣がその旨を官報で公示した日（公示していなければ none）。 -/
  «第三十五条の三の五十_官報で公示した日» : Ref «第三十五条の三の五十の変更» → Option Date

attribute [provision "35_3_50/1", term "指定信用情報機関は、第三十五条の三の三十七第一項第一号から第三号までのいずれかに掲げる事項に変更があつた" en "the designated credit information agency has had a change in the matters listed in items (i) to (iii) of Article 35-3-37(1) (whose change it is)"] «割賦販売法».«第三十五条の三の五十».«第三十五条の三の五十の事実».«第三十五条の三の五十_変更をした者»
attribute [provision "35_3_50/1", term "変更があつた" en "a change has occurred (date on which it occurred)"] «割賦販売法».«第三十五条の三の五十».«第三十五条の三の五十の事実».«第三十五条の三の五十_変更があつた日»
attribute [provision "35_3_50/1", term "第三十五条の三の三十七第一項第一号から第三号までのいずれかに掲げる事項" en "the matters listed in items (i) to (iii) of Article 35-3-37(1) (which matter changed)"] «割賦販売法».«第三十五条の三の五十».«第三十五条の三の五十の事実».«第三十五条の三の五十_変更があつた事項»
attribute [provision "35_3_50/2", term "主たる営業所若しくは事務所の所在地" en "location of the principal business office or office (whether the change is of it)"] «割賦販売法».«第三十五条の三の五十».«第三十五条の三の五十の事実».«第三十五条の三の五十_主たる営業所又は事務所の所在地の変更»
attribute [provision "35_3_50/1", term "その旨を経済産業大臣に届け出" en "notify the Minister of Economy, Trade and Industry to that effect (date notified)"] «割賦販売法».«第三十五条の三の五十».«第三十五条の三の五十の事実».«第三十五条の三の五十_届け出た日»
attribute [provision "35_3_50/1", term "遅滞なく" en "without delay (whether the notification was made without delay)" status "open"] «割賦販売法».«第三十五条の三の五十».«第三十五条の三の五十の事実».«第三十五条の三の五十_遅滞なく届け出た»
attribute [provision "35_3_50/2", term "官報で公示" actor "経済産業大臣" en "give public notice in the Official Gazette (date of the notice)"] «割賦販売法».«第三十五条の三の五十».«第三十五条の三の五十の事実».«第三十五条の三の五十_官報で公示した日»

/-! ## 権限 -/

/-- 第一項: 変更の届出を受ける経済産業大臣の権限。 -/
@[provision "35_3_50/1", term "経済産業大臣に届け出"
    en "(the authority to receive what is) notified to the Minister of Economy, Trade and Industry"]
def «第三十五条の三の五十第一項の届出の受理の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の三の五十第一項の届出の受理"

/-- 第二項: 変更の届出があつた旨を官報で公示する経済産業大臣の権限。 -/
@[provision "35_3_50/2", term "公示"
    en "(the authority to) give public notice"]
def «第三十五条の三の五十第二項の公示の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の三の五十第二項の公示"

/-! ## 第一項 -/

/-- 第一項: 変更があつた事項が第三十五条の三の三十七第一項第一号から第三号までのいずれかに掲げる事項である。 -/
@[provision "35_3_50/1", term "第三十五条の三の三十七第一項第一号から第三号までのいずれかに掲げる" en "listed in any of items (i) to (iii) of Article 35-3-37(1)"]
def «第一号から第三号までに掲げる事項» (k : «第三十五条の三の三十七第一項各号に掲げる事項») : Prop :=
  k ≠ .«その業務の内容»

instance (k : «第三十五条の三の三十七第一項各号に掲げる事項») : Decidable («第一号から第三号までに掲げる事項» k) := by
  unfold «第一号から第三号までに掲げる事項»; infer_instance

/-- 第一項: 指定信用情報機関は、第三十五条の三の三十七第一項第一号から第三号までのいずれかに掲げる事項に変更が
あつたときは、遅滞なく、その旨を経済産業大臣に届け出なければならない。変更をした者が変更の日に指定信用情報機関で
ある場合に生ずる。届出を受ける権限を第四十八条により行使する行政機関に対して負う。 -/
@[provision "35_3_50/1", term "指定信用情報機関は、第三十五条の三の三十七第一項第一号から第三号までのいずれかに掲げる事項に変更があつたときは、遅滞なく、その旨を経済産業大臣に届け出なければならない" en "a designated credit information agency shall, when a change has occurred in any of the matters listed in items (i) to (iii) of Article 35-3-37(1), notify the Minister of Economy, Trade and Industry to that effect without delay"]
def «第一項の届出義務» (w : «第三十五条の三の五十の事実») («指定信用情報機関» : Ref «民法».«人»)
    («変更» : Ref «第三十五条の三の五十の変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if w.«第三十五条の三の五十_変更をした者» «変更» = «指定信用情報機関» ∧
      «割賦販売法».«指定信用情報機関» (w.«第三十五条の三の五十_変更があつた日» «変更»)
        w.«to指定信用情報機関の事実» «指定信用情報機関» ∧
      «第一号から第三号までに掲げる事項» (w.«第三十五条の三の五十_変更があつた事項» «変更») then
    some { obligor := .person «指定信用情報機関»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の三の五十第一項の届出の受理の権限» «指定信用情報機関»)
           deadline := .withoutDelay }
  else none

/-- 第一項の義務を満たす: 変更の日以後に、遅滞なく届け出た。 -/
@[provision "35_3_50/1"]
def «第一項の届出義務を満たす» (w : «第三十五条の三の五十の事実») («指定信用情報機関» : Ref «民法».«人»)
    («変更» : Ref «第三十五条の三の五十の変更») : Prop :=
  ∀ d ∈ («第一項の届出義務» w «指定信用情報機関» «変更»).toList,
    ∃ f ∈ (w.«第三十五条の三の五十_届け出た日» «変更»).toList,
      w.«第三十五条の三の五十_変更があつた日» «変更» ≤ f ∧
      d.deadline.metBy f (w.«第三十五条の三の五十_遅滞なく届け出た» «変更») = true

instance (w : «第三十五条の三の五十の事実») (p : Ref «民法».«人») (v : Ref «第三十五条の三の五十の変更») :
    Decidable («第一項の届出義務を満たす» w p v) := by
  unfold «第一項の届出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項の規定により指定信用情報機関の商号若しくは名称又は主たる営業所若しくは事務所の所在地の変更の
届出があつた（第一項の義務が生ずる変更で、その事項が商号若しくは名称又は主たる営業所若しくは事務所の所在地であり、
届け出た。）。 -/
@[provision "35_3_50/2", term "前項の規定により指定信用情報機関の商号若しくは名称又は主たる営業所若しくは事務所の所在地の変更の届出があつた" en "a notification of a change in the trade name or name, or the location of the principal business office or office, of a designated credit information agency has been made under the preceding paragraph"]
def «第二項_届出があつた» (w : «第三十五条の三の五十の事実») («指定信用情報機関» : Ref «民法».«人»)
    («変更» : Ref «第三十五条の三の五十の変更») : Prop :=
  («第一項の届出義務» w «指定信用情報機関» «変更»).isSome ∧
  (w.«第三十五条の三の五十_変更があつた事項» «変更» = .«商号又は名称» ∨
    (w.«第三十五条の三の五十_変更があつた事項» «変更» = .«営業所又は事務所の名称及び所在地» ∧
      w.«第三十五条の三の五十_主たる営業所又は事務所の所在地の変更» «変更» = true)) ∧
  (w.«第三十五条の三の五十_届け出た日» «変更»).isSome

instance (w : «第三十五条の三の五十の事実») (p : Ref «民法».«人») (v : Ref «第三十五条の三の五十の変更») :
    Decidable («第二項_届出があつた» w p v) := by
  unfold «第二項_届出があつた»; infer_instance

/-- 第二項: 経済産業大臣は、前項の規定により指定信用情報機関の商号若しくは名称又は主たる営業所若しくは事務所の
所在地の変更の届出があつたときは、その旨を官報で公示しなければならない。公示の権限を第四十八条により行使する
行政機関が負い、特定の者に対して負うものではない。期限の定めはない。 -/
@[provision "35_3_50/2", term "経済産業大臣は、前項の規定により指定信用情報機関の商号若しくは名称又は主たる営業所若しくは事務所の所在地の変更の届出があつたときは、その旨を官報で公示しなければならない" en "the Minister of Economy, Trade and Industry shall, when a notification of a change in the trade name or name, or the location of the principal business office or office, of a designated credit information agency has been made under the preceding paragraph, give public notice to that effect in the Official Gazette"]
def «第二項の公示義務» (w : «第三十五条の三の五十の事実») («指定信用情報機関» : Ref «民法».«人»)
    («変更» : Ref «第三十五条の三の五十の変更») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二項_届出があつた» w «指定信用情報機関» «変更» then
    some { obligor := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の三の五十第二項の公示の権限» «指定信用情報機関»)
           owedTo := .none
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 届出の日以後に官報で公示した。 -/
@[provision "35_3_50/2"]
def «第二項の公示義務を満たす» (w : «第三十五条の三の五十の事実») («指定信用情報機関» : Ref «民法».«人»)
    («変更» : Ref «第三十五条の三の五十の変更») : Prop :=
  ∀ _d ∈ («第二項の公示義務» w «指定信用情報機関» «変更»).toList,
    ∃ f ∈ (w.«第三十五条の三の五十_届け出た日» «変更»).toList,
      ∃ p ∈ (w.«第三十五条の三の五十_官報で公示した日» «変更»).toList, f ≤ p

instance (w : «第三十五条の三の五十の事実») (p : Ref «民法».«人») (v : Ref «第三十五条の三の五十の変更») :
    Decidable («第二項の公示義務を満たす» w p v) := by
  unfold «第二項の公示義務を満たす»; infer_instance

end «第三十五条の三の五十»

end «割賦販売法»
