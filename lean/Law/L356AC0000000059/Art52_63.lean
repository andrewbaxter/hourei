import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_62

/-! # 銀行法 第五十二条の六十三（指定の申請）

第五十二条の六十二第一項の指定を受けようとする者が内閣総理大臣に提出する指定申請書の記載事項
（第一項）、添付書類（第二項）及び定款・財産目録・貸借対照表を電磁的記録で添付することができる
こと（第三項）を符号化する。

* 申請者は第五十二条の六十二の `«指定申請者»` をそのまま受け取る。提出の日は同条の
  `«申請の日»` である。
* 提出・添付の義務には期限の定めがないので、指定を受けようとする間継続する義務
  （`.continuing`）とし、その履行は記載事項・添付書類がそろつていることで判断する。
* 第二項第一号の誓約の対象（前条第一項第三号・第四号の要件）、第六号の書類が証する要件
  （前条第一項第八号）は、前条の定義を呼ぶ定義として示す。
* 「内閣府令で定めるもの」（第二項第五号〜第七号）は銀行法施行規則が未符号化のため
  `status "delegated"` の入力とする。 -/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十二条の六十三 -/

/-- 第二項・第三項: 定款、財産目録又は貸借対照表の添付の形式。 -/
@[provision "52_63/3"]
inductive «添付の形式» where
  /-- 書類を添付した。 -/
  | «書類»
  /-- 書類に代えて電磁的記録を添付した。その書類が電磁的記録で作成されているかどうかを伴う。 -/
  | «電磁的記録» («電磁的記録で作成されている» : Bool)
  /-- 添付していない。 -/
  | «添付なし»
  deriving Repr, DecidableEq

/-- 指定申請書の記載及び添付書類に関する事実。 -/
@[provision "52_63/1", term "指定申請書" en "written application for designation"]
structure «指定申請書» where
  /-- 申請者（第五十二条の六十二）。提出の日は `«申請の日»`。 -/
  «申請者» : «指定申請者»
  /-- 申請者が前条第一項の規定による指定を受けようとするか。 -/
  «指定を受けようとする» : Bool
  /-- 第一項第一号: 指定を受けようとする紛争解決等業務の種別の記載。 -/
  «種別を記載» : Bool
  /-- 第一項第二号: 商号又は名称の記載。 -/
  «商号又は名称を記載» : Bool
  /-- 第一項第三号: 主たる営業所又は事務所その他紛争解決等業務を行う営業所又は事務所の名称及び
  所在地の記載。 -/
  «紛争解決等業務を行う営業所又は事務所の名称及び所在地を記載» : Bool
  /-- 第一項第四号: 役員の氏名又は商号若しくは名称の記載。 -/
  «役員の氏名又は商号若しくは名称を記載» : Bool
  /-- 第二項第一号: 前条第一項第三号及び第四号に掲げる要件に該当することを誓約する書面の添付。 -/
  «誓約する書面を添付» : Bool
  /-- 第二項第二号: 定款（これに準ずるものを含む。）の添付の形式。 -/
  «定款の添付» : «添付の形式»
  /-- 第二項第二号: 法人の登記事項証明書（これに準ずるものを含む。）の添付。 -/
  «登記事項証明書を添付» : Bool
  /-- 第二項第三号: 業務規程の添付。 -/
  «業務規程を添付» : Bool
  /-- 第二項第四号: 組織に関する事項を記載した書類の添付。 -/
  «組織に関する事項を記載した書類を添付» : Bool
  /-- 第二項第五号: 財産目録の添付の形式。 -/
  «財産目録の添付» : «添付の形式»
  /-- 第二項第五号: 貸借対照表の添付の形式。 -/
  «貸借対照表の添付» : «添付の形式»
  /-- 第二項第五号: その他の紛争解決等業務を行うために必要な経理的な基礎を有することを明らかに
  する書類であつて内閣府令で定めるものの添付（委任事項）。 -/
  «経理的な基礎を明らかにする内閣府令で定める書類を添付» : Bool
  /-- 第二項第六号: 前条第二項に規定する書類（意見聴取の結果を記載した書類）の添付。 -/
  «前条第二項に規定する書類を添付» : Bool
  /-- 第二項第六号: その他前条第一項第八号に掲げる要件に該当することを証する書類として内閣府令で
  定めるものの添付（委任事項）。 -/
  «第八号の要件を証する内閣府令で定める書類を添付» : Bool
  /-- 第二項第七号: その他内閣府令で定める書類の添付（委任事項）。 -/
  «その他内閣府令で定める書類を添付» : Bool
  deriving Repr, DecidableEq
