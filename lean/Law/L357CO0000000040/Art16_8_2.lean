import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_60_2
import Law.L356AC0000000059.Art52_60_13
import Law.L357CO0000000040.Art4_2

/-! # 銀行法施行令 第十六条の八の二（電子決済等取扱業者と密接な関係を有する者）

銀行法第五十二条の六十の十三の「密接な関係を有する者として政令で定める者」（第一項）、そこで用いる「親法人等」
（第二項）・「子法人等」（第三項）・「親会社等」「子会社等」「会社等」（第四項）・「関連会社等」（第五項）と、議決権の
保有の判定の委任（第六項）を符号化する。法第五十二条の六十の十三の委任の入力に答える（`defines` 属性）。

関係による符号化（`Horei.Relation`）:

* 電子決済等取扱業者と判断の対象となる者は人（`Ref «民法».«人»`）であり、規定は状況 `«第十六条の八の二の事実»`
  （第四条の二の `«特定関係者の判断の事実»`（銀行法第二条の事実と法人等の間の支配・影響の関係）と法第五十二条の
  六十の二の銀行等の事実を拡張する。）と、当該電子決済等取扱業者・対象となる者を受け取る。参照符号化の番号による
  参照（`«主体»`・`«関係者»`）と、取扱業者の記録・対象者の記録はなくなつた。
* 電子決済等取扱業者、会社、議決権の保有、総株主等の議決権は銀行法第二条による。「銀行等」は法第五十二条の六十の二
  第一項の `«第五十二条の六十の二第一項_銀行等»` を呼ぶ。
* 親会社等・子会社等（第四項）及び関連会社等（第五項）は、第四条の二第二項・第三項の親法人等・子法人等・関連法人等と
  同じ構成（内閣府令で定める支配・重要な影響の関係と、みなしによる子会社等の連鎖）なので、同条の状況
  `«法人等の支配の事実»` の支配・影響の関係（法人等の間の関係の実体）について同条の `«子法人等»`・`«関連法人等»` を
  呼ぶ（参照符号化は本条の関係の一覧から第四条の二の事実を組み立てた。本条の内閣府令（銀行法施行規則第三十四条の
  六十三の二十四）が符号化されたときに、その関係が施行規則第十四条の七のものと異なれば分ける。）。会社等であること
  （会社又は組合その他これらに準ずる事業体）は第二条の `«会社»` と第四条の二の人の事実
  `«組合その他これらに準ずる事業体である»` による。
* 第一項第一号の「役員」（法第五十二条の六十の四第一項第四号に規定する役員）は、同号が申請書の記載事項として
  定めるだけで者の判定の定義を持たないので、同号の文言（役員。外国電子決済等取扱業者にあつては、外国の法令上
  これと同様に取り扱われている者及び日本における代表者を含む。）により、当該電子決済等取扱業者における地位
  （`«就いている地位»`。通常の意味の役員の地位と、外国電子決済等取扱業者の日本における代表者）とする。法人である
  役員の職務を行うべき者は共通の事実 `«職務を行うべき者»`（役員である法人はこの状況の人から探す。）、使用人は
  共通の事実 `«法人の職員である»` による（参照符号化はいずれも番号の一覧の入力であつた。）。
* 親会社等、特定個人株主、特定個人株主が議決権を保有する会社等のように、当該電子決済等取扱業者から他の者を経由して
  定まる者は、この状況の人（`«この状況の人»`）から探す。
* 第一項柱書・第四号、第二項柱書・第三項柱書の「内閣府令で定める者」（施行規則第三十四条の六十三の二十三等、
  未符号化）は、当該電子決済等取扱業者と対象となる者の間の事実を読む委任事項の定義とする。
* 第六項の議決権の保有の判定（施行規則第三十四条の六十三の二十五、未符号化）は委任事項の定義
  `«第十六条の八の二_保有する議決権の数»` とし、内閣府令が符号化されるまでは第二条の `«保有する議決権の数»` による。
-/

