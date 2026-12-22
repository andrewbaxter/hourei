import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2

/-! # 銀行法施行令 第四条の二（銀行の特定関係者）

銀行法第十三条の二本文の「政令で定める特殊の関係のある者」（特定関係者）を定める第一項
各号と、そこで用いる「親法人等」「子法人等」（第二項）及び「関連法人等」（第三項）を
符号化する。

関係による符号化（`Horei.Relation`）:
* 人（銀行、法人等、個人である株主・銀行代理業者）はすべて `Ref «民法».«人»` である。銀行、子会社、
  銀行主要株主、銀行持株会社、銀行代理業者、所属銀行、議決権の数、会社は銀行法第二条の定義
  （状況 `«銀行法».«第二条の事実»`）による。旧符号化の番号による参照（`«主体»`・`«関係者»`）はなくなった。
* 親法人等（他の法人等の意思決定機関を支配している法人等）及び関連法人等（重要な影響を与える
  ことができる他の法人等）は内閣府令（銀行法施行規則第十四条の七）で定めるものである。内閣府令に
  該当する支配・影響の一の関係を実体（`«法人等の間の関係»`）とし、支配し又は影響を与える法人等
  （一又は二以上、合わせて）と相手方の他の法人等をその事実とする（状況 `«法人等の支配の事実»`）。
  各法人等には、その法人等が支配し又は影響を与える者の一である関係の一覧を問う（子法人等・関連法人等を
  法人等の側から求めるため。銀行法第二条の議決権の保有と同じ向き。）。
* 第二項後段のみなしは、法人等とその子法人等が支配する関係から子法人等を順に求め、増えなくなるまで
  （千回を上限として）繰り返す（銀行法第二条第八項の子会社と同じ。旧符号化は関係の数だけ繰り返した。）。
* 第一項各号の「銀行持株会社」「親法人等」「特定個人銀行主要株主」「銀行代理業者」のように、当該銀行と
  特殊の関係のある者を経由して定まる者は、この状況の人（`«民法».«人の事実».«この状況の人»`。挙げたものが
  すべてであるとして判断する。）から探す（第十二条の二と同じ。）。
* 第十号・第十三号の「会社、組合その他これらに準ずる事業体」のうち会社は銀行法第二条の
  `«会社»` により、組合その他これらに準ずる事業体（外国のものを含む。）であるかは人の事実とする。
  総株主等の議決権が零の事業体については、百分率による保有割合の要件は満たさないものとする。
  第十号イ括弧書の「当該法人等」は、特定個人銀行主要株主が議決権を保有する発行者から探す。
* 「当該銀行及び前各号に掲げる者を除く」等の除外は号ごとの「掲げる者」の定義に書く（前各号に掲げる者は、
  前各号の除外前の要件のいずれかに当たる者と同じ範囲である。）。特殊の関係のある者は、各号に掲げる者の
  いずれかである。-/

-- lint: allow reference 4_2/3 「第一項に規定する「関連法人等」」は語が用いられる項を示すにとどまり、第三項の定義は第一項の定義に依存しない。

-- lint: allow party 4_2/1/7 「前各号に掲げる者」は本条第一号から第六号までの者であり、«第七号に掲げる者» がそれらの号の要件で除外している（第四条の二の二第二項の各号ではない。）。
-- lint: allow party 4_2/1/11 第七号と同じ理由による（本条第一号から第十号まで）。
-- lint: allow party 4_2/1/12 第七号と同じ理由による（本条第一号から第十一号まで）。
-- lint: allow party 4_2/1/13 第七号と同じ理由による（本条第一号から第十二号まで）。
-- lint: allow party 4_2/3 「役員若しくは使用人である者」は関連法人等の内閣府令で定める定義の中で法人等の使用人を述べる語であり、電子決済等取扱業者の使用人（«第十六条の八の二_使用人»）ではない。

open Horei

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

open «銀行法»

/-! ## 第二項・第三項 親法人等・子法人等・関連法人等 -/

/-- 第二項・第三項: 一又は二以上の法人等が合わせて、他の法人等の意思決定機関を支配し、又はその
財務及び営業若しくは事業の方針の決定に対して重要な影響を与えることができる一の関係（いずれも
内閣府令で定めるものに当たるもの）。 -/
@[provision "4_2/2", term "意思決定機関を支配" en "control of a decision-making body (one relationship of control or influence)", entity]
structure «法人等の間の関係» where
  deriving Repr, DecidableEq

/-- 第二項・第三項の判断に必要な、法人等の間の支配及び影響の関係に関する事実。 -/
@[provision "4_2", situation]
structure «法人等の支配の事実» where
  /-- 第二項: その法人等が（単独で又は他の法人等と合わせて）他の法人等の意思決定機関を支配している
  関係として内閣府令で定めるもの（その法人等が支配する者の一であるものをすべて挙げる。委任事項）。 -/
  «意思決定機関の支配の関係» : Ref «民法».«人» → List (Ref «法人等の間の関係»)
  /-- 第三項: その法人等が（単独で又は他の法人等と合わせて）出資、役員等の就任、融資、債務の保証若しくは
  担保の提供、技術の提供又は営業上若しくは事業上の取引等を通じて、他の法人等の財務及び営業又は事業の
  方針の決定に対して重要な影響を与えることができる関係として内閣府令で定めるもの（すべて挙げる。委任事項）。 -/
  «重要な影響の関係» : Ref «民法».«人» → List (Ref «法人等の間の関係»)
  /-- その関係において支配し、又は影響を与える法人等（合わせて支配等をする者すべて）。 -/
  «支配等をする法人等» : Ref «法人等の間の関係» → List (Ref «民法».«人»)
  /-- その関係において支配され、又は影響を受ける他の法人等。 -/
  «相手方の法人等» : Ref «法人等の間の関係» → Ref «民法».«人»