attribute [provision "52_63/1", term "指定を受けようとする" en "seeks the designation"] «銀行法».«指定申請書».«指定を受けようとする»
attribute [provision "52_63/1/1", term "指定を受けようとする紛争解決等業務の種別を記載した" paraphrase "指定を受けようとする紛争解決等業務の種別" en "states the type of dispute resolution services for which designation is sought"] «銀行法».«指定申請書».«種別を記載»
attribute [provision "52_63/1/2", term "商号又は名称を記載した" paraphrase "商号又は名称" en "states the trade name or name"] «銀行法».«指定申請書».«商号又は名称を記載»
attribute [provision "52_63/1/3", term "紛争解決等業務を行う営業所又は事務所の名称及び所在地を記載した" paraphrase "主たる営業所又は事務所その他紛争解決等業務を行う営業所又は事務所の名称及び所在地" en "states the names and locations of the principal office and other offices conducting dispute resolution services"] «銀行法».«指定申請書».«紛争解決等業務を行う営業所又は事務所の名称及び所在地を記載»
attribute [provision "52_63/1/4", term "役員の氏名又は商号若しくは名称を記載した" paraphrase "役員の氏名又は商号若しくは名称" en "states the names or trade names of the officers"] «銀行法».«指定申請書».«役員の氏名又は商号若しくは名称を記載»
attribute [provision "52_63/2/1", term "前条第一項第三号及び第四号に掲げる要件に該当することを誓約する書面を添付した" paraphrase "前条第一項第三号及び第四号に掲げる要件に該当することを誓約する書面" en "has attached a written pledge that the requirements of items 3 and 4 of paragraph 1 of the preceding Article are met"] «銀行法».«指定申請書».«誓約する書面を添付»
attribute [provision "52_63/2/2", term "定款の添付の形式" paraphrase "定款及び法人の登記事項証明書" en "form in which the articles of incorporation are attached"] «銀行法».«指定申請書».«定款の添付»
attribute [provision "52_63/2/2", term "法人の登記事項証明書を添付した" paraphrase "法人の登記事項証明書（これらに準ずるものを含む。）" en "has attached a certificate of the registered matters of the corporation"] «銀行法».«指定申請書».«登記事項証明書を添付»
attribute [provision "52_63/2/3", term "業務規程を添付した" paraphrase "業務規程" en "has attached the operational rules"] «銀行法».«指定申請書».«業務規程を添付»
attribute [provision "52_63/2/4", term "組織に関する事項を記載した書類を添付した" paraphrase "組織に関する事項を記載した書類" en "has attached a document stating matters concerning the organization"] «銀行法».«指定申請書».«組織に関する事項を記載した書類を添付»
attribute [provision "52_63/2/5", term "財産目録の添付の形式" paraphrase "財産目録" en "form in which the inventory of property is attached"] «銀行法».«指定申請書».«財産目録の添付»
attribute [provision "52_63/2/5", term "貸借対照表の添付の形式" paraphrase "貸借対照表" en "form in which the balance sheet is attached"] «銀行法».«指定申請書».«貸借対照表の添付»
attribute [provision "52_63/2/6", term "前条第二項に規定する書類を添付した" paraphrase "前条第二項に規定する書類" en "has attached the documents prescribed in paragraph 2 of the preceding Article"] «銀行法».«指定申請書».«前条第二項に規定する書類を添付»

/-! ### 第一項 -/

/-- 第一項第一号: 指定を受けようとする紛争解決等業務の種別が記載されている。 -/
@[provision "52_63/1/1"]
def «第一項第一号_種別» (x : «指定申請書») : Prop := x.«種別を記載» = true

instance (x : «指定申請書») : Decidable («第一項第一号_種別» x) := by
  unfold «第一項第一号_種別»; infer_instance

/-- 第一項第二号: 商号又は名称が記載されている。 -/
@[provision "52_63/1/2"]
def «第一項第二号_商号又は名称» (x : «指定申請書») : Prop := x.«商号又は名称を記載» = true

