import Horei
import Law.L132AC0000000048.Offices
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L416AC0000000075.Bankruptcy
import Law.L356AC0000000059.Art21

/-! # 銀行法 第五十二条の四十（標識の掲示等）

* 第一項: 銀行代理業者の、銀行代理業を営む営業所又は事務所ごとの標識の掲示義務。期限の定めのない継続的な
  義務（`.continuing`）とする。「内閣府令で定める様式」は委任事項（`status "delegated"`）であり、標識が
  その様式によるものであるかを入力とする。
* 第二項: 銀行代理業者の、商号若しくは名称又は氏名、許可番号、所属銀行の商号その他内閣府令で定める事項を
  自動公衆送信により公衆の閲覧に供する義務（継続的な義務）。所属銀行は第二条第十六項の `«所属銀行»` により、
  その全部の商号を閲覧に供していることを求める。「内閣府令で定めるところにより」「その他内閣府令で定める
  事項」及びただし書の「事業の規模が著しく小さい場合その他の内閣府令で定める場合」は委任事項とする。
* 第三項: 銀行代理業者以外の者による第一項の標識又はこれに類似する標識の掲示の禁止。「類似する」は評価を
  要する概念（`status "open"`）とする。

銀行代理業者・所属銀行は第二条の定義による。罰則は罰則の条（第六十一条以下）で定められ、この条では義務の発生と
その履行、禁止違反の成立だけを判断する。

関係による符号化（`Horei.Relation`）:

* 銀行代理業者・所属銀行は人（`Ref «民法».«人»`）であり、第二条の `«銀行代理業者»`・`«所属銀行»` で判断する。
  旧符号化の `«第五十二条の四十の事実»`（関係者と一の主体を持つ記録）は解消し、その者についての事実とした。
* 営業所又は事務所は商法の共通の実体 `«商法».«営業所»` であり、その者の営業所又は事務所は共通の事実
  `«商法».«営業所の事実».«置く営業所»` がすべて挙げる（`«第五十二条の四十_その者の営業所又は事務所»`）。
  銀行代理業を営むか、標識を掲示しているかは営業所又は事務所の事実である（以前は本条に固有の実体
  `«第五十二条の四十の営業所又は事務所»` を置いていた。）。
* 第一項・第二項の義務は銀行代理業者が負い、公衆（特定の者でない。）に対するものなので、特定の者に対して負う
  ものではない（`owedTo := .none`）。
* 所属銀行の商号を閲覧に供しているかは、銀行代理業者と所属銀行の間の事実（旧符号化では所属銀行の番号の一覧）
  とする。所属銀行は、銀行代理業者が営業として行う代理又は媒介の本人のうちから求める。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第三項: ある者が掲示している標識の別（いずれも掲示していなければ、事実の側で `none` とする。）。 -/
@[provision "52_40/3", term "第一項の標識又はこれに類似する標識" en "the sign under paragraph (1) or a sign similar to it"]
inductive «第五十二条の四十_掲示している標識の別» where
  /-- 第一項の標識。 -/
  | «第一項の標識»
  /-- 第一項の標識に類似する標識（類似するかは評価を要する概念。`status "open"`）。 -/
  | «第一項の標識に類似する標識»
  deriving Repr, DecidableEq
attribute [provision "52_40/3", term "第一項の標識" en "the sign under paragraph (1)"] «銀行法».«第五十二条の四十_掲示している標識の別».«第一項の標識»
attribute [provision "52_40/3", term "これに類似する標識" en "a sign similar to it" status "open"] «銀行法».«第五十二条の四十_掲示している標識の別».«第一項の標識に類似する標識»

