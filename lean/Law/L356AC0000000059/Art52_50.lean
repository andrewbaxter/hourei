import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の五十（銀行代理業に関する報告書）

第一項（銀行代理業者の、事業年度ごとの銀行代理業に関する報告書の作成・提出義務）と第二項（内閣総理大臣の、
報告書のうち顧客の秘密を害するおそれのある事項等を除いた部分を公衆の縦覧に供する義務）を符号化する。

関係による符号化（`Horei.Relation`）:
* 銀行代理業者は `Ref «民法».«人»` であり、銀行代理業者であるかは第二条第十五項の `«銀行代理業者»`
  （`«銀行代理業の事実»`）で判断する。一の事業年度の銀行代理業に関する報告書は実体
  （`«銀行代理業に関する報告書»`）であり、規定は銀行代理業者とその報告書を受け取る。報告書に記載された
  一の事項も実体（`«銀行代理業に関する報告書の記載事項»`）であり、縦覧から除かれるか、縦覧に供されたかは
  その事項の事実である。
* 第一項の「内閣府令で定めるところにより」（施行規則。未符号化）は、報告書の提出期日と記載事項・様式の委任と
  して `status "delegated"` の入力とする。報告書の作成及び提出は一の行為として扱い、提出した日を問う。義務の
  期限は内閣府令で定める提出期日に対する `Deadline.onOrBefore` とし、報告書の提出を受ける権限
  （`«第五十二条の五十第一項の報告書の受理の権限»`）を第五十九条により行う行政機関に対して負う。
* 第二項の縦覧は、提出された報告書について、縦覧の権限（`«第五十二条の五十第二項の縦覧の権限»`）を第五十九条
  により行う行政機関が負い（公衆に対するもので、特定の者に対して負うものではない。）、期限の定めがないので
  `.continuing` とする。顧客の秘密を害するおそれのある事項か、当該銀行代理業者の業務の遂行上不当な不利益を
  与えるおそれのある事項か（いずれも判断を要する事項、`status "open"`）は事項の事実である。縦覧の方法・期間等の
  「内閣府令で定めるところにより」は `status "delegated"` の入力とする。
* 罰則（第六十三条等）は罰則の条で定められ、この条では義務の発生とその履行だけを判断する。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 銀行代理業者が一の事業年度について作成する一の銀行代理業に関する報告書。 -/
@[provision "52_50/1", term "銀行代理業に関する報告書" en "report on bank agency services", entity]
structure «銀行代理業に関する報告書» where
  deriving Repr, DecidableEq

/-- 第二項: 銀行代理業に関する報告書に記載された一の事項。 -/
@[provision "52_50/2", term "前項の銀行代理業に関する報告書のうち" en "matters in the report on bank agency services under the preceding paragraph", entity]
structure «銀行代理業に関する報告書の記載事項» where
  deriving Repr, DecidableEq

/-- 第五十二条の五十の判断に必要な、銀行代理業に関する報告書の作成・提出と縦覧に関する事実。 -/
@[provision "52_50", situation]
structure «第五十二条の五十の事実» extends «銀行代理業の事実», «権限の委任の事実» where
  /-- 第一項: その報告書について内閣府令で定める提出期日。 -/
  «内閣府令で定める提出期日» : Ref «銀行代理業に関する報告書» → Date
  /-- 第一項: その報告書が、内閣府令で定めるところ（記載事項・様式）により作成されているか。 -/
  «内閣府令で定めるところにより作成されている» : Ref «銀行代理業に関する報告書» → Bool
  /-- 第一項: その報告書を作成し内閣総理大臣に提出した日（提出していなければ none）。 -/
  «報告書を内閣総理大臣に提出した日» : Ref «銀行代理業に関する報告書» → Option Date
  /-- 第二項: その報告書に記載された事項（提出された場合に限り問う。）。 -/
  «報告書に記載された事項» : Ref «銀行代理業に関する報告書» → List (Ref «銀行代理業に関する報告書の記載事項»)
  /-- 第二項: 内閣総理大臣が、内閣府令で定めるところ（縦覧の方法・期間等）によりその報告書を縦覧に供したか。 -/
  «内閣府令で定めるところにより縦覧に供した» : Ref «銀行代理業に関する報告書» → Bool
  /-- 第二項: その事項が、顧客の秘密を害するおそれのある事項であるか（判断を要する事項）。 -/
  «顧客の秘密を害するおそれがある» : Ref «銀行代理業に関する報告書の記載事項» → Bool
  /-- 第二項: その事項が、当該銀行代理業者の業務の遂行上不当な不利益を与えるおそれのある事項であるか
  （判断を要する事項）。 -/
  «業務の遂行上不当な不利益を与えるおそれがある» : Ref «銀行代理業に関する報告書の記載事項» → Bool
  /-- 第二項: 内閣総理大臣が、その事項を公衆の縦覧に供したか。 -/
  «内閣総理大臣が公衆の縦覧に供した» : Ref «銀行代理業に関する報告書の記載事項» → Bool
