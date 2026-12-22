import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art30
import Law.L356AC0000000059.Art33
import Law.L356AC0000000059.Art57

/-! # 銀行法 第三十四条（事業の譲渡又は譲受けの場合の債権者の異議の催告等）

銀行を当事者とする事業の全部の譲渡又は譲受けについて株主総会の決議（会社法第四百六十八条の
場合には取締役会の決議又は執行役の決定）がされたときの、官報公告と知れている債権者への各別の
催告（第一項）、異議を述べるべき期間（第二項）、催告の省略（第三項）、承認の擬制（第四項）及び
異議を述べた債権者に対する弁済等（第五項）を符号化する。

* 銀行は第二条第一項の `«銀行»`、預金者等その他政令で定める債権者は第三十三条の
  `«預金者等その他政令で定める債権者»`（政令は銀行法施行令第七条。第三十三条と同じ委任である。）による。
* 第三項の「第五十七条の規定による定款の定め」と「同条各号に掲げる公告方法」は第五十七条の
  `«定款で定めた公告方法»`（当該銀行の事実。各号に掲げる方法だけを挙げる。）による。
* 第一項の期間（異議を述べるべき期間）は公告で定めた末日で表し、第二項はその期間が公告の日
  及び各別の催告の日から一月を下らないこととする。
* 第五項の義務には期限の定めがないので `.continuing` とする。「相当の担保」「相当の財産」
  「債権者を害するおそれがない」は判断を要する語（`status "open"`）とする。

関係による符号化（`Horei.Relation`）:

* 一の事業の譲渡又は譲受けは、第三十条と同じ実体 `«銀行法施行令».«会社分割等»` であり、事業の譲渡又は譲受け
  であるか、譲り渡す者・譲り受ける者、事業の全部か一部かは第三十条の事実（`«第三十条の会社分割等の事実»`）に
  よる。旧符号化の「銀行の立場」（譲渡・譲受け）の列挙は置かず、当該銀行が譲り渡す者か譲り受ける者かで判断する
  （双方が銀行であるときは、それぞれの銀行について判断する。）。
* 当該銀行は規定の引数（`«銀行»`）であり、旧符号化の `«第三十四条の当該銀行»`（第五十七条の記録の主体）は
  これに代わる。決議又は決定、公告、異議を述べるべき期間は、その譲渡又は譲受けと当該銀行についての事実と
  する。
* 債権者は人であり、当該銀行の債権者（すべて）、知れている債権者であるかは銀行と債権者の間の事実、各別の催告の
  日、異議を述べた日、害するおそれがないかは、譲渡又は譲受け・銀行・債権者についての事実とする。
* 第五項の弁済等は、本文の三つの行為（「弁済し」「相当の担保を提供し」「…信託会社若しくは信託業務を営む他の
  金融機関に相当の財産を信託し」）をそれぞれ譲渡又は譲受け・銀行・債権者についての事実とする（旧符号化の措置の
  実体と措置の別は本文に対応する文言がないので置かない。）。信託については信託を受けた者（人）を挙げ、その者が
  信託会社又は信託業務を営む金融機関であるかはその人の事実、「他の」金融機関であることは当該銀行でないことで
  判断する。担保・財産が「相当」かは判断を要する語とする。
* 各義務は当該銀行が負い、官報公告は特定の者に対して負うものでなく（`.none`）、各別の催告と弁済等は当該債権者に
  対して負う（`Option (Duty …)`）。

未符号化の参照先（プレースホルダー）:
* 会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項の
  決議によらずに事業の全部の譲受けを行う場合（`«会社法第四百六十八条により株主総会の決議によらない事業の全部の譲受け»`）。
* 信託会社（信託業法）及び信託業務を営む金融機関（金融機関の信託業務の兼営等に関する法律）
  （`«第三十四条第五項の信託会社又は信託業務を営む他の金融機関»`）。 -/

-- lint: allow party 34/1 「当該銀行」は事業の全部の譲渡又は譲受けの当事者である同項冒頭の銀行を指し返すだけで、«第三十七条_事項に係る銀行»（第三十七条の認可事項の決議・合併の当事者である銀行）とは無関係。
-- lint: allow party 34/5 「当該銀行」は第一項の事業の全部の譲渡又は譲受けの当事者である銀行を指し返すだけで、«第三十七条_事項に係る銀行»（第三十七条の認可事項の決議・合併の当事者である銀行）とは無関係。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 事業の譲渡又は譲受けについての決議又は決定の別（決議又は決定をした機関による。）。 -/
@[provision "34/1", term "決議又は決定" en "resolution or decision"]
inductive «第三十四条_決議又は決定の機関» where
  /-- 株主総会の決議。 -/
  | «株主総会»
  /-- 取締役会の決議。 -/
  | «取締役会»
  /-- 執行役の決定。 -/
  | «執行役»
  deriving Repr, DecidableEq