/-- 第五十二条の四十の判断に必要な、ある者とその営業所又は事務所に関する事実。 -/
@[provision "52_40", situation]
structure «第五十二条の四十の事実» extends «銀行代理業の事実», «破産法».«破産法第五条第一項の営業所の事実», «銀行法».«第二十一条第一項の営業所の事実» where
  /-- 当該営業所又は事務所において銀行代理業を営むか。 -/
  «第五十二条の四十_当該営業所又は事務所で銀行代理業を営む» : Ref «商法».«営業所» → Bool
  /-- 当該営業所又は事務所の公衆の見やすい場所に標識を掲示しているか。 -/
  «第五十二条の四十_公衆の見やすい場所に標識を掲示している» : Ref «商法».«営業所» → Bool
  /-- 掲示している標識が内閣府令で定める様式によるものであるか（委任事項）。 -/
  «第五十二条の四十_掲示している標識が内閣府令で定める様式によるものである» :
    Ref «商法».«営業所» → Bool
  /-- 第二項: 商号若しくは名称又は氏名を公衆の閲覧に供しているか。 -/
  «第五十二条の四十_商号若しくは名称又は氏名を閲覧に供している» : Ref «民法».«人» → Bool
  /-- 第二項: 許可番号を公衆の閲覧に供しているか。 -/
  «第五十二条の四十_許可番号を閲覧に供している» : Ref «民法».«人» → Bool
  /-- 第二項: その者がその所属銀行の商号を公衆の閲覧に供しているか。 -/
  «第五十二条の四十_所属銀行の商号を閲覧に供している» :
    («銀行代理業者» : Ref «民法».«人») → («所属銀行» : Ref «民法».«人») → Bool
  /-- 第二項: その他内閣府令で定める事項を公衆の閲覧に供しているか（委任事項）。 -/
  «第五十二条の四十_内閣府令で定める事項を閲覧に供している» : Ref «民法».«人» → Bool
  /-- 第二項: 内閣府令で定めるところにより、電気通信回線に接続して行う自動公衆送信により公衆の閲覧に
  供しているか（委任事項）。 -/
  «第五十二条の四十_内閣府令で定めるところにより自動公衆送信により閲覧に供している» : Ref «民法».«人» → Bool
  /-- 第二項ただし書: その事業の規模が著しく小さい場合その他の内閣府令で定める場合に該当するか（委任事項）。 -/
  «第五十二条の四十_事業の規模が著しく小さい場合その他の内閣府令で定める場合に該当する» : Ref «民法».«人» → Bool
  /-- 第三項: その者が掲示している標識の別（いずれも掲示していなければ `none`）。 -/
  «第五十二条の四十_掲示している標識» : Ref «民法».«人» → Option «第五十二条の四十_掲示している標識の別»
attribute [provision "52_40/1", term "銀行代理業を営む" en "is used to conduct bank agency services"] «銀行法».«第五十二条の四十の事実».«第五十二条の四十_当該営業所又は事務所で銀行代理業を営む»
attribute [provision "52_40/1", term "公衆の見やすい場所に、内閣府令で定める様式の標識を掲示" en "displays the sign in a place easily visible to the public"] «銀行法».«第五十二条の四十の事実».«第五十二条の四十_公衆の見やすい場所に標識を掲示している»
attribute [provision "52_40/2", term "商号若しくは名称又は氏名" en "makes its trade name, name or personal name available for public inspection"] «銀行法».«第五十二条の四十の事実».«第五十二条の四十_商号若しくは名称又は氏名を閲覧に供している»
attribute [provision "52_40/2", term "許可番号" en "makes its permission number available for public inspection"] «銀行法».«第五十二条の四十の事実».«第五十二条の四十_許可番号を閲覧に供している»
attribute [provision "52_40/2", term "所属銀行の商号" en "makes the trade name of the principal bank available for public inspection"] «銀行法».«第五十二条の四十の事実».«第五十二条の四十_所属銀行の商号を閲覧に供している»
attribute [provision "52_40/3", term "第一項の標識又はこれに類似する標識" en "kind of sign displayed"] «銀行法».«第五十二条の四十の事実».«第五十二条の四十_掲示している標識»
attribute [provision "52_40/1", term "内閣府令で定める様式の標識" en "whether the sign is in the form specified by Cabinet Office Order"] «銀行法».«第五十二条の四十の事実».«第五十二条の四十_掲示している標識が内閣府令で定める様式によるものである»
attribute [provision "52_40/2", term "その他内閣府令で定める事項" en "makes other matters specified by Cabinet Office Order available"] «銀行法».«第五十二条の四十の事実».«第五十二条の四十_内閣府令で定める事項を閲覧に供している»
attribute [provision "52_40/2", term "電気通信回線に接続して行う自動公衆送信により公衆の閲覧に供し" en "makes available for public inspection by automatic public transmission over a telecommunications line"] «銀行法».«第五十二条の四十の事実».«第五十二条の四十_内閣府令で定めるところにより自動公衆送信により閲覧に供している»
attribute [provision "52_40/2", term "その事業の規模が著しく小さい場合その他の内閣府令で定める場合" en "is in a case specified by Cabinet Office Order such as a very small business"] «銀行法».«第五十二条の四十の事実».«第五十二条の四十_事業の規模が著しく小さい場合その他の内閣府令で定める場合に該当する»