attribute [provision "4_2/2", term "他の法人等の意思決定機関を支配している法人等として内閣府令で定めるもの" en "relationships specified by Cabinet Office Ordinance in which an entity controls the decision-making body of another entity"] «銀行法施行令».«法人等の支配の事実».«意思決定機関の支配の関係»
attribute [provision "4_2/3", term "重要な影響を与えることができる他の法人等（子法人等を除く。）として内閣府令で定めるもの" en "relationships specified by Cabinet Office Ordinance in which an entity can materially influence another entity"] «銀行法施行令».«法人等の支配の事実».«重要な影響の関係»
attribute [provision "4_2/2", term "支配している法人等" en "controlling entity"] «銀行法施行令».«法人等の支配の事実».«支配等をする法人等»
attribute [provision "4_2/2", term "他の法人等" en "other entity that is controlled or influenced"] «銀行法施行令».«法人等の支配の事実».«相手方の法人等»

/-- 第二項: 「法人等たち」が（合わせて）他の法人等の意思決定機関を支配している法人等として内閣府令で
定めるものに当たる（委任事項）。関係 r は、「法人等たち」に含まれる者だけで（合わせて）他の法人等を
支配するものである。 -/
@[provision "4_2/2", term "他の法人等の意思決定機関を支配している法人等として内閣府令で定めるもの"
    en "entities specified by Cabinet Office Ordinance as controlling the decision-making body of another entity"
    status "delegated"]
def «内閣府令で定める意思決定機関の支配» (w : «法人等の支配の事実»)
    («法人等たち» : List (Ref «民法».«人»)) («他の法人等» : Ref «民法».«人») : Prop :=
  ∃ r ∈ «法人等たち».flatMap w.«意思決定機関の支配の関係»,
    w.«相手方の法人等» r = «他の法人等» ∧ w.«支配等をする法人等» r ≠ [] ∧
    ∀ k ∈ w.«支配等をする法人等» r, k ∈ «法人等たち»

instance (w : «法人等の支配の事実») (ps : List (Ref «民法».«人») ) (c : Ref «民法».«人») :
    Decidable («内閣府令で定める意思決定機関の支配» w ps c) := by
  unfold «内閣府令で定める意思決定機関の支配»; infer_instance

/-- 第二項: 法人等及び既に子法人等とされた法人等 s 又は子法人等のみが意思決定機関を支配している
他の法人等。候補は、それらの者が支配する者の一である関係の相手方である。 -/
@[provision "4_2/2", term "親法人等及び子法人等又は子法人等が他の法人等の意思決定機関を支配している場合における当該他の法人等"
    en "another entity whose decision-making body is controlled by a parent entity and its subsidiary entities, or by subsidiary entities"]
def «子法人等とされる法人等» (w : «法人等の支配の事実») («法人等» : Ref «民法».«人»)
    (s : List (Ref «民法».«人»)) : List (Ref «民法».«人») :=
  ((«法人等» :: s).flatMap (fun p => (w.«意思決定機関の支配の関係» p).map w.«相手方の法人等»)).eraseDups.filter
    (fun c => decide (c ≠ «法人等» ∧ «内閣府令で定める意思決定機関の支配» w («法人等» :: s) c))

/-- 第二項後段: みなしを繰り返し適用する。子法人等が増えなくなれば、そこで止まる（`n` は繰返しの上限）。 -/
@[provision "4_2/2", term "その親法人等の子法人等とみなす" en "deemed subsidiary entities of the parent entity"]
def «子法人等の探索» (w : «法人等の支配の事実») («法人等» : Ref «民法».«人») :
    Nat → List (Ref «民法».«人») → List (Ref «民法».«人»)
  | 0, s => s
  | n + 1, s =>
    let t := «子法人等とされる法人等» w «法人等» s
    if t.length ≤ s.length then s else «子法人等の探索» w «法人等» n t

/-- 第二項: 法人等の子法人等の一覧。後段のみなし（親法人等及び子法人等又は子法人等が他の法人等の
意思決定機関を支配している場合の当該他の法人等は子法人等とみなす。）を、子法人等が増えなくなるまで
（千回を上限として）繰り返して適用する。 -/
@[provision "4_2/2", term "この場合において、親法人等及び子法人等又は子法人等が他の法人等の意思決定機関を支配している場合における当該他の法人等は、その親法人等の子法人等とみなす"
    en "in this case, another entity whose decision-making body is controlled by a parent entity and its subsidiary entities, or by subsidiary entities, is deemed a subsidiary entity of the parent entity"]
def «子法人等の一覧» (w : «法人等の支配の事実») («法人等» : Ref «民法».«人») : List (Ref «民法».«人») :=
  «子法人等の探索» w «法人等» 1000 []

/-- 第二項: 「子法人等」とは、親法人等によりその意思決定機関を支配されている他の法人等をいう
（みなしを含む。）。「他の法人等」は「法人等」の子法人等である。 -/
@[provision "4_2/2", term "「子法人等」とは、親法人等によりその意思決定機関を支配されている他の法人等をいう。この場合において、親法人等及び子法人等又は子法人等が他の法人等の意思決定機関を支配している場合における当該他の法人等は、その親法人等の子法人等とみなす"
    en "\"subsidiary entity\" means another entity whose decision-making body is controlled by a parent entity; in this case, another entity controlled by a parent entity and its subsidiary entities, or by subsidiary entities, is deemed a subsidiary entity of the parent entity"]