attribute [provision "34/1", term "株主総会の決議" en "resolution of the shareholders' meeting"] «銀行法».«第三十四条_決議又は決定の機関».«株主総会»
attribute [provision "34/1", term "取締役会の決議" en "resolution of the board of directors"] «銀行法».«第三十四条_決議又は決定の機関».«取締役会»
attribute [provision "34/1", term "執行役の決定" en "decision of an executive officer"] «銀行法».«第三十四条_決議又は決定の機関».«執行役»

/-- 第三十四条の判断に必要な、銀行を当事者とする事業の譲渡又は譲受けの決議又は決定と、その後の公告・催告、
債権者の異議及び弁済等に関する事実。 -/
@[provision "34", situation]
structure «第三十四条の事実» extends «第三十条の会社分割等の事実», «第三十三条の債権者の事実»,
    «第五十七条の事実» where
  /-- 当該譲渡又は譲受けについて当該銀行でされた決議又は決定（決議又は決定をした機関）。 -/
  «第三十四条_決議又は決定をした機関» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → «第三十四条_決議又は決定の機関»
  /-- 会社法第四百六十八条の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の
  全部の譲受けを行う場合であるか（会社法は未符号化。銀行が事業の全部を譲り受け、取締役会の決議又は執行役の
  決定による場合に限つて問う。）。 -/
  «会社法第四百六十八条の規定により同法第四百六十七条第一項の決議によらずに事業の全部の譲受けを行う» :
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») → («銀行» : Ref «民法».«人») → Bool
  /-- 当該決議又は決定の日。 -/
  «第三十四条_決議又は決定の日» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → Date
  /-- 第一項: 当該銀行が官報に公告した日（公告していなければ none）。 -/
  «第三十四条_官報に公告した日» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → Option Date
  /-- 第一項: 公告に、当該決議又は決定の要旨及び当該事業の全部の譲渡又は譲受けに異議のある
  債権者は一定の期間内に異議を述べるべき旨を掲げたか。 -/
  «第三十四条_公告に決議又は決定の要旨及び異議を述べるべき旨を掲げた» :
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») → («銀行» : Ref «民法».«人») → Bool
  /-- 第一項・第二項: 公告及び催告で定めた一定の期間（異議を述べるべき期間）。その末日で表す。 -/
  «第三十四条_異議を述べるべき期間の末日» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → Date
  /-- 第三項: 当該銀行が同項の規定による公告を官報のほかにした公告方法（すべてを挙げる。）。 -/
  «第三十四条_官報のほかに公告をした方法» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → List «第五十七条_公告方法»
  /-- 当該銀行の債権者（すべてを挙げる。）。 -/
  «第三十四条_債権者» : («銀行» : Ref «民法».«人») → List (Ref «民法».«人»)
  /-- 第一項: その債権者が当該銀行に知れている債権者であるか。 -/
  «第三十四条_知れている債権者である» : («銀行» : Ref «民法».«人») → («債権者» : Ref «民法».«人») → Bool
  /-- 第一項: 当該銀行が当該債権者に各別に催告した日（催告していなければ none）。 -/
  «第三十四条_各別に催告した日» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → («債権者» : Ref «民法».«人») → Option Date
  /-- 第四項・第五項: 当該債権者が事業の全部の譲渡又は譲受けに異議を述べた日（述べていなければ none）。 -/
  «第三十四条_異議を述べた日» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → («債権者» : Ref «民法».«人») → Option Date
  /-- 第五項ただし書: 当該事業の全部の譲渡又は譲受けをしても当該債権者を害するおそれがないか
  （判断を要する。）。 -/
  «第三十四条_事業の全部の譲渡又は譲受けをしても債権者を害するおそれがない» :
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») → («銀行» : Ref «民法».«人») →
      («債権者» : Ref «民法».«人») → Bool
  /-- 第五項: 当該銀行が当該債権者に弁済したか。 -/
  «第三十四条第五項_弁済した» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → («債権者» : Ref «民法».«人») → Bool
  /-- 第五項: 当該銀行が当該債権者に担保を提供したか。 -/
  «第三十四条第五項_担保を提供した» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → («債権者» : Ref «民法».«人») → Bool
  /-- 第五項: 提供した担保が相当の担保であるか（担保を提供した場合に限つて問う。判断を要する。）。 -/
  «提供した担保が相当の担保である» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → («債権者» : Ref «民法».«人») → Bool
  /-- 第五項: 当該銀行が当該債権者に弁済を受けさせることを目的として財産を信託した相手方（すべてを挙げる。）。 -/
  «第三十四条第五項_財産を信託した者» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → («債権者» : Ref «民法».«人») → List (Ref «民法».«人»)
  /-- 第五項: その者に信託した財産が相当の財産であるか（判断を要する。）。 -/
  «信託した財産が相当の財産である» : («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») →
    («銀行» : Ref «民法».«人») → («債権者» : Ref «民法».«人») → («信託を受けた者» : Ref «民法».«人») → Bool
  /-- 第五項: その者が信託会社又は信託業務を営む金融機関であるか（信託業法・金融機関の信託業務の兼営等に
  関する法律は未符号化）。 -/
  «信託会社又は信託業務を営む金融機関である» : Ref «民法».«人» → Bool