attribute [provision "52_50/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (submission due date)"] «銀行法».«第五十二条の五十の事実».«内閣府令で定める提出期日»
attribute [provision "52_50/1", term "内閣府令で定めるところにより、銀行代理業に関する報告書を作成し" en "prepared the report on bank agency services as specified by Cabinet Office Order"] «銀行法».«第五十二条の五十の事実».«内閣府令で定めるところにより作成されている»
attribute [provision "52_50/1", term "内閣総理大臣に提出" en "date of submission to the Prime Minister"] «銀行法».«第五十二条の五十の事実».«報告書を内閣総理大臣に提出した日»
attribute [provision "52_50/2", term "前項の銀行代理業に関する報告書のうち" en "matters in the report on bank agency services under the preceding paragraph"] «銀行法».«第五十二条の五十の事実».«報告書に記載された事項»
attribute [provision "52_50/2", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (manner of public inspection)"] «銀行法».«第五十二条の五十の事実».«内閣府令で定めるところにより縦覧に供した»
attribute [provision "52_50/2", term "顧客の秘密を害するおそれのある事項" en "matters likely to harm customer confidentiality"] «銀行法».«第五十二条の五十の事実».«顧客の秘密を害するおそれがある»
attribute [provision "52_50/2", term "当該銀行代理業者の業務の遂行上不当な不利益を与えるおそれのある事項" en "matters likely to cause the bank agent undue disadvantage in its business"] «銀行法».«第五十二条の五十の事実».«業務の遂行上不当な不利益を与えるおそれがある»
attribute [provision "52_50/2", term "公衆の縦覧に供し" actor "内閣総理大臣" en "made available for public inspection by the Prime Minister"] «銀行法».«第五十二条の五十の事実».«内閣総理大臣が公衆の縦覧に供した»

/-! ## 権限 -/

/-- 第一項: 銀行代理業者から銀行代理業に関する報告書の提出を受ける権限。 -/
@[provision "52_50/1", term "内閣府令で定めるところにより、銀行代理業に関する報告書を作成し、内閣総理大臣に提出"
    en "authority to receive the report on bank agency services"]
def «第五十二条の五十第一項の報告書の受理の権限» : Ref «権限» :=
  named% "銀行法第五十二条の五十第一項の報告書の受理"

/-- 第二項: 銀行代理業に関する報告書を公衆の縦覧に供する権限。 -/
@[provision "52_50/2", term "前項の銀行代理業に関する報告書のうち、顧客の秘密を害するおそれのある事項又は当該銀行代理業者の業務の遂行上不当な不利益を与えるおそれのある事項を除き、公衆の縦覧に供し"
    en "authority to make the report on bank agency services available for public inspection"]
def «第五十二条の五十第二項の縦覧の権限» : Ref «権限» := named% "銀行法第五十二条の五十第二項の縦覧"

/-! ## 第一項 -/

/-- 第一項: 報告書の提出期日（内閣府令で定める）。 -/
@[provision "52_50/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (submission due date)" status "delegated"]
def «第五十二条の五十第一項の提出期日» (w : «第五十二条の五十の事実»)
    («報告書» : Ref «銀行代理業に関する報告書») : Date :=
  w.«内閣府令で定める提出期日» «報告書»

/-- 第一項: 報告書が内閣府令で定めるところにより作成されている（記載事項・様式は内閣府令で定める）。 -/
@[provision "52_50/1", term "内閣府令で定めるところにより、銀行代理業に関する報告書を作成し" en "prepare the report on bank agency services as specified by Cabinet Office Order" status "delegated"]
def «第五十二条の五十第一項_内閣府令で定めるところにより作成» (w : «第五十二条の五十の事実»)
    («報告書» : Ref «銀行代理業に関する報告書») : Prop :=
  w.«内閣府令で定めるところにより作成されている» «報告書» = true

instance (w : «第五十二条の五十の事実») (r : Ref «銀行代理業に関する報告書») :
    Decidable («第五十二条の五十第一項_内閣府令で定めるところにより作成» w r) := by
  unfold «第五十二条の五十第一項_内閣府令で定めるところにより作成»; infer_instance

/-- 第一項: 銀行代理業者は、事業年度ごとに、内閣府令で定めるところにより、銀行代理業に関する報告書を作成し、
内閣総理大臣に提出しなければならない（提出を受ける権限を行う行政機関に対して負う。）。 -/
@[provision "52_50/1", term "銀行代理業者は、事業年度ごとに、内閣府令で定めるところにより、銀行代理業に関する報告書を作成し、内閣総理大臣に提出しなければならない"
    en "a bank agent shall, for each business year, prepare a report on bank agency services as specified by Cabinet Office Order and submit it to the Prime Minister"]
def «第五十二条の五十第一項の報告書の提出義務» (w : «第五十二条の五十の事実»)
    («銀行代理業者» : Ref «民法».«人») («報告書» : Ref «銀行代理業に関する報告書») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «銀行代理業者» then
    some { obligor := .person «銀行代理業者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の五十第一項の報告書の受理の権限» «銀行代理業者»)
           deadline := .onOrBefore («第五十二条の五十第一項の提出期日» w «報告書») }
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、内閣府令で定めるところにより作成した報告書を、提出期日までに
内閣総理大臣に提出した。 -/
@[provision "52_50/1"]
def «第五十二条の五十第一項の提出義務を満たす» (w : «第五十二条の五十の事実»)
    («銀行代理業者» : Ref «民法».«人») («報告書» : Ref «銀行代理業に関する報告書») : Prop :=
  ∀ d ∈ («第五十二条の五十第一項の報告書の提出義務» w «銀行代理業者» «報告書»).toList,
    «第五十二条の五十第一項_内閣府令で定めるところにより作成» w «報告書» ∧
    ∃ f ∈ (w.«報告書を内閣総理大臣に提出した日» «報告書»).toList, d.deadline.metBy f false = true

