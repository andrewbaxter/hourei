import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の三十七（許可の申請）

第五十二条の三十六第一項の銀行代理業の許可を受けようとする者（申請者）が内閣総理大臣に提出する
申請書の記載事項（第一項）及び添付書類（第二項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 申請者は `Ref «民法».«人»` であり、申請者が法人であるかは `«民法».«人の事実»` の `«人としての事実»` により
  `«民法».«法人»` で判断する。
* 申請書は実体（`«銀行代理業の許可申請書»`）であり、記載事項・添付書類はその申請書についての事実として問う。
  申請者が内閣総理大臣に提出した申請書は、申請者についての事実（すべてを挙げる。）である。旧符号化では
  申請者と申請書を一つの記録にしていた。
* 第五十二条の三十六第一項の許可を受けようとすることは申請者の意思であり、同項を名指す一つの入力とする
  （同条は許可を受けた者を定めるが、受けようとすることは定めない。）。他に業務を営むかも申請者についての
  事実である。
* 提出・添付の義務には期限の定めがないので、許可を受けようとする間継続する義務（`.continuing`）とし、
  その履行は、記載事項をすべて記載し（添付書類をすべて添付し）た申請書を提出したことで判断する。義務は
  申請者が、申請を受ける行政機関（第五十九条により、第五十二条の三十六第一項の許可の権限を行う行政機関）
  に対して負う。その権限は第五十二条の三十六の名で名指す（`named% "銀行法第五十二条の三十六第一項の許可"`。
  同条の移行で同じ名の定数を置けば同じ実体である。）。
* 第一項各号に掲げる事項は列挙（`«第五十二条の三十七第一項各号に掲げる事項»`）とし、各号の記載は申請書について
  の事実とする（第二号・第五号は条件があるので、その条件と記載を組み合わせる定義を置く。）。
* 「内閣府令で定める事項」「内閣府令で定めるもの」「内閣府令で定める書類」（第一項第六号、
  第二項第二号・第三号）は銀行法施行規則への委任事項であり、`status "delegated"` の入力とする。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十二条の三十七 -/

/-- 第一項: 銀行代理業の許可の一の申請書。 -/
@[provision "52_37/1", term "申請書" en "application (for bank agency permission)", entity]
structure «銀行代理業の許可申請書» where
  deriving Repr, DecidableEq

/-- 第一項各号: 申請書に記載する事項（次に掲げる事項）の別。第五十二条の三十九第一項の変更の届出が、変更した
事項として問う。 -/
@[provision "52_37/1", term "次に掲げる事項" en "the following matters"]
inductive «第五十二条の三十七第一項各号に掲げる事項» where
  /-- 第一号: 商号、名称又は氏名。 -/
  | «第一号_商号名称又は氏名»
  /-- 第二号: 法人であるときは、その役員の氏名。 -/
  | «第二号_役員の氏名»
  /-- 第三号: 銀行代理業を営む営業所又は事務所の名称及び所在地。 -/
  | «第三号_営業所又は事務所の名称及び所在地»
  /-- 第四号: 所属銀行の商号。 -/
  | «第四号_所属銀行の商号»
  /-- 第五号: 他に業務を営むときは、その業務の種類。 -/
  | «第五号_他に営む業務の種類»
  /-- 第六号: その他内閣府令で定める事項。 -/
  | «第六号_内閣府令で定める事項»
  deriving Repr, DecidableEq
attribute [provision "52_37/1/1", term "商号、名称又は氏名" en "trade name, name or personal name"] «銀行法».«第五十二条の三十七第一項各号に掲げる事項».«第一号_商号名称又は氏名»
attribute [provision "52_37/1/2", term "その役員の氏名" en "names of its officers"] «銀行法».«第五十二条の三十七第一項各号に掲げる事項».«第二号_役員の氏名»
attribute [provision "52_37/1/3", term "銀行代理業を営む営業所又は事務所の名称及び所在地" en "names and locations of the business offices where it conducts bank agency services"] «銀行法».«第五十二条の三十七第一項各号に掲げる事項».«第三号_営業所又は事務所の名称及び所在地»
attribute [provision "52_37/1/4", term "所属銀行の商号" en "trade name of the principal bank"] «銀行法».«第五十二条の三十七第一項各号に掲げる事項».«第四号_所属銀行の商号»
attribute [provision "52_37/1/5", term "その業務の種類" en "type of that other business"] «銀行法».«第五十二条の三十七第一項各号に掲げる事項».«第五号_他に営む業務の種類»
attribute [provision "52_37/1/6", term "その他内閣府令で定める事項" en "other matters specified by Cabinet Office Order"] «銀行法».«第五十二条の三十七第一項各号に掲げる事項».«第六号_内閣府令で定める事項»