attribute [provision "34/1", term "株主総会の決議（会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う場合には、取締役会の決議又は執行役の決定）" en "resolution of the shareholders' meeting (or, for an acquisition without that resolution under Article 468 of the Companies Act, resolution of the board of directors or decision of an executive officer)"] «銀行法».«第三十四条の事実».«第三十四条_決議又は決定をした機関»
attribute [provision "34/1", term "会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う" en "acquires the entire business without the resolution under Article 467(1) of the Companies Act, pursuant to Article 468 of that Act"] «銀行法».«第三十四条の事実».«会社法第四百六十八条の規定により同法第四百六十七条第一項の決議によらずに事業の全部の譲受けを行う»
attribute [provision "34/1", term "決議又は決定の日" en "date of the resolution or decision"] «銀行法».«第三十四条の事実».«第三十四条_決議又は決定の日»
attribute [provision "34/1", term "官報に公告し" en "gave public notice in the Official Gazette (its date)"] «銀行法».«第三十四条の事実».«第三十四条_官報に公告した日»
attribute [provision "34/1", term "当該決議又は決定の要旨及び当該事業の全部の譲渡又は譲受けに異議のある債権者は一定の期間内に異議を述べるべき旨" en "the gist of the resolution or decision and that creditors objecting to the transfer or acquisition of the entire business should state their objections within a certain period (stated in the notice)"] «銀行法».«第三十四条の事実».«第三十四条_公告に決議又は決定の要旨及び異議を述べるべき旨を掲げた»
attribute [provision "34/1", term "一定の期間" en "a certain period (its last day)"] «銀行法».«第三十四条の事実».«第三十四条_異議を述べるべき期間の末日»
attribute [provision "34/3", term "同項の規定による公告を、官報のほか、第五十七条の規定による定款の定めに従い、同条各号に掲げる公告方法によりする" en "gives the notice under that paragraph, in addition to the Official Gazette, by a method of public notice listed in the items of Article 57 in accordance with the articles of incorporation (the methods so used)"] «銀行法».«第三十四条の事実».«第三十四条_官報のほかに公告をした方法»
attribute [provision "34/4", term "債権者" en "creditor (of the bank)"] «銀行法».«第三十四条の事実».«第三十四条_債権者»
attribute [provision "34/1", term "知れている債権者" en "known creditor"] «銀行法».«第三十四条の事実».«第三十四条_知れている債権者である»
attribute [provision "34/1", term "各別にこれを催告し" en "gave individual notice of it (its date)"] «銀行法».«第三十四条の事実».«第三十四条_各別に催告した日»
attribute [provision "34/4", term "異議を述べ" en "stated an objection (its date)"] «銀行法».«第三十四条の事実».«第三十四条_異議を述べた日»
attribute [provision "34/5", term "当該事業の全部の譲渡又は譲受けをしても当該債権者を害するおそれがない" en "the transfer or acquisition of the entire business is not likely to harm the creditor"] «銀行法».«第三十四条の事実».«第三十四条_事業の全部の譲渡又は譲受けをしても債権者を害するおそれがない»
attribute [provision "34/5", term "弁済し" en "paid"] «銀行法».«第三十四条の事実».«第三十四条第五項_弁済した»
attribute [provision "34/5", term "相当の担保を提供し" en "provided reasonable security"] «銀行法».«第三十四条の事実».«第三十四条第五項_担保を提供した»
attribute [provision "34/5", term "相当の担保" en "reasonable security"] «銀行法».«第三十四条の事実».«提供した担保が相当の担保である»
attribute [provision "34/5", term "当該債権者に弁済を受けさせることを目的として信託会社若しくは信託業務を営む他の金融機関に相当の財産を信託し" en "entrusted reasonable property to a trust company or another financial institution carrying on trust business for the purpose of having the creditor receive payment (the trustees)"] «銀行法».«第三十四条の事実».«第三十四条第五項_財産を信託した者»
attribute [provision "34/5", term "相当の財産" en "reasonable property"] «銀行法».«第三十四条の事実».«信託した財産が相当の財産である»
attribute [provision "34/5", term "信託会社若しくは信託業務を営む他の金融機関" en "trust company or other financial institution carrying on trust business"] «銀行法».«第三十四条の事実».«信託会社又は信託業務を営む金融機関である»