instance (w : «第五十二条の五十の事実») (p : Ref «民法».«人») (r : Ref «銀行代理業に関する報告書») :
    Decidable («第五十二条の五十第一項の提出義務を満たす» w p r) := by
  unfold «第五十二条の五十第一項の提出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 顧客の秘密を害するおそれのある事項（判断を要する事項）。 -/
@[provision "52_50/2", term "顧客の秘密を害するおそれのある事項"
    en "matters likely to harm customer confidentiality" status "open"]
def «第五十二条の五十第二項_顧客の秘密を害するおそれのある事項» (w : «第五十二条の五十の事実»)
    («事項» : Ref «銀行代理業に関する報告書の記載事項») : Prop :=
  w.«顧客の秘密を害するおそれがある» «事項» = true

instance (w : «第五十二条の五十の事実») (e : Ref «銀行代理業に関する報告書の記載事項») :
    Decidable («第五十二条の五十第二項_顧客の秘密を害するおそれのある事項» w e) := by
  unfold «第五十二条の五十第二項_顧客の秘密を害するおそれのある事項»; infer_instance

/-- 第二項: 当該銀行代理業者の業務の遂行上不当な不利益を与えるおそれのある事項（判断を要する事項）。 -/
@[provision "52_50/2", term "当該銀行代理業者の業務の遂行上不当な不利益を与えるおそれのある事項"
    en "matters likely to cause the bank agent undue disadvantage in its business" status "open"]
def «第五十二条の五十第二項_不当な不利益を与えるおそれのある事項» (w : «第五十二条の五十の事実»)
    («事項» : Ref «銀行代理業に関する報告書の記載事項») : Prop :=
  w.«業務の遂行上不当な不利益を与えるおそれがある» «事項» = true

instance (w : «第五十二条の五十の事実») (e : Ref «銀行代理業に関する報告書の記載事項») :
    Decidable («第五十二条の五十第二項_不当な不利益を与えるおそれのある事項» w e) := by
  unfold «第五十二条の五十第二項_不当な不利益を与えるおそれのある事項»; infer_instance

