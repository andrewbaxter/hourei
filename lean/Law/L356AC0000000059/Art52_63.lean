import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59
import Law.L356AC0000000059.Art52_62

/-! # 銀行法 第五十二条の六十三（指定の申請）

第五十二条の六十二第一項の指定を受けようとする者が内閣総理大臣に提出する指定申請書の記載事項
（第一項）、添付書類（第二項）及び定款・財産目録・貸借対照表を電磁的記録で添付することができる
こと（第三項）を符号化する。

* 提出・添付の義務には期限の定めがないので、指定を受けようとする間継続する義務
  （`.continuing`）とし、その履行は、提出した指定申請書のうちに記載事項・添付書類がそろつたものがあることで
  判断する。
* 第二項第一号の誓約の対象（前条第一項第三号・第四号の要件）、第六号の書類が証する要件
  （前条第一項第八号）は、前条の定義を呼ぶ定義として示す。
* 「内閣府令で定めるもの」（第二項第五号〜第七号）は銀行法施行規則が本条を import するため
  `status "delegated"` の入力とする。

関係による符号化（`Horei.Relation`）:
* 申請者は人（`Ref «民法».«人»`）であり、指定申請書は実体（`«第五十二条の六十三の指定申請書»`）である。その者が
  内閣総理大臣に提出した指定申請書（すべて）、各申請書の記載・添付の事実、申請書に係る前条の指定の申請
  （`«第五十二条の六十二第一項の指定の申請»`。前条第二項の書類はその申請について作成される。）をその事実とする。
  状況 `«第五十二条の六十三の指定申請の事実»` は前条の `«第五十二条の六十二の事実»` を拡張する（参照符号化は申請者の
  記録 `«指定申請者»` と記載・添付の真偽を一つの記録 `«指定申請書»` に持ち、申請の日がないことで提出していない
  ことを表していた。）。
* 義務は指定を受けようとする者が負い、内閣総理大臣に提出するので、前条第一項の指定の権限
  （`«第五十二条の六十二第一項の指定の権限»`）を第五十九条により行う行政機関に対して負う（第五十二条の六十の四と
  同じ。参照符号化は期限だけを返していた。）。
* 定款・財産目録・貸借対照表を添付した形式（書類、書類に代えて電磁的記録）は、申請書についての事実の値
  （`Option «添付の形式»`。添付していなければ `none`。人を含まない。）とする。第三項により電磁的記録で添付できるかは
  第三項の定義で判断し、第二項第二号・第五号の定義に折り込む。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第二項・第三項: 定款、財産目録又は貸借対照表を添付した形式（書類か、書類に代えて電磁的記録か）。添付していない
ことは、この型の値がないこと（`none`）とする。その書類が電磁的記録で作成されているかは申請書についての事実
（`«第五十二条の六十三_電磁的記録で作成されている»`）として別に問う。 -/
@[provision "52_63/3", term "書類に代えて当該電磁的記録を添付"
    en "attaching the electronic or magnetic record in lieu of the paper document"]
inductive «添付の形式» where
  /-- 書類を添付した。 -/
  | «書類»
  /-- 書類に代えて電磁的記録を添付した。 -/
  | «電磁的記録»
  deriving Repr, DecidableEq
attribute [provision "52_63/3", term "書類" en "paper document"] «銀行法».«添付の形式».«書類»
attribute [provision "52_63/3", term "当該電磁的記録を添付" en "attaching the electronic or magnetic record"]
  «銀行法».«添付の形式».«電磁的記録»

/-- 第三項: 電磁的記録で添付することができる書類の別（定款、財産目録又は貸借対照表）。 -/
@[provision "52_63/3", term "定款、財産目録又は貸借対照表" en "articles of incorporation, inventory of property or balance sheet"]
inductive «第五十二条の六十三第三項の書類» where
  /-- 定款。 -/
  | «定款»
  /-- 財産目録。 -/
  | «財産目録»
  /-- 貸借対照表。 -/
  | «貸借対照表»
  deriving Repr, DecidableEq