def «子法人等» (w : «法人等の支配の事実») («法人等» «他の法人等» : Ref «民法».«人») : Prop :=
  «他の法人等» ∈ «子法人等の一覧» w «法人等»

instance (w : «法人等の支配の事実») (p c : Ref «民法».«人») : Decidable («子法人等» w p c) := by
  unfold «子法人等»; infer_instance

/-- 第二項: 「親法人等」とは、他の法人等の意思決定機関を支配している法人等として内閣府令で
定めるものをいう。「法人等」は「他の法人等」の親法人等である（他の法人等は法人等の子法人等である。）。 -/
@[provision "4_2/2", term "前項及びこの項において「親法人等」とは、他の法人等の意思決定機関を支配している法人等として内閣府令で定めるものをいい"
    en "in the preceding paragraph and this paragraph, \"parent entity\" means an entity specified by Cabinet Office Ordinance as controlling the decision-making body of another entity"]
def «親法人等» (w : «法人等の支配の事実») («法人等» «他の法人等» : Ref «民法».«人») : Prop :=
  «子法人等» w «法人等» «他の法人等»

instance (w : «法人等の支配の事実») (p c : Ref «民法».«人») : Decidable («親法人等» w p c) := by
  unfold «親法人等»; infer_instance

/-- 第三項: 法人等（その子法人等を含む。）が重要な影響を与えることができる他の法人等（子法人等を除く。）
として内閣府令で定めるものに当たる（委任事項）。 -/
@[provision "4_2/3", term "重要な影響を与えることができる他の法人等（子法人等を除く。）として内閣府令で定めるもの"
    en "other entities (excluding subsidiary entities) specified by Cabinet Office Ordinance as subject to material influence"
    status "delegated"]
def «内閣府令で定める重要な影響» (w : «法人等の支配の事実») («法人等» «他の法人等» : Ref «民法».«人») :
    Prop :=
  «他の法人等» ≠ «法人等» ∧ ¬ «子法人等» w «法人等» «他の法人等» ∧
  ∃ r ∈ («法人等» :: «子法人等の一覧» w «法人等»).flatMap w.«重要な影響の関係»,
    w.«相手方の法人等» r = «他の法人等» ∧ w.«支配等をする法人等» r ≠ [] ∧
    ∀ k ∈ w.«支配等をする法人等» r, k ∈ «法人等» :: «子法人等の一覧» w «法人等»

instance (w : «法人等の支配の事実») (p c : Ref «民法».«人») :
    Decidable («内閣府令で定める重要な影響» w p c) := by
  unfold «内閣府令で定める重要な影響»; infer_instance

/-- 第三項: 「関連法人等」とは、法人等（当該法人等の子法人等を含む。）が出資、取締役その他これに
準ずる役職への当該法人等の役員若しくは使用人である者若しくはこれらであつた者の就任、融資、
債務の保証若しくは担保の提供、技術の提供又は営業上若しくは事業上の取引等を通じて、財務及び
営業又は事業の方針の決定に対して重要な影響を与えることができる他の法人等（子法人等を除く。）
として内閣府令で定めるものをいう。「他の法人等」は「法人等」の関連法人等である。出資等の手段は重要な
影響を与える手段の例示であり、判断は内閣府令の定める重要な影響の関係による。 -/
@[provision "4_2/3", term "第一項に規定する「関連法人等」とは、法人等（当該法人等の子法人等（前項に規定する子法人等をいう。第十六条の八の二第一項第二号及び第三項、第十七条の二第二項並びに第十七条の三第三項を除き、以下同じ。）を含む。）が出資、取締役その他これに準ずる役職への当該法人等の役員若しくは使用人である者若しくはこれらであつた者の就任、融資、債務の保証若しくは担保の提供、技術の提供又は営業上若しくは事業上の取引等を通じて、財務及び営業又は事業の方針の決定に対して重要な影響を与えることができる他の法人等（子法人等を除く。）として内閣府令で定めるものをいう"
    en "\"affiliated entity\" as prescribed in paragraph (1) means another entity (excluding subsidiary entities) specified by Cabinet Office Ordinance as one whose financial and operational or business policy decisions an entity (including its subsidiary entities) can materially influence through investment, appointment of its officers or employees (current or former) as directors or equivalent, loans, guarantees of obligations or provision of collateral, provision of technology, or business transactions"]
def «関連法人等» (w : «法人等の支配の事実») («法人等» «他の法人等» : Ref «民法».«人») : Prop :=
  «内閣府令で定める重要な影響» w «法人等» «他の法人等»

instance (w : «法人等の支配の事実») (p c : Ref «民法».«人») : Decidable («関連法人等» w p c) := by
  unfold «関連法人等»; infer_instance

/-! ## 第一項の事実 -/

/-- 第四条の二第一項の判断に必要な事実（銀行法第二条の事実と法人等の間の関係に加えて問うもの）。 -/
@[provision "4_2/1/10", situation]
structure «特定関係者の判断の事実» extends «銀行法».«第二条の事実», «法人等の支配の事実» where
  /-- 第一項第十号・第十三号: その者が組合その他これらに準ずる事業体（会社を除き、外国におけるこれらに
  相当するものを含む。）であるか（会社でない場合に限つて問う。）。 -/
  «組合その他これらに準ずる事業体である» : Ref «民法».«人» → Bool
attribute [provision "4_2/1/10", term "組合その他これらに準ずる事業体" en "partnership or other equivalent business entity"] «銀行法施行令».«特定関係者の判断の事実».«組合その他これらに準ずる事業体である»