/-- その者が銀行代理業者（第二条第十五項）である。 -/
@[provision "52_40/1", term "銀行代理業者" en "bank agent"]
def «第五十二条の四十_銀行代理業者である» (w : «第五十二条の四十の事実») (p : Ref «民法».«人») : Prop :=
  «銀行代理業者» w.«to銀行代理業の事実» p

instance (w : «第五十二条の四十の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の四十_銀行代理業者である» w p) := by
  unfold «第五十二条の四十_銀行代理業者である»; infer_instance

/-- 第一項: 当該営業所又は事務所がその者の営業所又は事務所である（その者が置く営業所のうちにある。）。 -/
@[provision "52_40/1", term "営業所又は事務所" en "business offices or other offices"]
def «第五十二条の四十_その者の営業所又は事務所» (w : «第五十二条の四十の事実») (p : Ref «民法».«人»)
    (o : Ref «商法».«営業所») : Prop :=
  o ∈ w.«置く営業所» p

instance (w : «第五十二条の四十の事実») (p : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第五十二条の四十_その者の営業所又は事務所» w p o) := by
  unfold «第五十二条の四十_その者の営業所又は事務所»; infer_instance

/-! ## 第一項 標識の掲示 -/

/-- 第一項: 内閣府令で定める様式の標識（委任事項であり入力とする。）。 -/
@[provision "52_40/1", term "内閣府令で定める様式の標識"
    en "sign in the form specified by Cabinet Office Order (bank agent)" status "delegated"]
def «第五十二条の四十第一項_内閣府令で定める様式の標識» (w : «第五十二条の四十の事実»)
    (o : Ref «商法».«営業所») : Prop :=
  w.«第五十二条の四十_掲示している標識が内閣府令で定める様式によるものである» o = true

instance (w : «第五十二条の四十の事実») (o : Ref «商法».«営業所») :
    Decidable («第五十二条の四十第一項_内閣府令で定める様式の標識» w o) := by
  unfold «第五十二条の四十第一項_内閣府令で定める様式の標識»; infer_instance