attribute [provision "52_63/3", term "定款" en "articles of incorporation"] «銀行法».«第五十二条の六十三第三項の書類».«定款»
attribute [provision "52_63/3", term "財産目録" en "inventory of property"] «銀行法».«第五十二条の六十三第三項の書類».«財産目録»
attribute [provision "52_63/3", term "貸借対照表" en "balance sheet"] «銀行法».«第五十二条の六十三第三項の書類».«貸借対照表»

/-- 第一項: 指定申請書に記載すべき事項（第一号から第四号まで）。 -/
@[provision "52_63/1", term "次に掲げる事項" en "the following matters (which item)"]
inductive «第五十二条の六十三第一項各号に掲げる事項» where
  /-- 第一号: 指定を受けようとする紛争解決等業務の種別。 -/
  | «紛争解決等業務の種別»
  /-- 第二号: 商号又は名称。 -/
  | «商号又は名称»
  /-- 第三号: 主たる営業所又は事務所その他紛争解決等業務を行う営業所又は事務所の名称及び所在地。 -/
  | «営業所又は事務所の名称及び所在地»
  /-- 第四号: 役員の氏名又は商号若しくは名称。 -/
  | «役員の氏名又は商号若しくは名称»
  deriving Repr, DecidableEq
attribute [provision "52_63/1/1", term "指定を受けようとする紛争解決等業務の種別" en "type of dispute resolution services for which designation is sought"]
  «銀行法».«第五十二条の六十三第一項各号に掲げる事項».«紛争解決等業務の種別»
attribute [provision "52_63/1/2", term "商号又は名称" en "trade name or name"]
  «銀行法».«第五十二条の六十三第一項各号に掲げる事項».«商号又は名称»
attribute [provision "52_63/1/3", term "主たる営業所又は事務所その他紛争解決等業務を行う営業所又は事務所の名称及び所在地" en "names and locations of the principal business office or office and other business offices or offices conducting dispute resolution services"]
  «銀行法».«第五十二条の六十三第一項各号に掲げる事項».«営業所又は事務所の名称及び所在地»
attribute [provision "52_63/1/4", term "役員の氏名又は商号若しくは名称" en "names or trade names of the officers"]
  «銀行法».«第五十二条の六十三第一項各号に掲げる事項».«役員の氏名又は商号若しくは名称»

/-- 第一項: 一の指定申請書。 -/
@[provision "52_63/1", term "指定申請書" en "written application for designation", entity]
structure «第五十二条の六十三の指定申請書» where
  deriving Repr, DecidableEq