/-! ## 第一項第十号・第十三号 法人等（会社、組合その他これらに準ずる事業体） -/

/-- 第一項第十号・第十三号: 会社、組合その他これらに準ずる事業体（外国におけるこれらに相当する
ものを含み、当該銀行を除く。）（これらの号において「法人等」という。）。 -/
@[provision "4_2/1/10", term "会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含み、当該銀行を除く。以下この号において「法人等」という"
    en "company, partnership or other comparable business entity (including foreign equivalents, excluding the bank; \"entity\" in this item)"]
def «第十号の法人等» (w : «特定関係者の判断の事実») («当該銀行» «法人等» : Ref «民法».«人») : Prop :=
  «法人等» ≠ «当該銀行» ∧
  («会社» w.«to人及び法人の事実» «法人等» ∨ w.«組合その他これらに準ずる事業体である» «法人等» = true)

instance (w : «特定関係者の判断の事実») (b c : Ref «民法».«人») : Decidable («第十号の法人等» w b c) := by
  unfold «第十号の法人等»; infer_instance

/-- 第十号イ・第十三号イ: 個人 s がその総株主等の議決権の百分の五十を超える議決権を保有する
法人等（総株主等の議決権が零のものを除く。）。 -/
@[provision "4_2/1/10/1", term "その総株主等の議決権の百分の五十を超える議決権を保有する法人等"
    en "entity more than fifty percent of whose voting rights of all shareholders, etc. are held"]
def «百分の五十を超える議決権を保有する法人等» (w : «特定関係者の判断の事実»)
    («当該銀行» s «法人等» : Ref «民法».«人») : Prop :=
  «第十号の法人等» w «当該銀行» «法人等» ∧ «総株主等の議決権» w.«to人及び法人の事実» «法人等» > 0 ∧
  «過半数の議決権を保有する» w.«to子会社の事実» [s] «法人等»

instance (w : «特定関係者の判断の事実») (b s c : Ref «民法».«人») :
    Decidable («百分の五十を超える議決権を保有する法人等» w b s c) := by
  unfold «百分の五十を超える議決権を保有する法人等»; infer_instance

/-- 第十号イ・第十三号イ: 個人 s がその総株主等の議決権の百分の五十を超える議決権を保有する
法人等（当該法人等の子法人等及び関連法人等を含む。）。q はそのいずれかである。当該法人等は、s が
議決権を保有する発行者から探す。 -/
@[provision "4_2/1/10/1", term "その総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該法人等の子法人等及び関連法人等を含む。）"
    en "entity more than fifty percent of whose voting rights are held (including its subsidiary entities and affiliated entities)"]
def «イ_過半数保有の法人等とその子法人等及び関連法人等» (w : «特定関係者の判断の事実»)
    («当該銀行» s q : Ref «民法».«人») : Prop :=
  q ≠ «当該銀行» ∧
  («百分の五十を超える議決権を保有する法人等» w «当該銀行» s q ∨
    ∃ c ∈ (w.«保有する議決権» s).map w.«議決権の発行者»,
      «百分の五十を超える議決権を保有する法人等» w «当該銀行» s c ∧
      («子法人等» w.«to法人等の支配の事実» c q ∨ «関連法人等» w.«to法人等の支配の事実» c q))

instance (w : «特定関係者の判断の事実») (b s q : Ref «民法».«人») :
    Decidable («イ_過半数保有の法人等とその子法人等及び関連法人等» w b s q) := by
  unfold «イ_過半数保有の法人等とその子法人等及び関連法人等»; infer_instance

/-- 第十号ロ・第十三号ロ: 個人 s がその総株主等の議決権の百分の二十以上百分の五十以下の議決権を
保有する法人等 q（総株主等の議決権が零のものを除く。）。 -/
@[provision "4_2/1/10/2", term "その総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する法人等"
    en "entity twenty percent or more and fifty percent or less of whose voting rights of all shareholders, etc. are held"]
def «ロ_百分の二十以上百分の五十以下保有の法人等» (w : «特定関係者の判断の事実»)
    («当該銀行» s q : Ref «民法».«人») : Prop :=
  «第十号の法人等» w «当該銀行» q ∧ «総株主等の議決権» w.«to人及び法人の事実» q > 0 ∧
  «保有する議決権の数» w.«to子会社の事実» s q * 100 ≥ «総株主等の議決権» w.«to人及び法人の事実» q * 20 ∧
  «保有する議決権の数» w.«to子会社の事実» s q * 100 ≤ «総株主等の議決権» w.«to人及び法人の事実» q * 50

instance (w : «特定関係者の判断の事実») (b s q : Ref «民法».«人») :
    Decidable («ロ_百分の二十以上百分の五十以下保有の法人等» w b s q) := by
  unfold «ロ_百分の二十以上百分の五十以下保有の法人等»; infer_instance

/-! ## 第一項 各号（除外前の要件） -/

/-- 第一号: 当該銀行の子会社。 -/
@[provision "4_2/1/1", term "当該銀行の子会社" en "subsidiary company of the bank"]
def «第一号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «子会社» w.«to子会社の事実» «当該銀行» q

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第一号の要件» w b q) := by
  unfold «第一号の要件»; infer_instance

/-- 第二号: 当該銀行の主要株主基準値以上の数の議決権を保有する銀行主要株主。 -/
@[provision "4_2/1/2", term "当該銀行の主要株主基準値以上の数の議決権を保有する銀行主要株主"
    en "bank major shareholder holding voting rights of the bank at or above the major shareholder threshold"]
