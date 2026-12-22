import Horei
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art35_3_36

/-!
# 割賦販売法 第三十五条の三の三十七（指定の申請） — 指定信用情報機関の指定の申請書の記載事項・添付書類

第一項（申請書の記載事項と提出義務）、第二項（添付書類と添付義務）、第三項（電磁的記録による添付）を
符号化する。

関係による符号化（`Horei.Relation`）:

* 申請者と役員は人（`Ref «民法».«人»`）であり、指定の申請は第三十五条の三の三十六の実体
  `«第三十五条の三の三十六第一項の指定の申請»`（申請をした者は同条の事実）である。状況
  `«第三十五条の三の三十七の事実»` は同条の状況を拡張し、本条に固有の事実（指定を受けようとするか、他の業務を行うか、
  申請書を提出した先、申請書の記載事項、添付書類）を人又は申請の事実として置く。参照符号化は申請者の記録
  （`«指定信用情報機関の要件に係る事実»`）と申請書の記録 `«指定信用情報機関の指定の申請»` を持ち、申請書の提出を
  申請者の「指定の申請をした日」があることで判断していた。
* 「役員」は第三十五条の三の三十六第一項第四号括弧書の定義（この款において同じ）`«第三十五条の三の三十六の役員»`。
  第一項第三号は、この状況の人のうち申請者の役員である者すべての氏名又は商号若しくは名称を申請書に記載したこと
  （記載事項の列挙 `«第三十五条の三の三十七第一項各号に掲げる事項»` の第三号の構成子は役員ごとの事項）とする（参照符号化は記載した役員等の
  記録の一覧を問うていた。）。
* 提出先の「経済産業大臣」: 前条第一項の指定は経済産業大臣の権限（`«第三十五条の三の三十六第一項の指定の権限»`）で
  あり、第四十八条により地方支分部局の長に行わせることがある。申請書の提出・添付の義務は申請者が、その権限を
  行使する行政機関（`«第四十八条_行使者»`）に対して負い、その行政機関に提出したことで満たされる（第三十二条と
  同じ扱い。参照符号化は義務の期限だけを返していた。）。

読み方:
* 提出・添付の義務には期限の定めがないので、指定を受けようとする間継続する義務（`.continuing`）とし、
  その履行は、その者のした申請の申請書が権限を行使する行政機関に提出され、記載事項・添付書類がそろつていること
  で判断する。義務を満たしたかは申請ごとに判断する（その申請により満たしたか）。
* 第一項第四号: 特定信用情報提供等業務及びこれに付随する業務以外の業務を行うときに限り、その業務の内容の
  記載を要する。付随する業務であるかはこの法律が定めないので、それ以外の業務を行うかを申請者の事実とする。
* 第二項第二号の「これらに準ずるもの」（人格のない社団又は財団の規約等）は定款・登記事項証明書の添付に
  含める。
* 第三項: 定款、財産目録、貸借対照表、損益計算書若しくは収支計算書又は事業報告書が電磁的記録で作られて
  いるときは、書面に代えて経済産業省令で定める電磁的記録を添付したことで、その書類の添付に当たる。
* 「経済産業省令で定める書類」「経済産業省令で定めるもの」（電磁的記録）は委任事項（`status "delegated"`）。
* 申請書の記載事項（第一項各号）は申請ごとに各号の事項を記載したかを問う。添付書類の別は、人を含まない列挙
  `«指定信用情報機関の指定申請書の添付書類»`（第二項の「次に掲げる書類」）として置く。
-/