/-- 第五十二条の六十三: 指定の申請（指定を受けようとする者の意思、提出した指定申請書、その記載及び添付書類）に
関する事実。前条の事実（申請、意見聴取、申請者とその役員）を拡張する。 -/
@[provision "52_63", situation]
structure «第五十二条の六十三の指定申請の事実» extends «第五十二条の六十二の事実» where
  /-- 第一項: その者が前条第一項の規定による指定を受けようとするか（その者の意思であり入力。）。 -/
  «前条第一項の規定による指定を受けようとする» : Ref «民法».«人» → Bool
  /-- 第一項: その者が内閣総理大臣に提出した指定申請書（すべてを挙げる。）。 -/
  «内閣総理大臣に提出した指定申請書» : Ref «民法».«人» → List (Ref «第五十二条の六十三の指定申請書»)
  /-- 第一項（第二項第六号で用いる。）: その指定申請書に係る前条第一項の規定による指定の申請。 -/
  «指定申請書に係る申請» : Ref «第五十二条の六十三の指定申請書» → Ref «第五十二条の六十二第一項の指定の申請»
  /-- 第一項: その指定申請書にその事項（第一号から第四号まで）を記載したか。 -/
  «第五十二条の六十三_記載した事項» : Ref «第五十二条の六十三の指定申請書» → «第五十二条の六十三第一項各号に掲げる事項» → Bool
  /-- 第二項第一号: 前条第一項第三号及び第四号に掲げる要件に該当することを誓約する書面を添付したか。 -/
  «第五十二条の六十三_誓約する書面を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第二項第二号: 定款（これに準ずるものを含む。）を添付した形式（添付していなければ `none`）。 -/
  «第五十二条の六十三_定款の添付» : Ref «第五十二条の六十三の指定申請書» → Option «添付の形式»
  /-- 第二項第二号: 法人の登記事項証明書（これに準ずるものを含む。）を添付したか。 -/
  «第五十二条の六十三_登記事項証明書を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第二項第三号: 業務規程を添付したか。 -/
  «第五十二条の六十三_業務規程を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第二項第四号: 組織に関する事項を記載した書類を添付したか。 -/
  «第五十二条の六十三_組織に関する事項を記載した書類を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第二項第五号: 財産目録を添付した形式（添付していなければ `none`）。 -/
  «第五十二条の六十三_財産目録の添付» : Ref «第五十二条の六十三の指定申請書» → Option «添付の形式»
  /-- 第二項第五号: 貸借対照表を添付した形式（添付していなければ `none`）。 -/
  «第五十二条の六十三_貸借対照表の添付» : Ref «第五十二条の六十三の指定申請書» → Option «添付の形式»
  /-- 第三項: その申請書に係る定款、財産目録又は貸借対照表が電磁的記録で作成されているか。 -/
  «第五十二条の六十三_電磁的記録で作成されている» :
    Ref «第五十二条の六十三の指定申請書» → «第五十二条の六十三第三項の書類» → Bool
  /-- 第二項第五号: その他の紛争解決等業務を行うために必要な経理的な基礎を有することを明らかにする書類であつて
  内閣府令で定めるものを添付したか（委任事項）。 -/
  «第五十二条の六十三_経理的な基礎を明らかにする内閣府令で定める書類を添付» :
    Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第二項第六号: 前条第二項に規定する書類（意見聴取の結果を記載した書類）を添付したか。 -/
  «第五十二条の六十三_前条第二項に規定する書類を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第二項第六号: その他前条第一項第八号に掲げる要件に該当することを証する書類として内閣府令で定めるものを
  添付したか（委任事項）。 -/
  «第五十二条の六十三_第八号の要件を証する内閣府令で定める書類を添付» :
    Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第二項第七号: その他内閣府令で定める書類を添付したか（委任事項）。 -/
  «第五十二条の六十三_その他内閣府令で定める書類を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