def «第二号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «銀行主要株主» w.«to銀行主要株主の事実» q «当該銀行»

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第二号の要件» w b q) := by
  unfold «第二号の要件»; infer_instance

/-- 第三号: 当該銀行を子会社とする銀行持株会社。 -/
@[provision "4_2/1/3", term "当該銀行を子会社とする銀行持株会社" en "bank holding company having the bank as its subsidiary company"]
def «第三号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «銀行持株会社» w.«to持株会社の事実» q ∧ «子会社» w.«to子会社の事実» q «当該銀行»

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第三号の要件» w b q) := by
  unfold «第三号の要件»; infer_instance

/-- 第四号（除外前）: 前号に掲げる銀行持株会社の子会社。銀行持株会社はこの状況の人から探す。 -/
@[provision "4_2/1/4", term "前号に掲げる銀行持株会社の子会社" en "subsidiary company of the bank holding company in the preceding item"]
def «第四号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ∃ h ∈ w.«この状況の人», «第三号の要件» w «当該銀行» h ∧ «子会社» w.«to子会社の事実» h q

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第四号の要件» w b q) := by
  unfold «第四号の要件»; infer_instance

/-- 第五号（除外前）: 当該銀行の子法人等。 -/
@[provision "4_2/1/5", term "当該銀行の子法人等" en "subsidiary entity of the bank"]
def «第五号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «子法人等» w.«to法人等の支配の事実» «当該銀行» q

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第五号の要件» w b q) := by
  unfold «第五号の要件»; infer_instance

/-- 第六号（除外前）: 当該銀行を子法人等とする親法人等。 -/
@[provision "4_2/1/6", term "当該銀行を子法人等とする親法人等" en "parent entity having the bank as its subsidiary entity"]
def «第六号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «親法人等» w.«to法人等の支配の事実» q «当該銀行»

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第六号の要件» w b q) := by
  unfold «第六号の要件»; infer_instance

/-- 第七号（除外前）: 当該銀行を子法人等とする親法人等の子法人等。親法人等はこの状況の人から探す。 -/
@[provision "4_2/1/7", term "当該銀行を子法人等とする親法人等の子法人等" en "subsidiary entity of a parent entity having the bank as its subsidiary entity"]
def «第七号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«この状況の人»,
    «親法人等» w.«to法人等の支配の事実» m «当該銀行» ∧ «子法人等» w.«to法人等の支配の事実» m q

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第七号の要件» w b q) := by
  unfold «第七号の要件»; infer_instance

/-- 第八号: 当該銀行の関連法人等。 -/
@[provision "4_2/1/8", term "当該銀行の関連法人等" en "affiliated entity of the bank"]
def «第八号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «関連法人等» w.«to法人等の支配の事実» «当該銀行» q

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第八号の要件» w b q) := by
  unfold «第八号の要件»; infer_instance

/-- 第九号（除外前）: 当該銀行を子法人等とする親法人等の関連法人等。親法人等はこの状況の人から探す。 -/
@[provision "4_2/1/9", term "当該銀行を子法人等とする親法人等の関連法人等" en "affiliated entity of a parent entity having the bank as its subsidiary entity"]
def «第九号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  ∃ m ∈ w.«この状況の人»,
    «親法人等» w.«to法人等の支配の事実» m «当該銀行» ∧ «関連法人等» w.«to法人等の支配の事実» m q

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第九号の要件» w b q) := by
  unfold «第九号の要件»; infer_instance

/-- 第十号: 当該銀行の主要株主基準値以上の数の議決権を保有する銀行主要株主のうち、その保有する
当該銀行に係る議決権が当該銀行の総株主の議決権の百分の五十を超えるもの（個人に限る。
「特定個人銀行主要株主」）。 -/
@[provision "4_2/1/10", term "当該銀行の主要株主基準値以上の数の議決権を保有する銀行主要株主のうちその保有する当該銀行に係る議決権が当該銀行の総株主の議決権の百分の五十を超えるもの（個人に限る。以下この号において「特定個人銀行主要株主」という"
    en "bank major shareholder holding voting rights at or above the threshold whose voting rights in the bank exceed fifty percent of all shareholders' voting rights (limited to individuals; \"specified individual bank major shareholder\")"]
def «特定個人銀行主要株主» (w : «特定関係者の判断の事実») («当該銀行» «特定個人銀行主要株主» : Ref «民法».«人») :
    Prop :=
  «民法».«個人» (w.«人としての事実» «特定個人銀行主要株主») ∧
  «銀行主要株主» w.«to銀行主要株主の事実» «特定個人銀行主要株主» «当該銀行» ∧
  «過半数の議決権を保有する» w.«to子会社の事実» [«特定個人銀行主要株主»] «当該銀行»

instance (w : «特定関係者の判断の事実») (b s : Ref «民法».«人») : Decidable («特定個人銀行主要株主» w b s) := by
  unfold «特定個人銀行主要株主»; infer_instance

/-- 第十号イ: 特定個人銀行主要株主がその総株主等の議決権の百分の五十を超える議決権を保有する
法人等（当該法人等の子法人等及び関連法人等を含む。）。特定個人銀行主要株主はこの状況の人から探す。 -/
@[provision "4_2/1/10/1", term "当該特定個人銀行主要株主がその総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該法人等の子法人等及び関連法人等を含む。）"
    en "entity more than fifty percent of whose voting rights are held by the specified individual bank major shareholder (including its subsidiary entities and affiliated entities)"]
def «第十号イ» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ∃ s ∈ w.«この状況の人», «特定個人銀行主要株主» w «当該銀行» s ∧
    «イ_過半数保有の法人等とその子法人等及び関連法人等» w «当該銀行» s q

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第十号イ» w b q) := by
  unfold «第十号イ»; infer_instance