/-! ## 第一項 決議又は決定 -/

-- PLACEHOLDER 417AC0000000086:468 «会社法第四百六十八条により株主総会の決議によらない事業の全部の譲受け»
/-- 会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項
（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う場合（会社法が符号化されるまでは入力）。 -/
@[provision "34/1", term "会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う"
    en "acquires the entire business without the resolution under Article 467(1) of the Companies Act, pursuant to Article 468 of that Act"
    status "external"]
def «会社法第四百六十八条により株主総会の決議によらない事業の全部の譲受け» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  w.«会社法第四百六十八条の規定により同法第四百六十七条第一項の決議によらずに事業の全部の譲受けを行う»
    «事業の譲渡又は譲受け» «銀行» = true

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («会社法第四百六十八条により株主総会の決議によらない事業の全部の譲受け» w b x) := by
  unfold «会社法第四百六十八条により株主総会の決議によらない事業の全部の譲受け»; infer_instance

/-- 第一項: 銀行を当事者とする事業の全部の譲渡又は譲受け（当該銀行が事業を譲り渡す者又は譲り受ける者であり、
対象が事業の全部である。）。 -/
@[provision "34/1", term "銀行を当事者とする事業の全部の譲渡又は譲受け"
    en "transfer or acquisition of the entire business to which a bank is a party"]
def «第三十四条_銀行を当事者とする事業の全部の譲渡又は譲受け» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  w.«会社分割等の別» «事業の譲渡又は譲受け» = .«事業の譲渡又は譲受け» ∧
  (w.«事業を譲り渡す者» «事業の譲渡又は譲受け» = «銀行» ∨
    w.«事業を譲り受ける者» «事業の譲渡又は譲受け» = «銀行») ∧
  w.«譲渡又は譲受けの対象となる事業の範囲» «事業の譲渡又は譲受け» = .«全部»

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十四条_銀行を当事者とする事業の全部の譲渡又は譲受け» w b x) := by
  unfold «第三十四条_銀行を当事者とする事業の全部の譲渡又は譲受け»; infer_instance

/-- 第一項: 銀行を当事者とする事業の全部の譲渡又は譲受けについて株主総会の決議（会社法第四百六十八条の
規定により同法第四百六十七条第一項の決議によらずに事業の全部の譲受けを行う場合には、取締役会の決議
又は執行役の決定）がされたとき。 -/
@[provision "34/1", term "銀行を当事者とする事業の全部の譲渡又は譲受けについて株主総会の決議（会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う場合には、取締役会の決議又は執行役の決定）がされたときは"
    en "when a resolution of the shareholders' meeting (or, under Article 468 of the Companies Act, of the board of directors or a decision of an executive officer) has been made on a transfer or acquisition of the entire business to which a bank is a party"]
def «第三十四条第一項の決議又は決定がされたとき» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第三十四条_銀行を当事者とする事業の全部の譲渡又は譲受け» w «銀行» «事業の譲渡又は譲受け» ∧
  (w.«第三十四条_決議又は決定をした機関» «事業の譲渡又は譲受け» «銀行» = .«株主総会» ∨
    ((w.«第三十四条_決議又は決定をした機関» «事業の譲渡又は譲受け» «銀行» = .«取締役会» ∨
        w.«第三十四条_決議又は決定をした機関» «事業の譲渡又は譲受け» «銀行» = .«執行役») ∧
      w.«事業を譲り受ける者» «事業の譲渡又は譲受け» = «銀行» ∧
      «会社法第四百六十八条により株主総会の決議によらない事業の全部の譲受け» w «銀行» «事業の譲渡又は譲受け»))

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十四条第一項の決議又は決定がされたとき» w b x) := by
  unfold «第三十四条第一項の決議又は決定がされたとき»; infer_instance

/-- 第一項: 「当該決議又は決定の日から二週間以内に」。 -/
@[provision "34/1", term "二週間以内" en "within two weeks"]
def «第三十四条第一項の公告及び催告の期間» : Period := .weeks 2

/-! ## 第一項 官報公告 -/

