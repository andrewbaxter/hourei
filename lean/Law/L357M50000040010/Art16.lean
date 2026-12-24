import Horei
import Law.L132AC0000000048.Offices
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L416AC0000000075.Bankruptcy
import Law.L356AC0000000059.Art21

/-! # 銀行法施行規則 第十六条（営業時間）

第一項（午前九時から午後三時まで）、第二項（営業の都合による延長）、第三項（営業所ごとの
営業時間の変更とその要件）、第四項（変更する営業時間等の店頭掲示及びウェブサイト掲載）、
第五項（外国に所在する営業所の営業時間）を符号化する。

* 営業時間は一の営業所について一の時間帯とし、時刻は午前零時からの分数（午前九時 = 540、
  午後三時 = 900）で表す。
* 第二項の延長は、第一項の営業時間を含みこれと異なる営業時間であつて、営業の都合によるもの
  とする。「営業の都合により」は判断を要する事項（`status "open"`）である。
* 第三項第一号・第二号はいずれも判断を要する事項（`status "open"`）、第五項の「所在地の法令に
  より認められる時間」は外国法令の問題（`status "external"`）であり、それぞれ一つの入力とする。
* 第四項の義務（「…供するものとする」）には期限の定めがないので `.continuing` とする。銀行が負い、
  公衆（特定の者でない。）の閲覧に供するものなので、特定の者に対して負うものではない。