instance (x : «指定申請書») : Decidable («第一項第二号_商号又は名称» x) := by
  unfold «第一項第二号_商号又は名称»; infer_instance

/-- 第一項第三号: 主たる営業所又は事務所その他紛争解決等業務を行う営業所又は事務所の名称及び
所在地が記載されている。 -/
@[provision "52_63/1/3"]
def «第一項第三号_営業所又は事務所» (x : «指定申請書») : Prop :=
  x.«紛争解決等業務を行う営業所又は事務所の名称及び所在地を記載» = true

instance (x : «指定申請書») : Decidable («第一項第三号_営業所又は事務所» x) := by
  unfold «第一項第三号_営業所又は事務所»; infer_instance

/-- 第一項第四号: 役員の氏名又は商号若しくは名称が記載されている。 -/
@[provision "52_63/1/4"]
def «第一項第四号_役員» (x : «指定申請書») : Prop :=
  x.«役員の氏名又は商号若しくは名称を記載» = true

instance (x : «指定申請書») : Decidable («第一項第四号_役員» x) := by
  unfold «第一項第四号_役員»; infer_instance

/-- 第一項: 指定申請書に次に掲げる事項（第一号〜第四号）がすべて記載されている。 -/
@[provision "52_63/1"]
def «指定申請書の記載事項を満たす» (x : «指定申請書») : Prop :=
  «第一項第一号_種別» x ∧ «第一項第二号_商号又は名称» x ∧
  «第一項第三号_営業所又は事務所» x ∧ «第一項第四号_役員» x

instance (x : «指定申請書») : Decidable («指定申請書の記載事項を満たす» x) := by
  unfold «指定申請書の記載事項を満たす»; infer_instance

/-- 第一項: 前条第一項の規定による指定を受けようとする者は、次に掲げる事項を記載した指定申請書を
内閣総理大臣に提出しなければならない。期限の定めはなく、指定を受けようとする間継続する。 -/
@[provision "52_63/1", term "指定申請書の提出" paraphrase "指定申請書を内閣総理大臣に提出しなければならない" en "submission of the application for designation"]
def «指定申請書提出義務» (x : «指定申請書») : Option Deadline :=
  if x.«指定を受けようとする» = true then some .continuing else none

/-- 第一項の義務を満たす: 記載事項をすべて記載した指定申請書を提出した（申請の日がある。）。 -/
@[provision "52_63/1"]
def «指定申請書提出義務を満たす» (x : «指定申請書») : Prop :=
  ∀ _d ∈ («指定申請書提出義務» x).toList,
    x.«申請者».«申請の日».isSome = true ∧ «指定申請書の記載事項を満たす» x

instance (x : «指定申請書») : Decidable («指定申請書提出義務を満たす» x) := by
  unfold «指定申請書提出義務を満たす»; infer_instance

/-! ### 第三項 -/

/-- 第三項: 定款、財産目録又は貸借対照表が電磁的記録で作成されているときは、書類に代えて当該
電磁的記録を添付することができる。電磁的記録による添付が認められる。 -/
@[provision "52_63/3", term "電磁的記録の添付" paraphrase "書類に代えて当該電磁的記録を添付することができる" en "attachment of an electronic or magnetic record"]
def «電磁的記録の添付が認められる» (f : «添付の形式») : Prop :=
  match f with
  | .«電磁的記録» c => c = true
  | _ => False

instance (f : «添付の形式») : Decidable («電磁的記録の添付が認められる» f) := by
  unfold «電磁的記録の添付が認められる»; split <;> infer_instance

/-- 第二項・第三項: 定款、財産目録又は貸借対照表が、書類により、又は第三項により電磁的記録に
より添付されている。 -/
@[provision "52_63/3"]
def «書類又は電磁的記録が添付されている» (f : «添付の形式») : Prop :=
  f = .«書類» ∨ «電磁的記録の添付が認められる» f

instance (f : «添付の形式») : Decidable («書類又は電磁的記録が添付されている» f) := by
  unfold «書類又は電磁的記録が添付されている»; infer_instance

/-! ### 第二項 -/