/-- 第一項: 当該銀行は、当該決議又は決定の日から二週間以内に、当該決議又は決定の要旨及び当該事業の全部の
譲渡又は譲受けに異議のある債権者は一定の期間内に異議を述べるべき旨を官報に公告しなければならない（当該銀行が
負い、特定の者に対して負うものではない。）。 -/
@[provision "34/1", term "銀行を当事者とする事業の全部の譲渡又は譲受けについて株主総会の決議（会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う場合には、取締役会の決議又は執行役の決定）がされたときは、当該銀行は、当該決議又は決定の日から二週間以内に、当該決議又は決定の要旨及び当該事業の全部の譲渡又は譲受けに異議のある債権者は一定の期間内に異議を述べるべき旨を官報に公告し" "なければならない"
    en "when the resolution or decision has been made, the bank shall, within two weeks from its date, give public notice in the Official Gazette of its gist and that objecting creditors should state their objections within a certain period"]
def «第三十四条第一項_官報公告義務» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条第一項の決議又は決定がされたとき» w «銀行» «事業の譲渡又は譲受け» then
    some { obligor := .person «銀行», owedTo := .none,
           deadline := Deadline.within (w.«第三十四条_決議又は決定の日» «事業の譲渡又は譲受け» «銀行»)
             «第三十四条第一項の公告及び催告の期間» }
  else none

/-- 第一項: 官報公告の義務を果たした（期限内に、所定の事項を掲げて官報に公告した。）。 -/
@[provision "34/1", term "当該決議又は決定の要旨及び当該事業の全部の譲渡又は譲受けに異議のある債権者は一定の期間内に異議を述べるべき旨を官報に公告し"
    en "gave public notice in the Official Gazette of the gist of the resolution or decision and that objecting creditors should state their objections within a certain period"]
def «第三十四条第一項_官報公告義務を履行した» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  ∀ d ∈ («第三十四条第一項_官報公告義務» w «銀行» «事業の譲渡又は譲受け»).toList,
    (∃ f ∈ (w.«第三十四条_官報に公告した日» «事業の譲渡又は譲受け» «銀行»).toList,
      d.deadline.metBy f false = true) ∧
    w.«第三十四条_公告に決議又は決定の要旨及び異議を述べるべき旨を掲げた» «事業の譲渡又は譲受け» «銀行» = true

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十四条第一項_官報公告義務を履行した» w b x) := by
  unfold «第三十四条第一項_官報公告義務を履行した»; infer_instance

/-! ## 第三項 各別の催告を要しない場合 -/

/-- 第三項: 第五十七条の規定による定款の定めに従い、同条各号に掲げる公告方法によりした公告方法である
（当該銀行が定款で定めた公告方法であつて、同条各号に掲げる方法である。）。 -/
@[provision "34/3", term "第五十七条の規定による定款の定めに従い、同条各号に掲げる公告方法"
    en "method of public notice listed in the items of Article 57, in accordance with the articles of incorporation under that Article"]
def «第三十四条第三項_定款の定めに従う第五十七条各号の公告方法» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») (m : «第五十七条_公告方法») : Prop :=
  m ∈ w.«定款で定めた公告方法» «銀行»

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (m : «第五十七条_公告方法») :
    Decidable («第三十四条第三項_定款の定めに従う第五十七条各号の公告方法» w b m) := by
  unfold «第三十四条第三項_定款の定めに従う第五十七条各号の公告方法»; infer_instance

/-- 第三項: 第一項の規定にかかわらず、銀行が、同項の規定による公告を、官報のほか、第五十七条の規定による
定款の定めに従い、同条各号に掲げる公告方法によりするときは、同項の各別の催告は、することを要しない。 -/
@[provision "34/3", term "第一項の規定にかかわらず、銀行が、同項の規定による公告を、官報のほか、第五十七条の規定による定款の定めに従い、同条各号に掲げる公告方法によりするときは、同項の各別の催告は、することを要しない"
    en "notwithstanding paragraph (1), when a bank gives the notice under that paragraph, in addition to the Official Gazette, by a method listed in the items of Article 57 in accordance with its articles of incorporation, the individual notice under that paragraph is not required"]
def «第三十四条第三項_各別の催告を要しない» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  (w.«第三十四条_官報に公告した日» «事業の譲渡又は譲受け» «銀行»).isSome ∧
  ∃ m ∈ w.«第三十四条_官報のほかに公告をした方法» «事業の譲渡又は譲受け» «銀行»,
    «第三十四条第三項_定款の定めに従う第五十七条各号の公告方法» w «銀行» m

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十四条第三項_各別の催告を要しない» w b x) := by
  unfold «第三十四条第三項_各別の催告を要しない»; infer_instance

/-! ## 第一項 知れている債権者への各別の催告 -/