-- lint: allow reference 16_8_2/1/1 法第五十二条の六十の四第一項第四号は申請書に役員の氏名を記載させるだけで、ある者が役員であるかを判定する定義を持たない（«第五十二条の六十の四第一項第四号_役員の氏名» は記載の有無）。役員の範囲を同号の文言により地位で判定する。
-- lint: allow reference 16_8_2/1/4 「前三号に掲げる者に準ずる者」は内閣府令で定める者の範囲を示す語にとどまり、前三号の該当性を判断に用いない。内閣府令で定める者に当たるかを委任事項の入力とする。
-- lint: allow reference 16_8_2/6 第六項は第二項第四号の議決権の保有の判定を内閣府令に委ねるもので、逆に第二項第四号（«第十六条の八の二第二項第四号イの会社等»・ロ）が本項の «第十六条の八の二_保有する議決権の数» を呼ぶ。
-- lint: allow party 16_8_2/5 「日本における代表者」は外国法人の役員に含める者の範囲を示す語であり、関連会社等の範囲は内閣府令に委ねられ（«関連法人等» を呼ぶ。）、本項はある者が代表者であるかを判断しない。«代表者» は施行規則第三十四条の七十二第一項第四号の定義で第三十四条の七十二の事実を読み、本条の状況はそれを持たない。

open Horei «銀行法»

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 事実 -/

/-- 第十六条の八の二の判断に必要な事実（第四条の二の特定関係者の判断の事実と、法第五十二条の六十の二の銀行等の
事実に加えて問うもの）。 -/
@[provision "16_8_2", situation]
structure «第十六条の八の二の事実» extends «特定関係者の判断の事実», «銀行法».«第五十二条の六十の二の銀行等の事実» where
  /-- 第一項柱書: その者が、当該電子決済等取扱業者について内閣府令で定める者（施行規則第三十四条の六十三の二十三）に
  該当するか（委任事項）。 -/
  «第十六条の八の二_第一項柱書の内閣府令で定める者に該当する» :
    («電子決済等取扱業者» «者» : Ref «民法».«人») → Bool
  /-- 第一項第四号: その者が、当該電子決済等取扱業者について前三号に掲げる者に準ずる者として内閣府令で定める者に
  該当するか（委任事項）。 -/
  «第十六条の八の二_第一項第四号の内閣府令で定める者に該当する» :
    («電子決済等取扱業者» «者» : Ref «民法».«人») → Bool
  /-- 第二項柱書: その者が、当該電子決済等取扱業者の親法人等から除かれる内閣府令で定める者に該当するか（委任事項）。 -/
  «第十六条の八の二_第二項の内閣府令で定める者に該当する» :
    («電子決済等取扱業者» «者» : Ref «民法».«人») → Bool
  /-- 第三項柱書: その者が、当該電子決済等取扱業者の子法人等から除かれる内閣府令で定める者に該当するか（委任事項）。 -/
  «第十六条の八の二_第三項の内閣府令で定める者に該当する» :
    («電子決済等取扱業者» «者» : Ref «民法».«人») → Bool
attribute [provision "16_8_2/1", term "その他内閣府令で定める者" en "other person specified by Cabinet Office Order (excluded from closely related persons)"] «銀行法施行令».«第十六条の八の二の事実».«第十六条の八の二_第一項柱書の内閣府令で定める者に該当する»
attribute [provision "16_8_2/1/4", term "前三号に掲げる者に準ずる者として内閣府令で定める者" en "person specified by Cabinet Office Order as equivalent to the persons listed in the preceding three items"] «銀行法施行令».«第十六条の八の二の事実».«第十六条の八の二_第一項第四号の内閣府令で定める者に該当する»
attribute [provision "16_8_2/2", term "内閣府令で定める者" en "person specified by Cabinet Office Order (excluded from parent entities)"] «銀行法施行令».«第十六条の八の二の事実».«第十六条の八の二_第二項の内閣府令で定める者に該当する»
attribute [provision "16_8_2/3", term "内閣府令で定める者" en "person specified by Cabinet Office Order (excluded from subsidiary entities)"] «銀行法施行令».«第十六条の八の二の事実».«第十六条の八の二_第三項の内閣府令で定める者に該当する»

/-! ## 第四項・第五項 会社等・親会社等・子会社等・関連会社等 -/

/-- 第四項: 「会社等」とは、会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含む。）を
いう。 -/
@[provision "16_8_2/4", term "会社等（会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含む。）をいう。以下この項及び次項において同じ。）"
    en "company, etc. (a company, partnership or other equivalent business entity, including equivalents in foreign states; the same applies in this paragraph and the following paragraph)"]