attribute [provision "52_63/1", term "前条第一項の規定による指定を受けようとする" en "seeks the designation under paragraph 1 of the preceding Article"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«前条第一項の規定による指定を受けようとする»
attribute [provision "52_63/1", term "指定申請書を内閣総理大臣に提出" en "submit the written application for designation to the Prime Minister"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«内閣総理大臣に提出した指定申請書»
attribute [provision "52_63/1", term "前条第一項の規定による指定" en "the designation under paragraph 1 of the preceding Article (which the application seeks)"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«指定申請書に係る申請»
attribute [provision "52_63/1", term "次に掲げる事項を記載した" en "stated the matter in the application"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_記載した事項»
attribute [provision "52_63/2/1", term "前条第一項第三号及び第四号に掲げる要件に該当することを誓約する書面" en "written pledge that the requirements of items 3 and 4 of paragraph 1 of the preceding Article are met"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_誓約する書面を添付»
attribute [provision "52_63/2/2", term "定款" en "articles of incorporation"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_定款の添付»
attribute [provision "52_63/2/2", term "法人の登記事項証明書" en "certificate of the registered matters of the corporation"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_登記事項証明書を添付»
attribute [provision "52_63/2/3", term "業務規程" en "operational rules"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_業務規程を添付»
attribute [provision "52_63/2/4", term "組織に関する事項を記載した書類" en "document stating matters concerning the organization"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_組織に関する事項を記載した書類を添付»
attribute [provision "52_63/2/5", term "財産目録" en "inventory of property"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_財産目録の添付»
attribute [provision "52_63/2/5", term "貸借対照表" en "balance sheet"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_貸借対照表の添付»
attribute [provision "52_63/3", term "電磁的記録で作成されている" en "is prepared as an electronic or magnetic record"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_電磁的記録で作成されている»
attribute [provision "52_63/2/5", term "紛争解決等業務を行うために必要な経理的な基礎を有することを明らかにする書類であつて内閣府令で定めるもの" en "documents specified by Cabinet Office Order evidencing the financial basis necessary to conduct dispute resolution services"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_経理的な基礎を明らかにする内閣府令で定める書類を添付»
attribute [provision "52_63/2/6", term "前条第二項に規定する書類" en "documents prescribed in paragraph 2 of the preceding Article"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_前条第二項に規定する書類を添付»
attribute [provision "52_63/2/6", term "同条第一項第八号に掲げる要件に該当することを証する書類として内閣府令で定めるもの" en "documents specified by Cabinet Office Order as evidencing the requirement of item 8 of paragraph 1 of that Article"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_第八号の要件を証する内閣府令で定める書類を添付»
attribute [provision "52_63/2/7", term "その他内閣府令で定める書類" en "other documents specified by Cabinet Office Order"]
  «銀行法».«第五十二条の六十三の指定申請の事実».«第五十二条の六十三_その他内閣府令で定める書類を添付»

/-! ## 第一項 -/

/-- 第一項: 指定申請書に次に掲げる事項（第一号〜第四号）がすべて記載されている。 -/
@[provision "52_63/1", term "次に掲げる事項を記載した"
    en "stating the following matters"]
def «指定申請書の記載事項を満たす» (w : «第五十二条の六十三の指定申請の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  ∀ k ∈ [«第五十二条の六十三第一項各号に掲げる事項».«紛争解決等業務の種別», .«商号又は名称»,
      .«営業所又は事務所の名称及び所在地», .«役員の氏名又は商号若しくは名称»],
    w.«第五十二条の六十三_記載した事項» «指定申請書» k = true

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書») :
    Decidable («指定申請書の記載事項を満たす» w a) := by
  unfold «指定申請書の記載事項を満たす»; infer_instance

/-- 第一項: 前条第一項の規定による指定を受けようとする者である（その者の意思であり、入力とする。）。 -/
@[provision "52_63/1", term "前条第一項の規定による指定を受けようとする者"
    en "person seeking the designation under paragraph 1 of the preceding Article"]
def «前条第一項の規定による指定を受けようとする者» (w : «第五十二条の六十三の指定申請の事実»)
    («指定を受けようとする者» : Ref «民法».«人») : Prop :=
  w.«前条第一項の規定による指定を受けようとする» «指定を受けようとする者» = true

instance (w : «第五十二条の六十三の指定申請の事実») (p : Ref «民法».«人») :
    Decidable («前条第一項の規定による指定を受けようとする者» w p) := by
  unfold «前条第一項の規定による指定を受けようとする者»; infer_instance

/-- 第一項: 前条第一項の規定による指定を受けようとする者は、次に掲げる事項を記載した指定申請書を
内閣総理大臣に提出しなければならない。期限の定めはなく、指定を受けようとする間継続する。 -/
@[provision "52_63/1", term "前条第一項の規定による指定を受けようとする者は、次に掲げる事項を記載した指定申請書を内閣総理大臣に提出しなければならない"
    en "a person seeking the designation under paragraph 1 of the preceding Article must submit to the Prime Minister a written application for designation stating the following matters"]
def «指定申請書提出義務» (w : «第五十二条の六十三の指定申請の事実») («指定を受けようとする者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «前条第一項の規定による指定を受けようとする者» w «指定を受けようとする者» then
    some { obligor := .person «指定を受けようとする者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の六十二第一項の指定の権限»
             «指定を受けようとする者»)
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 記載事項をすべて記載した指定申請書を内閣総理大臣に提出した。 -/
@[provision "52_63/1"]
def «指定申請書提出義務を満たす» (w : «第五十二条の六十三の指定申請の事実»)
    («指定を受けようとする者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («指定申請書提出義務» w «指定を受けようとする者»).toList,
    ∃ a ∈ w.«内閣総理大臣に提出した指定申請書» «指定を受けようとする者», «指定申請書の記載事項を満たす» w a

instance (w : «第五十二条の六十三の指定申請の事実») (p : Ref «民法».«人») :
    Decidable («指定申請書提出義務を満たす» w p) := by
  unfold «指定申請書提出義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 定款、財産目録又は貸借対照表が電磁的記録で作成されているときは、書類に代えて当該
電磁的記録を添付することができる。電磁的記録による添付が認められる。 -/
@[provision "52_63/3", term "前項の場合において、定款、財産目録又は貸借対照表が電磁的記録で作成されているときは、書類に代えて当該電磁的記録を添付することができる"
    en "in the case of the preceding paragraph, where the articles of incorporation, inventory of property or balance sheet are prepared as an electronic or magnetic record, that record may be attached in lieu of the paper document"]
def «電磁的記録の添付が認められる» (w : «第五十二条の六十三の指定申請の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») («書類» : «第五十二条の六十三第三項の書類») (f : «添付の形式») :
    Prop :=
  f = .«電磁的記録» ∧ w.«第五十二条の六十三_電磁的記録で作成されている» «指定申請書» «書類» = true

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書»)
    (d : «第五十二条の六十三第三項の書類») (f : «添付の形式») :
    Decidable («電磁的記録の添付が認められる» w a d f) := by
  unfold «電磁的記録の添付が認められる»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号: 誓約の対象となる要件。申請者が前条第一項第三号及び第四号に掲げる要件に該当する
（基準日において）。 -/
@[provision "52_63/2/1", term "前条第一項第三号及び第四号に掲げる要件に該当する"
    en "meets the requirements of items 3 and 4 of paragraph 1 of the preceding Article"]
def «誓約の対象となる要件に該当する» («基準日» : Date) (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人») :
    Prop :=
  «第三号_罰金の刑から五年を経過しない者でない» «基準日» w «申請者» ∧
  «第四号_欠格役員がない» «基準日» w «申請者»

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») :
    Decidable («誓約の対象となる要件に該当する» «基準日» w p) := by
  unfold «誓約の対象となる要件に該当する»; infer_instance

/-- 第二項第一号: 前条第一項第三号及び第四号に掲げる要件に該当することを誓約する書面が添付されて
いる。 -/
@[provision "52_63/2/1", term "前条第一項第三号及び第四号に掲げる要件に該当することを誓約する書面"
    en "written pledge that the requirements of items 3 and 4 of paragraph 1 of the preceding Article are met"]
def «第二項第一号_誓約書» (w : «第五十二条の六十三の指定申請の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書») :
    Prop :=
  w.«第五十二条の六十三_誓約する書面を添付» «指定申請書» = true

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第二項第一号_誓約書» w a) := by
  unfold «第二項第一号_誓約書»; infer_instance

/-- 第二項第二号: 定款及び法人の登記事項証明書（これらに準ずるものを含む。）が添付されている
（定款は第三項により電磁的記録でもよい。）。 -/
@[provision "52_63/2/2", term "定款及び法人の登記事項証明書（これらに準ずるものを含む。）"
    en "articles of incorporation and certificate of the registered matters of the corporation (including documents equivalent to them)"]
def «第二項第二号_定款及び登記事項証明書» (w : «第五十二条の六十三の指定申請の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  (w.«第五十二条の六十三_定款の添付» «指定申請書»).any
    (fun f => decide (f = .«書類» ∨ «電磁的記録の添付が認められる» w «指定申請書» .«定款» f)) = true ∧
  w.«第五十二条の六十三_登記事項証明書を添付» «指定申請書» = true

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第二項第二号_定款及び登記事項証明書» w a) := by
  unfold «第二項第二号_定款及び登記事項証明書»; infer_instance

/-- 第二項第三号: 業務規程が添付されている。 -/
@[provision "52_63/2/3", term "業務規程"
    en "operational rules"]
def «第二項第三号_業務規程» (w : «第五十二条の六十三の指定申請の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書») :
    Prop :=
  w.«第五十二条の六十三_業務規程を添付» «指定申請書» = true

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第二項第三号_業務規程» w a) := by
  unfold «第二項第三号_業務規程»; infer_instance

/-- 第二項第四号: 組織に関する事項を記載した書類が添付されている。 -/
@[provision "52_63/2/4", term "組織に関する事項を記載した書類"
    en "document stating matters concerning the organization"]
def «第二項第四号_組織» (w : «第五十二条の六十三の指定申請の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書») :
    Prop :=
  w.«第五十二条の六十三_組織に関する事項を記載した書類を添付» «指定申請書» = true

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第二項第四号_組織» w a) := by
  unfold «第二項第四号_組織»; infer_instance

/-- 第二項第五号: 紛争解決等業務を行うために必要な経理的な基礎を有することを明らかにする書類で
あつて内閣府令で定めるもの（財産目録・貸借対照表以外のもの）が添付されている。内閣府令への
委任事項であり、府令が符号化されるまでは入力とする。 -/
@[provision "52_63/2/5",
  term "紛争解決等業務を行うために必要な経理的な基礎を有することを明らかにする書類であつて内閣府令で定めるもの"
    en "documents specified by Cabinet Office Ordinance evidencing the financial basis" status "delegated"]
def «経理的な基礎を明らかにする内閣府令で定める書類» (w : «第五十二条の六十三の指定申請の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  w.«第五十二条の六十三_経理的な基礎を明らかにする内閣府令で定める書類を添付» «指定申請書» = true

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書») :
    Decidable («経理的な基礎を明らかにする内閣府令で定める書類» w a) := by
  unfold «経理的な基礎を明らかにする内閣府令で定める書類»; infer_instance

/-- 第二項第五号: 財産目録、貸借対照表その他の経理的な基礎を有することを明らかにする書類であつて
内閣府令で定めるものが添付されている（財産目録・貸借対照表は第三項により電磁的記録でもよい。）。 -/
@[provision "52_63/2/5", term "財産目録、貸借対照表その他の紛争解決等業務を行うために必要な経理的な基礎を有することを明らかにする書類であつて内閣府令で定めるもの"
    en "inventory of property, balance sheet and other documents specified by Cabinet Office Order evidencing the financial basis necessary to conduct dispute resolution services"]
def «第二項第五号_経理的な基礎» (w : «第五十二条の六十三の指定申請の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  (w.«第五十二条の六十三_財産目録の添付» «指定申請書»).any
    (fun f => decide (f = .«書類» ∨ «電磁的記録の添付が認められる» w «指定申請書» .«財産目録» f)) = true ∧
  (w.«第五十二条の六十三_貸借対照表の添付» «指定申請書»).any
    (fun f => decide (f = .«書類» ∨ «電磁的記録の添付が認められる» w «指定申請書» .«貸借対照表» f)) = true ∧
  «経理的な基礎を明らかにする内閣府令で定める書類» w «指定申請書»

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第二項第五号_経理的な基礎» w a) := by
  unfold «第二項第五号_経理的な基礎»; infer_instance

/-- 第二項第六号: 当該書類が証すべき要件。その申請について前条第一項第八号に掲げる要件に該当する
（政令で定める割合は前条と同じく規則の引数。）。 -/
@[provision "52_63/2/6", term "同条第一項第八号に掲げる要件に該当する"
    en "meets the requirement of item 8 of paragraph 1 of that Article"]
def «第六号の書類が証する要件に該当する» («第八号の政令で定める割合» : Rat) (w : «第五十二条の六十二の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  «第八号_異議の割合が政令で定める割合以下» «第八号の政令で定める割合» w «申請»

instance (r : Rat) (w : «第五十二条の六十二の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («第六号の書類が証する要件に該当する» r w a) := by
  unfold «第六号の書類が証する要件に該当する»; infer_instance

/-- 第二項第六号: 前条第一項第八号に掲げる要件に該当することを証する書類として内閣府令で定める
もの（前条第二項に規定する書類以外のもの）が添付されている。内閣府令への委任事項であり、府令が
符号化されるまでは入力とする。 -/
@[provision "52_63/2/6",
  term "同条第一項第八号に掲げる要件に該当することを証する書類として内閣府令で定めるもの" en "documents specified by Cabinet Office Ordinance evidencing the requirement of Article 52-62(1)(viii)" status "delegated"]
def «第八号の要件を証する内閣府令で定める書類» (w : «第五十二条の六十三の指定申請の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  w.«第五十二条の六十三_第八号の要件を証する内閣府令で定める書類を添付» «指定申請書» = true

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第八号の要件を証する内閣府令で定める書類» w a) := by
  unfold «第八号の要件を証する内閣府令で定める書類»; infer_instance

/-- 第二項第六号: 前条第二項に規定する書類（同項の意見聴取の結果を記載した書類）その他同条第一項
第八号に掲げる要件に該当することを証する書類として内閣府令で定めるものが添付されている。前条
第二項に規定する書類は、その申請書に係る申請について、同項の説明及び意見の聴取をし（`«銀行業関係業者に説明し意見を
聴取した»`）、その結果を記載して作成されたものでなければ添付できない。 -/
@[provision "52_63/2/6", term "前条第二項に規定する書類その他同条第一項第八号に掲げる要件に該当することを証する書類として内閣府令で定めるもの"
    en "documents prescribed in paragraph 2 of the preceding Article and other documents specified by Cabinet Office Order as evidencing the requirement of item 8 of paragraph 1 of that Article"]
def «第二項第六号_第八号の要件を証する書類» (w : «第五十二条の六十三の指定申請の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  w.«結果を記載した書類を作成した» (w.«指定申請書に係る申請» «指定申請書») = true ∧
  «銀行業関係業者に説明し意見を聴取した» w.«to第五十二条の六十二の事実» (w.«指定申請書に係る申請» «指定申請書») ∧
  w.«第五十二条の六十三_前条第二項に規定する書類を添付» «指定申請書» = true ∧
  «第八号の要件を証する内閣府令で定める書類» w «指定申請書»

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第二項第六号_第八号の要件を証する書類» w a) := by
  unfold «第二項第六号_第八号の要件を証する書類»; infer_instance

/-- 第二項第七号: その他内閣府令で定める書類が添付されている。内閣府令への委任事項であり、府令が
符号化されるまでは入力とする。 -/
@[provision "52_63/2/7", term "その他内閣府令で定める書類" en "other documents specified by Cabinet Office Ordinance"
    status "delegated"]
def «第二項第七号_その他内閣府令で定める書類» (w : «第五十二条の六十三の指定申請の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  w.«第五十二条の六十三_その他内閣府令で定める書類を添付» «指定申請書» = true

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第二項第七号_その他内閣府令で定める書類» w a) := by
  unfold «第二項第七号_その他内閣府令で定める書類»; infer_instance

/-- 第二項: 指定申請書に次に掲げる書類（第一号〜第七号）がすべて添付されている。 -/
@[provision "52_63/2", term "次に掲げる書類"
    en "the following documents"]
def «指定申請書の添付書類を満たす» (w : «第五十二条の六十三の指定申請の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  «第二項第一号_誓約書» w «指定申請書» ∧
  «第二項第二号_定款及び登記事項証明書» w «指定申請書» ∧
  «第二項第三号_業務規程» w «指定申請書» ∧
  «第二項第四号_組織» w «指定申請書» ∧
  «第二項第五号_経理的な基礎» w «指定申請書» ∧
  «第二項第六号_第八号の要件を証する書類» w «指定申請書» ∧
  «第二項第七号_その他内閣府令で定める書類» w «指定申請書»

instance (w : «第五十二条の六十三の指定申請の事実») (a : Ref «第五十二条の六十三の指定申請書») :
    Decidable («指定申請書の添付書類を満たす» w a) := by
  unfold «指定申請書の添付書類を満たす»; infer_instance

/-- 第二項: 前項の指定申請書には、次に掲げる書類を添付しなければならない。期限の定めはなく、
指定申請書の提出に伴い継続する（提出を受ける行政機関に対して負う。）。 -/
@[provision "52_63/2", term "前項の指定申請書には、次に掲げる書類を添付しなければならない"
    en "the following documents must be attached to the written application for designation under the preceding paragraph"]
def «添付義務» (w : «第五十二条の六十三の指定申請の事実») («指定を受けようとする者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «前条第一項の規定による指定を受けようとする者» w «指定を受けようとする者» then
    some { obligor := .person «指定を受けようとする者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の六十二第一項の指定の権限»
             «指定を受けようとする者»)
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 必要な添付書類をすべて添付した指定申請書を提出した。 -/
@[provision "52_63/2"]
def «添付義務を満たす» (w : «第五十二条の六十三の指定申請の事実») («指定を受けようとする者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («添付義務» w «指定を受けようとする者»).toList,
    ∃ a ∈ w.«内閣総理大臣に提出した指定申請書» «指定を受けようとする者», «指定申請書の添付書類を満たす» w a

instance (w : «第五十二条の六十三の指定申請の事実») (p : Ref «民法».«人») : Decidable («添付義務を満たす» w p) := by
  unfold «添付義務を満たす»; infer_instance

end «銀行法»