/-- 第二項: 報告書の事項のうち縦覧から除かれるもの（顧客の秘密を害するおそれのある事項又は当該銀行代理業者の
業務の遂行上不当な不利益を与えるおそれのある事項）。 -/
@[provision "52_50/2", term "顧客の秘密を害するおそれのある事項又は当該銀行代理業者の業務の遂行上不当な不利益を与えるおそれのある事項を除き"
    en "excluding matters likely to harm customer confidentiality or to cause the bank agent undue disadvantage in its business"]
def «第五十二条の五十第二項_縦覧から除かれる事項» (w : «第五十二条の五十の事実»)
    («事項» : Ref «銀行代理業に関する報告書の記載事項») : Prop :=
  «第五十二条の五十第二項_顧客の秘密を害するおそれのある事項» w «事項» ∨
  «第五十二条の五十第二項_不当な不利益を与えるおそれのある事項» w «事項»

instance (w : «第五十二条の五十の事実») (e : Ref «銀行代理業に関する報告書の記載事項») :
    Decidable («第五十二条の五十第二項_縦覧から除かれる事項» w e) := by
  unfold «第五十二条の五十第二項_縦覧から除かれる事項»; infer_instance

/-- 第二項: 縦覧の方法・期間等（内閣府令で定める）に従つた。 -/
@[provision "52_50/2", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (manner of public inspection)" status "delegated"]
def «第五十二条の五十第二項_内閣府令で定めるところにより縦覧» (w : «第五十二条の五十の事実»)
    («報告書» : Ref «銀行代理業に関する報告書») : Prop :=
  w.«内閣府令で定めるところにより縦覧に供した» «報告書» = true

instance (w : «第五十二条の五十の事実») (r : Ref «銀行代理業に関する報告書») :
    Decidable («第五十二条の五十第二項_内閣府令で定めるところにより縦覧» w r) := by
  unfold «第五十二条の五十第二項_内閣府令で定めるところにより縦覧»; infer_instance

/-- 第二項: 内閣総理大臣は、内閣府令で定めるところにより、前項の銀行代理業に関する報告書（銀行代理業者が
提出したもの）のうち、顧客の秘密を害するおそれのある事項又は当該銀行代理業者の業務の遂行上不当な不利益を
与えるおそれのある事項を除き、公衆の縦覧に供しなければならない。縦覧の権限を行う行政機関が負い、期限の定めは
ない。 -/
@[provision "52_50/2", term "内閣総理大臣は、内閣府令で定めるところにより、前項の銀行代理業に関する報告書のうち、顧客の秘密を害するおそれのある事項又は当該銀行代理業者の業務の遂行上不当な不利益を与えるおそれのある事項を除き、公衆の縦覧に供しなければならない"
    en "the Prime Minister shall, as specified by Cabinet Office Order, make the report under the preceding paragraph available for public inspection, excluding matters likely to harm customer confidentiality or to cause the bank agent undue disadvantage in its business"]
def «第五十二条の五十第二項の縦覧義務» (w : «第五十二条の五十の事実»)
    («銀行代理業者» : Ref «民法».«人») («報告書» : Ref «銀行代理業に関する報告書») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第五十二条の五十第一項の報告書の提出義務» w «銀行代理業者» «報告書»).isSome ∧
      (w.«報告書を内閣総理大臣に提出した日» «報告書»).isSome then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の五十第二項の縦覧の権限» «銀行代理業者»)
           owedTo := .none
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 義務が生じていれば、除かれる事項以外の事項をすべて、内閣府令で定めるところにより
公衆の縦覧に供した。 -/
@[provision "52_50/2"]
def «第五十二条の五十第二項の縦覧義務を満たす» (w : «第五十二条の五十の事実»)
    («銀行代理業者» : Ref «民法».«人») («報告書» : Ref «銀行代理業に関する報告書») : Prop :=
  ∀ _d ∈ («第五十二条の五十第二項の縦覧義務» w «銀行代理業者» «報告書»).toList,
    «第五十二条の五十第二項_内閣府令で定めるところにより縦覧» w «報告書» ∧
    ∀ e ∈ w.«報告書に記載された事項» «報告書»,
      ¬ «第五十二条の五十第二項_縦覧から除かれる事項» w e →
        w.«内閣総理大臣が公衆の縦覧に供した» e = true

instance (w : «第五十二条の五十の事実») (p : Ref «民法».«人») (r : Ref «銀行代理業に関する報告書») :
    Decidable («第五十二条の五十第二項の縦覧義務を満たす» w p r) := by
  unfold «第五十二条の五十第二項の縦覧義務を満たす»; infer_instance

end «銀行法»