def «第十六条の八の二_会社等» (w : «第十六条の八の二の事実») («会社等» : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» «会社等» ∨ w.«組合その他これらに準ずる事業体である» «会社等» = true

instance (w : «第十六条の八の二の事実») (c : Ref «民法».«人») : Decidable («第十六条の八の二_会社等» w c) := by
  unfold «第十六条の八の二_会社等»; infer_instance

/-- 第四項: 「子会社等」とは、親会社等によりその意思決定機関を支配されている他の会社等をいう。親会社等及び子会社等
又は子会社等が他の会社等の意思決定機関を支配している場合における当該他の会社等は、その親会社等の子会社等と
みなす。「他の会社等」は「会社等」の子会社等である。 -/
@[provision "16_8_2/4", term "「子会社等」とは、親会社等によりその意思決定機関を支配されている他の会社等をいう。この場合において、親会社等及び子会社等又は子会社等が他の会社等の意思決定機関を支配している場合における当該他の会社等は、その親会社等の子会社等とみなす"
    en "\"subsidiary company, etc.\" means another company, etc. whose decision-making body is controlled by a parent company, etc.; another company, etc. whose decision-making body is controlled by a parent company, etc. and its subsidiary company, etc. or by its subsidiary company, etc. is deemed a subsidiary company, etc. of that parent company, etc."]
def «第十六条の八の二_子会社等» (w : «第十六条の八の二の事実») («会社等» «他の会社等» : Ref «民法».«人») : Prop :=
  «第十六条の八の二_会社等» w «会社等» ∧ «第十六条の八の二_会社等» w «他の会社等» ∧
    «子法人等» w.«to法人等の支配の事実» «会社等» «他の会社等»

instance (w : «第十六条の八の二の事実») (p c : Ref «民法».«人») : Decidable («第十六条の八の二_子会社等» w p c) := by
  unfold «第十六条の八の二_子会社等»; infer_instance

/-- 第四項: 「親会社等」とは、他の会社等の財務及び営業又は事業の方針を決定する機関（意思決定機関）を支配している
会社等として内閣府令で定めるものをいう。「親会社等」は「他の会社等」の親会社等である。 -/
@[provision "16_8_2/4", term "この条において「親会社等」とは、他の会社等（会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含む。）をいう。以下この項及び次項において同じ。）の財務及び営業又は事業の方針を決定する機関（株主総会その他これに準ずる機関をいう。以下この項において「意思決定機関」という。）を支配している会社等として内閣府令で定めるものをいい"
    en "in this Article, \"parent company, etc.\" means a company, etc. specified by Cabinet Office Order as controlling the body that decides the financial and operational or business policies (the shareholders meeting or an equivalent body; \"decision-making body\") of another company, etc."]
def «第十六条の八の二_親会社等» (w : «第十六条の八の二の事実») («親会社等» «他の会社等» : Ref «民法».«人») : Prop :=
  «第十六条の八の二_子会社等» w «親会社等» «他の会社等»

instance (w : «第十六条の八の二の事実») (p c : Ref «民法».«人») : Decidable («第十六条の八の二_親会社等» w p c) := by
  unfold «第十六条の八の二_親会社等»; infer_instance

/-- 第五項: 「関連会社等」とは、会社等（当該会社等の子会社等を含む。）が出資、取締役その他これに準ずる役職への
当該会社等の役員若しくは使用人である者若しくはこれらであつた者の就任、融資、債務の保証若しくは担保の提供、
技術の提供又は営業上若しくは事業上の取引等を通じて、財務及び営業又は事業の方針の決定に対して重要な影響を与える
ことができる他の会社等（子会社等を除く。）として内閣府令で定めるものをいう。「他の会社等」は「会社等」の関連会社等
である。 -/
@[provision "16_8_2/5", term "第二項第三号及び第四号イ並びに第三項第二号の「関連会社等」とは、会社等（当該会社等の子会社等を含む。）が出資、取締役その他これに準ずる役職への当該会社等の役員（外国法人にあつては、外国の法令上これと同様に取り扱われている者及び日本における代表者を含む。）若しくは使用人である者若しくはこれらであつた者の就任、融資、債務の保証若しくは担保の提供、技術の提供又は営業上若しくは事業上の取引等を通じて、財務及び営業又は事業の方針の決定に対して重要な影響を与えることができる他の会社等（子会社等を除く。）として内閣府令で定めるものをいう"
    en "\"affiliated company, etc.\" in paragraph (2), items (iii) and (iv)(a) and paragraph (3), item (ii) means another company, etc. (excluding subsidiary companies, etc.) specified by Cabinet Office Order whose financial and operational or business policy decisions a company, etc. (including its subsidiary companies, etc.) can materially influence through investment, appointment of its officers or employees (or former ones) as directors or in equivalent positions, loans, guarantees of obligations or provision of collateral, provision of technology, or business transactions"]
def «第十六条の八の二_関連会社等» (w : «第十六条の八の二の事実») («会社等» «他の会社等» : Ref «民法».«人») : Prop :=
  «第十六条の八の二_会社等» w «会社等» ∧ «第十六条の八の二_会社等» w «他の会社等» ∧
    «関連法人等» w.«to法人等の支配の事実» «会社等» «他の会社等»

instance (w : «第十六条の八の二の事実») (p c : Ref «民法».«人») : Decidable («第十六条の八の二_関連会社等» w p c) := by
  unfold «第十六条の八の二_関連会社等»; infer_instance

/-! ## 第六項 議決権の保有の判定 -/

/-- 第六項: 第一項第三号及び第二項第四号に規定する議決権の保有の判定に関し必要な事項は、その保有の態様その他の
事情を勘案して、内閣府令（施行規則第三十四条の六十三の二十五、未符号化）で定める。保有者が会社等について保有する
議決権の数。内閣府令が符号化されるまでは議決権の保有（第二条）による。 -/
@[provision "16_8_2/6", term "第一項第三号及び第二項第四号に規定する議決権の保有の判定に関し必要な事項は、その保有の態様その他の事情を勘案して、内閣府令で定める"
    en "necessary matters concerning the determination of the holding of voting rights under paragraph (1), item (iii) and paragraph (2), item (iv) are specified by Cabinet Office Order, taking into account the manner of holding and other circumstances" status "delegated"]
def «第十六条の八の二_保有する議決権の数» (w : «第十六条の八の二の事実») («保有者» «会社等» : Ref «民法».«人») : Nat :=
  «保有する議決権の数» w.«to子会社の事実» «保有者» «会社等»

/-! ## 第一項第一号・第三号 -/

/-- 第一項第一号: その者が当該電子決済等取扱業者の役員（法第五十二条の六十の四第一項第四号に規定する役員。外国
電子決済等取扱業者にあつては、外国の法令上これと同様に取り扱われている者及び日本における代表者を含む。）の地位に
就いている。 -/
@[provision "16_8_2/1/1", term "法第五十二条の六十の四第一項第四号に規定する役員" en "officer of the electronic payment handling service provider"]
def «第十六条の八の二_役員» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «役員» : Ref «民法».«人») : Prop :=
  «民法».«通常の意味の役員» w.«to人の事実» «電子決済等取扱業者» «役員» ∨
  («外国電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
    «民法».«法人における地位».«日本における代表者» ∈ w.«就いている地位» «電子決済等取扱業者» «役員»)

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») : Decidable («第十六条の八の二_役員» w p q) := by
  unfold «第十六条の八の二_役員»; infer_instance