-- lint: allow reference 35_3_37/2/1 第一号は第三十五条の三の三十六第一項第三号・第四号の要件に該当することを誓約する書面の添付を求めるのであり、要件の充足は同条（指定をすることができるか）が判断する。添付の有無だけを問う。

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-- 第二項: 前項の申請書に添付すべき次に掲げる書類のうち、本条が名を挙げるもの。 -/
@[provision "35_3_37/2", term "次に掲げる書類" en "the following documents"]
inductive «指定信用情報機関の指定申請書の添付書類» where
  /-- 第一号: 前条第一項第三号及び第四号に掲げる要件に該当することを誓約する書面。 -/
  | «誓約する書面»
  /-- 第二号: 定款（これに準ずるものを含む。）。 -/
  | «定款»
  /-- 第二号: 法人の登記事項証明書（これに準ずるものを含む。）。 -/
  | «登記事項証明書»
  /-- 第三号: 業務規程。 -/
  | «業務規程»
  /-- 第四号: 財産目録。 -/
  | «財産目録»
  /-- 第四号: 貸借対照表。 -/
  | «貸借対照表»
  /-- 第四号: 損益計算書又は収支計算書。 -/
  | «損益計算書又は収支計算書»
  /-- 第四号: 事業報告書。 -/
  | «事業報告書»
  deriving Repr, DecidableEq
attribute [provision "35_3_37/2/1", term "誓約する書面" en "written pledge"] «割賦販売法».«指定信用情報機関の指定申請書の添付書類».«誓約する書面»
attribute [provision "35_3_37/2/2", term "定款" en "articles of incorporation"] «割賦販売法».«指定信用情報機関の指定申請書の添付書類».«定款»
attribute [provision "35_3_37/2/2", term "法人の登記事項証明書" en "certificate of registered matters of the juridical person"] «割賦販売法».«指定信用情報機関の指定申請書の添付書類».«登記事項証明書»
attribute [provision "35_3_37/2/3", term "業務規程" en "operational rules"] «割賦販売法».«指定信用情報機関の指定申請書の添付書類».«業務規程»
attribute [provision "35_3_37/2/4", term "財産目録" en "inventory of assets"] «割賦販売法».«指定信用情報機関の指定申請書の添付書類».«財産目録»
attribute [provision "35_3_37/2/4", term "貸借対照表" en "balance sheet"] «割賦販売法».«指定信用情報機関の指定申請書の添付書類».«貸借対照表»
attribute [provision "35_3_37/2/4", term "損益計算書又は収支計算書" en "profit and loss statement or statement of income and expenditure"] «割賦販売法».«指定信用情報機関の指定申請書の添付書類».«損益計算書又は収支計算書»
attribute [provision "35_3_37/2/4", term "事業報告書" en "business report"] «割賦販売法».«指定信用情報機関の指定申請書の添付書類».«事業報告書»

/-- 第一項各号: 申請書に記載する事項（次の事項）の別。第三十五条の三の五十の変更の届出が、変更があつた事項として
問う。 -/
@[provision "35_3_37/1", term "次の事項" en "the following matters (which item)"]
inductive «第三十五条の三の三十七第一項各号に掲げる事項» where
  /-- 第一号: 商号又は名称。 -/
  | «商号又は名称»
  /-- 第二号: 主たる営業所又は事務所その他特定信用情報提供等業務を行う営業所又は事務所の名称及び所在地。 -/
  | «営業所又は事務所の名称及び所在地»
  /-- 第三号: 役員の氏名又は商号若しくは名称（役員ごと。その役員の氏名又は商号若しくは名称）。 -/
  | «役員の氏名又は商号若しくは名称» («役員» : Ref «民法».«人»)
  /-- 第四号: その業務（特定信用情報提供等業務及びこれに付随する業務以外の業務）の内容。 -/
  | «その業務の内容»
  deriving Repr, DecidableEq
attribute [provision "35_3_37/1/1", term "商号又は名称" en "trade name or name"] «割賦販売法».«第三十五条の三の三十七第一項各号に掲げる事項».«商号又は名称»
attribute [provision "35_3_37/1/2", term "主たる営業所又は事務所その他特定信用情報提供等業務を行う営業所又は事務所の名称及び所在地" en "names and locations of the principal business office or office and other business offices or offices conducting the specified credit information provision business"] «割賦販売法».«第三十五条の三の三十七第一項各号に掲げる事項».«営業所又は事務所の名称及び所在地»
attribute [provision "35_3_37/1/3", term "役員の氏名又は商号若しくは名称" en "names, trade names or names of the officers"] «割賦販売法».«第三十五条の三の三十七第一項各号に掲げる事項».«役員の氏名又は商号若しくは名称»
attribute [provision "35_3_37/1/4", term "その業務の内容" en "the content of that business"] «割賦販売法».«第三十五条の三の三十七第一項各号に掲げる事項».«その業務の内容»