/-- 第二項第一号: 誓約の対象となる要件。前条第一項第三号及び第四号に掲げる要件に該当する
（基準日において）。 -/
@[provision "52_63/2/1", term "誓約する書面" en "written pledge"]
def «誓約の対象となる要件に該当する» («基準日» : Date) (x : «指定申請書») : Prop :=
  «第三号_罰金の刑から五年を経過しない者でない» «基準日» x.«申請者» ∧
  «第四号_欠格役員がない» «基準日» x.«申請者»

instance («基準日» : Date) (x : «指定申請書») :
    Decidable («誓約の対象となる要件に該当する» «基準日» x) := by
  unfold «誓約の対象となる要件に該当する»; infer_instance

/-- 第二項第一号: 前条第一項第三号及び第四号に掲げる要件に該当することを誓約する書面が添付されて
いる。 -/
@[provision "52_63/2/1"]
def «第二項第一号_誓約書» (x : «指定申請書») : Prop := x.«誓約する書面を添付» = true

instance (x : «指定申請書») : Decidable («第二項第一号_誓約書» x) := by
  unfold «第二項第一号_誓約書»; infer_instance

/-- 第二項第二号: 定款及び法人の登記事項証明書（これらに準ずるものを含む。）が添付されている
（定款は第三項により電磁的記録でもよい。）。 -/
@[provision "52_63/2/2"]
def «第二項第二号_定款及び登記事項証明書» (x : «指定申請書») : Prop :=
  «書類又は電磁的記録が添付されている» x.«定款の添付» ∧ x.«登記事項証明書を添付» = true

instance (x : «指定申請書») : Decidable («第二項第二号_定款及び登記事項証明書» x) := by
  unfold «第二項第二号_定款及び登記事項証明書»; infer_instance

/-- 第二項第三号: 業務規程が添付されている。 -/
@[provision "52_63/2/3"]
def «第二項第三号_業務規程» (x : «指定申請書») : Prop := x.«業務規程を添付» = true

instance (x : «指定申請書») : Decidable («第二項第三号_業務規程» x) := by
  unfold «第二項第三号_業務規程»; infer_instance

/-- 第二項第四号: 組織に関する事項を記載した書類が添付されている。 -/
@[provision "52_63/2/4"]
def «第二項第四号_組織» (x : «指定申請書») : Prop :=
  x.«組織に関する事項を記載した書類を添付» = true

instance (x : «指定申請書») : Decidable («第二項第四号_組織» x) := by
  unfold «第二項第四号_組織»; infer_instance

/-- 第二項第五号: 紛争解決等業務を行うために必要な経理的な基礎を有することを明らかにする書類で
あつて内閣府令で定めるもの（財産目録・貸借対照表以外のもの）が添付されている。内閣府令への
委任事項であり、府令が符号化されるまでは入力とする。 -/
@[provision "52_63/2/5",
  term "紛争解決等業務を行うために必要な経理的な基礎を有することを明らかにする書類であつて内閣府令で定めるもの"
    en "documents specified by Cabinet Office Ordinance evidencing the financial basis" status "delegated"]
def «経理的な基礎を明らかにする内閣府令で定める書類» (x : «指定申請書») : Prop :=
  x.«経理的な基礎を明らかにする内閣府令で定める書類を添付» = true

instance (x : «指定申請書») : Decidable («経理的な基礎を明らかにする内閣府令で定める書類» x) := by
  unfold «経理的な基礎を明らかにする内閣府令で定める書類»; infer_instance

/-- 第二項第五号: 財産目録、貸借対照表その他の経理的な基礎を有することを明らかにする書類であつて
内閣府令で定めるものが添付されている（財産目録・貸借対照表は第三項により電磁的記録でもよい。）。 -/
@[provision "52_63/2/5"]
def «第二項第五号_経理的な基礎» (x : «指定申請書») : Prop :=
  «書類又は電磁的記録が添付されている» x.«財産目録の添付» ∧
  «書類又は電磁的記録が添付されている» x.«貸借対照表の添付» ∧
  «経理的な基礎を明らかにする内閣府令で定める書類» x

instance (x : «指定申請書») : Decidable («第二項第五号_経理的な基礎» x) := by
  unfold «第二項第五号_経理的な基礎»; infer_instance

/-- 第二項第六号: 当該書類が証すべき要件。前条第一項第八号に掲げる要件に該当する。 -/
@[provision "52_63/2/6"]
def «第六号の書類が証する要件に該当する» (w : «関係者») (x : «指定申請書») : Prop :=
  «第八号_異議の割合が政令で定める割合以下» w x.«申請者»