/-- 第一項第一号: その者が当該電子決済等取扱業者の使用人（役員以外の従業者。共通の事実 `«法人の職員である»`）
である。 -/
@[provision "16_8_2/1/1", term "使用人" en "employee of the electronic payment handling service provider"]
def «第十六条の八の二_使用人» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «使用人» : Ref «民法».«人») : Prop :=
  w.«法人の職員である» «電子決済等取扱業者» «使用人» = true

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») : Decidable («第十六条の八の二_使用人» w p q) := by
  unfold «第十六条の八の二_使用人»; infer_instance

/-- 第一項第一号: 当該電子決済等取扱業者（法第二条第十八項）の役員（役員が法人であるときは、その職務を行うべき者を
含む。）又は使用人。 -/
@[provision "16_8_2/1/1", term "当該電子決済等取扱業者（法第二条第十八項に規定する電子決済等取扱業者をいう。以下同じ。）の役員（法第五十二条の六十の四第一項第四号に規定する役員をいい、役員が法人であるときは、その職務を行うべき者を含む。）又は使用人"
    en "officers (including persons who are to perform the duties where an officer is a juridical person) or employees of the electronic payment handling service provider"]
def «第十六条の八の二第一項第一号の者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
  («第十六条の八の二_役員» w «電子決済等取扱業者» «者» ∨
    (∃ c ∈ w.«この状況の人», «第十六条の八の二_役員» w «電子決済等取扱業者» c ∧
      «民法».«法人» (w.«人としての事実» c) ∧ w.«職務を行うべき者» «電子決済等取扱業者» c «者» = true) ∨
    «第十六条の八の二_使用人» w «電子決済等取扱業者» «者»)

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第一項第一号の者» w p q) := by
  unfold «第十六条の八の二第一項第一号の者»; infer_instance