/-- 第三十五条の三の三十六第一項の規定による指定の申請（申請書と添付書類）に関する事実（申請者ごと、申請ごと）。
前条の状況（申請をした者、申請者の役員、第四十八条の権限）を拡張する。 -/
@[provision "35_3_37", situation]
structure «第三十五条の三の三十七の事実» extends «第三十五条の三の三十六の事実» where
  /-- 第一項: その者が前条第一項の規定による指定を受けようとするか（申請者の意思であり入力。）。 -/
  «第三十五条の三の三十七_指定を受けようとする» : Ref «民法».«人» → Bool
  /-- 第一項第四号: その者が特定信用情報提供等業務及び特定信用情報提供等業務に付随する業務以外の業務を行うか。 -/
  «特定信用情報提供等業務及び付随する業務以外の業務を行う» : Ref «民法».«人» → Bool
  /-- 第一項: その申請の申請書を提出した先の行政機関。 -/
  «第三十五条の三の三十七_申請書を提出した先» : Ref «第三十五条の三の三十六第一項の指定の申請» → Ref «国家行政組織法».«行政機関»
  /-- 第一項各号: 申請書にその事項を記載したか（第三号は役員ごとに、その役員の氏名又は商号若しくは名称を記載したかを
  問う。）。 -/
  «第三十五条の三の三十七_記載した事項» :
    Ref «第三十五条の三の三十六第一項の指定の申請» → «第三十五条の三の三十七第一項各号に掲げる事項» → Bool
  /-- 第二項: 申請書に書面で添付した書類。 -/
  «第三十五条の三の三十七_添付した書類» : Ref «第三十五条の三の三十六第一項の指定の申請» → List «指定信用情報機関の指定申請書の添付書類»
  /-- 第二項第五号: 経済産業省令で定める書類を添付したか（委任事項）。 -/
  «第三十五条の三の三十七_経済産業省令で定める書類を添付した» : Ref «第三十五条の三の三十六第一項の指定の申請» → Bool
  /-- 第三項: 電磁的記録で作られている書類。 -/
  «第三十五条の三の三十七_電磁的記録で作られている書類» : Ref «第三十五条の三の三十六第一項の指定の申請» → List «指定信用情報機関の指定申請書の添付書類»
  /-- 第三項: 書面に代えて電磁的記録を添付した書類。 -/
  «第三十五条の三の三十七_電磁的記録を添付した書類» : Ref «第三十五条の三の三十六第一項の指定の申請» → List «指定信用情報機関の指定申請書の添付書類»
  /-- 第三項括弧書: 添付した電磁的記録が経済産業省令で定めるものであるか（委任事項。電磁的記録を添付した
  場合に限つて問う。）。 -/
  «第三十五条の三の三十七_添付した電磁的記録が経済産業省令で定めるものである» : Ref «第三十五条の三の三十六第一項の指定の申請» → Bool