instance (w : «関係者») (x : «指定申請書») :
    Decidable («第六号の書類が証する要件に該当する» w x) := by
  unfold «第六号の書類が証する要件に該当する»; infer_instance

/-- 第二項第六号: 前条第一項第八号に掲げる要件に該当することを証する書類として内閣府令で定める
もの（前条第二項に規定する書類以外のもの）が添付されている。内閣府令への委任事項であり、府令が
符号化されるまでは入力とする。 -/
@[provision "52_63/2/6",
  term "同条第一項第八号に掲げる要件に該当することを証する書類として内閣府令で定めるもの" en "documents specified by Cabinet Office Ordinance evidencing the requirement of Article 52-62(1)(viii)" status "delegated"]
def «第八号の要件を証する内閣府令で定める書類» (x : «指定申請書») : Prop :=
  x.«第八号の要件を証する内閣府令で定める書類を添付» = true

instance (x : «指定申請書») : Decidable («第八号の要件を証する内閣府令で定める書類» x) := by
  unfold «第八号の要件を証する内閣府令で定める書類»; infer_instance

/-- 第二項第六号: 前条第二項に規定する書類（同項の意見聴取の結果を記載した書類）その他同条第一項
第八号に掲げる要件に該当することを証する書類として内閣府令で定めるものが添付されている。前条
第二項に規定する書類は、作成されたものでなければ添付できない。 -/
@[provision "52_63/2/6"]
def «第二項第六号_第八号の要件を証する書類» (x : «指定申請書») : Prop :=
  x.«申請者».«結果を記載した書類を作成した» = true ∧
  x.«前条第二項に規定する書類を添付» = true ∧
  «第八号の要件を証する内閣府令で定める書類» x

instance (x : «指定申請書») : Decidable («第二項第六号_第八号の要件を証する書類» x) := by
  unfold «第二項第六号_第八号の要件を証する書類»; infer_instance

/-- 第二項第七号: その他内閣府令で定める書類が添付されている。内閣府令への委任事項であり、府令が
符号化されるまでは入力とする。 -/
@[provision "52_63/2/7", term "その他内閣府令で定める書類" en "other documents specified by Cabinet Office Ordinance"
    status "delegated"]
def «第二項第七号_その他内閣府令で定める書類» (x : «指定申請書») : Prop :=
  x.«その他内閣府令で定める書類を添付» = true

instance (x : «指定申請書») : Decidable («第二項第七号_その他内閣府令で定める書類» x) := by
  unfold «第二項第七号_その他内閣府令で定める書類»; infer_instance

/-- 第二項: 指定申請書に次に掲げる書類（第一号〜第七号）がすべて添付されている。 -/
@[provision "52_63/2"]
def «指定申請書の添付書類を満たす» (x : «指定申請書») : Prop :=
  «第二項第一号_誓約書» x ∧
  «第二項第二号_定款及び登記事項証明書» x ∧
  «第二項第三号_業務規程» x ∧
  «第二項第四号_組織» x ∧
  «第二項第五号_経理的な基礎» x ∧
  «第二項第六号_第八号の要件を証する書類» x ∧
  «第二項第七号_その他内閣府令で定める書類» x

instance (x : «指定申請書») : Decidable («指定申請書の添付書類を満たす» x) := by
  unfold «指定申請書の添付書類を満たす»; infer_instance

/-- 第二項: 前項の指定申請書には、次に掲げる書類を添付しなければならない。期限の定めはなく、
指定申請書の提出に伴い継続する。 -/
@[provision "52_63/2", term "指定申請書の添付書類" paraphrase "次に掲げる書類を添付しなければならない" en "documents attached to the application for designation"]
def «添付義務» (x : «指定申請書») : Option Deadline :=
  if x.«指定を受けようとする» = true then some .continuing else none

/-- 第二項の義務を満たす: 必要な添付書類がすべて添付されている。 -/
@[provision "52_63/2"]
def «添付義務を満たす» (x : «指定申請書») : Prop :=
  ∀ _d ∈ («添付義務» x).toList, «指定申請書の添付書類を満たす» x

instance (x : «指定申請書») : Decidable («添付義務を満たす» x) := by
  unfold «添付義務を満たす»; infer_instance

end «銀行法»