/-- 第一項第三号: 当該電子決済等取扱業者の総株主の議決権の百分の五十を超える議決権を保有する個人（「特定個人
株主」）（第一号に掲げる者を除く。）。 -/
@[provision "16_8_2/1/3", term "当該電子決済等取扱業者の総株主の議決権の百分の五十を超える議決権を保有する個人（次項第四号において「特定個人株主」という。）（第一号に掲げる者を除く。）"
    en "an individual holding more than 50% of all shareholders' voting rights of the electronic payment handling service provider (\"specified individual shareholder\"), excluding persons in item (i)"]
def «第十六条の八の二_特定個人株主» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «特定個人株主» : Ref «民法».«人») :
    Prop :=
  «民法».«個人» (w.«人としての事実» «特定個人株主») ∧
  «第十六条の八の二_保有する議決権の数» w «特定個人株主» «電子決済等取扱業者» * 100 >
      «総株主等の議決権» w.«to人及び法人の事実» «電子決済等取扱業者» * 50 ∧
  ¬ «第十六条の八の二第一項第一号の者» w «電子決済等取扱業者» «特定個人株主»

instance (w : «第十六条の八の二の事実») (p s : Ref «民法».«人») :
    Decidable («第十六条の八の二_特定個人株主» w p s) := by
  unfold «第十六条の八の二_特定個人株主»; infer_instance

/-! ## 第三項 子法人等 -/

/-- 第三項第一号: 当該電子決済等取扱業者の子会社等。 -/
@[provision "16_8_2/3/1", term "その子会社等"
    en "its subsidiary companies, etc."]
def «第十六条の八の二第三項第一号の者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  «第十六条の八の二_子会社等» w «電子決済等取扱業者» «者»

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第三項第一号の者» w p q) := by
  unfold «第十六条の八の二第三項第一号の者»; infer_instance

/-- 第三項第二号: 当該電子決済等取扱業者の関連会社等。 -/
@[provision "16_8_2/3/2", term "その関連会社等"
    en "its affiliated companies, etc."]
def «第十六条の八の二第三項第二号の者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  «第十六条の八の二_関連会社等» w «電子決済等取扱業者» «者»

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第三項第二号の者» w p q) := by
  unfold «第十六条の八の二第三項第二号の者»; infer_instance

/-- 第三項: 内閣府令で定める者（子法人等から除かれるもの）に該当する（委任事項）。 -/
@[provision "16_8_2/3", term "内閣府令で定める者" en "person specified by Cabinet Office Ordinance who is excluded from subsidiary entities" status "delegated"]
def «第十六条の八の二第三項_内閣府令で定める者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  w.«第十六条の八の二_第三項の内閣府令で定める者に該当する» «電子決済等取扱業者» «者» = true

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第三項_内閣府令で定める者» w p q) := by
  unfold «第十六条の八の二第三項_内閣府令で定める者»; infer_instance

/-- 第三項: 第一項第二号の「子法人等」とは、当該電子決済等取扱業者の子会社等（第一号）及び関連会社等（第二号）
（内閣府令で定める者を除く。）をいう。 -/
@[provision "16_8_2/3", term "第一項第二号の「子法人等」とは、次に掲げる者（内閣府令で定める者を除く。）をいう"
    en "\"subsidiary entity\" in paragraph (1), item (ii) means the following persons (excluding persons specified by Cabinet Office Order)"]