/-- 第一項: 預金者等その他政令で定める債権者以外の知れている債権者である。 -/
@[provision "34/1", term "預金者等その他政令で定める債権者以外の知れている債権者"
    en "known creditor other than depositors etc. and other creditors specified by Cabinet Order"]
def «第三十四条第一項_各別に催告すべき債権者» (w : «第三十四条の事実»)
    («銀行» «債権者» : Ref «民法».«人») : Prop :=
  w.«第三十四条_知れている債権者である» «銀行» «債権者» = true ∧
  ¬ «預金者等その他政令で定める債権者» w.«to第三十三条の債権者の事実» «債権者»

instance (w : «第三十四条の事実») (b c : Ref «民法».«人») :
    Decidable («第三十四条第一項_各別に催告すべき債権者» w b c) := by
  unfold «第三十四条第一項_各別に催告すべき債権者»; infer_instance

/-- 第一項: 当該銀行は、当該決議又は決定の日から二週間以内に、預金者等その他政令で定める債権者以外の
知れている債権者には、各別に（公告と同じ事項を）催告しなければならない（当該債権者に対して負う。）。第三項の
場合は要しない。 -/
@[provision "34/1", term "銀行を当事者とする事業の全部の譲渡又は譲受けについて株主総会の決議（会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う場合には、取締役会の決議又は執行役の決定）がされたときは、当該銀行は、当該決議又は決定の日から二週間以内に、" "預金者等その他政令で定める債権者以外の知れている債権者には、各別にこれを催告しなければならない"
    en "when the resolution or decision has been made, the bank shall, within two weeks from its date, give individual notice of it to known creditors other than depositors etc. and other creditors specified by Cabinet Order"]
def «第三十四条第一項_各別の催告義務» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等»)
    («債権者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条第一項の決議又は決定がされたとき» w «銀行» «事業の譲渡又は譲受け» ∧
      «第三十四条第一項_各別に催告すべき債権者» w «銀行» «債権者» ∧
      ¬ «第三十四条第三項_各別の催告を要しない» w «銀行» «事業の譲渡又は譲受け» then
    some { obligor := .person «銀行», owedTo := .person «債権者»,
           deadline := Deadline.within (w.«第三十四条_決議又は決定の日» «事業の譲渡又は譲受け» «銀行»)
             «第三十四条第一項の公告及び催告の期間» }
  else none

/-- 第一項: 当該債権者について各別の催告の義務を果たした。 -/
@[provision "34/1", term "預金者等その他政令で定める債権者以外の知れている債権者には、各別にこれを催告し"
    en "gave individual notice to the known creditor other than depositors etc. and other creditors specified by Cabinet Order"]
def «第三十四条第一項_債権者への各別の催告義務を履行した» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等»)
    («債権者» : Ref «民法».«人») : Prop :=
  ∀ d ∈ («第三十四条第一項_各別の催告義務» w «銀行» «事業の譲渡又は譲受け» «債権者»).toList,
    ∃ f ∈ (w.«第三十四条_各別に催告した日» «事業の譲渡又は譲受け» «銀行» «債権者»).toList,
      d.deadline.metBy f false = true

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等»)
    (c : Ref «民法».«人») :
    Decidable («第三十四条第一項_債権者への各別の催告義務を履行した» w b x c) := by
  unfold «第三十四条第一項_債権者への各別の催告義務を履行した»; infer_instance

/-! ## 第二項 異議を述べるべき期間 -/

/-- 第二項: 前項の期間は、一月を下つてはならない。 -/
@[provision "34/2", term "一月" en "one month"]
def «第三十四条第二項の最短期間» : Period := .months 1

/-- 第二項: 前項の期間（異議を述べるべき期間）は、一月を下つてはならない。期間の末日は、公告の日及び
各別の催告の日のそれぞれから一月の期間の末日以後でなければならない。 -/
@[provision "34/2", term "前項の期間は、一月を下つてはならない" en "the period under the preceding paragraph shall not be shorter than one month"]
def «第三十四条第二項_期間が一月を下らない» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第三十四条第一項の決議又は決定がされたとき» w «銀行» «事業の譲渡又は譲受け» →
    (∀ f ∈ (w.«第三十四条_官報に公告した日» «事業の譲渡又は譲受け» «銀行»).toList,
      Period.lastDay f «第三十四条第二項の最短期間» ≤
        w.«第三十四条_異議を述べるべき期間の末日» «事業の譲渡又は譲受け» «銀行») ∧
    (∀ c ∈ w.«第三十四条_債権者» «銀行»,
      ∀ f ∈ (w.«第三十四条_各別に催告した日» «事業の譲渡又は譲受け» «銀行» c).toList,
        Period.lastDay f «第三十四条第二項の最短期間» ≤
          w.«第三十四条_異議を述べるべき期間の末日» «事業の譲渡又は譲受け» «銀行»)

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十四条第二項_期間が一月を下らない» w b x) := by
  unfold «第三十四条第二項_期間が一月を下らない»; infer_instance