/-- 第十号ロ: 特定個人銀行主要株主がその総株主等の議決権の百分の二十以上百分の五十以下の議決権を
保有する法人等。 -/
@[provision "4_2/1/10/2", term "当該特定個人銀行主要株主がその総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する法人等"
    en "entity twenty percent or more and fifty percent or less of whose voting rights are held by the specified individual bank major shareholder"]
def «第十号ロ» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ∃ s ∈ w.«この状況の人», «特定個人銀行主要株主» w «当該銀行» s ∧
    «ロ_百分の二十以上百分の五十以下保有の法人等» w «当該銀行» s q

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第十号ロ» w b q) := by
  unfold «第十号ロ»; infer_instance

/-- 第十号: 特定個人銀行主要株主に係るイ又はロに掲げる法人等。 -/
@[provision "4_2/1/10", term "当該銀行の主要株主基準値以上の数の議決権を保有する銀行主要株主のうちその保有する当該銀行に係る議決権が当該銀行の総株主の議決権の百分の五十を超えるもの（個人に限る。以下この号において「特定個人銀行主要株主」という。）に係る次に掲げる会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含み、当該銀行を除く。以下この号において「法人等」という。）"
    en "the following companies, partnerships or comparable business entities (including foreign equivalents, excluding the bank) pertaining to a specified individual bank major shareholder"]
def «第十号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «第十号イ» w «当該銀行» q ∨ «第十号ロ» w «当該銀行» q

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第十号の要件» w b q) := by
  unfold «第十号の要件»; infer_instance

/-- 第十一号: 当該銀行を所属銀行（法第二条第十六項）とする銀行代理業者（同条第十五項）。 -/
@[provision "4_2/1/11", term "当該銀行を所属銀行（法第二条第十六項に規定する所属銀行をいう。以下同じ。）とする銀行代理業者（同条第十五項に規定する銀行代理業者をいう。以下同じ。）"
    en "bank agent whose principal bank is the bank (principal bank as prescribed in Article 2(16) of the Act; bank agent as prescribed in paragraph (15) of that Article)"]
def «当該銀行を所属銀行とする銀行代理業者» (w : «特定関係者の判断の事実») («当該銀行» «銀行代理業者» : Ref «民法».«人») :
    Prop :=
  «所属銀行» w.«to銀行代理業の事実» «銀行代理業者» «当該銀行»

instance (w : «特定関係者の判断の事実») (b a : Ref «民法».«人») :
    Decidable («当該銀行を所属銀行とする銀行代理業者» w b a) := by
  unfold «当該銀行を所属銀行とする銀行代理業者»; infer_instance

/-- 第十一号（除外前）: 当該銀行を所属銀行とする銀行代理業者並びに当該銀行代理業者の子法人等及び
関連法人等。銀行代理業者はこの状況の人から探す。 -/
@[provision "4_2/1/11", term "当該銀行を所属銀行（法第二条第十六項に規定する所属銀行をいう。以下同じ。）とする銀行代理業者（同条第十五項に規定する銀行代理業者をいう。以下同じ。）並びに当該銀行代理業者の子法人等及び関連法人等"
    en "bank agents whose principal bank is the bank and their subsidiary entities and affiliated entities"]
def «第十一号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«この状況の人», «当該銀行を所属銀行とする銀行代理業者» w «当該銀行» a ∧
    (a = q ∨ «子法人等» w.«to法人等の支配の事実» a q ∨ «関連法人等» w.«to法人等の支配の事実» a q)

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第十一号の要件» w b q) := by
  unfold «第十一号の要件»; infer_instance

/-- 第十二号（除外前）: 前号の銀行代理業者を子法人等とする親法人等並びに当該親法人等の子法人等及び
関連法人等。銀行代理業者と親法人等はこの状況の人から探す。 -/
@[provision "4_2/1/12", term "前号の銀行代理業者を子法人等とする親法人等並びに当該親法人等の子法人等及び関連法人等"
    en "parent entities having the bank agent in the preceding item as a subsidiary entity and their subsidiary entities and affiliated entities"]
def «第十二号の要件» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«この状況の人», «当該銀行を所属銀行とする銀行代理業者» w «当該銀行» a ∧
    ∃ m ∈ w.«この状況の人», «親法人等» w.«to法人等の支配の事実» m a ∧
      (m = q ∨ «子法人等» w.«to法人等の支配の事実» m q ∨ «関連法人等» w.«to法人等の支配の事実» m q)

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第十二号の要件» w b q) := by
  unfold «第十二号の要件»; infer_instance

/-- 第十三号: 当該銀行を所属銀行とする銀行代理業者（個人に限る。「個人銀行代理業者」）。 -/
@[provision "4_2/1/13", term "当該銀行を所属銀行とする銀行代理業者（個人に限る。以下この号において「個人銀行代理業者」という"
    en "bank agent whose principal bank is the bank (limited to individuals; \"individual bank agent\")"]
def «個人銀行代理業者» (w : «特定関係者の判断の事実») («当該銀行» «個人銀行代理業者» : Ref «民法».«人») : Prop :=
  «民法».«個人» (w.«人としての事実» «個人銀行代理業者») ∧
  «当該銀行を所属銀行とする銀行代理業者» w «当該銀行» «個人銀行代理業者»

instance (w : «特定関係者の判断の事実») (b a : Ref «民法».«人») : Decidable («個人銀行代理業者» w b a) := by
  unfold «個人銀行代理業者»; infer_instance