def «第十六条の八の二_子法人等» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «子法人等» : Ref «民法».«人») : Prop :=
  ¬ «第十六条の八の二第三項_内閣府令で定める者» w «電子決済等取扱業者» «子法人等» ∧
  («第十六条の八の二第三項第一号の者» w «電子決済等取扱業者» «子法人等» ∨
    «第十六条の八の二第三項第二号の者» w «電子決済等取扱業者» «子法人等»)

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») : Decidable («第十六条の八の二_子法人等» w p q) := by
  unfold «第十六条の八の二_子法人等»; infer_instance

/-! ## 第二項 親法人等 -/

/-- 第二項第一号: 当該電子決済等取扱業者の親会社等。 -/
@[provision "16_8_2/2/1", term "その親会社等"
    en "its parent company, etc."]
def «第十六条の八の二第二項第一号の者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  «第十六条の八の二_親会社等» w «者» «電子決済等取扱業者»

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第二項第一号の者» w p q) := by
  unfold «第十六条の八の二第二項第一号の者»; infer_instance

/-- 第二項第二号: その親会社等の子会社等（自己（当該電子決済等取扱業者）並びに前号及び次項第一号に掲げる者を
除く。）。親会社等はこの状況の人から探す。 -/
@[provision "16_8_2/2/2", term "その親会社等の子会社等（自己並びに前号及び次項第一号に掲げる者を除く。）"
    en "subsidiary companies, etc. of its parent company, etc. (excluding itself and the persons in the preceding item and item (i) of the following paragraph)"]
def «第十六条の八の二第二項第二号の者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  «者» ≠ «電子決済等取扱業者» ∧
  (∃ m ∈ w.«この状況の人», «第十六条の八の二第二項第一号の者» w «電子決済等取扱業者» m ∧
    «第十六条の八の二_子会社等» w m «者») ∧
  ¬ «第十六条の八の二第二項第一号の者» w «電子決済等取扱業者» «者» ∧
  ¬ «第十六条の八の二第三項第一号の者» w «電子決済等取扱業者» «者»

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第二項第二号の者» w p q) := by
  unfold «第十六条の八の二第二項第二号の者»; infer_instance

/-- 第二項第三号: その親会社等の関連会社等（次項第二号に掲げる者を除く。）。 -/
@[provision "16_8_2/2/3", term "その親会社等の関連会社等（次項第二号に掲げる者を除く。）"
    en "affiliated companies, etc. of its parent company, etc. (excluding the persons in item (ii) of the following paragraph)"]
def «第十六条の八の二第二項第三号の者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  (∃ m ∈ w.«この状況の人», «第十六条の八の二第二項第一号の者» w «電子決済等取扱業者» m ∧
    «第十六条の八の二_関連会社等» w m «者») ∧
  ¬ «第十六条の八の二第三項第二号の者» w «電子決済等取扱業者» «者»

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第二項第三号の者» w p q) := by
  unfold «第十六条の八の二第二項第三号の者»; infer_instance

/-- 第二項第四号イ: 当該特定個人株主が総株主等の議決権の百分の五十を超える議決権を保有する会社等（当該会社等の
子会社等及び関連会社等を含む。）。特定個人株主と会社等はこの状況の人から探す。 -/
@[provision "16_8_2/2/4/1", term "当該特定個人株主が総株主等の議決権の百分の五十を超える議決権を保有する会社等（当該会社等の子会社等及び関連会社等を含む。）"
    en "companies, etc. in which the specified individual shareholder holds more than 50% of all shareholders' voting rights (including their subsidiary and affiliated companies, etc.)"]
def «第十六条の八の二第二項第四号イの会社等» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  ∃ s ∈ w.«この状況の人», «第十六条の八の二_特定個人株主» w «電子決済等取扱業者» s ∧
    ∃ c ∈ w.«この状況の人», «第十六条の八の二_会社等» w c ∧
      «第十六条の八の二_保有する議決権の数» w s c * 100 > «総株主等の議決権» w.«to人及び法人の事実» c * 50 ∧
      (c = «者» ∨ «第十六条の八の二_子会社等» w c «者» ∨ «第十六条の八の二_関連会社等» w c «者»)

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第二項第四号イの会社等» w p q) := by
  unfold «第十六条の八の二第二項第四号イの会社等»; infer_instance