/-! ## 第四項 承認の擬制 -/

/-- 第四項・第五項: 債権者が第一項の期間内に異議を述べた。 -/
@[provision "34/4", term "債権者が第一項の期間内に異議を述べ" en "the creditor stated an objection within the period under paragraph (1)"]
def «第三十四条_期間内に異議を述べた» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等»)
    («債権者» : Ref «民法».«人») : Prop :=
  ∃ d ∈ (w.«第三十四条_異議を述べた日» «事業の譲渡又は譲受け» «銀行» «債権者»).toList,
    d ≤ w.«第三十四条_異議を述べるべき期間の末日» «事業の譲渡又は譲受け» «銀行»

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等»)
    (c : Ref «民法».«人») : Decidable («第三十四条_期間内に異議を述べた» w b x c) := by
  unfold «第三十四条_期間内に異議を述べた»; infer_instance

/-- 第四項: 債権者が第一項の期間内に異議を述べなかつたときは、当該債権者は、当該事業の全部の譲渡又は
譲受けについて承認したものとみなす。 -/
@[provision "34/4", term "債権者が第一項の期間内に異議を述べなかつたときは、当該債権者は、当該事業の全部の譲渡又は譲受けについて承認したものとみなす"
    en "when a creditor has not stated an objection within the period under paragraph (1), the creditor is deemed to have approved the transfer or acquisition of the entire business"]
def «第三十四条第四項_承認したものとみなす» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等»)
    («債権者» : Ref «民法».«人») : Prop :=
  «第三十四条第一項の決議又は決定がされたとき» w «銀行» «事業の譲渡又は譲受け» ∧
  ¬ «第三十四条_期間内に異議を述べた» w «銀行» «事業の譲渡又は譲受け» «債権者»

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等»)
    (c : Ref «民法».«人») : Decidable («第三十四条第四項_承認したものとみなす» w b x c) := by
  unfold «第三十四条第四項_承認したものとみなす»; infer_instance

/-! ## 第五項 異議を述べた債権者に対する弁済等 -/

/-- 第五項: 相当の担保（判断を要する。担保を提供したときに問う。）。 -/
@[provision "34/5", term "相当の担保" en "reasonable security" status "open"]
def «第三十四条第五項の相当の担保» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等»)
    («債権者» : Ref «民法».«人») : Prop :=
  w.«提供した担保が相当の担保である» «事業の譲渡又は譲受け» «銀行» «債権者» = true

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等»)
    (c : Ref «民法».«人») : Decidable («第三十四条第五項の相当の担保» w b x c) := by
  unfold «第三十四条第五項の相当の担保»; infer_instance

/-- 第五項: 相当の財産（判断を要する。その者に財産を信託したときに問う。）。 -/
@[provision "34/5", term "相当の財産" en "reasonable property" status "open"]
def «第三十四条第五項の相当の財産» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等»)
    («債権者» «信託を受けた者» : Ref «民法».«人») : Prop :=
  w.«信託した財産が相当の財産である» «事業の譲渡又は譲受け» «銀行» «債権者» «信託を受けた者» = true

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等»)
    (c t : Ref «民法».«人») : Decidable («第三十四条第五項の相当の財産» w b x c t) := by
  unfold «第三十四条第五項の相当の財産»; infer_instance

-- PLACEHOLDER 416AC0000000154:2/2 «第三十四条第五項の信託会社又は信託業務を営む他の金融機関»
/-- 第五項: 信託会社（信託業法第二条第二項）又は信託業務を営む他の金融機関（金融機関の信託業務の兼営等に
関する法律第一条第一項の認可を受けた金融機関であつて、当該銀行以外のもの）。これらの法律が符号化されるまでは、
信託会社又は信託業務を営む金融機関であるかを入力とする。 -/
@[provision "34/5", term "信託会社若しくは信託業務を営む他の金融機関"
    en "trust company or other financial institution carrying on trust business" status "external"]
def «第三十四条第五項の信託会社又は信託業務を営む他の金融機関» (w : «第三十四条の事実»)
    («銀行» «信託を受ける者» : Ref «民法».«人») : Prop :=
  w.«信託会社又は信託業務を営む金融機関である» «信託を受ける者» = true ∧ «信託を受ける者» ≠ «銀行»

instance (w : «第三十四条の事実») (b t : Ref «民法».«人») :
    Decidable («第三十四条第五項の信託会社又は信託業務を営む他の金融機関» w b t) := by
  unfold «第三十四条第五項の信託会社又は信託業務を営む他の金融機関»; infer_instance