attribute [provision "35_3_37/1", term "前条第一項の規定による指定を受けようとする" en "seeks the designation under paragraph 1 of the preceding article"] «割賦販売法».«第三十五条の三の三十七の事実».«第三十五条の三の三十七_指定を受けようとする»
attribute [provision "35_3_37/1/4", term "特定信用情報提供等業務及び特定信用情報提供等業務に付随する業務以外の業務を行う" en "conducts business other than the specified credit information provision business and business incidental to it"] «割賦販売法».«第三十五条の三の三十七の事実».«特定信用情報提供等業務及び付随する業務以外の業務を行う»
attribute [provision "35_3_37/1", term "経済産業大臣に提出" en "submission to the Minister of Economy, Trade and Industry"] «割賦販売法».«第三十五条の三の三十七の事実».«第三十五条の三の三十七_申請書を提出した先»
attribute [provision "35_3_37/1", term "次の事項を記載した" en "stated the following matters (whether the application states the matter)"] «割賦販売法».«第三十五条の三の三十七の事実».«第三十五条の三の三十七_記載した事項»
attribute [provision "35_3_37/2", term "添付" en "attachment"] «割賦販売法».«第三十五条の三の三十七の事実».«第三十五条の三の三十七_添付した書類»
attribute [provision "35_3_37/2/5", term "経済産業省令で定める書類" en "documents specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"] «割賦販売法».«第三十五条の三の三十七の事実».«第三十五条の三の三十七_経済産業省令で定める書類を添付した»
attribute [provision "35_3_37/3", term "電磁的記録で作られている" en "made in an electronic or magnetic record"] «割賦販売法».«第三十五条の三の三十七の事実».«第三十五条の三の三十七_電磁的記録で作られている書類»
attribute [provision "35_3_37/3", term "書面に代えて電磁的記録（経済産業省令で定めるものに限る。）を添付" en "attaching an electronic or magnetic record (limited to one specified by METI Order) in lieu of a paper document"] «割賦販売法».«第三十五条の三の三十七の事実».«第三十五条の三の三十七_電磁的記録を添付した書類»
attribute [provision "35_3_37/3", term "経済産業省令で定めるもの" en "one specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"] «割賦販売法».«第三十五条の三の三十七の事実».«第三十五条の三の三十七_添付した電磁的記録が経済産業省令で定めるものである»

namespace «第三十五条の三の三十七»

/-! ## 第一項 -/