/-- 第二項第四号ロ: 当該特定個人株主が総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する会社等
（総株主等の議決権が零のものを除く。）。 -/
@[provision "16_8_2/2/4/2", term "当該特定個人株主が総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する会社等"
    en "companies, etc. in which the specified individual shareholder holds 20% to 50% of all shareholders' voting rights"]
def «第十六条の八の二第二項第四号ロの会社等» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  «第十六条の八の二_会社等» w «者» ∧ «総株主等の議決権» w.«to人及び法人の事実» «者» > 0 ∧
  ∃ s ∈ w.«この状況の人», «第十六条の八の二_特定個人株主» w «電子決済等取扱業者» s ∧
    «第十六条の八の二_保有する議決権の数» w s «者» * 100 ≥ «総株主等の議決権» w.«to人及び法人の事実» «者» * 20 ∧
    «第十六条の八の二_保有する議決権の数» w s «者» * 100 ≤ «総株主等の議決権» w.«to人及び法人の事実» «者» * 50

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第二項第四号ロの会社等» w p q) := by
  unfold «第十六条の八の二第二項第四号ロの会社等»; infer_instance

/-- 第二項第四号: その特定個人株主に係るイ又はロに掲げる会社、組合その他これらに準ずる事業体（外国におけるこれらに
相当するものを含み、自己並びに前三号及び次項各号に掲げる者を除く。）。 -/
@[provision "16_8_2/2/4", term "その特定個人株主に係る次に掲げる会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含み、自己並びに前三号及び次項各号に掲げる者を除く。以下この号において「会社等」という。）"
    en "the following companies, partnerships or other equivalent business entities related to its specified individual shareholder (including foreign equivalents and excluding itself and the persons in the preceding three items and the items of the following paragraph)"]
def «第十六条の八の二第二項第四号の者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  «者» ≠ «電子決済等取扱業者» ∧
  («第十六条の八の二第二項第四号イの会社等» w «電子決済等取扱業者» «者» ∨
    «第十六条の八の二第二項第四号ロの会社等» w «電子決済等取扱業者» «者») ∧
  ¬ «第十六条の八の二第二項第一号の者» w «電子決済等取扱業者» «者» ∧
  ¬ «第十六条の八の二第二項第二号の者» w «電子決済等取扱業者» «者» ∧
  ¬ «第十六条の八の二第二項第三号の者» w «電子決済等取扱業者» «者» ∧
  ¬ «第十六条の八の二第三項第一号の者» w «電子決済等取扱業者» «者» ∧
  ¬ «第十六条の八の二第三項第二号の者» w «電子決済等取扱業者» «者»

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第二項第四号の者» w p q) := by
  unfold «第十六条の八の二第二項第四号の者»; infer_instance

/-- 第二項: 内閣府令で定める者（親法人等から除かれるもの）に該当する（委任事項）。 -/
@[provision "16_8_2/2", term "内閣府令で定める者" en "person specified by Cabinet Office Ordinance who is excluded from parent entities" status "delegated"]
def «第十六条の八の二第二項_内閣府令で定める者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  w.«第十六条の八の二_第二項の内閣府令で定める者に該当する» «電子決済等取扱業者» «者» = true

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第二項_内閣府令で定める者» w p q) := by
  unfold «第十六条の八の二第二項_内閣府令で定める者»; infer_instance

/-- 第二項: 前項第二号の「親法人等」とは、第一号から第四号までに掲げる者（内閣府令で定める者を除く。）をいう。 -/
@[provision "16_8_2/2", term "前項第二号の「親法人等」とは、次に掲げる者（内閣府令で定める者を除く。）をいう"
    en "\"parent entity\" in item (ii) of the preceding paragraph means the following persons (excluding persons specified by Cabinet Office Order)"]
def «第十六条の八の二_親法人等» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «親法人等» : Ref «民法».«人») : Prop :=
  ¬ «第十六条の八の二第二項_内閣府令で定める者» w «電子決済等取扱業者» «親法人等» ∧
  («第十六条の八の二第二項第一号の者» w «電子決済等取扱業者» «親法人等» ∨
    «第十六条の八の二第二項第二号の者» w «電子決済等取扱業者» «親法人等» ∨
    «第十六条の八の二第二項第三号の者» w «電子決済等取扱業者» «親法人等» ∨
    «第十六条の八の二第二項第四号の者» w «電子決済等取扱業者» «親法人等»)

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») : Decidable («第十六条の八の二_親法人等» w p q) := by
  unfold «第十六条の八の二_親法人等»; infer_instance