/-- 第十三号イ: 個人銀行代理業者がその総株主等の議決権の百分の五十を超える議決権を保有する
法人等（当該法人等の子法人等及び関連法人等を含む。）。個人銀行代理業者はこの状況の人から探す。 -/
@[provision "4_2/1/13/1", term "当該個人銀行代理業者がその総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該法人等の子法人等及び関連法人等を含む。）"
    en "entity more than fifty percent of whose voting rights are held by the individual bank agent (including its subsidiary entities and affiliated entities)"]
def «第十三号イ» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«この状況の人», «個人銀行代理業者» w «当該銀行» a ∧
    «イ_過半数保有の法人等とその子法人等及び関連法人等» w «当該銀行» a q

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第十三号イ» w b q) := by
  unfold «第十三号イ»; infer_instance

/-- 第十三号ロ: 個人銀行代理業者がその総株主等の議決権の百分の二十以上百分の五十以下の議決権を
保有する法人等。 -/
@[provision "4_2/1/13/2", term "当該個人銀行代理業者がその総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する法人等"
    en "entity twenty percent or more and fifty percent or less of whose voting rights are held by the individual bank agent"]
def «第十三号ロ» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«この状況の人», «個人銀行代理業者» w «当該銀行» a ∧
    «ロ_百分の二十以上百分の五十以下保有の法人等» w «当該銀行» a q

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第十三号ロ» w b q) := by
  unfold «第十三号ロ»; infer_instance

/-! ## 第一項 各号に掲げる者（除外を適用したもの） -/

/-- 第四号: 前号に掲げる銀行持株会社の子会社（当該銀行及び第一号に掲げる者を除く。）。 -/
@[provision "4_2/1/4", term "前号に掲げる銀行持株会社の子会社（当該銀行及び第一号に掲げる者を除く。）"
    en "subsidiary companies of the bank holding company in the preceding item (excluding the bank and the persons in item (i))"]
def «第四号に掲げる者» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  unless' («第四号の要件» w «当該銀行» q) (q = «当該銀行» ∨ «第一号の要件» w «当該銀行» q)

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第四号に掲げる者» w b q) := by
  unfold «第四号に掲げる者»; infer_instance

/-- 第五号: 当該銀行の子法人等（第一号に掲げる者を除く。）。 -/
@[provision "4_2/1/5", term "当該銀行の子法人等（第一号に掲げる者を除く。）"
    en "subsidiary entities of the bank (excluding the persons in item (i))"]
def «第五号に掲げる者» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  unless' («第五号の要件» w «当該銀行» q) («第一号の要件» w «当該銀行» q)

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第五号に掲げる者» w b q) := by
  unfold «第五号に掲げる者»; infer_instance

/-- 第六号: 当該銀行を子法人等とする親法人等（第二号及び第三号に掲げる者を除く。）。 -/
@[provision "4_2/1/6", term "当該銀行を子法人等とする親法人等（第二号及び第三号に掲げる者を除く。）"
    en "parent entities having the bank as a subsidiary entity (excluding the persons in items (ii) and (iii))"]
def «第六号に掲げる者» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  unless' («第六号の要件» w «当該銀行» q) («第二号の要件» w «当該銀行» q ∨ «第三号の要件» w «当該銀行» q)

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第六号に掲げる者» w b q) := by
  unfold «第六号に掲げる者»; infer_instance

/-- 第七号: 当該銀行を子法人等とする親法人等の子法人等（当該銀行及び前各号に掲げる者を除く。）。 -/
@[provision "4_2/1/7", term "当該銀行を子法人等とする親法人等の子法人等（当該銀行及び前各号に掲げる者を除く。）"
    en "subsidiary entities of a parent entity having the bank as a subsidiary entity (excluding the bank and the persons in the preceding items)"]
def «第七号に掲げる者» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  unless' («第七号の要件» w «当該銀行» q)
    (q = «当該銀行» ∨ «第一号の要件» w «当該銀行» q ∨ «第二号の要件» w «当該銀行» q ∨
      «第三号の要件» w «当該銀行» q ∨ «第四号の要件» w «当該銀行» q ∨ «第五号の要件» w «当該銀行» q ∨
      «第六号の要件» w «当該銀行» q)

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第七号に掲げる者» w b q) := by
  unfold «第七号に掲げる者»; infer_instance

/-- 第九号: 当該銀行を子法人等とする親法人等の関連法人等（前号に掲げる者を除く。）。 -/
@[provision "4_2/1/9", term "当該銀行を子法人等とする親法人等の関連法人等（前号に掲げる者を除く。）"
    en "affiliated entities of a parent entity having the bank as a subsidiary entity (excluding the persons in the preceding item)"]
def «第九号に掲げる者» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  unless' («第九号の要件» w «当該銀行» q) («第八号の要件» w «当該銀行» q)

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第九号に掲げる者» w b q) := by
  unfold «第九号に掲げる者»; infer_instance

/-- 第十一号: 当該銀行を所属銀行とする銀行代理業者並びに当該銀行代理業者の子法人等及び関連法人等
（当該銀行及び前各号に掲げる者を除く。）。 -/
@[provision "4_2/1/11", term "当該銀行を所属銀行（法第二条第十六項に規定する所属銀行をいう。以下同じ。）とする銀行代理業者（同条第十五項に規定する銀行代理業者をいう。以下同じ。）並びに当該銀行代理業者の子法人等及び関連法人等（当該銀行及び前各号に掲げる者を除く。）"
    en "bank agents whose principal bank is the bank and their subsidiary entities and affiliated entities (excluding the bank and the persons in the preceding items)"]
