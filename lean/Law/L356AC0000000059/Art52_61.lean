import Horei
import Law.L129AC0000000089.Art141
import Law.L356AC0000000059.Art2
import Law.L129AC0000000089.Persons
import Law.L322AC0000000005.Organs
import Law.L356AC0000000059.Art59

/-!
# 銀行法 第五十二条の六十一（外国法人である電子決済等取扱業者への適用）及び
# 第七章の六 電子決済等代行業 — 第五十二条の六十一の二〜五

* 第五十二条の六十一 外国法人である電子決済等取扱業者に対するこの法律の規定の適用に当たつての
  技術的読替えその他必要な事項は、政令（銀行法施行令第十六条の八の十一。未符号化）に委任された
  事項であり、`status "delegated"` の入力（その者についての事実）とする。外国法人であるかは
  `«民法».«外国法人»`、電子決済等取扱業者であるかは第二条第十八項の定義で判断する。

* 第五十二条の六十一の二 登録
* 第五十二条の六十一の三 登録の申請
* 第五十二条の六十一の五 登録の拒否

* 第五十二条の六十一の三第一項・第二項の提出・添付義務は登録申請者が内閣総理大臣に対して負う義務
  （`Option (Duty …)`、期限の定めがないので `.continuing`）、第五十二条の六十一の五第一項の拒否義務及び
  第二項の通知義務は第五十九条により権限を行う行政機関の義務として符号化する。

Article 52-61-4 (registration procedure by the Prime Minister) is not encoded here.

法人・外国法人・個人 are not defined by the Banking Act. The rules here take the
applicant as a `Ref «民法».«人»` and call `«民法».«法人»` etc. on `«人としての事実»`
(民法の `«人の事実»`, which every situation here extends); they hold no
"法人である" input of their own.

関係による符号化への移行（参照符号化は第五十二条の六十一の五の部分だけが関係による符号化であつた。）:
* 第五十二条の六十一: 参照符号化は第二条の旧構造（`«関係者»`・`«主体»`）を受け取つていた。移行した第二条の
  `«電子決済等取扱業の事実»` を拡張する状況で、規定の適用を受ける者を `Ref «民法».«人»` として受け取る。
* 第五十二条の六十一の二: 旧第二条の `«者»` に代えて、移行した第二条の `«電子決済等代行業の事実»`
  （登録を受けているかの事実を含む。）とその者。
* 第五十二条の六十一の三: 申請の事実は人ごとの事実（登録を受けようとするか、登録申請書と添付書類、提出したか）
  とし、申請者の別は民法の `«人の事実»` で問う（参照符号化は申請の記録が `«民法».«人»` を値として持つていた。）。
  登録申請書と添付書類（`«登録申請書»`）は他の人を含まない記録として申請者に結び付ける。第一項第四号・
  第二項第四号の内閣府令で定める事項・書類（委任事項）は、申請者（`Ref «民法».«人»`）についての状況の事実
  （`«第五十二条の六十一の三_内閣府令で定める事項を記載した»` 等）として問い、施行規則第三十四条の六十四の二・
  第三十四条の六十四の四が `defines` で定める（登録申請書の値には持たない。）。
* `«個人である申請者の事実»` の `«本人»`（本人の `«自然人»` の写し）を除いた。本人の自然人としての事実は
  `«自然人としての事実»` で問う。参照符号化の `lint: allow embedded-person 52_61_5/1` は不要になつた。
  この構造を受け取る施行令第十六条の十三、施行規則第三十四条の六十四の二・第三十四条の六十四の四・
  第三十四条の六十四の六の二・第三十八条の四・別表第四及び法第五十二条の六十一の三十は、その移行で
  この構造を人の事実として受け取る。
* `«登録の申請に関する事実»` は人の別を自ら問わず、民法の `«人の事実»` を拡張する。第二号ロ（１）・第三号ロの
  「内閣府令で定める者」（委任事項）は役員・個人である申請者（`Ref «民法».«人»`）についての状況の事実として
  問い、施行規則第三十四条の六十四の六の二が `defines` で定める（`«自然人»`・`«個人である申請者の事実»` の値には
  持たない。）。

Source: e-Gov law 356AC0000000059, revision 356AC0000000059_20260812_508AC0000000064.
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"


/-! ## 第五十二条の六十一（外国法人に対するこの法律の規定の適用に当たつての技術的読替え等） -/

/-- 第五十二条の六十一: 電子決済等取扱業者が外国法人である場合におけるこの法律の規定の適用に関する事実
（人ごと）。電子決済等取扱業者であるかは第二条の事実で判断する。 -/
@[provision "52_61/1", situation]
structure «第五十二条の六十一の外国法人に対する適用の事実» extends «電子決済等取扱業の事実» where
  /-- 政令で定める技術的読替えその他当該外国法人に対するこの法律の規定の適用に関し必要な事項に
  従つて、その者にこの法律の規定が適用されているか（政令（銀行法施行令第十六条の八の十一）への委任事項）。 -/
  «第五十二条の六十一_政令で定める技術的読替えその他必要な事項に従つて適用されている» : Ref «民法».«人» → Bool
attribute [provision "52_61/1", term "技術的読替えその他当該外国法人に対するこの法律の規定の適用に関し必要な事項" en "technical replacement of terms and other matters necessary for applying this Act to the foreign juridical person (whether applied accordingly)"] «銀行法».«第五十二条の六十一の外国法人に対する適用の事実».«第五十二条の六十一_政令で定める技術的読替えその他必要な事項に従つて適用されている»

/-- 第五十二条の六十一: 電子決済等取扱業者が外国法人である場合。 -/
@[provision "52_61/1", term "電子決済等取扱業者が外国法人である場合"
    en "where an electronic payment handling service provider is a foreign juridical person"]