/-- 第一項: 前条第一項の規定による指定を受けようとする者である（申請者の意思であり入力。）。 -/
@[provision "35_3_37/1", term "前条第一項の規定による指定を受けようとする者" en "person seeking the designation under paragraph 1 of the preceding article"]
def «前条第一項の規定による指定を受けようとする者» (w : «第三十五条の三の三十七の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«第三十五条の三の三十七_指定を受けようとする» «申請者» = true

instance (w : «第三十五条の三の三十七の事実») (p : Ref «民法».«人») :
    Decidable («前条第一項の規定による指定を受けようとする者» w p) := by
  unfold «前条第一項の規定による指定を受けようとする者»; infer_instance

/-- 第一項: 申請書を経済産業大臣（前条第一項の指定の権限を第四十八条により行使する行政機関）に提出した。 -/
@[provision "35_3_37/1", term "申請書を経済産業大臣に提出"
    en "submitting the application to the Minister of Economy, Trade and Industry"]
def «申請書を経済産業大臣に提出した» (w : «第三十五条の三の三十七の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») : Prop :=
  «第三十五条の三の三十六_指定の申請をした» w.«to第三十五条の三の三十六の事実» «申請者» «申請» ∧
  w.«第三十五条の三の三十七_申請書を提出した先» «申請» =
    «第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十五条の三の三十六第一項の指定の権限» «申請者»

instance (w : «第三十五条の三の三十七の事実») (p : Ref «民法».«人») (a : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Decidable («申請書を経済産業大臣に提出した» w p a) := by
  unfold «申請書を経済産業大臣に提出した»; infer_instance

/-- 第一項第四号: 特定信用情報提供等業務及び特定信用情報提供等業務に付随する業務以外の業務を行うときは、
その業務の内容。 -/
@[provision "35_3_37/1/4", term "特定信用情報提供等業務及び特定信用情報提供等業務に付随する業務以外の業務を行うときは、その業務の内容"
    en "where the applicant conducts business other than the specified credit information provision business and business incidental to it, the content of that business"]
def «第四号» (w : «第三十五条の三の三十七の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») : Prop :=
  w.«特定信用情報提供等業務及び付随する業務以外の業務を行う» «申請者» = true →
    w.«第三十五条の三の三十七_記載した事項» «申請» .«その業務の内容» = true

instance (w : «第三十五条の三の三十七の事実») (p : Ref «民法».«人») (a : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Decidable («第四号» w p a) := by
  unfold «第四号»; infer_instance

/-- 第一項各号: 申請書に次の事項がすべて記載されている（第三号は、この状況の人のうち申請者の役員（前条第一項第四号
括弧書）である者すべてについて、その氏名又は商号若しくは名称を記載した。）。 -/
@[provision "35_3_37/1", term "次の事項を記載した" en "stating the following matters"]
def «記載事項を満たす» (w : «第三十五条の三の三十七の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») : Prop :=
  w.«第三十五条の三の三十七_記載した事項» «申請» .«商号又は名称» = true ∧
  w.«第三十五条の三の三十七_記載した事項» «申請» .«営業所又は事務所の名称及び所在地» = true ∧
  (∀ r ∈ w.«この状況の人», «第三十五条の三の三十六の役員» w.«to人の事実» «申請者» r →
    w.«第三十五条の三の三十七_記載した事項» «申請» (.«役員の氏名又は商号若しくは名称» r) = true) ∧
  «第四号» w «申請者» «申請»

instance (w : «第三十五条の三の三十七の事実») (p : Ref «民法».«人») (a : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Decidable («記載事項を満たす» w p a) := by
  unfold «記載事項を満たす»; infer_instance

/-- 第一項: 前条第一項の規定による指定を受けようとする者は、次の事項を記載した申請書を経済産業大臣に
提出しなければならない。期限の定めはなく、指定を受けようとする間継続する。その者が、指定の権限を行使する
行政機関（第四十八条）に対して負う。 -/
@[provision "35_3_37/1", term "前条第一項の規定による指定を受けようとする者は、次の事項を記載した申請書を経済産業大臣に提出しなければならない"
    en "a person who seeks the designation under paragraph 1 of the preceding article shall submit to the Minister of Economy, Trade and Industry an application stating the following matters"]
def «申請書提出義務» (w : «第三十五条の三の三十七の事実») («申請者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «前条第一項の規定による指定を受けようとする者» w «申請者» then
    some { obligor := .person «申請者»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の三の三十六第一項の指定の権限» «申請者»)
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: その申請により、記載事項をすべて記載した申請書を経済産業大臣（指定の権限を行使する
行政機関）に提出した。 -/
@[provision "35_3_37/1"]
def «申請書提出義務を満たす» (w : «第三十五条の三の三十七の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») : Prop :=
  ∀ _d ∈ («申請書提出義務» w «申請者»).toList,
    «申請書を経済産業大臣に提出した» w «申請者» «申請» ∧ «記載事項を満たす» w «申請者» «申請»

instance (w : «第三十五条の三の三十七の事実») (p : Ref «民法».«人») (a : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Decidable («申請書提出義務を満たす» w p a) := by
  unfold «申請書提出義務を満たす»; infer_instance

/-! ## 第二項・第三項 -/

/-- 第二項第五号: 前各号に掲げるもののほか、経済産業省令で定める書類（委任事項）。 -/
@[provision "35_3_37/2/5", term "前各号に掲げるもののほか、経済産業省令で定める書類"
    en "in addition to what is listed in the preceding items, documents specified by Order of the Ministry of Economy, Trade and Industry"
    status "delegated"]
def «第二項第五号» (w : «第三十五条の三の三十七の事実») («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Prop :=
  w.«第三十五条の三の三十七_経済産業省令で定める書類を添付した» «申請» = true

instance (w : «第三十五条の三の三十七の事実») (a : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Decidable («第二項第五号» w a) := by
  unfold «第二項第五号»; infer_instance

/-- 第三項括弧書: 電磁的記録（経済産業省令で定めるものに限る。）（委任事項）。 -/
@[provision "35_3_37/3", term "電磁的記録（経済産業省令で定めるものに限る。）"
    en "electronic or magnetic record (limited to one specified by Order of the Ministry of Economy, Trade and Industry)"
    status "delegated"]
def «経済産業省令で定める電磁的記録» (w : «第三十五条の三の三十七の事実»)
    («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») : Prop :=
  w.«第三十五条の三の三十七_添付した電磁的記録が経済産業省令で定めるものである» «申請» = true

instance (w : «第三十五条の三の三十七の事実») (a : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Decidable («経済産業省令で定める電磁的記録» w a) := by
  unfold «経済産業省令で定める電磁的記録»; infer_instance

/-- 第三項: 定款、財産目録、貸借対照表、損益計算書若しくは収支計算書又は事業報告書が電磁的記録で作られている
ときは、書面に代えて電磁的記録（経済産業省令で定めるものに限る。）を添付した。その書類を電磁的記録で添付した。 -/
@[provision "35_3_37/3", term "定款、財産目録、貸借対照表、損益計算書若しくは収支計算書又は事業報告書が電磁的記録で作られているときは、書面に代えて電磁的記録（経済産業省令で定めるものに限る。）を添付"
    en "where the articles of incorporation, inventory of assets, balance sheet, profit and loss statement or statement of income and expenditure, or business report are made in an electronic or magnetic record, attaching an electronic or magnetic record (limited to one specified by METI Order) in lieu of a paper document"]
def «書面に代えて電磁的記録を添付した» (w : «第三十五条の三の三十七の事実»)
    («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») (k : «指定信用情報機関の指定申請書の添付書類») : Prop :=
  k ∈ [.«定款», .«財産目録», .«貸借対照表», .«損益計算書又は収支計算書», .«事業報告書»] ∧
  k ∈ w.«第三十五条の三の三十七_電磁的記録で作られている書類» «申請» ∧
  k ∈ w.«第三十五条の三の三十七_電磁的記録を添付した書類» «申請» ∧
  «経済産業省令で定める電磁的記録» w «申請»

instance (w : «第三十五条の三の三十七の事実») (a : Ref «第三十五条の三の三十六第一項の指定の申請»)
    (k : «指定信用情報機関の指定申請書の添付書類») :
    Decidable («書面に代えて電磁的記録を添付した» w a k) := by
  unfold «書面に代えて電磁的記録を添付した»; infer_instance

/-- 第二項・第三項: 一の書類を添付した（書面で、又は前項の場合において第三項により書面に代えて電磁的記録で）。 -/
@[provision "35_3_37/3", term "前項の場合において、定款、財産目録、貸借対照表、損益計算書若しくは収支計算書又は事業報告書が電磁的記録で作られているときは、書面に代えて電磁的記録（経済産業省令で定めるものに限る。）を添付することができる"
    en "in the case of the preceding paragraph, where the articles of incorporation, inventory of assets, balance sheet, profit and loss statement or statement of income and expenditure, or business report are made in an electronic or magnetic record, an electronic or magnetic record (limited to one specified by METI Order) may be attached in lieu of a paper document"]
def «書類を添付した» (w : «第三十五条の三の三十七の事実») («申請» : Ref «第三十五条の三の三十六第一項の指定の申請»)
    (k : «指定信用情報機関の指定申請書の添付書類») : Prop :=
  k ∈ w.«第三十五条の三の三十七_添付した書類» «申請» ∨ «書面に代えて電磁的記録を添付した» w «申請» k

instance (w : «第三十五条の三の三十七の事実») (a : Ref «第三十五条の三の三十六第一項の指定の申請»)
    (k : «指定信用情報機関の指定申請書の添付書類») :
    Decidable («書類を添付した» w a k) := by
  unfold «書類を添付した»; infer_instance

/-- 第二項第一号: 前条第一項第三号及び第四号に掲げる要件に該当することを誓約する書面。 -/
@[provision "35_3_37/2/1", term "前条第一項第三号及び第四号に掲げる要件に該当することを誓約する書面"
    en "a written pledge that the applicant meets the requirements in items 3 and 4 of paragraph 1 of the preceding article"]
def «第二項第一号» (w : «第三十五条の三の三十七の事実») («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Prop :=
  «書類を添付した» w «申請» .«誓約する書面»

instance (w : «第三十五条の三の三十七の事実») (a : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Decidable («第二項第一号» w a) := by
  unfold «第二項第一号»; infer_instance

/-- 第二項第二号: 定款及び法人の登記事項証明書（これらに準ずるものを含む。）。 -/
@[provision "35_3_37/2/2", term "定款及び法人の登記事項証明書（これらに準ずるものを含む。）"
    en "articles of incorporation and certificate of registered matters of the juridical person (including what is equivalent to them)"]
def «第二項第二号» (w : «第三十五条の三の三十七の事実») («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Prop :=
  «書類を添付した» w «申請» .«定款» ∧ «書類を添付した» w «申請» .«登記事項証明書»

instance (w : «第三十五条の三の三十七の事実») (a : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Decidable («第二項第二号» w a) := by
  unfold «第二項第二号»; infer_instance

/-- 第二項第四号: 財産目録、貸借対照表及び損益計算書又は収支計算書並びに事業報告書。 -/
@[provision "35_3_37/2/4", term "財産目録、貸借対照表及び損益計算書又は収支計算書並びに事業報告書"
    en "inventory of assets, balance sheet and profit and loss statement or statement of income and expenditure, and business report"]
def «第二項第四号» (w : «第三十五条の三の三十七の事実») («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Prop :=
  «書類を添付した» w «申請» .«財産目録» ∧ «書類を添付した» w «申請» .«貸借対照表» ∧
  «書類を添付した» w «申請» .«損益計算書又は収支計算書» ∧ «書類を添付した» w «申請» .«事業報告書»

instance (w : «第三十五条の三の三十七の事実») (a : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Decidable («第二項第四号» w a) := by
  unfold «第二項第四号»; infer_instance

/-- 第二項各号: 次に掲げる書類（第三号の業務規程を含む。）がすべて添付されている。 -/
@[provision "35_3_37/2", term "次に掲げる書類を添付" en "attaching the following documents"]
def «添付書類を満たす» (w : «第三十五条の三の三十七の事実») («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Prop :=
  «第二項第一号» w «申請» ∧ «第二項第二号» w «申請» ∧ «書類を添付した» w «申請» .«業務規程» ∧
    «第二項第四号» w «申請» ∧ «第二項第五号» w «申請»

instance (w : «第三十五条の三の三十七の事実») (a : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Decidable («添付書類を満たす» w a) := by
  unfold «添付書類を満たす»; infer_instance

/-- 第二項: 前項の申請書には、次に掲げる書類を添付しなければならない。義務者は申請書を提出する指定を
受けようとする者（その申請をした者）であり、指定の権限を行使する行政機関（第四十八条）に対して負う。期限の
定めはなく、申請書の提出に伴い継続する。 -/
@[provision "35_3_37/2", term "前項の申請書には、次に掲げる書類を添付しなければならない"
    en "the application under the preceding paragraph shall be accompanied by the following documents"]
def «添付義務» (w : «第三十五条の三の三十七の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «前条第一項の規定による指定を受けようとする者» w «申請者» ∧
      «第三十五条の三の三十六_指定の申請をした» w.«to第三十五条の三の三十六の事実» «申請者» «申請» then
    some { obligor := .person «申請者»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の三の三十六第一項の指定の権限» «申請者»)
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 必要な書類がすべて添付されている。 -/
@[provision "35_3_37/2"]
def «添付義務を満たす» (w : «第三十五条の三の三十七の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第三十五条の三の三十六第一項の指定の申請») : Prop :=
  ∀ _d ∈ («添付義務» w «申請者» «申請»).toList, «添付書類を満たす» w «申請»

instance (w : «第三十五条の三の三十七の事実») (p : Ref «民法».«人») (a : Ref «第三十五条の三の三十六第一項の指定の申請») :
    Decidable («添付義務を満たす» w p a) := by
  unfold «添付義務を満たす»; infer_instance

end «第三十五条の三の三十七»

end «割賦販売法»