/-- 銀行代理業の許可の申請（申請者の意思、提出した申請書、申請書の記載及び添付書類）に関する事実。 -/
@[provision "52_37", situation]
structure «銀行代理業の許可申請の事実» extends «民法».«人の事実», «権限の委任の事実» where
  /-- 第一項: その者が第五十二条の三十六第一項の許可を受けようとするか（その者の意思であり入力。同条は
  許可を受けた者を定めるが、受けようとすることは定めない。）。 -/
  «第五十二条の三十六第一項の許可を受けようとする» : Ref «民法».«人» → Bool
  /-- 第一項: その者が内閣総理大臣に提出した許可申請書（すべてを挙げる。）。 -/
  «内閣総理大臣に提出した許可申請書» : Ref «民法».«人» → List (Ref «銀行代理業の許可申請書»)
  /-- 第一項第五号: その者が銀行代理業のほかに業務を営むか。 -/
  «銀行代理業のほかに業務を営む» : Ref «民法».«人» → Bool
  /-- 第一項各号: その申請書にその事項を記載したか（第二号は法人である場合に、第五号は他に業務を営む場合に限つて
  問う。第六号は委任事項。）。 -/
  «許可申請書に記載した事項» : Ref «銀行代理業の許可申請書» → «第五十二条の三十七第一項各号に掲げる事項» → Bool
  /-- 第二項第一号: 法人であるときは、定款及び登記事項証明書（これらに準ずるものを含む。）の添付。法人である
  場合に限つて問う。 -/
  «許可申請書に定款及び登記事項証明書を添付» : Ref «銀行代理業の許可申請書» → Bool
  /-- 第二項第二号: 銀行代理業の業務の内容及び方法として内閣府令で定めるものを記載した書類の添付
  （委任事項）。 -/
  «許可申請書に銀行代理業の業務の内容及び方法を記載した書類を添付» : Ref «銀行代理業の許可申請書» → Bool
  /-- 第二項第三号: その他内閣府令で定める書類の添付（委任事項）。 -/
  «許可申請書に内閣府令で定める書類を添付» : Ref «銀行代理業の許可申請書» → Bool
attribute [provision "52_37/1", term "前条第一項の許可を受けようとする" en "seeks the permission under paragraph (1) of the preceding Article"] «銀行法».«銀行代理業の許可申請の事実».«第五十二条の三十六第一項の許可を受けようとする»
attribute [provision "52_37/1", term "申請書を内閣総理大臣に提出し" en "submits the application to the Prime Minister (the applications submitted)"] «銀行法».«銀行代理業の許可申請の事実».«内閣総理大臣に提出した許可申請書»
attribute [provision "52_37/1/5", term "他に業務を営む" en "conducts other business"] «銀行法».«銀行代理業の許可申請の事実».«銀行代理業のほかに業務を営む»
attribute [provision "52_37/1", term "次に掲げる事項を記載した" en "stated the following matters (whether the application states the matter)"] «銀行法».«銀行代理業の許可申請の事実».«許可申請書に記載した事項»
attribute [provision "52_37/2/1", term "定款及び登記事項証明書（これらに準ずるものを含む。）" en "articles of incorporation and certificate of registered matters (including equivalents) (attached)"] «銀行法».«銀行代理業の許可申請の事実».«許可申請書に定款及び登記事項証明書を添付»
attribute [provision "52_37/2/2", term "銀行代理業の業務の内容及び方法として内閣府令で定めるものを記載した書類" en "document stating the content and methods of bank agency business specified by Cabinet Office Order (attached)" status "delegated"] «銀行法».«銀行代理業の許可申請の事実».«許可申請書に銀行代理業の業務の内容及び方法を記載した書類を添付»
attribute [provision "52_37/2/3", term "その他内閣府令で定める書類" en "other documents specified by Cabinet Office Order (attached)" status "delegated"] «銀行法».«銀行代理業の許可申請の事実».«許可申請書に内閣府令で定める書類を添付»

/-- 第一項: 申請書の提出を受ける権限（第五十二条の三十六第一項の許可の権限。第五十九条により、その権限を行う
行政機関が申請を受ける。）。 -/
@[provision "52_37/1", term "許可"
    en "authority to grant bank agency permission (receiving the application)"]
def «第五十二条の三十七_許可の申請を受ける権限» : Ref «権限» := named% "銀行法第五十二条の三十六第一項の許可"

/-- 第一項: 前条（第五十二条の三十六）第一項の許可を受けようとする者（「申請者」）である（受けようとする
ことは申請者の意思であり、入力とする。）。 -/
@[provision "52_37/1", term "前条第一項の許可を受けようとする者（次条第一項及び第五十二条の四十二第四項において「申請者」という"
    en "a person who seeks the permission under paragraph (1) of the preceding Article (\"applicant\" in the next Article (1) and Article 52-42(4))"]