def «第十一号に掲げる者» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  unless' («第十一号の要件» w «当該銀行» q)
    (q = «当該銀行» ∨ «第一号の要件» w «当該銀行» q ∨ «第二号の要件» w «当該銀行» q ∨
      «第三号の要件» w «当該銀行» q ∨ «第四号の要件» w «当該銀行» q ∨ «第五号の要件» w «当該銀行» q ∨
      «第六号の要件» w «当該銀行» q ∨ «第七号の要件» w «当該銀行» q ∨ «第八号の要件» w «当該銀行» q ∨
      «第九号の要件» w «当該銀行» q ∨ «第十号の要件» w «当該銀行» q)

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第十一号に掲げる者» w b q) := by
  unfold «第十一号に掲げる者»; infer_instance

/-- 第十二号: 前号の銀行代理業者を子法人等とする親法人等並びに当該親法人等の子法人等及び
関連法人等（当該銀行及び前各号に掲げる者を除く。）。 -/
@[provision "4_2/1/12", term "前号の銀行代理業者を子法人等とする親法人等並びに当該親法人等の子法人等及び関連法人等（当該銀行及び前各号に掲げる者を除く。）"
    en "parent entities having the bank agent in the preceding item as a subsidiary entity and their subsidiary entities and affiliated entities (excluding the bank and the persons in the preceding items)"]
def «第十二号に掲げる者» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  unless' («第十二号の要件» w «当該銀行» q)
    (q = «当該銀行» ∨ «第一号の要件» w «当該銀行» q ∨ «第二号の要件» w «当該銀行» q ∨
      «第三号の要件» w «当該銀行» q ∨ «第四号の要件» w «当該銀行» q ∨ «第五号の要件» w «当該銀行» q ∨
      «第六号の要件» w «当該銀行» q ∨ «第七号の要件» w «当該銀行» q ∨ «第八号の要件» w «当該銀行» q ∨
      «第九号の要件» w «当該銀行» q ∨ «第十号の要件» w «当該銀行» q ∨ «第十一号の要件» w «当該銀行» q)

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第十二号に掲げる者» w b q) := by
  unfold «第十二号に掲げる者»; infer_instance

/-- 第十三号: 個人銀行代理業者に係るイ又はロに掲げる会社、組合その他これらに準ずる事業体（法人等）
（当該銀行及び前各号に掲げる者を除く。）。 -/
@[provision "4_2/1/13", term "当該銀行を所属銀行とする銀行代理業者（個人に限る。以下この号において「個人銀行代理業者」という。）に係る次に掲げる会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含み、当該銀行及び前各号に掲げる者を除く。以下この号において「法人等」という。）"
    en "the following companies, partnerships or comparable business entities (including foreign equivalents, excluding the bank and the persons in the preceding items) pertaining to an individual bank agent of the bank"]
def «第十三号に掲げる者» (w : «特定関係者の判断の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  unless' («第十三号イ» w «当該銀行» q ∨ «第十三号ロ» w «当該銀行» q)
    (q = «当該銀行» ∨ «第一号の要件» w «当該銀行» q ∨ «第二号の要件» w «当該銀行» q ∨
      «第三号の要件» w «当該銀行» q ∨ «第四号の要件» w «当該銀行» q ∨ «第五号の要件» w «当該銀行» q ∨
      «第六号の要件» w «当該銀行» q ∨ «第七号の要件» w «当該銀行» q ∨ «第八号の要件» w «当該銀行» q ∨
      «第九号の要件» w «当該銀行» q ∨ «第十号の要件» w «当該銀行» q ∨ «第十一号の要件» w «当該銀行» q ∨
      «第十二号の要件» w «当該銀行» q)

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («第十三号に掲げる者» w b q) := by
  unfold «第十三号に掲げる者»; infer_instance

/-! ## 第一項 特殊の関係のある者 -/

/-- 第一項: 法第十三条の二本文に規定する政令で定める特殊の関係のある者は、次に掲げる者とする。
「特殊の関係のある者」は銀行である「当該銀行」と特殊の関係のある者（特定関係者）である。各号に掲げる者の
いずれかに該当するかで判断する。 -/
@[provision "4_2/1", term "法第十三条の二本文に規定する政令で定める特殊の関係のある者は、次に掲げる者とする"
    en "the persons having a special relationship specified by Cabinet Order prescribed in the main clause of Article 13-2 of the Act are the persons listed below"]
def «特殊の関係のある者» (w : «特定関係者の判断の事実») («当該銀行» «特殊の関係のある者» : Ref «民法».«人») :
    Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  let q := «特殊の関係のある者»
  («第一号の要件» w «当該銀行» q ∨ «第二号の要件» w «当該銀行» q ∨ «第三号の要件» w «当該銀行» q ∨
    «第四号に掲げる者» w «当該銀行» q ∨ «第五号に掲げる者» w «当該銀行» q ∨
    «第六号に掲げる者» w «当該銀行» q ∨ «第七号に掲げる者» w «当該銀行» q ∨
    «第八号の要件» w «当該銀行» q ∨ «第九号に掲げる者» w «当該銀行» q ∨ «第十号の要件» w «当該銀行» q ∨
    «第十一号に掲げる者» w «当該銀行» q ∨ «第十二号に掲げる者» w «当該銀行» q ∨
    «第十三号に掲げる者» w «当該銀行» q)

instance (w : «特定関係者の判断の事実») (b q : Ref «民法».«人») : Decidable («特殊の関係のある者» w b q) := by
  unfold «特殊の関係のある者»; infer_instance

end «銀行法施行令»