関係による符号化（`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）であり、法第二条第一項の `«銀行法».«銀行»` で判断する。営業所は商法の共通の実体
  （`«商法».«営業所»`）であり、その者が置く営業所を共通の事実 `«商法».«営業所の事実».«置く営業所»` がすべて
  挙げる。規定は銀行と営業所を受け取り、営業所がその銀行の営業所であることを確かめる。旧符号化は営業所の記録に
  営業所を置く者（`«主体»`）を持たせていた。
* 外国に所在するかは共通の事実 `«営業所の所在地»` が外国であることとする（`«営業所が外国に所在する»`）。
  営業時間、各項の判断を要する事項、掲示・掲載した事項は営業所の事実である。第四項各号の
  掲示事項は人を含まない記録（`«営業時間変更の掲示事項»`）とし、店頭の掲示とウェブサイトの掲載の二つの事実の
  値とする。
* 以前は本条に固有の実体 `«銀行法施行規則».«営業所»` を置いていたが、商法の `«営業所»` に統一した。 -/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第四項各号: 店頭の掲示又はウェブサイトの掲載に含めた事項。 -/
@[provision "16/4", term "次に掲げる事項" en "the following matters"]
structure «営業時間変更の掲示事項» where
  /-- 第一号: 変更後の営業時間を掲げたか。 -/
  «変更後の営業時間を掲げた» : Bool
  /-- 第二号: 変更後の営業時間の実施期間を掲げたか（実施期間を設定する場合に限つて問う。）。 -/
  «変更後の営業時間の実施期間を掲げた» : Bool
  /-- 第三号: 当該営業所の最寄りの営業所の名称、所在地及び電話番号その他の連絡先を掲げたか。 -/
  «最寄りの営業所の名称所在地及び連絡先を掲げた» : Bool
  deriving Repr, DecidableEq
attribute [provision "16/4/1", term "変更後の営業時間" en "the changed business hours"] «銀行法施行規則».«営業時間変更の掲示事項».«変更後の営業時間を掲げた»
attribute [provision "16/4/2", term "前号の営業時間の実施期間" en "the implementation period of the business hours in the preceding item"] «銀行法施行規則».«営業時間変更の掲示事項».«変更後の営業時間の実施期間を掲げた»
attribute [provision "16/4/3", term "当該営業所の最寄りの営業所の名称、所在地及び電話番号その他の連絡先" en "the name, location and telephone number or other contact details of the business office nearest to that office"] «銀行法施行規則».«営業時間変更の掲示事項».«最寄りの営業所の名称所在地及び連絡先を掲げた»

/-- 第十六条の判断に必要な、銀行の営業所とその営業時間に関する事実（営業所ごと）。 -/
@[provision "16", situation]
structure «営業時間の事実» extends «銀行の事実», «破産法».«破産法第五条第一項の営業所の事実», «銀行法».«第二十一条第一項の営業所の事実» where
  /-- 当該営業所の営業時間（営業を開始する時刻と終了する時刻の組。午前零時からの分数）。 -/
  «営業所の営業時間» : Ref «商法».«営業所» → Nat × Nat
  /-- 第二項: 営業時間の延長が営業の都合によるものであるか（判断を要する事項）。 -/
  «営業時間の延長が営業の都合による» : Ref «商法».«営業所» → Bool
  /-- 第三項第一号: 当該営業所の所在地又は設置場所の特殊事情その他の事情により第一項に規定する
  営業時間とは異なる営業時間とする必要があるか（判断を要する事項）。 -/
  «特殊事情その他の事情により異なる営業時間とする必要がある» : Ref «商法».«営業所» → Bool
  /-- 第三項第二号: 当該営業所の顧客の利便を著しく損なわないか（判断を要する事項）。 -/
  «営業所の顧客の利便を著しく損なわない» : Ref «商法».«営業所» → Bool
  /-- 第四項第二号: 変更後の営業時間の実施期間を設定するか。 -/
  «変更後の営業時間の実施期間を設定する» : Ref «商法».«営業所» → Bool
  /-- 第四項: 当該営業所の店頭に掲示した事項。 -/
  «営業所の店頭に掲示した事項» : Ref «商法».«営業所» → «営業時間変更の掲示事項»
  /-- 第四項: 当該銀行のウェブサイトに掲載した事項。 -/
  «銀行のウェブサイトに掲載した事項» : Ref «商法».«営業所» → «営業時間変更の掲示事項»
  /-- 第五項: 当該営業所の営業時間が当該営業所の所在地の法令により認められる時間であるか。 -/
  «営業時間が所在地の法令により認められる» : Ref «商法».«営業所» → Bool
attribute [provision "16/1", term "営業時間" en "business hours (opening and closing times)"] «銀行法施行規則».«営業時間の事実».«営業所の営業時間»
attribute [provision "16/2", term "営業の都合" en "business convenience"] «銀行法施行規則».«営業時間の事実».«営業時間の延長が営業の都合による»
attribute [provision "16/3/1", term "当該営業所の所在地又は設置場所の特殊事情その他の事情により第一項に規定する営業時間とは異なる営業時間とする必要がある" en "it is necessary, owing to special circumstances of the location or place of installation of the office or other circumstances, to set business hours different from those prescribed in paragraph 1"] «銀行法施行規則».«営業時間の事実».«特殊事情その他の事情により異なる営業時間とする必要がある»
attribute [provision "16/3/2", term "当該営業所の顧客の利便を著しく損なわない" en "the convenience of the office's customers is not significantly impaired"] «銀行法施行規則».«営業時間の事実».«営業所の顧客の利便を著しく損なわない»
attribute [provision "16/5", term "所在地の法令により認められる時間" en "hours permitted by the laws of the place of location"] «銀行法施行規則».«営業時間の事実».«営業時間が所在地の法令により認められる»
attribute [provision "16/4/2", term "実施期間を設定する" en "sets an implementation period"] «銀行法施行規則».«営業時間の事実».«変更後の営業時間の実施期間を設定する»
attribute [provision "16/4", term "当該営業所の店頭に掲示" en "matters posted at the storefront of the office"] «銀行法施行規則».«営業時間の事実».«営業所の店頭に掲示した事項»
attribute [provision "16/4", term "当該銀行のウェブサイトに掲載" en "matters published on the bank's website"] «銀行法施行規則».«営業時間の事実».«銀行のウェブサイトに掲載した事項»

/-- その銀行の営業所である（銀行が置く営業所のうちにある。）。 -/
@[provision "16/3", term "その営業所" en "business offices of the bank"]
def «銀行の営業所» (w : «営業時間の事実») («銀行» : Ref «民法».«人») (o : Ref «商法».«営業所») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ o ∈ w.«置く営業所» «銀行»

instance (w : «営業時間の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») : Decidable («銀行の営業所» w b o) := by
  unfold «銀行の営業所»; infer_instance

/-- 第五項: 当該営業所が外国に所在する（共通の事実 `«営業所の所在地»` が外国である。）。 -/
@[provision "16/5", term "外国に所在する" en "is located in a foreign country"]
def «営業所が外国に所在する» (w : «営業時間の事実») (o : Ref «商法».«営業所») : Prop :=
  w.«営業所の所在地» o = .«外国»

instance (w : «営業時間の事実») (o : Ref «商法».«営業所») : Decidable («営業所が外国に所在する» w o) := by
  unfold «営業所が外国に所在する»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 銀行の営業時間の始め（午前九時。午前零時からの分数）。 -/
@[provision "16/1", term "午前九時" en "9 a.m."]
def «第一項の営業時間の始め» : Nat := 9 * 60

/-- 第一項: 銀行の営業時間の終わり（午後三時。午前零時からの分数）。 -/
@[provision "16/1", term "午後三時" en "3 p.m."]
def «第一項の営業時間の終わり» : Nat := 15 * 60

/-- 第一項: 銀行の営業時間は、午前九時から午後三時までとする。当該営業所の営業時間がこれと
一致する。 -/
@[provision "16/1", term "銀行の営業時間は、午前九時から午後三時までとする"
    en "the business hours of a bank are from 9 a.m. to 3 p.m."]
def «第一項の営業時間である» (w : «営業時間の事実») (o : Ref «商法».«営業所») : Prop :=
  (w.«営業所の営業時間» o).1 = «第一項の営業時間の始め» ∧
  (w.«営業所の営業時間» o).2 = «第一項の営業時間の終わり»

instance (w : «営業時間の事実») (o : Ref «商法».«営業所») : Decidable («第一項の営業時間である» w o) := by
  unfold «第一項の営業時間である»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 営業の都合により（判断を要する事項）。 -/
@[provision "16/2", term "営業の都合" en "business convenience" status "open"]
def «営業の都合による» (w : «営業時間の事実») (o : Ref «商法».«営業所») : Prop :=
  w.«営業時間の延長が営業の都合による» o = true

instance (w : «営業時間の事実») (o : Ref «商法».«営業所») : Decidable («営業の都合による» w o) := by
  unfold «営業の都合による»; infer_instance

/-- 第二項: 前項の営業時間は、営業の都合により延長することができる。当該営業所の営業時間が
第一項の営業時間を含み、これと異なり、かつ、その延長が営業の都合による。 -/
@[provision "16/2", term "前項の営業時間は、営業の都合により延長することができる"
    en "the business hours in the preceding paragraph may be extended for business convenience"]
def «第二項の延長に該当する» (w : «営業時間の事実») (o : Ref «商法».«営業所») : Prop :=
  (w.«営業所の営業時間» o).1 ≤ «第一項の営業時間の始め» ∧
  «第一項の営業時間の終わり» ≤ (w.«営業所の営業時間» o).2 ∧
  ¬ «第一項の営業時間である» w o ∧
  «営業の都合による» w o

instance (w : «営業時間の事実») (o : Ref «商法».«営業所») : Decidable («第二項の延長に該当する» w o) := by
  unfold «第二項の延長に該当する»; infer_instance

/-! ## 第三項 -/

/-- 第三項第一号: 当該営業所の所在地又は設置場所の特殊事情その他の事情により第一項に規定する
営業時間とは異なる営業時間とする必要がある場合（その必要があるかは判断に委ねられる。「第一項に規定する営業時間とは異なる営業時間」
は、当該営業所の営業時間が第一項の営業時間（`«第一項の営業時間である»`）でないことで判断する。）。 -/
@[provision "16/3/1", term "当該営業所の所在地又は設置場所の特殊事情その他の事情により第一項に規定する営業時間とは異なる営業時間とする必要がある場合"
    en "where it is necessary, owing to special circumstances of the location or place of installation of the office or other circumstances, to set business hours different from those prescribed in paragraph 1"
    status "open"]
def «第三項第一号_異なる営業時間とする必要がある» (w : «営業時間の事実») (o : Ref «商法».«営業所») : Prop :=
  ¬ «第一項の営業時間である» w o ∧
  w.«特殊事情その他の事情により異なる営業時間とする必要がある» o = true

instance (w : «営業時間の事実») (o : Ref «商法».«営業所») :
    Decidable («第三項第一号_異なる営業時間とする必要がある» w o) := by
  unfold «第三項第一号_異なる営業時間とする必要がある»; infer_instance

/-- 第三項第二号: 当該営業所の顧客の利便を著しく損なわない場合。 -/
@[provision "16/3/2", term "当該営業所の顧客の利便を著しく損なわない場合"
    en "where the convenience of the office's customers is not significantly impaired" status "open"]
def «第三項第二号_顧客の利便を著しく損なわない» (w : «営業時間の事実») (o : Ref «商法».«営業所») : Prop :=
  w.«営業所の顧客の利便を著しく損なわない» o = true

instance (w : «営業時間の事実») (o : Ref «商法».«営業所») :
    Decidable («第三項第二号_顧客の利便を著しく損なわない» w o) := by
  unfold «第三項第二号_顧客の利便を著しく損なわない»; infer_instance

/-- 第三項: 当該営業所の営業時間を第一項の営業時間から変更するもの（前項に該当する場合を
除く。）。 -/
@[provision "16/3", term "営業時間の変更" en "change of business hours"]
def «第三項の営業時間の変更をする» (w : «営業時間の事実») (o : Ref «商法».«営業所») : Prop :=
  unless' (¬ «第一項の営業時間である» w o) («第二項の延長に該当する» w o)

instance (w : «営業時間の事実») (o : Ref «商法».«営業所») : Decidable («第三項の営業時間の変更をする» w o) := by
  unfold «第三項の営業時間の変更をする»; infer_instance

/-- 第三項: 銀行は、その営業所が次のいずれにも該当する場合（前項に該当する場合を除く。）は、
当該営業所について営業時間の変更をすることができる。 -/
@[provision "16/3", term "銀行は、その営業所が次のいずれにも該当する場合（前項に該当する場合を除く。）は、当該営業所について営業時間の変更をすることができる"
    en "a bank may change the business hours of its business office where the office falls under all of the following (excluding cases falling under the preceding paragraph)"]
def «第三項の営業時間の変更をすることができる» (w : «営業時間の事実») («銀行» : Ref «民法».«人»)
    (o : Ref «商法».«営業所») : Prop :=
  «銀行の営業所» w «銀行» o ∧
  «第三項の営業時間の変更をする» w o ∧
  «第三項第一号_異なる営業時間とする必要がある» w o ∧
  «第三項第二号_顧客の利便を著しく損なわない» w o

instance (w : «営業時間の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第三項の営業時間の変更をすることができる» w b o) := by
  unfold «第三項の営業時間の変更をすることができる»; infer_instance

/-! ## 第四項 -/

/-- 第四項: 銀行は、前項の規定による営業時間の変更をするときは、各号に掲げる事項を当該営業所の
店頭に掲示するとともに、当該銀行のウェブサイトに掲載する方法により公衆の閲覧に供するものと
する。銀行が負い、特定の者に対して負うものではない。期限の定めはない。 -/
@[provision "16/4", term "銀行は、前項の規定による営業時間の変更をするときは、次に掲げる事項を当該営業所の店頭に掲示するとともに、当該銀行のウェブサイトに掲載する方法により公衆の閲覧に供するものとする"
    en "when a bank changes business hours under the preceding paragraph, it is to make the following matters available for public inspection by posting them at the storefront of the office and publishing them on its website"]
def «営業時間変更の公衆の閲覧に供する義務» (w : «営業時間の事実») («銀行» : Ref «民法».«人»)
    (o : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行の営業所» w «銀行» o ∧ ¬ «営業所が外国に所在する» w o ∧
      «第三項の営業時間の変更をする» w o
  then some { obligor := .person «銀行», owedTo := .none, deadline := .continuing } else none

/-- 第四項第二号: 前号の営業時間の実施期間を掲げている（実施期間を設定する場合に限る。）。 -/
@[provision "16/4/2", term "前号の営業時間の実施期間（実施期間を設定する場合に限る。）"
    en "the implementation period of the business hours in the preceding item (limited to where an implementation period is set)"]
def «第四項第二号_実施期間» (w : «営業時間の事実») (o : Ref «商法».«営業所») (m : «営業時間変更の掲示事項») :
    Prop :=
  w.«変更後の営業時間の実施期間を設定する» o = true → m.«変更後の営業時間の実施期間を掲げた»

instance (w : «営業時間の事実») (o : Ref «商法».«営業所») (m : «営業時間変更の掲示事項») :
    Decidable («第四項第二号_実施期間» w o m) := by
  unfold «第四項第二号_実施期間»; infer_instance

/-- 第四項: 公衆の閲覧に供する義務が生じるときは、各号の事項を店頭に掲示し、かつ、ウェブサイト
に掲載している（掲示・掲載のそれぞれが第一号、第二号及び第三号の事項をすべて含む。）。 -/
@[provision "16/4", term "次に掲げる事項を当該営業所の店頭に掲示するとともに、当該銀行のウェブサイトに掲載する方法により公衆の閲覧に供する"
    en "makes the following matters available for public inspection by posting them at the storefront of the office and publishing them on the bank's website"]
def «営業時間変更の公衆の閲覧に供する義務を履行している» (w : «営業時間の事実»)
    («銀行» : Ref «民法».«人») (o : Ref «商法».«営業所») : Prop :=
  ∀ _d ∈ («営業時間変更の公衆の閲覧に供する義務» w «銀行» o).toList,
    ∀ m ∈ [w.«営業所の店頭に掲示した事項» o, w.«銀行のウェブサイトに掲載した事項» o],
      m.«変更後の営業時間を掲げた» = true ∧ «第四項第二号_実施期間» w o m ∧
        m.«最寄りの営業所の名称所在地及び連絡先を掲げた» = true

instance (w : «営業時間の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («営業時間変更の公衆の閲覧に供する義務を履行している» w b o) := by
  unfold «営業時間変更の公衆の閲覧に供する義務を履行している»; infer_instance

/-! ## 第五項 -/

/-- 第五項: 当該営業所の所在地の法令により認められる時間（外国法令の問題）。 -/
@[provision "16/5", term "所在地の法令により認められる時間"
    en "hours permitted by the laws of the place of location" status "external"]
def «第五項_所在地の法令により認められる時間である» (w : «営業時間の事実») (o : Ref «商法».«営業所») : Prop :=
  w.«営業時間が所在地の法令により認められる» o = true

instance (w : «営業時間の事実») (o : Ref «商法».«営業所») :
    Decidable («第五項_所在地の法令により認められる時間である» w o) := by
  unfold «第五項_所在地の法令により認められる時間である»; infer_instance

/-! ## 営業時間の適否（第一項〜第五項） -/

/-- 第一項から第五項まで: 銀行の営業所の営業時間がこの条の定めるところによる。外国に所在する
営業所は前各項の規定にかかわらず所在地の法令により認められる時間（第五項）、その他の営業所は
第一項の営業時間、第二項の延長又は第三項の変更のいずれかによる。 -/
@[provision "16/5", term "前各項の規定にかかわらず、銀行の外国に所在する営業所の営業時間は、当該営業所の所在地の法令により認められる時間とする"
    en "notwithstanding the preceding paragraphs, the business hours of a bank's business office located in a foreign country are the hours permitted by the laws of the place where the office is located"]
def «営業時間がこの条の定めるところによる» (w : «営業時間の事実») («銀行» : Ref «民法».«人»)
    (o : Ref «商法».«営業所») : Prop :=
  «銀行の営業所» w «銀行» o →
    if «営業所が外国に所在する» w o then
      «第五項_所在地の法令により認められる時間である» w o
    else
      «第一項の営業時間である» w o ∨
      «第二項の延長に該当する» w o ∨
      «第三項の営業時間の変更をすることができる» w «銀行» o

instance (w : «営業時間の事実») (b : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («営業時間がこの条の定めるところによる» w b o) := by
  unfold «営業時間がこの条の定めるところによる»; infer_instance

end «銀行法施行規則»