/-- 第一項: 銀行代理業者は、銀行代理業を営む営業所又は事務所ごとに、公衆の見やすい場所に、内閣府令で定める
様式の標識を掲示しなければならない（期限の定めのない継続的な義務。特定の者に対して負うものではない。）。 -/
@[provision "52_40/1", term "銀行代理業者は、銀行代理業を営む営業所又は事務所ごとに、公衆の見やすい場所に、内閣府令で定める様式の標識を掲示しなければならない" en "a bank agent shall display, at each business office or other office where it conducts bank agency services, a sign in the form specified by Cabinet Office Order in a place easily visible to the public"]
def «第五十二条の四十第一項_標識の掲示義務» (w : «第五十二条の四十の事実») («銀行代理業者» : Ref «民法».«人»)
    (o : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の四十_銀行代理業者である» w «銀行代理業者» ∧
      «第五十二条の四十_その者の営業所又は事務所» w «銀行代理業者» o ∧
      w.«第五十二条の四十_当該営業所又は事務所で銀行代理業を営む» o = true then
    some { obligor := .person «銀行代理業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 銀行代理業を営む営業所又は事務所のすべてにおいて、公衆の見やすい場所に、内閣府令で定める様式の
標識を掲示している。 -/
@[provision "52_40/1"]
def «第五十二条の四十第一項の義務を満たす» (w : «第五十二条の四十の事実») («銀行代理業者» : Ref «民法».«人») :
    Prop :=
  ∀ o ∈ w.«置く営業所» «銀行代理業者»,
    ∀ _d ∈ («第五十二条の四十第一項_標識の掲示義務» w «銀行代理業者» o).toList,
      w.«第五十二条の四十_公衆の見やすい場所に標識を掲示している» o = true ∧
      «第五十二条の四十第一項_内閣府令で定める様式の標識» w o

instance (w : «第五十二条の四十の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の四十第一項の義務を満たす» w p) := by
  unfold «第五十二条の四十第一項の義務を満たす»; infer_instance

/-! ## 第二項 公衆の閲覧 -/

/-- 第二項ただし書: その事業の規模が著しく小さい場合その他の内閣府令で定める場合（委任事項）。 -/
@[provision "52_40/2", term "その事業の規模が著しく小さい場合その他の内閣府令で定める場合"
    en "cases specified by Cabinet Office Order such as a very small business (bank agent's public disclosure)"
    status "delegated"]
def «第五十二条の四十第二項ただし書の内閣府令で定める場合» (w : «第五十二条の四十の事実»)
    (p : Ref «民法».«人») : Prop :=
  w.«第五十二条の四十_事業の規模が著しく小さい場合その他の内閣府令で定める場合に該当する» p = true

instance (w : «第五十二条の四十の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の四十第二項ただし書の内閣府令で定める場合» w p) := by
  unfold «第五十二条の四十第二項ただし書の内閣府令で定める場合»; infer_instance

/-- 第二項: その他内閣府令で定める事項（委任事項）を閲覧に供している。 -/
@[provision "52_40/2", term "その他内閣府令で定める事項"
    en "other matters specified by Cabinet Office Order (bank agent's public disclosure)" status "delegated"]
def «第五十二条の四十第二項_内閣府令で定める事項を閲覧に供している» (w : «第五十二条の四十の事実»)
    (p : Ref «民法».«人») : Prop :=
  w.«第五十二条の四十_内閣府令で定める事項を閲覧に供している» p = true

instance (w : «第五十二条の四十の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の四十第二項_内閣府令で定める事項を閲覧に供している» w p) := by
  unfold «第五十二条の四十第二項_内閣府令で定める事項を閲覧に供している»; infer_instance

/-- 第二項: 内閣府令で定めるところにより、電気通信回線に接続して行う自動公衆送信により公衆の閲覧に供して
いる（方法は委任事項）。 -/
@[provision "52_40/2", term "電気通信回線に接続して行う自動公衆送信により公衆の閲覧に供し" en "making available for public inspection by automatic public transmission over a telecommunications line" status "delegated"]
def «第五十二条の四十第二項_内閣府令で定めるところにより自動公衆送信により閲覧に供している»
    (w : «第五十二条の四十の事実») (p : Ref «民法».«人») : Prop :=
  w.«第五十二条の四十_内閣府令で定めるところにより自動公衆送信により閲覧に供している» p = true

instance (w : «第五十二条の四十の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の四十第二項_内閣府令で定めるところにより自動公衆送信により閲覧に供している» w p) := by
  unfold «第五十二条の四十第二項_内閣府令で定めるところにより自動公衆送信により閲覧に供している»
  infer_instance

/-- 第二項: 銀行代理業者は、内閣府令で定めるところにより、商号若しくは名称又は氏名、許可番号、所属銀行の
商号その他内閣府令で定める事項を電気通信回線に接続して行う自動公衆送信により公衆の閲覧に供しなければ
ならない。ただし、その事業の規模が著しく小さい場合その他の内閣府令で定める場合は、この限りでない（期限の
定めのない継続的な義務。特定の者に対して負うものではない。）。 -/
@[provision "52_40/2", term "銀行代理業者は、内閣府令で定めるところにより、商号若しくは名称又は氏名、許可番号、所属銀行の商号その他内閣府令で定める事項を電気通信回線に接続して行う自動公衆送信により公衆の閲覧に供しなければならない。ただし、その事業の規模が著しく小さい場合その他の内閣府令で定める場合は、この限りでない" en "a bank agent shall make its trade name, name or personal name, permission number, the trade names of its principal banks and other matters specified by Cabinet Office Order available for public inspection by automatic public transmission, as specified by Cabinet Office Order; this does not apply in cases specified by Cabinet Office Order such as a very small business"]
def «第五十二条の四十第二項_公衆の閲覧に供する義務» (w : «第五十二条の四十の事実»)
    («銀行代理業者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の四十_銀行代理業者である» w «銀行代理業者» ∧
      ¬ «第五十二条の四十第二項ただし書の内閣府令で定める場合» w «銀行代理業者» then
    some { obligor := .person «銀行代理業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 所属銀行（第二条第十六項）のすべての商号を閲覧に供している。所属銀行は、銀行代理業者が営業として
行う代理又は媒介の本人のうち、第二条第十六項の所属銀行に当たる者である。 -/
@[provision "52_40/2", term "所属銀行の商号" en "making the trade names of all its principal banks available"]
def «第五十二条の四十第二項_所属銀行の商号を閲覧に供している» (w : «第五十二条の四十の事実»)
    («銀行代理業者» : Ref «民法».«人») : Prop :=
  ∀ a ∈ w.«営業として行う代理又は媒介» «銀行代理業者»,
    «所属銀行» w.«to銀行代理業の事実» «銀行代理業者» (w.«代理又は媒介の本人» a) →
      w.«第五十二条の四十_所属銀行の商号を閲覧に供している» «銀行代理業者» (w.«代理又は媒介の本人» a) = true

instance (w : «第五十二条の四十の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の四十第二項_所属銀行の商号を閲覧に供している» w p) := by
  unfold «第五十二条の四十第二項_所属銀行の商号を閲覧に供している»; infer_instance

/-- 第二項: 義務が生じているときは、所定の事項のすべてを所定の方法により公衆の閲覧に供している。 -/
@[provision "52_40/2"]
def «第五十二条の四十第二項の義務を満たす» (w : «第五十二条の四十の事実») («銀行代理業者» : Ref «民法».«人») :
    Prop :=
  ∀ _d ∈ («第五十二条の四十第二項_公衆の閲覧に供する義務» w «銀行代理業者»).toList,
    «第五十二条の四十第二項_内閣府令で定めるところにより自動公衆送信により閲覧に供している» w «銀行代理業者» ∧
    w.«第五十二条の四十_商号若しくは名称又は氏名を閲覧に供している» «銀行代理業者» = true ∧
    w.«第五十二条の四十_許可番号を閲覧に供している» «銀行代理業者» = true ∧
    «第五十二条の四十第二項_所属銀行の商号を閲覧に供している» w «銀行代理業者» ∧
    «第五十二条の四十第二項_内閣府令で定める事項を閲覧に供している» w «銀行代理業者»

instance (w : «第五十二条の四十の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の四十第二項の義務を満たす» w p) := by
  unfold «第五十二条の四十第二項の義務を満たす»; infer_instance

/-! ## 第三項 類似標識の掲示の禁止 -/

/-- 第三項: 銀行代理業者以外の者は、第一項の標識又はこれに類似する標識を掲示してはならない。銀行代理業者で
ない者がこれを掲示していれば、本項に違反する。 -/
@[provision "52_40/3", term "銀行代理業者以外の者は、第一項の標識又はこれに類似する標識を掲示してはならない" en "a person other than a bank agent shall not display the sign under paragraph (1) or a sign similar to it"]
def «第五十二条の四十第三項違反» (w : «第五十二条の四十の事実») («銀行代理業者以外の者» : Ref «民法».«人») :
    Prop :=
  ¬ «第五十二条の四十_銀行代理業者である» w «銀行代理業者以外の者» ∧
  (w.«第五十二条の四十_掲示している標識» «銀行代理業者以外の者» = some .«第一項の標識» ∨
    w.«第五十二条の四十_掲示している標識» «銀行代理業者以外の者» = some .«第一項の標識に類似する標識»)

instance (w : «第五十二条の四十の事実») (p : Ref «民法».«人») : Decidable («第五十二条の四十第三項違反» w p) := by
  unfold «第五十二条の四十第三項違反»; infer_instance

end «銀行法»