def «第五十二条の六十一_外国法人である電子決済等取扱業者» (w : «電子決済等取扱業の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  «民法».«外国法人» (w.«人としての事実» «電子決済等取扱業者») ∧
    «銀行法».«電子決済等取扱業者» w «電子決済等取扱業者»

instance (w : «電子決済等取扱業の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一_外国法人である電子決済等取扱業者» w p) := by
  unfold «第五十二条の六十一_外国法人である電子決済等取扱業者»; infer_instance

/-- 第五十二条の六十一: この法律の規定の適用に当たつての技術的読替えその他当該外国法人に対する
この法律の規定の適用に関し必要な事項は、政令で定める（委任事項。政令が符号化されるまでは入力とする。）。 -/
@[provision "52_61/1",
  term "技術的読替えその他当該外国法人に対するこの法律の規定の適用に関し必要な事項"
    en "technical replacement of terms and other matters necessary for applying this Act to the foreign juridical person"
    status "delegated"]
def «第五十二条の六十一_政令で定める技術的読替えその他必要な事項»
    (w : «第五十二条の六十一の外国法人に対する適用の事実») («外国法人» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一_政令で定める技術的読替えその他必要な事項に従つて適用されている» «外国法人» = true

instance (w : «第五十二条の六十一の外国法人に対する適用の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一_政令で定める技術的読替えその他必要な事項» w p) := by
  unfold «第五十二条の六十一_政令で定める技術的読替えその他必要な事項»; infer_instance

/-- 第五十二条の六十一: 電子決済等取扱業者が外国法人である場合には、この法律の規定は政令で定める
技術的読替えその他必要な事項に従つて適用される。外国法人である電子決済等取扱業者でなければ
この条は何も定めない。 -/
@[provision "52_61/1",
  term "電子決済等取扱業者が外国法人である場合におけるこの法律の規定の適用に当たつての技術的読替えその他当該外国法人に対するこの法律の規定の適用に関し必要な事項は、政令で定める"
    en "technical replacement of terms in applying this Act where an electronic payment handling service provider is a foreign juridical person and other matters necessary for applying this Act to that foreign juridical person are specified by Cabinet Order"]
def «第五十二条の六十一_外国法人に対する法の規定の適用に適合する»
    (w : «第五十二条の六十一の外国法人に対する適用の事実») («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十一_外国法人である電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» →
    «第五十二条の六十一_政令で定める技術的読替えその他必要な事項» w «電子決済等取扱業者»

instance (w : «第五十二条の六十一の外国法人に対する適用の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一_外国法人に対する法の規定の適用に適合する» w p) := by
  unfold «第五十二条の六十一_外国法人に対する法の規定の適用に適合する»; infer_instance

/-! ## 第五十二条の六十一の二（登録） -/

/-- 第五十二条の六十一の二第一項: 電子決済等代行業は、内閣総理大臣の登録を受けた者でなければ、営むことができない。
Stated as the compliance condition on a person: if what they do is
電子決済等代行業, they hold the registration. -/
@[provision "52_61_2/1"]
def «登録義務を満たす» (w : «電子決済等代行業の事実») («営む者» : Ref «民法».«人») : Prop :=
  «電子決済等代行業» w «営む者» → w.«第五十二条の六十一の二の登録を受けている» «営む者» = true

instance (w : «電子決済等代行業の事実») (p : Ref «民法».«人») : Decidable («登録義務を満たす» w p) := by
  unfold «登録義務を満たす»; infer_instance

/-! ## 第五十二条の六十一の三（登録の申請） -/


/-- 登録申請書及び添付書類に関する事実。申請者が法人であるかどうかは申請者（`«民法».«人»`）の事実であり、ここには持たない。 -/
@[provision "52_61_3/1", term "登録申請書" en "application for registration"]
structure «登録申請書» where
  /-- 第一項第一号: 商号、名称又は氏名の記載。 -/
  «商号名称又は氏名を記載» : Bool
  /-- 第一項第二号: 法人であるときは、役員の氏名の記載。 -/
  «役員の氏名を記載» : Bool
  /-- 第一項第三号: 電子決済等代行業を営む営業所又は事務所の名称及び所在地の記載。 -/
  «営業所又は事務所の名称及び所在地を記載» : Bool
  /-- 第二項第一号: 第五十二条の六十一の五第一項各号（第一号ロを除く。）のいずれにも該当しないことを誓約する書面の添付。 -/
  «欠格事由非該当の誓約書を添付» : Bool
  /-- 第二項第二号: 法人であるときは、定款及び登記事項証明書（これらに準ずるものを含む。）の添付。 -/
  «定款及び登記事項証明書を添付» : Bool
  /-- 第二項第三号: 業務の内容及び方法として内閣府令で定めるものを記載した書類の添付（委任事項）。 -/
  «業務の内容及び方法を記載した書類を添付» : Bool
  deriving Repr, DecidableEq
attribute [provision "52_61_3/1/1", term "商号、名称又は氏名" en "trade name, name or full name (whether stated)"] «銀行法».«登録申請書».«商号名称又は氏名を記載»
attribute [provision "52_61_3/1/2", term "その役員（外国法人にあつては、外国の法令上これと同様に取り扱われている者及び日本における代表者を含む。以下この章において同じ。）の氏名" en "names of its officers (whether stated)"] «銀行法».«登録申請書».«役員の氏名を記載»
attribute [provision "52_61_3/1/3", term "電子決済等代行業を営む営業所又は事務所の名称及び所在地" en "name and location of the business office or office where it conducts electronic payment intermediate service (whether stated)"] «銀行法».«登録申請書».«営業所又は事務所の名称及び所在地を記載»
attribute [provision "52_61_3/2/1", term "第五十二条の六十一の五第一項各号（第一号ロを除く。）のいずれにも該当しないことを誓約する書面" en "written pledge that the applicant falls under none of the items of Article 52-61-5(1) (excluding item (i)(b)) (whether attached)"] «銀行法».«登録申請書».«欠格事由非該当の誓約書を添付»
attribute [provision "52_61_3/2/2", term "定款及び登記事項証明書（これらに準ずるものを含む。）" en "articles of incorporation and certificate of registered matters, including equivalents (whether attached)"] «銀行法».«登録申請書».«定款及び登記事項証明書を添付»
attribute [provision "52_61_3/2/3", term "電子決済等代行業の業務の内容及び方法として内閣府令で定めるものを記載した書類" en "document stating what Cabinet Office Ordinance specifies as the content and methods of the business (whether attached)"] «銀行法».«登録申請書».«業務の内容及び方法を記載した書類を添付»

/-- 第五十二条の六十一の三: 登録申請者による登録申請書の提出と書類の添付に関する事実（人ごと）。申請者の別
（個人、法人、外国法人）は民法の `«人の事実»` で問う。第一項第四号・第二項第四号の内閣府令で定める事項・書類
（委任事項）は登録申請者についての事実としてここで問う（施行規則第三十四条の六十四の二・第三十四条の六十四の四が
`defines` で定める。）。 -/
@[provision "52_61_3", situation]
structure «第五十二条の六十一の三の登録申請の事実» extends «民法».«人の事実» where
  /-- その者が前条の登録を受けようとする者であるか。 -/
  «第五十二条の六十一の三_登録を受けようとする» : Ref «民法».«人» → Bool
  /-- その者の登録申請書及び添付書類（記載・添付の事実。他の人を含まない。）。 -/
  «第五十二条の六十一の三_登録申請書と添付書類» : Ref «民法».«人» → «登録申請書»
  /-- 第一項第四号: その者の登録申請書にその他内閣府令で定める事項を記載したか（委任事項）。 -/
  «第五十二条の六十一の三_内閣府令で定める事項を記載した» : Ref «民法».«人» → Bool
  /-- 第二項第四号: その者の登録申請書にその他内閣府令で定める書類を添付したか（委任事項）。 -/
  «第五十二条の六十一の三_内閣府令で定める書類を添付した» : Ref «民法».«人» → Bool
  /-- その者が登録申請書を内閣総理大臣に提出したか。 -/
  «第五十二条の六十一の三_登録申請書を内閣総理大臣に提出した» : Ref «民法».«人» → Bool
attribute [provision "52_61_3/1", term "前条の登録を受けようとする者" en "person seeking the registration under the preceding Article (whether so)"] «銀行法».«第五十二条の六十一の三の登録申請の事実».«第五十二条の六十一の三_登録を受けようとする»
attribute [provision "52_61_3/1", term "登録申請書" en "the application for registration (with its attached documents)"] «銀行法».«第五十二条の六十一の三の登録申請の事実».«第五十二条の六十一の三_登録申請書と添付書類»
attribute [provision "52_61_3/1", term "登録申請書を内閣総理大臣に提出し" en "submit the application for registration to the Prime Minister (whether submitted)"] «銀行法».«第五十二条の六十一の三の登録申請の事実».«第五十二条の六十一の三_登録申請書を内閣総理大臣に提出した»
attribute [provision "52_61_3/1/4", term "その他内閣府令で定める事項" en "other matters specified by Cabinet Office Ordinance (whether stated by the applicant)"] «銀行法».«第五十二条の六十一の三の登録申請の事実».«第五十二条の六十一の三_内閣府令で定める事項を記載した»
attribute [provision "52_61_3/2/4", term "その他内閣府令で定める書類" en "other documents specified by Cabinet Office Ordinance (whether attached by the applicant)"] «銀行法».«第五十二条の六十一の三の登録申請の事実».«第五十二条の六十一の三_内閣府令で定める書類を添付した»

/-- 第一項第一号: 登録申請書に商号、名称又は氏名を記載している。 -/
@[provision "52_61_3/1/1", term "商号、名称又は氏名"
    en "trade name, name or full name"]
def «第一号_商号名称又は氏名を記載している» (a : «登録申請書») : Prop :=
  a.«商号名称又は氏名を記載» = true

instance (a : «登録申請書») : Decidable («第一号_商号名称又は氏名を記載している» a) := by
  unfold «第一号_商号名称又は氏名を記載している»; infer_instance

/-- 第一項第二号: 法人であるときは、その役員の氏名を記載している。 -/
@[provision "52_61_3/1/2", term "法人であるときは、その役員（外国法人にあつては、外国の法令上これと同様に取り扱われている者及び日本における代表者を含む。以下この章において同じ。）の氏名"
    en "where the applicant is a juridical person, the names of its officers"]
def «第二号_役員の氏名を記載している» (p : «民法».«人») (a : «登録申請書») : Prop :=
  «民法».«法人» p → a.«役員の氏名を記載» = true

instance (p : «民法».«人») (a : «登録申請書») : Decidable («第二号_役員の氏名を記載している» p a) := by
  unfold «第二号_役員の氏名を記載している»; infer_instance

/-- 第一項第三号: 電子決済等代行業を営む営業所又は事務所の名称及び所在地を記載している。 -/
@[provision "52_61_3/1/3", term "電子決済等代行業を営む営業所又は事務所の名称及び所在地"
    en "name and location of the business office or office where it conducts electronic payment intermediate service"]
def «第三号_営業所又は事務所の名称及び所在地を記載している» (a : «登録申請書») : Prop :=
  a.«営業所又は事務所の名称及び所在地を記載» = true

instance (a : «登録申請書») : Decidable («第三号_営業所又は事務所の名称及び所在地を記載している» a) := by
  unfold «第三号_営業所又は事務所の名称及び所在地を記載している»; infer_instance

/-- 第一項第四号: その他内閣府令で定める事項を記載している（委任事項）。 -/
@[provision "52_61_3/1/4", term "その他内閣府令で定める事項"
    en "other matters specified by Cabinet Office Ordinance" status "delegated"]
def «第四号_内閣府令で定める事項を記載している» (w : «第五十二条の六十一の三の登録申請の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一の三_内閣府令で定める事項を記載した» «登録申請者» = true

instance (w : «第五十二条の六十一の三の登録申請の事実») (p : Ref «民法».«人») :
    Decidable («第四号_内閣府令で定める事項を記載している» w p) := by
  unfold «第四号_内閣府令で定める事項を記載している»; infer_instance

/-- 第二項第一号: 第五十二条の六十一の五第一項各号（第一号ロを除く。）のいずれにも該当しないことを誓約する書面を添付している。 -/
@[provision "52_61_3/2/1", term "第五十二条の六十一の五第一項各号（第一号ロを除く。）のいずれにも該当しないことを誓約する書面"
    en "written pledge that the applicant falls under none of the items of Article 52-61-5(1) (excluding item (i)(b))"]
def «第二項第一号_誓約する書面を添付している» (a : «登録申請書») : Prop :=
  a.«欠格事由非該当の誓約書を添付» = true

instance (a : «登録申請書») : Decidable («第二項第一号_誓約する書面を添付している» a) := by
  unfold «第二項第一号_誓約する書面を添付している»; infer_instance

/-- 第二項第二号: 定款及び登記事項証明書（これらに準ずるものを含む。）を添付している。 -/
@[provision "52_61_3/2/2", term "定款及び登記事項証明書（これらに準ずるものを含む。）"
    en "articles of incorporation and certificate of registered matters, including equivalents"]
def «第二項第二号_定款及び登記事項証明書を添付している» (a : «登録申請書») : Prop :=
  a.«定款及び登記事項証明書を添付» = true

instance (a : «登録申請書») : Decidable («第二項第二号_定款及び登記事項証明書を添付している» a) := by
  unfold «第二項第二号_定款及び登記事項証明書を添付している»; infer_instance

/-- 第二項第二号: 法人であるときは、定款及び登記事項証明書（これらに準ずるものを含む。）を添付している。 -/
@[provision "52_61_3/2/2", term "法人であるときは、定款及び登記事項証明書（これらに準ずるものを含む。）"
    en "where the applicant is a juridical person, the articles of incorporation and certificate of registered matters, including equivalents"]
def «第二項第二号_法人であるときは定款及び登記事項証明書を添付している» (p : «民法».«人») (a : «登録申請書») : Prop :=
  «民法».«法人» p → «第二項第二号_定款及び登記事項証明書を添付している» a

instance (p : «民法».«人») (a : «登録申請書») :
    Decidable («第二項第二号_法人であるときは定款及び登記事項証明書を添付している» p a) := by
  unfold «第二項第二号_法人であるときは定款及び登記事項証明書を添付している»; infer_instance

/-- 第二項第三号: 電子決済等代行業の業務の内容及び方法として内閣府令で定めるものを記載した書類を添付している。 -/
@[provision "52_61_3/2/3", term "電子決済等代行業の業務の内容及び方法として内閣府令で定めるものを記載した書類"
    en "document stating what Cabinet Office Ordinance specifies as the content and methods of the business"]
def «第二項第三号_業務の内容及び方法を記載した書類を添付している» (a : «登録申請書») : Prop :=
  a.«業務の内容及び方法を記載した書類を添付» = true

instance (a : «登録申請書») : Decidable («第二項第三号_業務の内容及び方法を記載した書類を添付している» a) := by
  unfold «第二項第三号_業務の内容及び方法を記載した書類を添付している»; infer_instance

/-- 第二項第四号: その他内閣府令で定める書類を添付している（委任事項）。 -/
@[provision "52_61_3/2/4", term "その他内閣府令で定める書類"
    en "other documents specified by Cabinet Office Ordinance" status "delegated"]
def «第二項第四号_内閣府令で定める書類を添付している» (w : «第五十二条の六十一の三の登録申請の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一の三_内閣府令で定める書類を添付した» «登録申請者» = true

instance (w : «第五十二条の六十一の三の登録申請の事実») (p : Ref «民法».«人») :
    Decidable («第二項第四号_内閣府令で定める書類を添付している» w p) := by
  unfold «第二項第四号_内閣府令で定める書類を添付している»; infer_instance

/-- 第五十二条の六十一の三第一項: 次に掲げる事項がすべて記載されている（登録申請者の登録申請書について）。 -/
@[provision "52_61_3/1", term "次に掲げる事項"
    en "the matters listed below"]
def «登録申請書の記載事項を満たす» (w : «第五十二条の六十一の三の登録申請の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  «第一号_商号名称又は氏名を記載している» (w.«第五十二条の六十一の三_登録申請書と添付書類» «登録申請者») ∧
  «第二号_役員の氏名を記載している» (w.«人としての事実» «登録申請者»)
    (w.«第五十二条の六十一の三_登録申請書と添付書類» «登録申請者») ∧
  «第三号_営業所又は事務所の名称及び所在地を記載している» (w.«第五十二条の六十一の三_登録申請書と添付書類» «登録申請者») ∧
  «第四号_内閣府令で定める事項を記載している» w «登録申請者»

instance (w : «第五十二条の六十一の三の登録申請の事実») (p : Ref «民法».«人») :
    Decidable («登録申請書の記載事項を満たす» w p) := by
  unfold «登録申請書の記載事項を満たす»; infer_instance

/-- 第五十二条の六十一の三第二項: 次に掲げる書類がすべて添付されている（登録申請者の登録申請書について）。 -/
@[provision "52_61_3/2", term "次に掲げる書類"
    en "the documents listed below"]
def «添付書類を満たす» (w : «第五十二条の六十一の三の登録申請の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  «第二項第一号_誓約する書面を添付している» (w.«第五十二条の六十一の三_登録申請書と添付書類» «登録申請者») ∧
  «第二項第二号_法人であるときは定款及び登記事項証明書を添付している» (w.«人としての事実» «登録申請者»)
    (w.«第五十二条の六十一の三_登録申請書と添付書類» «登録申請者») ∧
  «第二項第三号_業務の内容及び方法を記載した書類を添付している» (w.«第五十二条の六十一の三_登録申請書と添付書類» «登録申請者») ∧
  «第二項第四号_内閣府令で定める書類を添付している» w «登録申請者»

instance (w : «第五十二条の六十一の三の登録申請の事実») (p : Ref «民法».«人») :
    Decidable («添付書類を満たす» w p) := by
  unfold «添付書類を満たす»; infer_instance


/-- 第一項: 前条の登録を受けようとする者である。 -/
@[provision "52_61_3/1", term "前条の登録を受けようとする者"
    en "person seeking the registration under the preceding Article"]
def «第五十二条の六十一の三_登録を受けようとする者» (w : «第五十二条の六十一の三の登録申請の事実»)
    («登録を受けようとする者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一の三_登録を受けようとする» «登録を受けようとする者» = true

instance (w : «第五十二条の六十一の三の登録申請の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の三_登録を受けようとする者» w p) := by
  unfold «第五十二条の六十一の三_登録を受けようとする者»; infer_instance

/-- 第一項: 登録申請書を内閣総理大臣に提出した。 -/
@[provision "52_61_3/1", term "登録申請書を内閣総理大臣に提出し"
    en "submit the application for registration to the Prime Minister"]
def «第五十二条の六十一の三_提出した» (w : «第五十二条の六十一の三の登録申請の事実»)
    («登録を受けようとする者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一の三_登録申請書を内閣総理大臣に提出した» «登録を受けようとする者» = true

instance (w : «第五十二条の六十一の三の登録申請の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の三_提出した» w p) := by
  unfold «第五十二条の六十一の三_提出した»; infer_instance

/-- 第一項: 前条の登録を受けようとする者（登録申請者）は、登録申請書を内閣総理大臣に提出しなければ
ならない。期限の定めはなく、登録を受けようとする間継続する。登録申請者が内閣総理大臣に対して負う。 -/
@[provision "52_61_3/1", term "前条の登録を受けようとする者（次条第二項及び第五十二条の六十一の五において「登録申請者」という。）は、次に掲げる事項を記載した登録申請書を内閣総理大臣に提出しなければならない"
    en "a person seeking the registration under the preceding Article (an applicant for registration) shall submit to the Prime Minister an application for registration stating the matters listed below"]
def «第五十二条の六十一の三第一項_登録申請書提出義務» (w : «第五十二条の六十一の三の登録申請の事実»)
    («登録を受けようとする者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の六十一の三_登録を受けようとする者» w «登録を受けようとする者» then
    some { obligor := .person «登録を受けようとする者», owedTo := .organ «内閣法».«内閣総理大臣»,
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 記載事項をすべて記載した登録申請書を内閣総理大臣に提出した。 -/
@[provision "52_61_3/1"]
def «第五十二条の六十一の三第一項_登録申請書提出義務を満たす» (w : «第五十二条の六十一の三の登録申請の事実»)
    («登録を受けようとする者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第五十二条の六十一の三第一項_登録申請書提出義務» w «登録を受けようとする者»).toList,
    «第五十二条の六十一の三_提出した» w «登録を受けようとする者» ∧
    «登録申請書の記載事項を満たす» w «登録を受けようとする者»

instance (w : «第五十二条の六十一の三の登録申請の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の三第一項_登録申請書提出義務を満たす» w p) := by
  unfold «第五十二条の六十一の三第一項_登録申請書提出義務を満たす»; infer_instance

/-- 第二項: 前項の登録申請書には、次に掲げる書類を添付しなければならない。期限の定めはなく、登録申請書の
提出に伴い継続する。登録申請者が内閣総理大臣に対して負う。 -/
@[provision "52_61_3/2", term "前項の登録申請書には、次に掲げる書類を添付しなければならない"
    en "the documents listed below shall be attached to the application for registration under the preceding paragraph"]
def «第五十二条の六十一の三第二項_添付義務» (w : «第五十二条の六十一の三の登録申請の事実»)
    («登録を受けようとする者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の六十一の三_登録を受けようとする者» w «登録を受けようとする者» then
    some { obligor := .person «登録を受けようとする者», owedTo := .organ «内閣法».«内閣総理大臣»,
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 必要な添付書類がすべて添付されている。 -/
@[provision "52_61_3/2"]
def «第五十二条の六十一の三第二項_添付義務を満たす» (w : «第五十二条の六十一の三の登録申請の事実»)
    («登録を受けようとする者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第五十二条の六十一の三第二項_添付義務» w «登録を受けようとする者»).toList,
    «添付書類を満たす» w «登録を受けようとする者»

instance (w : «第五十二条の六十一の三の登録申請の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の三第二項_添付義務を満たす» w p) := by
  unfold «第五十二条の六十一の三第二項_添付義務を満たす»; infer_instance

/-! ## 第五十二条の六十一の五（登録の拒否） -/

/-- 第一項第一号ハ（１）〜（９）: 五年の欠格期間を生じさせる登録の取消しの種類。 -/
@[provision "52_61_5/1/1/3", term "次に掲げる処分" en "the dispositions listed below"]
inductive «登録取消しの種類» where
  /-- （１） 第五十二条の六十一の十七第一項又は第二項の規定による第五十二条の六十一の二の登録の取消し -/
  | «銀行法の登録の取消し»
  /-- （２） 農業協同組合法第九十二条の五の二第一項の登録の取消し -/
  | «農業協同組合法の登録の取消し»
  /-- （３） 水産業協同組合法第百十条第一項の登録の取消し -/
  | «水産業協同組合法の登録の取消し»
  /-- （４） 協同組合による金融事業に関する法律第六条の五の二第一項の登録の取消し -/
  | «協同組合金融事業法の登録の取消し»
  /-- （５） 信用金庫法第八十五条の四第一項の登録の取消し -/
  | «信用金庫法の登録の取消し»
  /-- （６） 労働金庫法第八十九条の五第一項の登録の取消し -/
  | «労働金庫法の登録の取消し»
  /-- （７） 農林中央金庫法第九十五条の五の二第一項の登録の取消し -/
  | «農林中央金庫法の登録の取消し»
  /-- （８） 株式会社商工組合中央金庫法第六十条の三の登録の取消し -/
  | «商工組合中央金庫法の登録の取消し»
  /-- （９） 外国の法令による（１）から（８）までと同種類の登録（類する行政処分を含む。）の取消し -/
  | «外国法令による同種の登録の取消し»
  deriving Repr, DecidableEq
attribute [provision "52_61_5/1/1/3/1", term "第五十二条の六十一の十七第一項又は第二項の規定による第五十二条の六十一の二の登録の取消し" en "cancellation under Article 52-61-17(1) or (2) of the registration under Article 52-61-2"] «銀行法».«登録取消しの種類».«銀行法の登録の取消し»
attribute [provision "52_61_5/1/1/3/2", term "農業協同組合法第九十二条の五の九第一項において準用する第五十二条の六十一の十七第一項又は第二項の規定による同法第九十二条の五の二第一項の登録の取消し" en "cancellation of registration under the Agricultural Cooperatives Act"] «銀行法».«登録取消しの種類».«農業協同組合法の登録の取消し»
attribute [provision "52_61_5/1/1/3/3", term "水産業協同組合法第百十七条第一項（特定信用事業電子決済等代行業に関する銀行法の準用）において準用する第五十二条の六十一の十七第一項又は第二項の規定による同法第百十条第一項（登録）の登録の取消し" en "cancellation of registration under the Fisheries Cooperatives Act"] «銀行法».«登録取消しの種類».«水産業協同組合法の登録の取消し»
attribute [provision "52_61_5/1/1/3/4", term "協同組合による金融事業に関する法律第六条の五の十第一項（信用協同組合電子決済等代行業者等についての銀行法の準用）において準用する第五十二条の六十一の十七第一項又は第二項の規定による同法第六条の五の二第一項（信用協同組合電子決済等代行業の登録）の登録の取消し" en "cancellation of registration under the Act on Financial Businesses by Cooperatives"] «銀行法».«登録取消しの種類».«協同組合金融事業法の登録の取消し»
attribute [provision "52_61_5/1/1/3/5", term "信用金庫法第八十九条第九項（銀行法の準用）において準用する第五十二条の六十一の十七第一項又は第二項の規定による同法第八十五条の四第一項（登録）の登録の取消し" en "cancellation of registration under the Shinkin Bank Act"] «銀行法».«登録取消しの種類».«信用金庫法の登録の取消し»
attribute [provision "52_61_5/1/1/3/6", term "労働金庫法第九十四条第五項（銀行法の準用）において準用する第五十二条の六十一の十七第一項又は第二項の規定による同法第八十九条の五第一項（登録）の登録の取消し" en "cancellation of registration under the Labor Bank Act"] «銀行法».«登録取消しの種類».«労働金庫法の登録の取消し»
attribute [provision "52_61_5/1/1/3/7", term "農林中央金庫法第九十五条の五の十第一項（農林中央金庫電子決済等代行業に関する銀行法の準用）において準用する第五十二条の六十一の十七第一項又は第二項の規定による同法第九十五条の五の二第一項（登録）の登録の取消し" en "cancellation of registration under the Norinchukin Bank Act"] «銀行法».«登録取消しの種類».«農林中央金庫法の登録の取消し»
attribute [provision "52_61_5/1/1/3/8", term "株式会社商工組合中央金庫法（平成十九年法律第七十四号）第六十条の十九第一項又は第二項（登録の取消し等）の規定による同法第六十条の三（登録）の登録の取消し" en "cancellation of registration under the Shoko Chukin Bank Limited Act"] «銀行法».«登録取消しの種類».«商工組合中央金庫法の登録の取消し»
attribute [provision "52_61_5/1/1/3/9", term "この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、労働金庫法、農林中央金庫法又は株式会社商工組合中央金庫法に相当する外国の法令の規定により当該外国において受けている（１）から（８）までの登録と同種類の登録（当該登録に類するその他の行政処分を含む。）の取消し" en "cancellation of a registration of the same kind under foreign laws and regulations"] «銀行法».«登録取消しの種類».«外国法令による同種の登録の取消し»

/-- 登録の取消し処分を受けた事実。 -/
@[provision "52_61_5/1/1/3", term "処分" context "次に掲げる処分を受け" en "disposition"]
structure «登録取消し処分» where
  «種類» : «登録取消しの種類»
  «処分の日» : Date
  deriving Repr, DecidableEq
attribute [provision "52_61_5/1/1/3", term "次に掲げる処分" en "which of the listed dispositions"] «銀行法».«登録取消し処分».«種類»
attribute [provision "52_61_5/1/1/3", term "その処分の日" en "date of the disposition"] «銀行法».«登録取消し処分».«処分の日»


/-- 第一項第一号ニ（１）〜（１０）: 五年の欠格期間を生じさせる業務の廃止の命令の種類。 -/
@[provision "52_61_5/1/1/4", term "次に掲げる命令" en "the orders listed below"]
inductive «廃止命令の種類» where
  /-- （１） 第五十二条の六十の二十三第二項の規定による電子決済等代行業の廃止の命令 -/
  | «銀行法による廃止の命令»
  /-- （２） 金融サービスの提供及び利用環境の整備等に関する法律第三十八条第二項の規定による廃止の命令 -/
  | «金融サービス提供法による廃止の命令»
  /-- （３） 農業協同組合法第九十二条の五の八第四項の規定による廃止の命令 -/
  | «農業協同組合法による廃止の命令»
  /-- （４） 水産業協同組合法第百十六条第四項の規定による廃止の命令 -/
  | «水産業協同組合法による廃止の命令»
  /-- （５） 協同組合による金融事業に関する法律第六条の五の九第四項の規定による廃止の命令 -/
  | «協同組合金融事業法による廃止の命令»
  /-- （６） 信用金庫法第八十五条の十一第四項の規定による廃止の命令 -/
  | «信用金庫法による廃止の命令»
  /-- （７） 労働金庫法第八十九条の十二第四項の規定による廃止の命令 -/
  | «労働金庫法による廃止の命令»
  /-- （８） 農林中央金庫法第九十五条の五の九第四項の規定による廃止の命令 -/
  | «農林中央金庫法による廃止の命令»
  /-- （９） 株式会社商工組合中央金庫法第六十条の三十二第四項の規定による廃止の命令 -/
  | «商工組合中央金庫法による廃止の命令»
  /-- （１０） 外国の法令の規定による（１）から（９）までと同種類の業務の廃止の命令 -/
  | «外国法令による同種の廃止の命令»
  deriving Repr, DecidableEq
attribute [provision "52_61_5/1/1/4/1", term "第五十二条の六十の二十三第二項の規定による電子決済等代行業の廃止の命令" en "order under Article 52-60-23(2) to discontinue electronic payment intermediate service"] «銀行法».«廃止命令の種類».«銀行法による廃止の命令»
attribute [provision "52_61_5/1/1/4/2", term "金融サービスの提供及び利用環境の整備等に関する法律第三十八条第二項（監督上の処分）の規定による電子決済等代行業の廃止の命令" en "order to discontinue under the Act on the Provision of Financial Services"] «銀行法».«廃止命令の種類».«金融サービス提供法による廃止の命令»
attribute [provision "52_61_5/1/1/4/3", term "農業協同組合法第九十二条の五の八第四項の規定による同法第九十二条の五の二第二項に規定する特定信用事業電子決済等代行業の廃止の命令" en "order to discontinue under the Agricultural Cooperatives Act"] «銀行法».«廃止命令の種類».«農業協同組合法による廃止の命令»
attribute [provision "52_61_5/1/1/4/4", term "水産業協同組合法第百十六条第四項（電子決済等代行業者による特定信用事業電子決済等代行業）の規定による同法第百十条第二項に規定する特定信用事業電子決済等代行業の廃止の命令" en "order to discontinue under the Fisheries Cooperatives Act"] «銀行法».«廃止命令の種類».«水産業協同組合法による廃止の命令»
attribute [provision "52_61_5/1/1/4/5", term "協同組合による金融事業に関する法律第六条の五の九第四項（電子決済等代行業者による信用協同組合電子決済等代行業）の規定による同法第六条の五の二第二項に規定する信用協同組合電子決済等代行業の廃止の命令" en "order to discontinue under the Act on Financial Businesses by Cooperatives"] «銀行法».«廃止命令の種類».«協同組合金融事業法による廃止の命令»
attribute [provision "52_61_5/1/1/4/6", term "信用金庫法第八十五条の十一第四項（電子決済等代行業者による信用金庫電子決済等代行業）の規定による同法第八十五条の四第二項に規定する信用金庫電子決済等代行業の廃止の命令" en "order to discontinue under the Shinkin Bank Act"] «銀行法».«廃止命令の種類».«信用金庫法による廃止の命令»
attribute [provision "52_61_5/1/1/4/7", term "労働金庫法第八十九条の十二第四項（電子決済等代行業者による労働金庫電子決済等代行業）の規定による同法第八十九条の五第二項に規定する労働金庫電子決済等代行業の廃止の命令" en "order to discontinue under the Labor Bank Act"] «銀行法».«廃止命令の種類».«労働金庫法による廃止の命令»
attribute [provision "52_61_5/1/1/4/8", term "農林中央金庫法第九十五条の五の九第四項（電子決済等代行業者による農林中央金庫電子決済等代行業）の規定による同法第九十五条の五の二第二項に規定する農林中央金庫電子決済等代行業の廃止の命令" en "order to discontinue under the Norinchukin Bank Act"] «銀行法».«廃止命令の種類».«農林中央金庫法による廃止の命令»
attribute [provision "52_61_5/1/1/4/9", term "株式会社商工組合中央金庫法第六十条の三十二第四項（電子決済等代行業者による商工組合中央金庫電子決済等代行業）の規定による同法第六十条の二第一項（定義）に規定する商工組合中央金庫電子決済等代行業の廃止の命令" en "order to discontinue under the Shoko Chukin Bank Limited Act"] «銀行法».«廃止命令の種類».«商工組合中央金庫法による廃止の命令»
attribute [provision "52_61_5/1/1/4/10", term "この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、労働金庫法、金融サービスの提供及び利用環境の整備等に関する法律、農林中央金庫法又は株式会社商工組合中央金庫法に相当する外国の法令の規定による（１）から（９）までの業務と同種類の業務の廃止の命令" en "order to discontinue business of the same kind under foreign laws and regulations"] «銀行法».«廃止命令の種類».«外国法令による同種の廃止の命令»

/-- 業務の廃止の命令を受けた事実。 -/
@[provision "52_61_5/1/1/4", term "命令" context "次に掲げる命令を受け" en "order"]
structure «廃止命令» where
  «種類» : «廃止命令の種類»
  «命令の日» : Date
  deriving Repr, DecidableEq
attribute [provision "52_61_5/1/1/4", term "次に掲げる命令" en "which of the listed orders"] «銀行法».«廃止命令».«種類»
attribute [provision "52_61_5/1/1/4", term "その命令の日" en "date of the order"] «銀行法».«廃止命令».«命令の日»


/-- 第一項第一号ホ: 所定の法令（この法律、列挙された金融関係法、政令で定める法律、これらに相当する外国法令）の違反による罰金の刑。 -/
@[provision "52_61_5/1/1/5", term "罰金の刑（これに相当する外国の法令による刑を含む。）" en "criminal fine (including an equivalent penalty under foreign laws and regulations)"]
structure «罰金刑» where
  /-- 刑の執行を終わり、又はその刑の執行を受けることがなくなった日。 -/
  «執行終了等の日» : Date
  deriving Repr, DecidableEq
attribute [provision "52_61_5/1/1/5", term "その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日" en "date the sentence was served or ceased to be enforced"] «銀行法».«罰金刑».«執行終了等の日»


/-- 自然人（役員又は個人の申請者）に関する欠格判断のための事実。
第一項第二号ロ（１）〜（６）及び第三号ロ・ハで用いる。 -/
@[provision "52_61_5/1/2/2", party, term "該当する者" context "役員のうちに次のいずれかに該当する者" en "a natural person who may fall under any of the following (an officer, or an individual applicant through item (iii)(c))"]
structure «自然人» where
  /-- 第二号ロ（２）: 破産手続開始の決定を受けて復権を得ない者又は外国の法令上これに相当する者。 -/
  «破産手続開始の決定を受けて復権を得ない» : Bool
  /-- 第二号ロ（３）: 拘禁刑以上の刑（相当する外国法令の刑を含む。）の執行を終わり、又は執行を受けることがなくなった日。刑を受けていなければ none。 -/
  «拘禁刑以上の刑の執行終了等の日» : Option Date
  /-- 第二号ロ（４）: その者が処分の日前三十日以内に役員であった法人が受けた、第一号ハ（１）〜（９）の登録の取消し。 -/
  «処分前三十日以内に役員であった法人の登録取消し処分» : List «登録取消し処分»
  /-- 第二号ロ（５）: その者が命令の日前三十日以内に役員であった法人が受けた、第一号ニ（１）〜（１０）の廃止の命令。 -/
  «命令前三十日以内に役員であった法人の廃止命令» : List «廃止命令»
  deriving Repr, DecidableEq
attribute [provision "52_61_5/1/2/2/2", term "破産手続開始の決定を受けて復権を得ない者又は外国の法令上これに相当する者" en "person subject to an order commencing bankruptcy proceedings who has not been restored to rights, or an equivalent person under foreign laws (whether so)"] «銀行法».«自然人».«破産手続開始の決定を受けて復権を得ない»
attribute [provision "52_61_5/1/2/2/3", term "その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日" en "date a sentence of imprisonment or heavier was served or ceased to be enforced"] «銀行法».«自然人».«拘禁刑以上の刑の執行終了等の日»
attribute [provision "52_61_5/1/2/2/4", term "その処分の日前三十日以内にその法人の役員であつた" en "dispositions of a juridical person of which the person was an officer within thirty days before the disposition"] «銀行法».«自然人».«処分前三十日以内に役員であった法人の登録取消し処分»
attribute [provision "52_61_5/1/2/2/5", term "その命令の日前三十日以内にその法人の役員であつた" en "orders against a juridical person of which the person was an officer within thirty days before the order"] «銀行法».«自然人».«命令前三十日以内に役員であった法人の廃止命令»

/-- 第二号ロ（２）: 破産手続開始の決定を受けて復権を得ない者又は外国の法令上これに相当する者。 -/
@[provision "52_61_5/1/2/2/2", term "破産手続開始の決定を受けて復権を得ない者又は外国の法令上これに相当する者"
    en "person subject to an order commencing bankruptcy proceedings who has not been restored to rights, or an equivalent person under foreign laws"]
def «ロ２_破産手続開始の決定を受けて復権を得ない者» (r : «自然人») : Prop :=
  r.«破産手続開始の決定を受けて復権を得ない» = true

instance (r : «自然人») : Decidable («ロ２_破産手続開始の決定を受けて復権を得ない者» r) := by
  unfold «ロ２_破産手続開始の決定を受けて復権を得ない者»; infer_instance

/-- 第一項第三号: 個人である申請者についてのみ問題となる事実。 -/
@[provision "52_61_5/1/3", term "個人" context "個人である場合においては" en "individual (facts of an individual applicant)"]
structure «個人である申請者の事実» where
  /-- 第三号イ: 外国に住所を有する個人か。 -/
  «外国に住所を有する» : Bool
  /-- 第三号イ: 日本における代理人を定めているか（外国に住所を有する個人についてのみ問題となる。）。 -/
  «日本における代理人を定めている» : Bool
  deriving Repr, DecidableEq
attribute [provision "52_61_5/1/3/1", term "外国に住所を有する" en "has a domicile in a foreign country (whether so)"] «銀行法».«個人である申請者の事実».«外国に住所を有する»
attribute [provision "52_61_5/1/3/1", term "日本における代理人を定めてい" en "has appointed an agent in Japan (whether so)"] «銀行法».«個人である申請者の事実».«日本における代理人を定めている»

/-- 第三号イ: 外国に住所を有する。 -/
@[provision "52_61_5/1/3/1", term "外国に住所を有する"
    en "has a domicile in a foreign country"]
def «第三号イ_外国に住所を有する» (i : «個人である申請者の事実») : Prop :=
  i.«外国に住所を有する» = true

instance (i : «個人である申請者の事実») : Decidable («第三号イ_外国に住所を有する» i) := by
  unfold «第三号イ_外国に住所を有する»; infer_instance

/-- 第三号イ: 日本における代理人を定めている（外国に住所を有する個人についてのみ問題となる。）。 -/
@[provision "52_61_5/1/3/1", term "日本における代理人を定めてい"
    en "has appointed an agent in Japan"]
def «第三号イ_日本における代理人を定めている» (i : «個人である申請者の事実») : Prop :=
  i.«日本における代理人を定めている» = true

instance (i : «個人である申請者の事実») : Decidable («第三号イ_日本における代理人を定めている» i) := by
  unfold «第三号イ_日本における代理人を定めている»; infer_instance

/-- 第三号イ: 外国に住所を有する個人であつて日本における代理人を定めていない者。 -/
@[provision "52_61_5/1/3/1", term "外国に住所を有する個人であつて日本における代理人を定めていない者"
    en "individual domiciled in a foreign country who has not appointed an agent in Japan"]
def «第三号イ_外国に住所を有する個人であつて日本における代理人を定めていない者» (i : «個人である申請者の事実») : Prop :=
  «第三号イ_外国に住所を有する» i ∧ ¬ «第三号イ_日本における代理人を定めている» i

instance (i : «個人である申請者の事実») :
    Decidable («第三号イ_外国に住所を有する個人であつて日本における代理人を定めていない者» i) := by
  unfold «第三号イ_外国に住所を有する個人であつて日本における代理人を定めていない者»; infer_instance


/-! ### 登録の申請に関する事実

第五十二条の六十一の五第一項は、登録申請者と、その役員（法人の場合）の各人について問う。事実は人ごとの関数
として置き（関係による符号化。`Horei.Relation`）、規定は申請者を `Ref «民法».«人»` として受け取る。役員は
`«役員»` が申請者ごとに挙げる人であり、役員についての事実は申請者についての事実と同じ形で、その人について問う。

人の別（個人、法人、外国法人）は民法の `«人の事実»`、自然人としての欠格の事実は `«自然人»`、個人である申請者の事実は
`«個人である申請者の事実»` の構造をそれぞれ人に結び付けて問う（これらの構造は他の条も用い、他の人を含まない。）。
本人の自然人としての事実は `«自然人としての事実»` による。人の別は民法の `«人の事実»` を拡張して問う。 -/

/-- 第五十二条の六十一の五第一項の判断に必要な、登録申請者に関する事実（人ごと）。 -/
@[provision "52_61_5/1", situation]
structure «登録の申請に関する事実» extends «民法».«人の事実» where
  /-- 第一号イ: 電子決済等代行業を適正かつ確実に遂行するために必要と認められる内閣府令で定める基準に適合する
  財産的基礎を有するか（委任事項）。 -/
  «内閣府令で定める基準に適合する財産的基礎を有する» : Ref «民法».«人» → Bool
  /-- 第一号ロ: 電子決済等代行業を適正かつ確実に遂行する体制の整備が行われているか（不確定概念）。 -/
  «適正かつ確実に遂行する体制の整備が行われている» : Ref «民法».«人» → Bool
  /-- 第一号ハ: その者が受けた登録の取消し。 -/
  «受けた登録取消し処分» : Ref «民法».«人» → List «登録取消し処分»
  /-- 第一号ニ: その者が受けた廃止の命令。 -/
  «受けた廃止命令» : Ref «民法».«人» → List «廃止命令»
  /-- 第一号ホ: その者が受けた罰金刑。 -/
  «受けた罰金刑» : Ref «民法».«人» → List «罰金刑»
  /-- 第二号イ: 日本における代表者を定めているか（外国法人についてのみ問題となる。）。 -/
  «日本における代表者を定めている» : Ref «民法».«人» → Bool
  /-- 第二号ロ: その法人の役員（外国法人にあっては、外国の法令上これと同様に取り扱われている者及び日本における
  代表者を含む。）。 -/
  «役員» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- 第二号ロ・第三号ハ: その者（自然人）についての欠格の判断に必要な事実。 -/
  «自然人としての事実» : Ref «民法».«人» → «自然人»
  /-- 第三号: 個人である申請者についてのみ問題となる事実。 -/
  «個人である申請者としての事実» : Ref «民法».«人» → «個人である申請者の事実»
  /-- 第二号ロ（１）: その者（役員）が、心身の故障のため電子決済等代行業に係る職務を適正に執行することができない者
  として内閣府令で定める者か（委任事項。施行規則第三十四条の六十四の六の二第一項が `defines` で定める。）。 -/
  «第五十二条の六十一の五_職務を適正に執行できない者として内閣府令で定める者» : Ref «民法».«人» → Bool
  /-- 第三号ロ: その者（個人である登録申請者）が、心身の故障により電子決済等代行業を適正に行うことができない者と
  して内閣府令で定める者か（委任事項。施行規則第三十四条の六十四の六の二第二項が `defines` で定める。）。 -/
  «第五十二条の六十一の五_業を適正に行えない者として内閣府令で定める者» : Ref «民法».«人» → Bool
  /-- 柱書後段: その者の登録申請書若しくは添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な
  事実の記載が欠けているか。 -/
  «申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある» : Ref «民法».«人» → Bool
attribute [provision "52_61_5/1/1/1", term "電子決済等代行業を適正かつ確実に遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有し" en "has a financial basis meeting the standards specified by Cabinet Office Ordinance as necessary for performing the business properly and reliably (whether so)"] «銀行法».«登録の申請に関する事実».«内閣府令で定める基準に適合する財産的基礎を有する»
attribute [provision "52_61_5/1/1/2", term "電子決済等代行業を適正かつ確実に遂行する体制の整備が行われてい" en "a system for performing the business properly and reliably has been established (whether so)"] «銀行法».«登録の申請に関する事実».«適正かつ確実に遂行する体制の整備が行われている»
attribute [provision "52_61_5/1/1/3", term "次に掲げる処分を受け" en "dispositions listed received by the person"] «銀行法».«登録の申請に関する事実».«受けた登録取消し処分»
attribute [provision "52_61_5/1/1/4", term "次に掲げる命令を受け" en "orders listed received by the person"] «銀行法».«登録の申請に関する事実».«受けた廃止命令»
attribute [provision "52_61_5/1/1/5", term "罰金の刑（これに相当する外国の法令による刑を含む。）に処せられ" en "fines imposed on the person"] «銀行法».«登録の申請に関する事実».«受けた罰金刑»
attribute [provision "52_61_5/1/2/1", term "日本における代表者を定めてい" en "has appointed a representative in Japan (whether so)"] «銀行法».«登録の申請に関する事実».«日本における代表者を定めている»
attribute [provision "52_61_5/1/2/2", term "役員" context "役員のうちに" en "officers"] «銀行法».«登録の申請に関する事実».«役員»
attribute [provision "52_61_5/1/2/2", term "該当する者" context "役員のうちに次のいずれかに該当する者" en "the natural person who may fall under any of the following (their facts as a natural person; also the individual applicant through item (iii)(c))"] «銀行法».«登録の申請に関する事実».«自然人としての事実»
attribute [provision "52_61_5/1/3", term "個人である場合" en "where the applicant is an individual (facts of the individual applicant)"] «銀行法».«登録の申請に関する事実».«個人である申請者としての事実»
attribute [provision "52_61_5/1/2/2/1", term "心身の故障のため電子決済等代行業に係る職務を適正に執行することができない者として内閣府令で定める者" en "person specified by Cabinet Office Ordinance as unable to properly perform the duties due to a mental or physical disorder (whether the officer is one)"] «銀行法».«登録の申請に関する事実».«第五十二条の六十一の五_職務を適正に執行できない者として内閣府令で定める者»
attribute [provision "52_61_5/1/3/2", term "心身の故障により電子決済等代行業を適正に行うことができない者として内閣府令で定める者" en "person specified by Cabinet Office Ordinance as unable to properly conduct the business due to a mental or physical disorder (whether the individual applicant is one)"] «銀行法».«登録の申請に関する事実».«第五十二条の六十一の五_業を適正に行えない者として内閣府令で定める者»
attribute [provision "52_61_5/1", term "第五十二条の六十一の三第一項の登録申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けている" en "the application or its attached documents contain a false statement on a material matter or omit a material fact (whether so)"] «銀行法».«登録の申請に関する事実».«申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある»

/-- 第二号イ: 日本における代表者を定めている（外国法人についてのみ問題となる。）。 -/
@[provision "52_61_5/1/2/1", term "日本における代表者を定めてい"
    en "has appointed a representative in Japan"]
def «第二号イ_日本における代表者を定めている» (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Prop :=
  w.«日本における代表者を定めている» p = true

instance (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Decidable («第二号イ_日本における代表者を定めている» w p) := by
  unfold «第二号イ_日本における代表者を定めている»; infer_instance

/-- 第二号イ: 外国法人であつて日本における代表者を定めていない者。 -/
@[provision "52_61_5/1/2/1", term "外国法人であつて日本における代表者を定めていない者"
    en "foreign juridical person that has not appointed a representative in Japan"]
def «第二号イ_外国法人であつて日本における代表者を定めていない者» (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Prop :=
  «民法».«外国法人» (w.«人としての事実» p) ∧ ¬ «第二号イ_日本における代表者を定めている» w p

instance (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Decidable («第二号イ_外国法人であつて日本における代表者を定めていない者» w p) := by
  unfold «第二号イ_外国法人であつて日本における代表者を定めていない者»; infer_instance

/-- 第一号イ: 内閣府令で定める基準に適合する財産的基礎を有する（委任事項。府令が符号化されるまでは入力とする。）。 -/
@[provision "52_61_5/1/1/1", term "電子決済等代行業を適正かつ確実に遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有し"
    en "has a financial basis meeting the standards specified by Cabinet Office Ordinance as necessary for performing the business properly and reliably" status "delegated"]
def «イ_財産的基礎を有する» (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Prop :=
  w.«内閣府令で定める基準に適合する財産的基礎を有する» p = true

instance (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Decidable («イ_財産的基礎を有する» w p) := by
  unfold «イ_財産的基礎を有する»; infer_instance

/-- 第一号イ: 内閣府令で定める基準に適合する財産的基礎を有しない者。 -/
@[provision "52_61_5/1/1/1", term "電子決済等代行業を適正かつ確実に遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有しない者"
    en "person without a financial basis meeting the standards specified by Cabinet Office Ordinance as necessary for performing the business properly and reliably"]
def «イ_財産的基礎を有しない» (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Prop :=
  ¬ «イ_財産的基礎を有する» w p

instance (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Decidable («イ_財産的基礎を有しない» w p) := by
  unfold «イ_財産的基礎を有しない»; infer_instance

/-- 第一号ロ: 電子決済等代行業を適正かつ確実に遂行する体制の整備が行われている（判断を要する。）。 -/
@[provision "52_61_5/1/1/2", term "電子決済等代行業を適正かつ確実に遂行する体制の整備が行われてい"
    en "a system for performing the business properly and reliably has been established" status "open"]
def «ロ_体制の整備が行われている» (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Prop :=
  w.«適正かつ確実に遂行する体制の整備が行われている» p = true

instance (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Decidable («ロ_体制の整備が行われている» w p) := by
  unfold «ロ_体制の整備が行われている»; infer_instance

/-- 第一号ロ: 電子決済等代行業を適正かつ確実に遂行する体制の整備が行われていない者。 -/
@[provision "52_61_5/1/1/2", term "電子決済等代行業を適正かつ確実に遂行する体制の整備が行われていない者"
    en "person that has not established a system for performing the business properly and reliably"]
def «ロ_体制の整備が行われていない» (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Prop :=
  ¬ «ロ_体制の整備が行われている» w p

instance (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Decidable («ロ_体制の整備が行われていない» w p) := by
  unfold «ロ_体制の整備が行われていない»; infer_instance


/-- 第一号ハ: 所定の登録の取消しを受け、その処分の日から五年を経過しない者。 -/
@[provision "52_61_5/1/1/3", term "次に掲げる処分を受け、その処分の日から五年を経過しない者"
    en "person that received a listed disposition and for whom five years have not passed from the date of the disposition"]
def «ハ_五年内の登録取消し» («基準日» : Date) («処分» : List «登録取消し処分») : Prop :=
  ∃ d ∈ «処分», ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := d.«処分の日», «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) («処分» : List «登録取消し処分») : Decidable («ハ_五年内の登録取消し» «基準日» «処分») := by
  unfold «ハ_五年内の登録取消し»; infer_instance

/-- 第一号ニ: 所定の廃止の命令を受け、その命令の日から五年を経過しない者。 -/
@[provision "52_61_5/1/1/4", term "次に掲げる命令を受け、その命令の日から五年を経過しない者"
    en "person that received a listed order and for whom five years have not passed from the date of the order"]
def «ニ_五年内の廃止命令» («基準日» : Date) («命令» : List «廃止命令») : Prop :=
  ∃ o ∈ «命令», ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := o.«命令の日», «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) («命令» : List «廃止命令») : Decidable («ニ_五年内の廃止命令» «基準日» «命令») := by
  unfold «ニ_五年内の廃止命令»; infer_instance

/-- 第一号ホ: 罰金の刑に処せられ、執行終了等の日から五年を経過しない者（一覧は所定の法令違反による罰金の刑に
限る。その判断は `Art52_61_5` の `«第五十二条の六十一の五第一項第一号ホ»`。）。 -/
@[provision "52_61_5/1/1/5", term "罰金の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない者"
    en "person sentenced to a fine for whom five years have not passed since the sentence was served or ceased to be enforced"]
def «ホ_五年内の罰金刑» («基準日» : Date) («刑» : List «罰金刑») : Prop :=
  ∃ f ∈ «刑», ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := f.«執行終了等の日», «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) («刑» : List «罰金刑») : Decidable («ホ_五年内の罰金刑» «基準日» «刑») := by
  unfold «ホ_五年内の罰金刑»; infer_instance



/-- 第二号ロ（３）: 拘禁刑以上の刑に処せられ、執行終了等の日から五年を経過しない者。 -/
@[provision "52_61_5/1/2/2/3", term "拘禁刑以上の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない者"
    en "person sentenced to imprisonment or heavier for whom five years have not passed since the sentence was served or ceased to be enforced"]
def «拘禁刑以上の刑から五年を経過しない» («基準日» : Date) (r : «自然人») : Prop :=
  ∃ d ∈ r.«拘禁刑以上の刑の執行終了等の日».toList, ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := d, «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (r : «自然人») : Decidable («拘禁刑以上の刑から五年を経過しない» «基準日» r) := by
  unfold «拘禁刑以上の刑から五年を経過しない»; infer_instance

/-- 第二号ロ（４）: 法人が第一号ハの処分を受けた場合において、その処分の日前三十日以内にその法人の役員であった者で、処分の日から五年を経過しない者。
The thirty-day officer condition is part of the fact (the list only holds
cancellations for which the person was an officer within that window). -/
@[provision "52_61_5/1/2/2/4", term "法人が前号ハ（１）から（９）までに掲げる処分を受けた場合において、その処分の日前三十日以内にその法人の役員であつた者で、その処分の日から五年を経過しない者"
    en "officer of a juridical person within thirty days before it received a listed disposition, for whom five years have not passed from that date"]
def «処分を受けた法人の役員であった» («基準日» : Date) (r : «自然人») : Prop :=
  «ハ_五年内の登録取消し» «基準日» r.«処分前三十日以内に役員であった法人の登録取消し処分»

instance («基準日» : Date) (r : «自然人») : Decidable («処分を受けた法人の役員であった» «基準日» r) := by
  unfold «処分を受けた法人の役員であった»; infer_instance

/-- 第二号ロ（５）: 法人が第一号ニの命令を受けた場合において、その命令の日前三十日以内にその法人の役員であった者で、命令の日から五年を経過しない者。 -/
@[provision "52_61_5/1/2/2/5", term "法人が前号ニ（１）から（１０）までに掲げる命令を受けた場合において、その命令の日前三十日以内にその法人の役員であつた者で、その命令の日から五年を経過しない者"
    en "officer of a juridical person within thirty days before it received a listed order, for whom five years have not passed from that date"]
def «命令を受けた法人の役員であった» («基準日» : Date) (r : «自然人») : Prop :=
  «ニ_五年内の廃止命令» «基準日» r.«命令前三十日以内に役員であった法人の廃止命令»

instance («基準日» : Date) (r : «自然人») : Decidable («命令を受けた法人の役員であった» «基準日» r) := by
  unfold «命令を受けた法人の役員であった»; infer_instance

/-- 第三号ハ: 前号ロ（２）から（５）までのいずれかに該当する者（第二号ロ（２）〜（５）を個人の申請者について問う。）。 -/
@[provision "52_61_5/1/3/3", term "前号ロ（２）から（５）までのいずれかに該当する者"
    en "person falling under any of (2) to (5) of item (ii)(b)"]
def «ロ２から５に該当» («基準日» : Date) (r : «自然人») : Prop :=
  «ロ２_破産手続開始の決定を受けて復権を得ない者» r ∨
  «拘禁刑以上の刑から五年を経過しない» «基準日» r ∨
  «処分を受けた法人の役員であった» «基準日» r ∨
  «命令を受けた法人の役員であった» «基準日» r

instance («基準日» : Date) (r : «自然人») : Decidable («ロ２から５に該当» «基準日» r) := by
  unfold «ロ２から５に該当»; infer_instance

/-- 第二号ロ（６）: 前号ハからホまでのいずれかに該当する者（役員本人が受けた処分・命令・罰金刑）。 -/
@[provision "52_61_5/1/2/2/6", term "前号ハからホまでのいずれかに該当する者"
    en "person falling under any of (c) to (e) of the preceding item"]
def «ロ６_前号ハからホに該当» («基準日» : Date) (w : «登録の申請に関する事実») (r : Ref «民法».«人») : Prop :=
  «ハ_五年内の登録取消し» «基準日» (w.«受けた登録取消し処分» r) ∨
  «ニ_五年内の廃止命令» «基準日» (w.«受けた廃止命令» r) ∨
  «ホ_五年内の罰金刑» «基準日» (w.«受けた罰金刑» r)

instance («基準日» : Date) (w : «登録の申請に関する事実») (r : Ref «民法».«人») :
    Decidable («ロ６_前号ハからホに該当» «基準日» w r) := by
  unfold «ロ６_前号ハからホに該当»; infer_instance

/-- 第二号ロ（１）: 心身の故障のため電子決済等代行業に係る職務を適正に執行することができない者として内閣府令で定める者。内閣府令への委任事項（施行規則第三十四条の六十四の六の二が `defines` で定める。）。 -/
@[provision "52_61_5/1/2/2/1",
  term "心身の故障のため電子決済等代行業に係る職務を適正に執行することができない者として内閣府令で定める者"
    en "person specified by Cabinet Office Ordinance as unable to properly perform the duties due to a mental or physical disorder"
    status "delegated"]
def «ロ１_職務を適正に執行できない» (w : «登録の申請に関する事実») («役員» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一の五_職務を適正に執行できない者として内閣府令で定める者» «役員» = true

instance (w : «登録の申請に関する事実») (r : Ref «民法».«人») : Decidable («ロ１_職務を適正に執行できない» w r) := by
  unfold «ロ１_職務を適正に執行できない»; infer_instance

/-- 第二号ロ: （１）〜（６）のいずれかに該当する者（一人の役員についての判断）。 -/
@[provision "52_61_5/1/2/2", term "次のいずれかに該当する者"
    en "person falling under any of the following"]
def «役員の欠格» («基準日» : Date) (w : «登録の申請に関する事実») (r : Ref «民法».«人») : Prop :=
  «ロ１_職務を適正に執行できない» w r ∨
  «ロ２から５に該当» «基準日» (w.«自然人としての事実» r) ∨
  «ロ６_前号ハからホに該当» «基準日» w r

instance («基準日» : Date) (w : «登録の申請に関する事実») (r : Ref «民法».«人») :
    Decidable («役員の欠格» «基準日» w r) := by
  unfold «役員の欠格»; infer_instance


/-- 第三号ロ: 心身の故障により電子決済等代行業を適正に行うことができない者として内閣府令で定める者。内閣府令への委任事項（施行規則第三十四条の六十四の六の二が `defines` で定める。）。 -/
@[provision "52_61_5/1/3/2",
  term "心身の故障により電子決済等代行業を適正に行うことができない者として内閣府令で定める者"
    en "person specified by Cabinet Office Ordinance as unable to properly conduct the business due to a mental or physical disorder"
    status "delegated"]
def «第三号ロ_業を適正に行えない» (w : «登録の申請に関する事実») («登録申請者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一の五_業を適正に行えない者として内閣府令で定める者» «登録申請者» = true

instance (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Decidable («第三号ロ_業を適正に行えない» w p) := by
  unfold «第三号ロ_業を適正に行えない»; infer_instance


/-- 第二号ロ: 役員のうちに（１）〜（６）のいずれかに該当する者のある者（法人である申請者 `p` の役員の各人について、
その者の自然人としての事実で判断する。）。 -/
@[provision "52_61_5/1/2/2", term "役員のうちに次のいずれかに該当する者のある者"
    en "person among whose officers there is a person falling under any of the following"]
def «欠格事由に該当する役員がある» («基準日» : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Prop :=
  ∃ r ∈ w.«役員» p, «役員の欠格» «基準日» w r

instance («基準日» : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Decidable («欠格事由に該当する役員がある» «基準日» w p) := by
  unfold «欠格事由に該当する役員がある»; infer_instance

/-- 第一項第一号: 次のいずれかに該当する者（イ〜ホ）。 -/
@[provision "52_61_5/1/1", term "次のいずれかに該当する者"
    en "person falling under any of the following"]
def «第一号該当» («基準日» : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Prop :=
  «イ_財産的基礎を有しない» w p ∨
  «ロ_体制の整備が行われていない» w p ∨
  «ハ_五年内の登録取消し» «基準日» (w.«受けた登録取消し処分» p) ∨
  «ニ_五年内の廃止命令» «基準日» (w.«受けた廃止命令» p) ∨
  «ホ_五年内の罰金刑» «基準日» (w.«受けた罰金刑» p)

instance («基準日» : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Decidable («第一号該当» «基準日» w p) := by
  unfold «第一号該当»; infer_instance

/-- 第一項第二号: 法人である場合において、イ（日本における代表者を定めていない外国法人）又はロ（欠格役員がいる）に該当する者。 -/
@[provision "52_61_5/1/2", term "法人である場合においては、次のいずれかに該当する者"
    en "where the applicant is a juridical person, a person falling under any of the following"]
def «第二号該当» («基準日» : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» p) ∧
  («第二号イ_外国法人であつて日本における代表者を定めていない者» w p ∨
   «欠格事由に該当する役員がある» «基準日» w p)

instance («基準日» : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Decidable («第二号該当» «基準日» w p) := by
  unfold «第二号該当»; infer_instance

/-- 第一項第三号: 個人である場合において、イ・ロ・ハのいずれかに該当する者。 -/
@[provision "52_61_5/1/3", term "個人である場合においては、次のいずれかに該当する者"
    en "where the applicant is an individual, a person falling under any of the following"]
def «第三号該当» («基準日» : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人») : Prop :=
  «民法».«個人» (w.«人としての事実» p) ∧
  («第三号イ_外国に住所を有する個人であつて日本における代理人を定めていない者» (w.«個人である申請者としての事実» p) ∨
   «第三号ロ_業を適正に行えない» w p ∨
   «ロ２から５に該当» «基準日» (w.«自然人としての事実» p))

instance («基準日» : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Decidable («第三号該当» «基準日» w p) := by
  unfold «第三号該当»; infer_instance

/-- 第一項: 第五十二条の六十一の三第一項の登録申請書若しくはその添付書類のうちに重要な事項について虚偽の記載が
あり、若しくは重要な事実の記載が欠けている（「重要な」は判断を要する事項）。 -/
@[provision "52_61_5/1",
  term "第五十二条の六十一の三第一項の登録申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けている"
    en "the application for registration under Article 52-61-3(1) or its attached documents contain a false statement on a material matter or omit a material fact"
    status "open"]
def «第五十二条の六十一の五_登録申請書等の重要な虚偽記載等» (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Prop :=
  w.«申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある» p = true

instance (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の五_登録申請書等の重要な虚偽記載等» w p) := by
  unfold «第五十二条の六十一の五_登録申請書等の重要な虚偽記載等»; infer_instance

/-- 第五十二条の六十一の五第一項: 登録申請者が各号のいずれかに該当するとき、又は申請書等に重要事項の虚偽記載若しくは
重要事実の記載欠落があるとき（拒否が義務となる場合）。 -/
@[provision "52_61_5/1", term "登録申請者が次の各号のいずれかに該当するとき、又は第五十二条の六十一の三第一項の登録申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けているとき"
    en "where the applicant falls under any of the following items, or the application for registration under Article 52-61-3(1) or its attached documents contain a false statement on a material matter or omit a material fact"]
def «登録拒否事由» («基準日» : Date) (w : «登録の申請に関する事実») («登録申請者» : Ref «民法».«人») : Prop :=
  «第一号該当» «基準日» w «登録申請者» ∨
  «第二号該当» «基準日» w «登録申請者» ∨
  «第三号該当» «基準日» w «登録申請者» ∨
  «第五十二条の六十一の五_登録申請書等の重要な虚偽記載等» w «登録申請者»

instance («基準日» : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Decidable («登録拒否事由» «基準日» w p) := by
  unfold «登録拒否事由»; infer_instance

/-- 第五十二条の六十一の五: 内閣総理大臣による登録の拒否と通知に関する事実（申請者ごと）。 -/
@[provision "52_61_5", situation]
structure «第五十二条の六十一の五の拒否の事実» extends «登録の申請に関する事実», «権限の委任の事実» where
  /-- 拒否事由の有無を判断する日（登録申請者が各号のいずれかに該当するかを問う時）。 -/
  «第五十二条の六十一の五_拒否事由を判断する日» : Ref «民法».«人» → Date
  /-- 内閣総理大臣がその登録を拒否したか。 -/
  «第五十二条の六十一の五_登録を拒否した» : Ref «民法».«人» → Bool
  /-- 第二項: 理由を示して、拒否の旨を登録申請者に通知したか。 -/
  «第五十二条の六十一の五_理由を示して拒否の旨を通知した» : Ref «民法».«人» → Bool
  /-- 第二項: その通知が遅滞なく行われたか（判断を要する。）。 -/
  «第五十二条の六十一の五_遅滞なく通知した» : Ref «民法».«人» → Bool
attribute [provision "52_61_5/1", term "登録申請者が次の各号のいずれかに該当するとき" en "the time at which it is asked whether the applicant falls under any of the items (date of assessment)"] «銀行法».«第五十二条の六十一の五の拒否の事実».«第五十二条の六十一の五_拒否事由を判断する日»
attribute [provision "52_61_5/1", term "その登録を拒否し" actor "内閣総理大臣" en "refuse the registration (whether refused)"] «銀行法».«第五十二条の六十一の五の拒否の事実».«第五十二条の六十一の五_登録を拒否した»
attribute [provision "52_61_5/2", term "その理由を示して、その旨を登録申請者に通知し" actor "内閣総理大臣" en "notify the applicant of the refusal, stating the reasons (whether notified)"] «銀行法».«第五十二条の六十一の五の拒否の事実».«第五十二条の六十一の五_理由を示して拒否の旨を通知した»
attribute [provision "52_61_5/2", term "遅滞なく" actor "内閣総理大臣" en "without delay (whether the notice was without delay)"] «銀行法».«第五十二条の六十一の五の拒否の事実».«第五十二条の六十一の五_遅滞なく通知した»

/-- 第一項: 登録を拒否する権限（第五十九条により、権限を行う行政機関が拒否する。）。 -/
@[provision "52_61_5/1", term "その登録を拒否しなければならない" actor "内閣総理大臣"
    en "shall refuse the registration (authority to refuse)"]
def «第五十二条の六十一の五第一項の登録の拒否の権限» : Ref «権限» := named% "銀行法第五十二条の六十一の五第一項の登録の拒否"

/-- 第二項: 拒否の旨を登録申請者に通知する権限。 -/
@[provision "52_61_5/2", term "その旨を登録申請者に通知し" actor "内閣総理大臣"
    en "notify the applicant of that fact (authority to give notice)"]
def «第五十二条の六十一の五第二項の通知の権限» : Ref «権限» := named% "銀行法第五十二条の六十一の五第二項の通知"

/-- 第二項: 理由を示して、拒否の旨を登録申請者に通知した。 -/
@[provision "52_61_5/2", term "その理由を示して、その旨を登録申請者に通知し" actor "内閣総理大臣"
    en "notify the applicant of the refusal, stating the reasons"]
def «第五十二条の六十一の五_理由を示して通知した» (w : «第五十二条の六十一の五の拒否の事実») (p : Ref «民法».«人») :
    Prop :=
  w.«第五十二条の六十一の五_理由を示して拒否の旨を通知した» p = true

instance (w : «第五十二条の六十一の五の拒否の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の五_理由を示して通知した» w p) := by
  unfold «第五十二条の六十一の五_理由を示して通知した»; infer_instance

/-- 第一項: 内閣総理大臣は、拒否の事由があるときは、その登録を拒否しなければならない。期限の定めはなく、特定の者に
対して負う義務ではない。義務を負うのは、第五十九条によりこの権限を行う行政機関である。 -/
@[provision "52_61_5/1", term "内閣総理大臣は、登録申請者が次の各号のいずれかに該当するとき、又は第五十二条の六十一の三第一項の登録申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けているときは、その登録を拒否しなければならない"
    en "the Prime Minister shall refuse the registration where the applicant falls under any of the following items, or the application or its attached documents contain a false statement on a material matter or omit a material fact"]
def «第五十二条の六十一の五第一項の登録を拒否する義務» (w : «第五十二条の六十一の五の拒否の事実»)
    («登録申請者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «登録拒否事由» (w.«第五十二条の六十一の五_拒否事由を判断する日» «登録申請者») w.«to登録の申請に関する事実» «登録申請者» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の六十一の五第一項の登録の拒否の権限» «登録申請者»)
           owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 拒否の義務が生じていれば、登録を拒否した。 -/
@[provision "52_61_5/1"]
def «第五十二条の六十一の五第一項の義務を満たす» (w : «第五十二条の六十一の五の拒否の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第五十二条の六十一の五第一項の登録を拒否する義務» w «登録申請者»).toList,
    w.«第五十二条の六十一の五_登録を拒否した» «登録申請者» = true

instance (w : «第五十二条の六十一の五の拒否の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の五第一項の義務を満たす» w p) := by
  unfold «第五十二条の六十一の五第一項の義務を満たす»; infer_instance

/-- 第二項: 内閣総理大臣は、前項の規定により登録を拒否したときは、遅滞なく、その理由を示して、その旨を
登録申請者に通知しなければならない（登録申請者に対して負う。）。 -/
@[provision "52_61_5/2", term "内閣総理大臣は、前項の規定により登録を拒否したときは、遅滞なく、その理由を示して、その旨を登録申請者に通知しなければならない"
    en "when the Prime Minister has refused registration under the preceding paragraph, the Prime Minister shall notify the applicant of that fact without delay, stating the reasons"]
def «第五十二条の六十一の五第二項の通知義務» (w : «第五十二条の六十一の五の拒否の事実»)
    («登録申請者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «登録拒否事由» (w.«第五十二条の六十一の五_拒否事由を判断する日» «登録申請者») w.«to登録の申請に関する事実» «登録申請者» ∧
      w.«第五十二条の六十一の五_登録を拒否した» «登録申請者» = true then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の六十一の五第二項の通知の権限» «登録申請者»)
           owedTo := .person «登録申請者», deadline := .withoutDelay }
  else none

/-- 第二項の義務を満たす: 義務が生じていれば、理由を示して、遅滞なく、拒否の旨を通知した。 -/
@[provision "52_61_5/2"]
def «第五十二条の六十一の五第二項の義務を満たす» (w : «第五十二条の六十一の五の拒否の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  ∀ d ∈ («第五十二条の六十一の五第二項の通知義務» w «登録申請者»).toList,
    «第五十二条の六十一の五_理由を示して通知した» w «登録申請者» ∧
    d.deadline.metBy (w.«第五十二条の六十一の五_拒否事由を判断する日» «登録申請者»)
      (w.«第五十二条の六十一の五_遅滞なく通知した» «登録申請者») = true

instance (w : «第五十二条の六十一の五の拒否の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の五第二項の義務を満たす» w p) := by
  unfold «第五十二条の六十一の五第二項の義務を満たす»; infer_instance

end «銀行法»