/-- 第五項ただし書: 当該事業の全部の譲渡又は譲受けをしても当該債権者を害するおそれがない（判断を要する。）。 -/
@[provision "34/5", term "当該事業の全部の譲渡又は譲受けをしても当該債権者を害するおそれがない"
    en "the transfer or acquisition of the entire business is not likely to harm the creditor" status "open"]
def «第三十四条第五項_債権者を害するおそれがない» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等»)
    («債権者» : Ref «民法».«人») : Prop :=
  w.«第三十四条_事業の全部の譲渡又は譲受けをしても債権者を害するおそれがない»
    «事業の譲渡又は譲受け» «銀行» «債権者» = true

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等»)
    (c : Ref «民法».«人») : Decidable («第三十四条第五項_債権者を害するおそれがない» w b x c) := by
  unfold «第三十四条第五項_債権者を害するおそれがない»; infer_instance

/-- 第五項: 債権者が第一項の期間内に異議を述べたときは、当該銀行は、弁済し、又は相当の担保を提供し、
若しくは当該債権者に弁済を受けさせることを目的として信託会社若しくは信託業務を営む他の金融機関に
相当の財産を信託しなければならない（期限の定めがない。当該債権者に対して負う。）。ただし、当該事業の全部の
譲渡又は譲受けをしても当該債権者を害するおそれがないときは、この限りでない。 -/
@[provision "34/5", term "債権者が第一項の期間内に異議を述べたときは、当該銀行は、弁済し、又は相当の担保を提供し、若しくは当該債権者に弁済を受けさせることを目的として信託会社若しくは信託業務を営む他の金融機関に相当の財産を信託しなければならない。ただし、当該事業の全部の譲渡又は譲受けをしても当該債権者を害するおそれがないときは、この限りでない"
    en "when a creditor has stated an objection within the period under paragraph (1), the bank shall pay, provide reasonable security, or entrust reasonable property to a trust company or another financial institution carrying on trust business for the purpose of having the creditor receive payment; this does not apply when the transfer or acquisition of the entire business is not likely to harm the creditor"]
def «第三十四条第五項_弁済等の義務» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等»)
    («債権者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条第一項の決議又は決定がされたとき» w «銀行» «事業の譲渡又は譲受け» ∧
      «第三十四条_期間内に異議を述べた» w «銀行» «事業の譲渡又は譲受け» «債権者» ∧
      ¬ «第三十四条第五項_債権者を害するおそれがない» w «銀行» «事業の譲渡又は譲受け» «債権者» then
    some { obligor := .person «銀行», owedTo := .person «債権者», deadline := .continuing }
  else none

/-- 第五項: 当該債権者について弁済等の義務を果たした（義務が生じていれば、弁済し、又は相当の担保を提供し、
若しくは信託会社若しくは信託業務を営む他の金融機関に相当の財産を信託した。）。 -/
@[provision "34/5", term "弁済し、又は相当の担保を提供し、若しくは当該債権者に弁済を受けさせることを目的として信託会社若しくは信託業務を営む他の金融機関に相当の財産を信託し"
    en "paid, provided reasonable security, or entrusted reasonable property to a trust company or another financial institution carrying on trust business for the purpose of having the creditor receive payment"]
def «第三十四条第五項_債権者への弁済等の義務を履行した» (w : «第三十四条の事実»)
    («銀行» : Ref «民法».«人») («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等»)
    («債権者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第三十四条第五項_弁済等の義務» w «銀行» «事業の譲渡又は譲受け» «債権者»).toList,
    w.«第三十四条第五項_弁済した» «事業の譲渡又は譲受け» «銀行» «債権者» = true ∨
    (w.«第三十四条第五項_担保を提供した» «事業の譲渡又は譲受け» «銀行» «債権者» = true ∧
      «第三十四条第五項の相当の担保» w «銀行» «事業の譲渡又は譲受け» «債権者») ∨
    ∃ t ∈ w.«第三十四条第五項_財産を信託した者» «事業の譲渡又は譲受け» «銀行» «債権者»,
      «第三十四条第五項の信託会社又は信託業務を営む他の金融機関» w «銀行» t ∧
      «第三十四条第五項の相当の財産» w «銀行» «事業の譲渡又は譲受け» «債権者» t

instance (w : «第三十四条の事実») (b : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等»)
    (c : Ref «民法».«人») :
    Decidable («第三十四条第五項_債権者への弁済等の義務を履行した» w b x c) := by
  unfold «第三十四条第五項_債権者への弁済等の義務を履行した»; infer_instance

end «銀行法»