def «第五十二条の三十六第一項の許可を受けようとする者» (w : «銀行代理業の許可申請の事実»)
    («申請者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の三十六第一項の許可を受けようとする» «申請者» = true

instance (w : «銀行代理業の許可申請の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の三十六第一項の許可を受けようとする者» w p) := by
  unfold «第五十二条の三十六第一項の許可を受けようとする者»; infer_instance

/-- 第一項第二号: 法人であるときは、その役員の氏名。 -/
@[provision "52_37/1/2", term "法人であるときは、その役員の氏名" en "if a juridical person, the names of its officers"]
def «許可申請書第二号_役員の氏名» (w : «銀行代理業の許可申請の事実») («申請者» : Ref «民法».«人»)
    («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») → w.«許可申請書に記載した事項» «申請書» .«第二号_役員の氏名» = true

instance (w : «銀行代理業の許可申請の事実») (p : Ref «民法».«人») (a : Ref «銀行代理業の許可申請書») :
    Decidable («許可申請書第二号_役員の氏名» w p a) := by
  unfold «許可申請書第二号_役員の氏名»; infer_instance

/-- 第一項第五号: 他に業務を営むときは、その業務の種類。 -/
@[provision "52_37/1/5", term "他に業務を営むときは、その業務の種類" en "if it conducts other business, the type of that business"]
def «許可申請書第五号_他に営む業務の種類» (w : «銀行代理業の許可申請の事実») («申請者» : Ref «民法».«人»)
    («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  w.«銀行代理業のほかに業務を営む» «申請者» = true → w.«許可申請書に記載した事項» «申請書» .«第五号_他に営む業務の種類» = true

instance (w : «銀行代理業の許可申請の事実») (p : Ref «民法».«人») (a : Ref «銀行代理業の許可申請書») :
    Decidable («許可申請書第五号_他に営む業務の種類» w p a) := by
  unfold «許可申請書第五号_他に営む業務の種類»; infer_instance

/-- 第一項各号: 申請者の申請書に次に掲げる事項がすべて記載されている。 -/
@[provision "52_37/1", term "次に掲げる事項を記載した" en "stating the following matters"]
def «許可申請書の記載事項を満たす» (w : «銀行代理業の許可申請の事実») («申請者» : Ref «民法».«人»)
    («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  w.«許可申請書に記載した事項» «申請書» .«第一号_商号名称又は氏名» = true ∧ «許可申請書第二号_役員の氏名» w «申請者» «申請書» ∧
  w.«許可申請書に記載した事項» «申請書» .«第三号_営業所又は事務所の名称及び所在地» = true ∧
  w.«許可申請書に記載した事項» «申請書» .«第四号_所属銀行の商号» = true ∧
  «許可申請書第五号_他に営む業務の種類» w «申請者» «申請書» ∧ w.«許可申請書に記載した事項» «申請書» .«第六号_内閣府令で定める事項» = true

instance (w : «銀行代理業の許可申請の事実») (p : Ref «民法».«人») (a : Ref «銀行代理業の許可申請書») :
    Decidable («許可申請書の記載事項を満たす» w p a) := by
  unfold «許可申請書の記載事項を満たす»; infer_instance

/-- 第一項: 前条第一項の許可を受けようとする者は、次に掲げる事項を記載した申請書を内閣総理大臣に
提出しなければならない。期限の定めはなく、許可を受けようとする間継続する（申請を受ける行政機関に対して
負う。）。 -/
@[provision "52_37/1", term "前条第一項の許可を受けようとする者（次条第一項及び第五十二条の四十二第四項において「申請者」という。）は、次に掲げる事項を記載した申請書を内閣総理大臣に提出しなければならない"
    en "an applicant must submit to the Prime Minister an application stating the following matters"]
def «許可申請書提出義務» (w : «銀行代理業の許可申請の事実») («申請者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の三十六第一項の許可を受けようとする者» w «申請者» then
    some { obligor := .person «申請者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の三十七_許可の申請を受ける権限» «申請者»)
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 記載事項をすべて記載した申請書を内閣総理大臣に提出した。 -/
@[provision "52_37/1"]
def «許可申請書提出義務を満たす» (w : «銀行代理業の許可申請の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («許可申請書提出義務» w «申請者»).toList,
    ∃ a ∈ w.«内閣総理大臣に提出した許可申請書» «申請者», «許可申請書の記載事項を満たす» w «申請者» a

instance (w : «銀行代理業の許可申請の事実») (p : Ref «民法».«人») : Decidable («許可申請書提出義務を満たす» w p) := by
  unfold «許可申請書提出義務を満たす»; infer_instance

/-- 第二項第一号: 法人であるときは、定款及び登記事項証明書（これらに準ずるものを含む。）。 -/
@[provision "52_37/2/1", term "法人であるときは、定款及び登記事項証明書（これらに準ずるものを含む。）"
    en "if a juridical person, its articles of incorporation and certificate of registered matters (including equivalents)"]
def «許可申請書添付第一号_定款及び登記事項証明書» (w : «銀行代理業の許可申請の事実») («申請者» : Ref «民法».«人»)
    («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  «民法».«法人» (w.«人としての事実» «申請者») → w.«許可申請書に定款及び登記事項証明書を添付» «申請書» = true

instance (w : «銀行代理業の許可申請の事実») (p : Ref «民法».«人») (a : Ref «銀行代理業の許可申請書») :
    Decidable («許可申請書添付第一号_定款及び登記事項証明書» w p a) := by
  unfold «許可申請書添付第一号_定款及び登記事項証明書»; infer_instance

/-- 第二項第二号: 銀行代理業の業務の内容及び方法として内閣府令で定めるものを記載した書類
（委任事項であり入力）。 -/
@[provision "52_37/2/2", term "銀行代理業の業務の内容及び方法として内閣府令で定めるものを記載した書類"
    en "a document stating the content and methods of bank agency business specified by Cabinet Office Order"
    status "delegated"]
def «許可申請書添付第二号_業務の内容及び方法» (w : «銀行代理業の許可申請の事実»)
    («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  w.«許可申請書に銀行代理業の業務の内容及び方法を記載した書類を添付» «申請書» = true

instance (w : «銀行代理業の許可申請の事実») (a : Ref «銀行代理業の許可申請書») :
    Decidable («許可申請書添付第二号_業務の内容及び方法» w a) := by
  unfold «許可申請書添付第二号_業務の内容及び方法»; infer_instance

/-- 第二項第三号: その他内閣府令で定める書類（委任事項であり入力）。 -/
@[provision "52_37/2/3", term "その他内閣府令で定める書類"
    en "other documents specified by Cabinet Office Order"
    status "delegated"]
def «許可申請書添付第三号_内閣府令で定める書類» (w : «銀行代理業の許可申請の事実»)
    («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  w.«許可申請書に内閣府令で定める書類を添付» «申請書» = true

instance (w : «銀行代理業の許可申請の事実») (a : Ref «銀行代理業の許可申請書») :
    Decidable («許可申請書添付第三号_内閣府令で定める書類» w a) := by
  unfold «許可申請書添付第三号_内閣府令で定める書類»; infer_instance

/-- 第二項各号: 申請者の申請書に次に掲げる書類がすべて添付されている。 -/
@[provision "52_37/2", term "次に掲げる書類を添付" en "attaching the following documents"]
def «許可申請書の添付書類を満たす» (w : «銀行代理業の許可申請の事実») («申請者» : Ref «民法».«人»)
    («申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  «許可申請書添付第一号_定款及び登記事項証明書» w «申請者» «申請書» ∧
  «許可申請書添付第二号_業務の内容及び方法» w «申請書» ∧
  «許可申請書添付第三号_内閣府令で定める書類» w «申請書»

instance (w : «銀行代理業の許可申請の事実») (p : Ref «民法».«人») (a : Ref «銀行代理業の許可申請書») :
    Decidable («許可申請書の添付書類を満たす» w p a) := by
  unfold «許可申請書の添付書類を満たす»; infer_instance

/-- 第二項: 前項の申請書には、次に掲げる書類を添付しなければならない。期限の定めはなく、申請書の
提出に伴い継続する（申請を受ける行政機関に対して負う。）。 -/
@[provision "52_37/2", term "前項の申請書には、次に掲げる書類を添付しなければならない"
    en "the following documents must be attached to the application under the preceding paragraph"]
def «許可申請書添付義務» (w : «銀行代理業の許可申請の事実») («申請者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の三十六第一項の許可を受けようとする者» w «申請者» then
    some { obligor := .person «申請者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の三十七_許可の申請を受ける権限» «申請者»)
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 必要な添付書類をすべて添付した申請書を提出した。 -/
@[provision "52_37/2"]
def «許可申請書添付義務を満たす» (w : «銀行代理業の許可申請の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («許可申請書添付義務» w «申請者»).toList,
    ∃ a ∈ w.«内閣総理大臣に提出した許可申請書» «申請者», «許可申請書の添付書類を満たす» w «申請者» a

instance (w : «銀行代理業の許可申請の事実») (p : Ref «民法».«人») : Decidable («許可申請書添付義務を満たす» w p) := by
  unfold «許可申請書添付義務を満たす»; infer_instance

end «銀行法»