/-! ## 第一項 -/

/-- 第一項第二号: 当該電子決済等取扱業者の親法人等又は子法人等。 -/
@[provision "16_8_2/1/2", term "当該電子決済等取扱業者の親法人等又は子法人等"
    en "parent entities or subsidiary entities of the electronic payment handling service provider"]
def «第十六条の八の二第一項第二号の者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  «第十六条の八の二_親法人等» w «電子決済等取扱業者» «者» ∨ «第十六条の八の二_子法人等» w «電子決済等取扱業者» «者»

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第一項第二号の者» w p q) := by
  unfold «第十六条の八の二第一項第二号の者»; infer_instance

/-- 第一項第四号: 前三号に掲げる者に準ずる者として内閣府令で定める者（委任事項）。 -/
@[provision "16_8_2/1/4", term "前三号に掲げる者に準ずる者として内閣府令で定める者"
    en "persons equivalent to the preceding items specified by Cabinet Office Ordinance (Article 16-8-2)"
    status "delegated"]
def «第十六条の八の二第一項第四号の者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  w.«第十六条の八の二_第一項第四号の内閣府令で定める者に該当する» «電子決済等取扱業者» «者» = true

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第一項第四号の者» w p q) := by
  unfold «第十六条の八の二第一項第四号の者»; infer_instance

/-- 第一項柱書: その他内閣府令で定める者（施行規則第三十四条の六十三の二十三、委任事項）。 -/
@[provision "16_8_2/1", term "その他内閣府令で定める者" en "person specified by Cabinet Office Ordinance who is excluded from closely related persons" status "delegated"]
def «第十六条の八の二第一項_内閣府令で定める者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  w.«第十六条の八の二_第一項柱書の内閣府令で定める者に該当する» «電子決済等取扱業者» «者» = true

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第一項_内閣府令で定める者» w p q) := by
  unfold «第十六条の八の二第一項_内閣府令で定める者»; infer_instance

/-- 第一項: 法第五十二条の六十の十三に規定する政令で定める者は、銀行等（法第五十二条の六十の二第一項に規定する
銀行等）その他内閣府令で定める者以外の者であつて、当該電子決済等取扱業者（法第二条第十八項）について次の各号に
掲げるものとする。 -/
@[provision "16_8_2/1", term "法第五十二条の六十の十三に規定する政令で定める者は、銀行等（法第五十二条の六十の二第一項に規定する銀行等をいう。）その他内閣府令で定める者以外の者であつて、次に掲げるものとする"
    en "the persons specified by Cabinet Order under Article 52-60-13 of the Act are the following persons, other than banks, etc. (as prescribed in Article 52-60-2(1) of the Act) and other persons specified by Cabinet Office Order", defines «銀行法».«第五十二条の六十の十三_密接な関係を有する者として政令で定める者»]
def «第十六条の八の二第一項_政令で定める者» (w : «第十六条の八の二の事実») («電子決済等取扱業者» «者» : Ref «民法».«人») :
    Prop :=
  «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
  ¬ «第五十二条の六十の二第一項_銀行等» w.«to第五十二条の六十の二の銀行等の事実» «者» ∧
  ¬ «第十六条の八の二第一項_内閣府令で定める者» w «電子決済等取扱業者» «者» ∧
  («第十六条の八の二第一項第一号の者» w «電子決済等取扱業者» «者» ∨
    «第十六条の八の二第一項第二号の者» w «電子決済等取扱業者» «者» ∨
    «第十六条の八の二_特定個人株主» w «電子決済等取扱業者» «者» ∨
    «第十六条の八の二第一項第四号の者» w «電子決済等取扱業者» «者»)

instance (w : «第十六条の八の二の事実») (p q : Ref «民法».«人») :
    Decidable («第十六条の八の二第一項_政令で定める者» w p q) := by
  unfold «第十六条の八の二第一項_政令で定める者»; infer_instance

end «銀行法施行令»
