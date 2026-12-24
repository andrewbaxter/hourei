import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L129AC0000000089.Art141
import Law.L417AC0000000086.Company

/-!
# 破産法 — 管轄（第五条）・破産手続開始の決定（第三十条）・復権（第二百五十五条）

他の法令の多くの規定は、「破産手続開始の決定を受けて復権を得ない者又は外国の法令上これと同様に取り扱われている者」を欠格と
する。本モジュールは、その判断に必要な破産法の二箇条と、営業所の事実の共通の置き場である第五条を符号化する。

* 第五条: 破産事件の管轄。第一項の「主たる営業所」「営業所の所在地」は、銀行法とその下位法令、割賦販売法が本店・
  主たる事務所・営業所の所在地として共通に読む事実なので、第一項の営業所の事実 `«破産法第五条第一項の営業所の事実»`
  （商法の `«営業所の事実»` を拡張する。）に置き、各法令の状況はこれを拡張する。第五条のその他の事実（営業者、普通
  裁判籍、親法人と子株式会社、連結計算書類、代表者、連帯債務者等、債権者の数、申立ての日）は `«破産法第五条の事実»`
  が持ち、各項の管轄又は申立てをすることができる地方裁判所を判定する。地方裁判所は実体 `«地方裁判所»`、管轄区域は
  地方裁判所が所在地を管轄するかの事実で問う。

* 第三十条: 裁判所は、破産手続開始の申立てがあつた場合において、破産手続開始の原因となる事実があると認めるときは、各号の
  場合を除き、破産手続開始の決定をする（第一項）。その決定は、その決定の時から効力を生ずる（第二項）。ある者（債務者）に
  ついての決定の時を `Option Date` で問い、判断の日においてその決定が効力を生じているかを第二項の定義が判定する。
* 第二百五十五条: 破産者は、各号の事由（免責許可の決定の確定、第二百十八条第一項の破産手続廃止の決定の確定、再生計画認可
  の決定の確定、第二百六十五条の罪の有罪の確定判決を受けることなく決定後十年を経過したこと）のいずれかに該当する場合、又は
  次条第一項の復権の決定が確定したときに復権する（第一項）。免責取消し又は再生計画取消しの決定が確定したときは、第一号又は
  第三号による復権は将来に向かつて効力を失う（第三項）。各事由はその確定の日を `Option Date` で問い、第四号の十年は民法
  第百四十条・第百四十一条により初日不算入で計算する。第二項（復権の効果は人の資格に関する法令の定めるところによる）は、
  これを引く各法令の欠格条項がその定めである。

「外国の法令上これと同様に取り扱われている者」は破産法の語ではなく、これを引く各法令の語（銀行法第七条の二第二項第二号ほか）
なので、各法令が共通に読む事実としてここに置き、その法令の条文を引く。各法令は `«破産の事実»` を拡張し、
`«破産手続開始の決定を受けて復権を得ない者»`（判断の日における）を呼ぶ。
-/

open Horei

namespace «破産法»

instrument "416AC0000000075" "416AC0000000075_20260521_505AC0000000053" "法律" "破産法"

/-! ## 第五条（破産事件の管轄） -/

/-- 第一項の「地方裁判所」。破産事件を管轄する裁判所の個体。 -/
@[provision "5/1", term "地方裁判所" en "district court", entity]
structure «地方裁判所» where
  deriving Repr, DecidableEq

/-- 第一項の、他の法令も共通に読む営業所の事実: その者の主たる営業所と、営業所の所在地。第五条の他の事実は
`«破産法第五条の事実»` が持つ。他の法令（銀行法とその下位法令、割賦販売法）は、本店・主たる事務所・営業所の所在地を
この二つの事実で問うので、商法の `«営業所の事実»` を拡張したこの束だけを拡張する。 -/
@[provision "5/1", situation]
structure «破産法第五条第一項の営業所の事実» extends «商法».«営業所の事実» where
  /-- その者の主たる営業所又は事務所（ないときは none）。外国法人等の「日本における主たる営業所」は別に問う。 -/
  «主たる営業所» : Ref «民法».«人» → Option (Ref «商法».«営業所»)
  /-- その営業所の所在地（都道府県の名称又は外国）。 -/
  «営業所の所在地» : Ref «商法».«営業所» → «商法».«所在地»
attribute [provision "5/1", term "主たる営業所" context "外国に主たる営業所を有する" en "principal business office"] «破産法».«破産法第五条第一項の営業所の事実».«主たる営業所»
attribute [provision "5/1", term "営業所の所在地" context "営業者であるときはその主たる営業所の所在地" en "location of the business office"] «破産法».«破産法第五条第一項の営業所の事実».«営業所の所在地»

/-- 第一項: その者が外国に主たる営業所を有する（主たる営業所の所在地が外国である。主たる営業所がないときは該当
しない。）。 -/
@[provision "5/1", term "外国に主たる営業所を有する" en "has its principal business office in a foreign country"]
def «外国に主たる営業所を有する» (w : «破産法第五条第一項の営業所の事実») (p : Ref «民法».«人») : Prop :=
  ∃ o ∈ (w.«主たる営業所» p).toList, w.«営業所の所在地» o = .«外国»

instance (w : «破産法第五条第一項の営業所の事実») (p : Ref «民法».«人») :
    Decidable («外国に主たる営業所を有する» w p) := by
  unfold «外国に主たる営業所を有する»; infer_instance

/-- 第三項の「破産事件、再生事件又は更生事件（以下この条において「破産事件等」という。）」: 係属する事件の種類。 -/
@[provision "5/3", term "破産事件、再生事件又は更生事件（以下この条において「破産事件等」という。）" en "bankruptcy case, rehabilitation case or reorganization case (hereinafter referred to as a \"bankruptcy case, etc.\")"]
inductive «破産事件等» where
  | «破産事件»
  | «再生事件»
  | «更生事件»
  deriving Repr, DecidableEq
attribute [provision "5/3", term "破産事件" context "破産事件、再生事件" en "bankruptcy case"] «破産法».«破産事件等».«破産事件»
attribute [provision "5/3", term "再生事件" en "rehabilitation case"] «破産法».«破産事件等».«再生事件»
attribute [provision "5/3", term "更生事件" en "reorganization case"] «破産法».«破産事件等».«更生事件»

/-- 第五条（破産事件の管轄）に関する事実。債務者ごと、地方裁判所ごとに問う。法人・株式会社・個人の別は民法の人の事実で
問う。株式会社であるかは会社法の会社の事実（種類）で問う。 -/
@[provision "5", situation]
structure «破産法第五条の事実» extends «破産法第五条第一項の営業所の事実», «民法».«人の事実», «会社法».«会社の事実» where
  /-- この状況の地方裁判所（すべて。挙げたものがすべてである。第二項の「前項の規定による管轄裁判所がないとき」と
  第十項の「二以上の地方裁判所が管轄権を有するとき」は、この一覧の中で判断する（構造の定義域。法令の語ではない。）。 -/
  «この状況の地方裁判所» : List (Ref «地方裁判所»)
  /-- 第一項: その者（債務者）が営業者であるか。 -/
  «営業者である» : Ref «民法».«人» → Bool
  /-- 第一項: 外国に主たる営業所を有する営業者の、日本におけるその主たる営業所（ないときは none）。 -/
  «日本におけるその主たる営業所» : Ref «民法».«人» → Option (Ref «商法».«営業所»)
  /-- 第一項: その者の普通裁判籍の所在地。 -/
  «普通裁判籍の所在地» : Ref «民法».«人» → «商法».«所在地»
  /-- 第一項: その地方裁判所がその所在地を管轄するか。 -/
  «所在地を管轄する» : («地方裁判所» : Ref «地方裁判所») → («所在地» : «商法».«所在地») → Bool
  /-- 第二項: 債務者の財産の所在地（債権については、裁判上の請求をすることができる地）（挙げたものがすべてである。）。 -/
  «財産の所在地» : Ref «民法».«人» → List «商法».«所在地»
  /-- 第三項: その法人（第一引数）がその株式会社（第二引数）の総株主の議決権の過半数を有するか。 -/
  «総株主の議決権の過半数を有する» : («法人» : Ref «民法».«人») → («株式会社» : Ref «民法».«人») → Bool
  /-- 第三項: その者について、その地方裁判所に係属している破産事件等の種類（挙げたものがすべてである。係属して
  いなければ []）。 -/
  «係属している破産事件等» : («者» : Ref «民法».«人») → («地方裁判所» : Ref «地方裁判所») → List «破産事件等»
  /-- 第四項: 親法人（第一引数）及び子株式会社（第二引数）が合計して他の株式会社（第三引数）の総株主の議決権の過半数を
  有するか。 -/
  «親法人及び子株式会社が他の株式会社の総株主の議決権の過半数を有する» :
    («親法人» : Ref «民法».«人») → («子株式会社» : Ref «民法».«人») → («他の株式会社» : Ref «民法».«人») → Bool
  /-- 第五項: その株式会社（第一引数）が最終事業年度について会社法第四百四十四条の規定により当該株式会社及び他の法人
  （第二引数）に係る連結計算書類を作成したか。 -/
  «連結計算書類を作成した» : («株式会社» : Ref «民法».«人») → («他の法人» : Ref «民法».«人») → Bool
  /-- 第五項: その連結計算書類の内容が当該株式会社（第一引数）の定時株主総会において報告されたか（他の法人は第二引数）。 -/
  «定時株主総会においてその内容が報告された» : («株式会社» : Ref «民法».«人») → («他の法人» : Ref «民法».«人») → Bool
  /-- 第六項: その法人の代表者（挙げたものがすべてである。）。 -/
  «法人の代表者» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- 第七項第一号: 二人が相互に連帯債務者の関係にあるか。 -/
  «相互に連帯債務者の関係にある» : Ref «民法».«人» → Ref «民法».«人» → Bool
  /-- 第七項第二号: 二人が相互に主たる債務者と保証人の関係にあるか。 -/
  «相互に主たる債務者と保証人の関係にある» : Ref «民法».«人» → Ref «民法».«人» → Bool
  /-- 第七項第三号: 二人が夫婦であるか。 -/
  «夫婦である» : Ref «民法».«人» → Ref «民法».«人» → Bool
  /-- 第八項: その者について破産手続開始の決定がされたとすれば破産債権となるべき債権を有する債権者の数。 -/
  «破産債権となるべき債権を有する債権者の数» : Ref «民法».«人» → Nat
  /-- 第八項: その管轄裁判所の所在地を管轄する高等裁判所の所在地を管轄する地方裁判所（挙げたものがすべてである。）。 -/
  «管轄裁判所の所在地を管轄する高等裁判所の所在地を管轄する地方裁判所» : Ref «地方裁判所» → List (Ref «地方裁判所»)
  /-- 第十項: その者について、その地方裁判所に破産手続開始の申立てがあった日（なければ none）。 -/
  «第五条_破産手続開始の申立てがあった» : («者» : Ref «民法».«人») → («地方裁判所» : Ref «地方裁判所») → Option Date
attribute [term "この状況の地方裁判所" en "the district courts of this situation (the domain; not statutory wording)"] «破産法».«破産法第五条の事実».«この状況の地方裁判所»
attribute [provision "5/1", term "営業者である" en "is a business operator"] «破産法».«破産法第五条の事実».«営業者である»
attribute [provision "5/1", term "日本におけるその主たる営業所" en "its principal business office in Japan"] «破産法».«破産法第五条の事実».«日本におけるその主たる営業所»
attribute [provision "5/1", term "普通裁判籍の所在地" en "location of the general venue"] «破産法».«破産法第五条の事実».«普通裁判籍の所在地»
attribute [provision "5/1", term "管轄する地方裁判所" en "district court having jurisdiction over the location"] «破産法».«破産法第五条の事実».«所在地を管轄する»
attribute [provision "5/2", term "債務者の財産の所在地（債権については、裁判上の請求をすることができる地）" en "location of the debtor's property (for a claim, the place where a judicial demand may be made)"] «破産法».«破産法第五条の事実».«財産の所在地»
attribute [provision "5/3", term "総株主の議決権（株主総会において決議をすることができる事項の全部につき議決権を行使することができない株式についての議決権を除き、会社法（平成十七年法律第八十六号）第八百七十九条第三項の規定により議決権を有するものとみなされる株式についての議決権を含む。次項、第八十三条第二項第二号及び第三項並びに第百六十一条第二項第二号イ及びロにおいて同じ。）の過半数を有する" en "holds a majority of the voting rights of all shareholders (excluding and including the voting rights stated in the parenthesis)"] «破産法».«破産法第五条の事実».«総株主の議決権の過半数を有する»
attribute [provision "5/3", term "破産事件等が係属している" context "親法人の破産事件等が係属している地方裁判所" en "a bankruptcy case, etc. is pending (which kinds)"] «破産法».«破産法第五条の事実».«係属している破産事件等»
attribute [provision "5/4", term "親法人及び子株式会社が他の株式会社の総株主の議決権の過半数を有する" en "the parent juridical person and the subsidiary stock company together hold a majority of the voting rights of all shareholders of another stock company"] «破産法».«破産法第五条の事実».«親法人及び子株式会社が他の株式会社の総株主の議決権の過半数を有する»
attribute [provision "5/5", term "最終事業年度について会社法第四百四十四条の規定により当該株式会社及び他の法人に係る連結計算書類（同条第一項に規定する連結計算書類をいう。）を作成し" en "has prepared consolidated financial statements for the most recent business year under Article 444 of the Companies Act covering the stock company and another juridical person"] «破産法».«破産法第五条の事実».«連結計算書類を作成した»
attribute [provision "5/5", term "当該株式会社の定時株主総会においてその内容が報告された" en "the content was reported at the annual shareholders meeting of the stock company"] «破産法».«破産法第五条の事実».«定時株主総会においてその内容が報告された»
attribute [provision "5/6", term "法人の代表者" context "法人の代表者について破産事件又は再生事件" en "representative of the juridical person"] «破産法».«破産法第五条の事実».«法人の代表者»
attribute [provision "5/7/1", term "相互に連帯債務者の関係にある" en "are joint and several debtors with respect to each other"] «破産法».«破産法第五条の事実».«相互に連帯債務者の関係にある»
attribute [provision "5/7/2", term "相互に主たる債務者と保証人の関係にある" en "are principal debtor and guarantor with respect to each other"] «破産法».«破産法第五条の事実».«相互に主たる債務者と保証人の関係にある»
attribute [provision "5/7/3", term "夫婦" en "spouses"] «破産法».«破産法第五条の事実».«夫婦である»
attribute [provision "5/8", term "破産手続開始の決定がされたとすれば破産債権となるべき債権を有する債権者の数" en "number of creditors holding claims that would be bankruptcy claims if an order of commencement of bankruptcy proceedings were made"] «破産法».«破産法第五条の事実».«破産債権となるべき債権を有する債権者の数»
attribute [provision "5/8", term "管轄裁判所の所在地を管轄する高等裁判所の所在地を管轄する地方裁判所" en "district court having jurisdiction over the seat of the high court having jurisdiction over the seat of the competent court"] «破産法».«破産法第五条の事実».«管轄裁判所の所在地を管轄する高等裁判所の所在地を管轄する地方裁判所»
attribute [provision "5/10", term "破産手続開始の申立てがあった" en "a petition for commencement of bankruptcy proceedings was filed (date)"] «破産法».«破産法第五条の事実».«第五条_破産手続開始の申立てがあった»

/-- 第一項: 破産事件は、債務者が、営業者であるときはその主たる営業所の所在地、営業者で外国に主たる営業所を有する
ものであるときは日本におけるその主たる営業所の所在地、営業者でないとき又は営業者であっても営業所を有しないときは
その普通裁判籍の所在地を管轄する地方裁判所が管轄する。その地方裁判所が、債務者の破産事件を本項により管轄する。 -/
@[provision "5/1", term "破産事件は、債務者が、営業者であるときはその主たる営業所の所在地、営業者で外国に主たる営業所を有するものであるときは日本におけるその主たる営業所の所在地、営業者でないとき又は営業者であっても営業所を有しないときはその普通裁判籍の所在地を管轄する地方裁判所が管轄する" en "a bankruptcy case is subject to the jurisdiction of the district court having jurisdiction over the location of the debtor's principal business office (for a business operator with its principal office abroad, its principal office in Japan; otherwise the location of the debtor's general venue)"]
def «第五条第一項_管轄する» (w : «破産法第五条の事実») («債務者» : Ref «民法».«人») («地方裁判所» : Ref «地方裁判所») : Prop :=
  (w.«営業者である» «債務者» = true ∧ w.«置く営業所» «債務者» ≠ [] ∧
      ¬ «外国に主たる営業所を有する» w.«to破産法第五条第一項の営業所の事実» «債務者» ∧
      ∃ o ∈ (w.«主たる営業所» «債務者»).toList, w.«所在地を管轄する» «地方裁判所» (w.«営業所の所在地» o) = true) ∨
    (w.«営業者である» «債務者» = true ∧ «外国に主たる営業所を有する» w.«to破産法第五条第一項の営業所の事実» «債務者» ∧
      ∃ o ∈ (w.«日本におけるその主たる営業所» «債務者»).toList,
        w.«所在地を管轄する» «地方裁判所» (w.«営業所の所在地» o) = true) ∨
    ((w.«営業者である» «債務者» = false ∨ w.«置く営業所» «債務者» = []) ∧
      w.«所在地を管轄する» «地方裁判所» (w.«普通裁判籍の所在地» «債務者») = true)

instance (w : «破産法第五条の事実») (p : Ref «民法».«人») (c : Ref «地方裁判所») :
    Decidable («第五条第一項_管轄する» w p c) := by
  unfold «第五条第一項_管轄する»; infer_instance

/-- 第二項: 前項の規定による管轄裁判所がないときは、破産事件は、債務者の財産の所在地を管轄する地方裁判所が管轄する。 -/
@[provision "5/2", term "前項の規定による管轄裁判所がないときは、破産事件は、債務者の財産の所在地（債権については、裁判上の請求をすることができる地）を管轄する地方裁判所が管轄する" en "where there is no competent court under the preceding paragraph, the bankruptcy case is subject to the jurisdiction of the district court having jurisdiction over the location of the debtor's property"]
def «第五条第二項_管轄する» (w : «破産法第五条の事実») («債務者» : Ref «民法».«人») («地方裁判所» : Ref «地方裁判所») : Prop :=
  (¬ ∃ c ∈ w.«この状況の地方裁判所», «第五条第一項_管轄する» w «債務者» c) ∧
    ∃ l ∈ w.«財産の所在地» «債務者», w.«所在地を管轄する» «地方裁判所» l = true

instance (w : «破産法第五条の事実») (p : Ref «民法».«人») (c : Ref «地方裁判所») :
    Decidable («第五条第二項_管轄する» w p c) := by
  unfold «第五条第二項_管轄する»; infer_instance

/-- 第三項: 法人が株式会社の総株主の議決権の過半数を有する場合の当該法人（親法人）。その法人（第一引数）がその株式会社
（第二引数）の親法人である。 -/
@[provision "5/3", term "法人が株式会社の総株主の議決権（株主総会において決議をすることができる事項の全部につき議決権を行使することができない株式についての議決権を除き、会社法（平成十七年法律第八十六号）第八百七十九条第三項の規定により議決権を有するものとみなされる株式についての議決権を含む。次項、第八十三条第二項第二号及び第三項並びに第百六十一条第二項第二号イ及びロにおいて同じ。）の過半数を有する場合には、当該法人（以下この条及び第百六十一条第二項第二号ロにおいて「親法人」という。）" en "where a juridical person holds a majority of the voting rights of all shareholders of a stock company, that juridical person (the \"parent juridical person\")"]
def «親法人» (w : «破産法第五条の事実») («法人» «株式会社» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «法人») ∧ (w.«会社としての事実» «株式会社»).«種類» = .«株式会社» ∧
    w.«総株主の議決権の過半数を有する» «法人» «株式会社» = true

instance (w : «破産法第五条の事実») (a b : Ref «民法».«人») : Decidable («親法人» w a b) := by
  unfold «親法人»; infer_instance

/-- 第四項: 子株式会社又は親法人及び子株式会社が他の株式会社の総株主の議決権の過半数を有する場合には、当該他の株式会社を
当該親法人の子株式会社とみなして、前項の規定を適用する。その他の株式会社（第二引数）が親法人（第一引数）の子株式会社と
みなされる。 -/
@[provision "5/4", term "子株式会社又は親法人及び子株式会社が他の株式会社の総株主の議決権の過半数を有する場合には、当該他の株式会社を当該親法人の子株式会社とみなして、前項の規定を適用する" en "where a subsidiary stock company, or the parent juridical person and a subsidiary stock company together, hold a majority of the voting rights of all shareholders of another stock company, that other stock company is deemed a subsidiary stock company of the parent juridical person for the preceding paragraph"]
def «第五条第四項_子株式会社とみなす» (w : «破産法第五条の事実») («親» «他の株式会社» : Ref «民法».«人») : Prop :=
  ∃ «子» ∈ w.«この状況の人», «親法人» w «親» «子» ∧ (w.«会社としての事実» «他の株式会社»).«種類» = .«株式会社» ∧
    (w.«総株主の議決権の過半数を有する» «子» «他の株式会社» = true ∨
      w.«親法人及び子株式会社が他の株式会社の総株主の議決権の過半数を有する» «親» «子» «他の株式会社» = true)

instance (w : «破産法第五条の事実») (a b : Ref «民法».«人») : Decidable («第五条第四項_子株式会社とみなす» w a b) := by
  unfold «第五条第四項_子株式会社とみなす»; infer_instance

/-- 第三項: 親法人について破産事件等が係属しているときにおける子株式会社についての破産手続開始の申立ては、親法人の
破産事件等が係属している地方裁判所にもすることができ、子株式会社について破産事件等が係属しているときにおける親法人に
ついての破産手続開始の申立ては、子株式会社の破産事件等が係属している地方裁判所にもすることができる。債務者についての
申立てをその地方裁判所にもすることができる（第四項によりみなされる子株式会社を含む。）。 -/
@[provision "5/3", term "前二項の規定にかかわらず、法人が株式会社の総株主の議決権（株主総会において決議をすることができる事項の全部につき議決権を行使することができない株式についての議決権を除き、会社法（平成十七年法律第八十六号）第八百七十九条第三項の規定により議決権を有するものとみなされる株式についての議決権を含む。次項、第八十三条第二項第二号及び第三項並びに第百六十一条第二項第二号イ及びロにおいて同じ。）の過半数を有する場合には、当該法人（以下この条及び第百六十一条第二項第二号ロにおいて「親法人」という。）について破産事件、再生事件又は更生事件（以下この条において「破産事件等」という。）が係属しているときにおける当該株式会社（以下この条及び第百六十一条第二項第二号ロにおいて「子株式会社」という。）についての破産手続開始の申立ては、親法人の破産事件等が係属している地方裁判所にもすることができ、子株式会社について破産事件等が係属しているときにおける親法人についての破産手続開始の申立ては、子株式会社の破産事件等が係属している地方裁判所にもすることができる" en "notwithstanding the preceding two paragraphs, a petition for commencement of bankruptcy proceedings against a subsidiary stock company may also be filed with the district court before which a bankruptcy case, etc. of its parent juridical person is pending, and vice versa"]
def «第五条第三項_申立てをすることができる» (w : «破産法第五条の事実») («債務者» : Ref «民法».«人») («地方裁判所» : Ref «地方裁判所») : Prop :=
  (∃ «親» ∈ w.«この状況の人», («親法人» w «親» «債務者» ∨ «第五条第四項_子株式会社とみなす» w «親» «債務者») ∧
      w.«係属している破産事件等» «親» «地方裁判所» ≠ []) ∨
    ∃ «子» ∈ w.«この状況の人», («親法人» w «債務者» «子» ∨ «第五条第四項_子株式会社とみなす» w «債務者» «子») ∧
      w.«係属している破産事件等» «子» «地方裁判所» ≠ []

instance (w : «破産法第五条の事実») (p : Ref «民法».«人») (c : Ref «地方裁判所») :
    Decidable («第五条第三項_申立てをすることができる» w p c) := by
  unfold «第五条第三項_申立てをすることができる»; infer_instance

/-- 第五項: 株式会社が最終事業年度について連結計算書類を作成し、かつ、その定時株主総会においてその内容が報告された
場合には、当該株式会社について破産事件等が係属しているときにおける当該他の法人についての破産手続開始の申立ては、
当該株式会社の破産事件等が係属している地方裁判所にもすることができ、当該他の法人について破産事件等が係属しているときに
おける当該株式会社についての申立ては、当該他の法人の破産事件等が係属している地方裁判所にもすることができる。 -/
@[provision "5/5", term "第一項及び第二項の規定にかかわらず、株式会社が最終事業年度について会社法第四百四十四条の規定により当該株式会社及び他の法人に係る連結計算書類（同条第一項に規定する連結計算書類をいう。）を作成し、かつ、当該株式会社の定時株主総会においてその内容が報告された場合には、当該株式会社について破産事件等が係属しているときにおける当該他の法人についての破産手続開始の申立ては、当該株式会社の破産事件等が係属している地方裁判所にもすることができ、当該他の法人について破産事件等が係属しているときにおける当該株式会社についての破産手続開始の申立ては、当該他の法人の破産事件等が係属している地方裁判所にもすることができる" en "notwithstanding paragraphs 1 and 2, where a stock company has prepared consolidated financial statements covering another juridical person and reported them at its annual shareholders meeting, a petition against either may also be filed with the district court where a bankruptcy case, etc. of the other is pending"]
def «第五条第五項_申立てをすることができる» (w : «破産法第五条の事実») («債務者» : Ref «民法».«人») («地方裁判所» : Ref «地方裁判所») : Prop :=
  (∃ «株式会社» ∈ w.«この状況の人», (w.«会社としての事実» «株式会社»).«種類» = .«株式会社» ∧ «民法».«法人» (w.«人としての事実» «債務者») ∧
      w.«連結計算書類を作成した» «株式会社» «債務者» = true ∧
      w.«定時株主総会においてその内容が報告された» «株式会社» «債務者» = true ∧
      w.«係属している破産事件等» «株式会社» «地方裁判所» ≠ []) ∨
    ((w.«会社としての事実» «債務者»).«種類» = .«株式会社» ∧
      ∃ «他の法人» ∈ w.«この状況の人», «民法».«法人» (w.«人としての事実» «他の法人») ∧
        w.«連結計算書類を作成した» «債務者» «他の法人» = true ∧
        w.«定時株主総会においてその内容が報告された» «債務者» «他の法人» = true ∧
        w.«係属している破産事件等» «他の法人» «地方裁判所» ≠ [])

instance (w : «破産法第五条の事実») (p : Ref «民法».«人») (c : Ref «地方裁判所») :
    Decidable («第五条第五項_申立てをすることができる» w p c) := by
  unfold «第五条第五項_申立てをすることができる»; infer_instance

/-- 第六項: 法人について破産事件等が係属している場合における当該法人の代表者についての破産手続開始の申立ては、当該法人の
破産事件等が係属している地方裁判所にもすることができ、法人の代表者について破産事件又は再生事件が係属している場合における
当該法人についての破産手続開始の申立ては、当該法人の代表者の破産事件又は再生事件が係属している地方裁判所にもすることが
できる。 -/
@[provision "5/6", term "第一項及び第二項の規定にかかわらず、法人について破産事件等が係属している場合における当該法人の代表者についての破産手続開始の申立ては、当該法人の破産事件等が係属している地方裁判所にもすることができ、法人の代表者について破産事件又は再生事件が係属している場合における当該法人についての破産手続開始の申立ては、当該法人の代表者の破産事件又は再生事件が係属している地方裁判所にもすることができる" en "notwithstanding paragraphs 1 and 2, a petition against the representative of a juridical person may also be filed with the district court where a bankruptcy case, etc. of the juridical person is pending, and a petition against the juridical person with the court where a bankruptcy or rehabilitation case of its representative is pending"]
def «第五条第六項_申立てをすることができる» (w : «破産法第五条の事実») («債務者» : Ref «民法».«人») («地方裁判所» : Ref «地方裁判所») : Prop :=
  (∃ «法人» ∈ w.«この状況の人», «民法».«法人» (w.«人としての事実» «法人») ∧ «債務者» ∈ w.«法人の代表者» «法人» ∧
      w.«係属している破産事件等» «法人» «地方裁判所» ≠ []) ∨
    («民法».«法人» (w.«人としての事実» «債務者») ∧
      ∃ «代表者» ∈ w.«法人の代表者» «債務者»,
        («破産事件等».«破産事件» ∈ w.«係属している破産事件等» «代表者» «地方裁判所» ∨
          «破産事件等».«再生事件» ∈ w.«係属している破産事件等» «代表者» «地方裁判所»))

instance (w : «破産法第五条の事実») (p : Ref «民法».«人») (c : Ref «地方裁判所») :
    Decidable («第五条第六項_申立てをすることができる» w p c) := by
  unfold «第五条第六項_申立てをすることができる»; infer_instance

/-- 第七項第一号: 相互に連帯債務者の関係にある個人。 -/
@[provision "5/7/1", term "相互に連帯債務者の関係にある個人" en "individuals who are joint and several debtors with respect to each other"]
def «第五条第七項第一号» (w : «破産法第五条の事実») («一人» «他の者» : Ref «民法».«人») : Prop :=
  «民法».«個人» (w.«人としての事実» «一人») ∧ «民法».«個人» (w.«人としての事実» «他の者») ∧
    w.«相互に連帯債務者の関係にある» «一人» «他の者» = true

instance (w : «破産法第五条の事実») (a b : Ref «民法».«人») : Decidable («第五条第七項第一号» w a b) := by
  unfold «第五条第七項第一号»; infer_instance

/-- 第七項第二号: 相互に主たる債務者と保証人の関係にある個人。 -/
@[provision "5/7/2", term "相互に主たる債務者と保証人の関係にある個人" en "individuals who are principal debtor and guarantor with respect to each other"]
def «第五条第七項第二号» (w : «破産法第五条の事実») («一人» «他の者» : Ref «民法».«人») : Prop :=
  «民法».«個人» (w.«人としての事実» «一人») ∧ «民法».«個人» (w.«人としての事実» «他の者») ∧
    w.«相互に主たる債務者と保証人の関係にある» «一人» «他の者» = true

instance (w : «破産法第五条の事実») (a b : Ref «民法».«人») : Decidable («第五条第七項第二号» w a b) := by
  unfold «第五条第七項第二号»; infer_instance

/-- 第七項: 次の各号に掲げる者のうちいずれか一人について破産事件が係属しているときは、それぞれ当該各号に掲げる他の者に
ついての破産手続開始の申立ては、当該破産事件が係属している地方裁判所にもすることができる。 -/
@[provision "5/7", term "第一項及び第二項の規定にかかわらず、次の各号に掲げる者のうちいずれか一人について破産事件が係属しているときは、それぞれ当該各号に掲げる他の者についての破産手続開始の申立ては、当該破産事件が係属している地方裁判所にもすることができる" en "notwithstanding paragraphs 1 and 2, where a bankruptcy case is pending against one of the persons listed in the following items, a petition against the other may also be filed with the district court where that case is pending"]
def «第五条第七項_申立てをすることができる» (w : «破産法第五条の事実») («債務者» : Ref «民法».«人») («地方裁判所» : Ref «地方裁判所») : Prop :=
  ∃ «他の者» ∈ w.«この状況の人»,
    («第五条第七項第一号» w «債務者» «他の者» ∨ «第五条第七項第二号» w «債務者» «他の者» ∨
        w.«夫婦である» «債務者» «他の者» = true) ∧
      «破産事件等».«破産事件» ∈ w.«係属している破産事件等» «他の者» «地方裁判所»

instance (w : «破産法第五条の事実») (p : Ref «民法».«人») (c : Ref «地方裁判所») :
    Decidable («第五条第七項_申立てをすることができる» w p c) := by
  unfold «第五条第七項_申立てをすることができる»; infer_instance

/-- 第八項の「五百人」。 -/
@[provision "5/8", term "五百人" en "five hundred persons"]
def «第五条第八項_五百人» : Nat := 500

/-- 第八項: 破産債権となるべき債権を有する債権者の数が五百人以上であるときは、第一項・第二項の管轄裁判所の所在地を管轄
する高等裁判所の所在地を管轄する地方裁判所にも、破産手続開始の申立てをすることができる。 -/
@[provision "5/8", term "第一項及び第二項の規定にかかわらず、破産手続開始の決定がされたとすれば破産債権となるべき債権を有する債権者の数が五百人以上であるときは、これらの規定による管轄裁判所の所在地を管轄する高等裁判所の所在地を管轄する地方裁判所にも、破産手続開始の申立てをすることができる" en "notwithstanding paragraphs 1 and 2, where the number of creditors who would hold bankruptcy claims is 500 or more, the petition may also be filed with the district court at the seat of the high court having jurisdiction over the seat of the competent court"]
def «第五条第八項_申立てをすることができる» (w : «破産法第五条の事実») («債務者» : Ref «民法».«人») («地方裁判所» : Ref «地方裁判所») : Prop :=
  «第五条第八項_五百人» ≤ w.«破産債権となるべき債権を有する債権者の数» «債務者» ∧
    ∃ c ∈ w.«この状況の地方裁判所», («第五条第一項_管轄する» w «債務者» c ∨ «第五条第二項_管轄する» w «債務者» c) ∧
      «地方裁判所» ∈ w.«管轄裁判所の所在地を管轄する高等裁判所の所在地を管轄する地方裁判所» c

instance (w : «破産法第五条の事実») (p : Ref «民法».«人») (c : Ref «地方裁判所») :
    Decidable («第五条第八項_申立てをすることができる» w p c) := by
  unfold «第五条第八項_申立てをすることができる»; infer_instance

/-- 第九項の「千人」。 -/
@[provision "5/9", term "千人" en "one thousand persons"]
def «第五条第九項_千人» : Nat := 1000

/-- 第九項の東京地方裁判所。 -/
@[provision "5/9", term "東京地方裁判所" en "Tokyo District Court"]
def «東京地方裁判所» : Ref «地方裁判所» := named% "東京地方裁判所"

/-- 第九項の大阪地方裁判所。 -/
@[provision "5/9", term "大阪地方裁判所" en "Osaka District Court"]
def «大阪地方裁判所» : Ref «地方裁判所» := named% "大阪地方裁判所"

/-- 第九項: 前項に規定する債権者の数が千人以上であるときは、東京地方裁判所又は大阪地方裁判所にも、破産手続開始の申立てを
することができる。 -/
@[provision "5/9", term "第一項及び第二項の規定にかかわらず、前項に規定する債権者の数が千人以上であるときは、東京地方裁判所又は大阪地方裁判所にも、破産手続開始の申立てをすることができる" en "notwithstanding paragraphs 1 and 2, where the number of creditors under the preceding paragraph is 1,000 or more, the petition may also be filed with the Tokyo District Court or the Osaka District Court"]
def «第五条第九項_申立てをすることができる» (w : «破産法第五条の事実») («債務者» : Ref «民法».«人») («地方裁判所» : Ref «地方裁判所») : Prop :=
  «第五条第九項_千人» ≤ w.«破産債権となるべき債権を有する債権者の数» «債務者» ∧
    («地方裁判所» = «東京地方裁判所» ∨ «地方裁判所» = «大阪地方裁判所»)

instance (w : «破産法第五条の事実») (p : Ref «民法».«人») (c : Ref «地方裁判所») :
    Decidable («第五条第九項_申立てをすることができる» w p c) := by
  unfold «第五条第九項_申立てをすることができる»; infer_instance

/-- 前各項の規定によりその地方裁判所が債務者の破産事件について管轄権を有する（第一項から第九項までのいずれか）。
第十項の「前各項の規定により…管轄権を有する」の束ね。 -/
@[plumbing "第十項の「前各項の規定により」: 第一項から第九項までの定義を束ねるだけで、その文言は第十項の定義が持つ"]
def «第五条_前各項の規定により管轄権を有する» (w : «破産法第五条の事実») («債務者» : Ref «民法».«人») («地方裁判所» : Ref «地方裁判所») : Prop :=
  «第五条第一項_管轄する» w «債務者» «地方裁判所» ∨ «第五条第二項_管轄する» w «債務者» «地方裁判所» ∨
    «第五条第三項_申立てをすることができる» w «債務者» «地方裁判所» ∨
    «第五条第五項_申立てをすることができる» w «債務者» «地方裁判所» ∨
    «第五条第六項_申立てをすることができる» w «債務者» «地方裁判所» ∨
    «第五条第七項_申立てをすることができる» w «債務者» «地方裁判所» ∨
    «第五条第八項_申立てをすることができる» w «債務者» «地方裁判所» ∨
    «第五条第九項_申立てをすることができる» w «債務者» «地方裁判所»

instance (w : «破産法第五条の事実») (p : Ref «民法».«人») (c : Ref «地方裁判所») :
    Decidable («第五条_前各項の規定により管轄権を有する» w p c) := by
  unfold «第五条_前各項の規定により管轄権を有する»; infer_instance

/-- 第十項: 前各項の規定により二以上の地方裁判所が管轄権を有するときは、破産事件は、先に破産手続開始の申立てがあった
地方裁判所が管轄する。この状況の地方裁判所のうち二以上が管轄権を有し、その地方裁判所が管轄権を有し、かつ、管轄権を有する
地方裁判所のうちで先に（他のいずれの申立ての日よりも後でなく）申立てがあつた。 -/
@[provision "5/10", term "前各項の規定により二以上の地方裁判所が管轄権を有するときは、破産事件は、先に破産手続開始の申立てがあった地方裁判所が管轄する" en "where two or more district courts have jurisdiction under the preceding paragraphs, the bankruptcy case is subject to the jurisdiction of the district court with which the petition for commencement of bankruptcy proceedings was first filed"]
def «第五条第十項_管轄する» (w : «破産法第五条の事実») («債務者» : Ref «民法».«人») («地方裁判所» : Ref «地方裁判所») : Prop :=
  2 ≤ (w.«この状況の地方裁判所».filter (fun c => decide («第五条_前各項の規定により管轄権を有する» w «債務者» c))).length ∧
    «第五条_前各項の規定により管轄権を有する» w «債務者» «地方裁判所» ∧
    ∃ d ∈ (w.«第五条_破産手続開始の申立てがあった» «債務者» «地方裁判所»).toList,
      ∀ c ∈ w.«この状況の地方裁判所», «第五条_前各項の規定により管轄権を有する» w «債務者» c →
        ∀ d' ∈ (w.«第五条_破産手続開始の申立てがあった» «債務者» c).toList, d ≤ d'

instance (w : «破産法第五条の事実») (p : Ref «民法».«人») (c : Ref «地方裁判所») :
    Decidable («第五条第十項_管轄する» w p c) := by
  unfold «第五条第十項_管轄する»; infer_instance

/-- 第三十条（破産手続開始の決定）に関する事実。債務者ごとに問う。 -/
@[provision "30", situation]
structure «破産法第三十条の事実» where
  /-- その者（債務者）について破産手続開始の申立てがあつたか。 -/
  «破産手続開始の申立てがあった» : Ref «民法».«人» → Bool
  /-- 裁判所が、その者について破産手続開始の原因となる事実があると認めるか。 -/
  «破産手続開始の原因となる事実があると認める» : Ref «民法».«人» → Bool
  /-- その者の破産手続の費用の予納がないか。 -/
  «破産手続の費用の予納がない» : Ref «民法».«人» → Bool
  /-- 第二十三条第一項前段の規定によりその費用を仮に国庫から支弁する場合か。 -/
  «第二十三条第一項前段の規定によりその費用を仮に国庫から支弁する» : Ref «民法».«人» → Bool
  /-- 不当な目的で破産手続開始の申立てがされたとき、その他申立てが誠実にされたものでないか。 -/
  «申立てが誠実にされたものでない» : Ref «民法».«人» → Bool
  /-- その者について破産手続開始の決定がされた時（その日。されていなければ none）。 -/
  «破産手続開始の決定の時» : Ref «民法».«人» → Option Date

attribute [provision "30/1", term "破産手続開始の申立てがあった" en "a petition for commencement of bankruptcy proceedings has been filed"] «破産法».«破産法第三十条の事実».«破産手続開始の申立てがあった»
attribute [provision "30/1", term "破産手続開始の原因となる事実があると認める" actor "裁判所" en "the court finds that a fact constituting grounds for commencement of bankruptcy proceedings exists" status "open"] «破産法».«破産法第三十条の事実».«破産手続開始の原因となる事実があると認める»
attribute [provision "30/1/1", term "破産手続の費用の予納がない" en "the expenses of the bankruptcy proceedings have not been prepaid"] «破産法».«破産法第三十条の事実».«破産手続の費用の予納がない»
attribute [provision "30/1/1", term "第二十三条第一項前段の規定によりその費用を仮に国庫から支弁する" en "the expenses are provisionally paid from the national treasury under the first sentence of Article 23(1)"] «破産法».«破産法第三十条の事実».«第二十三条第一項前段の規定によりその費用を仮に国庫から支弁する»
attribute [provision "30/1/2", term "その他申立てが誠実にされたものでない" en "or otherwise the petition was not filed in good faith" status "open"] «破産法».«破産法第三十条の事実».«申立てが誠実にされたものでない»
attribute [provision "30/2", term "その決定の時" en "the time of that order"] «破産法».«破産法第三十条の事実».«破産手続開始の決定の時»

/-- 第一項第一号: 破産手続の費用の予納がないとき（第二十三条第一項前段の規定によりその費用を仮に国庫から支弁する場合を
除く。）。 -/
@[provision "30/1/1", term "破産手続の費用の予納がないとき（第二十三条第一項前段の規定によりその費用を仮に国庫から支弁する場合を除く。）" en "where the expenses of the bankruptcy proceedings have not been prepaid (except where they are provisionally paid from the national treasury under the first sentence of Article 23(1))"]
def «第三十条第一項第一号» (w : «破産法第三十条の事実») («債務者» : Ref «民法».«人») : Prop :=
  w.«破産手続の費用の予納がない» «債務者» = true ∧
    ¬ w.«第二十三条第一項前段の規定によりその費用を仮に国庫から支弁する» «債務者» = true

instance (w : «破産法第三十条の事実») (p : Ref «民法».«人») : Decidable («第三十条第一項第一号» w p) := by
  unfold «第三十条第一項第一号»; infer_instance

/-- 第一項第二号: 不当な目的で破産手続開始の申立てがされたとき、その他申立てが誠実にされたものでないとき。不当な目的の
申立ては、誠実にされたものでない申立ての一例である。 -/
@[provision "30/1/2", term "不当な目的で破産手続開始の申立てがされたとき、その他申立てが誠実にされたものでないとき" en "where the petition for commencement of bankruptcy proceedings was filed for an unjust purpose, or otherwise was not filed in good faith"]
def «第三十条第一項第二号» (w : «破産法第三十条の事実») («債務者» : Ref «民法».«人») : Prop :=
  w.«申立てが誠実にされたものでない» «債務者» = true

instance (w : «破産法第三十条の事実») (p : Ref «民法».«人») : Decidable («第三十条第一項第二号» w p) := by
  unfold «第三十条第一項第二号»; infer_instance

/-- 第一項: 裁判所は、破産手続開始の申立てがあつた場合において、破産手続開始の原因となる事実があると認めるときは、各号の
いずれかに該当する場合を除き、破産手続開始の決定をする。 -/
@[provision "30/1", term "裁判所は、破産手続開始の申立てがあった場合において、破産手続開始の原因となる事実があると認めるときは、次の各号のいずれかに該当する場合を除き、破産手続開始の決定をする" en "where a petition for commencement of bankruptcy proceedings has been filed and the court finds that a fact constituting grounds for commencement exists, the court makes an order of commencement of bankruptcy proceedings, except in any of the following cases"]
def «第三十条第一項_破産手続開始の決定をする» (w : «破産法第三十条の事実») («債務者» : Ref «民法».«人») : Prop :=
  w.«破産手続開始の申立てがあった» «債務者» = true ∧
    w.«破産手続開始の原因となる事実があると認める» «債務者» = true ∧
    ¬ («第三十条第一項第一号» w «債務者» ∨ «第三十条第一項第二号» w «債務者»)

instance (w : «破産法第三十条の事実») (p : Ref «民法».«人») : Decidable («第三十条第一項_破産手続開始の決定をする» w p) := by
  unfold «第三十条第一項_破産手続開始の決定をする»; infer_instance

/-- 第二項: 前項の決定は、その決定の時から、効力を生ずる。判断の日において、その者についての破産手続開始の決定が効力を
生じている（決定の時が判断の日以前である。）。 -/
@[provision "30/2", term "前項の決定は、その決定の時から、効力を生ずる" en "the order under the preceding paragraph takes effect from the time of that order"]
def «第三十条第二項_前項の決定は、その決定の時から、効力を生ずる» (w : «破産法第三十条の事実») («判断の日» : Date)
    («債務者» : Ref «民法».«人») : Prop :=
  ∃ t ∈ (w.«破産手続開始の決定の時» «債務者»).toList, t ≤ «判断の日»

instance (w : «破産法第三十条の事実») (d : Date) (p : Ref «民法».«人») :
    Decidable («第三十条第二項_前項の決定は、その決定の時から、効力を生ずる» w d p) := by
  unfold «第三十条第二項_前項の決定は、その決定の時から、効力を生ずる»; infer_instance

/-- 第二百五十五条（復権）に関する事実。第四号が破産手続開始の決定の時を読むので、第三十条の事実を拡張する。 -/
@[provision "255", situation]
structure «破産法第二百五十五条の事実» extends «破産法第三十条の事実» where
  /-- その者について免責許可の決定が確定した日（なければ none）。 -/
  «免責許可の決定が確定した» : Ref «民法».«人» → Option Date
  /-- その者について第二百十八条第一項の規定による破産手続廃止の決定が確定した日（なければ none）。 -/
  «第二百十八条第一項の規定による破産手続廃止の決定が確定した» : Ref «民法».«人» → Option Date
  /-- その者について再生計画認可の決定が確定した日（なければ none）。 -/
  «再生計画認可の決定が確定した» : Ref «民法».«人» → Option Date
  /-- その者が第二百六十五条の罪について有罪の確定判決を受けた日（挙げたものがすべてである。）。 -/
  «第二百六十五条の罪について有罪の確定判決を受けた» : Ref «民法».«人» → List Date
  /-- その者について次条第一項の復権の決定が確定した日（なければ none）。 -/
  «次条第一項の復権の決定が確定した» : Ref «民法».«人» → Option Date
  /-- その者について免責取消しの決定が確定した日（なければ none）。 -/
  «免責取消しの決定が確定した» : Ref «民法».«人» → Option Date
  /-- その者について再生計画取消しの決定が確定した日（なければ none）。 -/
  «再生計画取消しの決定が確定した» : Ref «民法».«人» → Option Date

attribute [provision "255/1/1", term "免責許可の決定が確定したとき" en "when an order granting discharge has become final"] «破産法».«破産法第二百五十五条の事実».«免責許可の決定が確定した»
attribute [provision "255/1/2", term "第二百十八条第一項の規定による破産手続廃止の決定が確定したとき" en "when an order discontinuing bankruptcy proceedings under Article 218(1) has become final"] «破産法».«破産法第二百五十五条の事実».«第二百十八条第一項の規定による破産手続廃止の決定が確定した»
attribute [provision "255/1/3", term "再生計画認可の決定が確定したとき" en "when an order confirming a rehabilitation plan has become final"] «破産法».«破産法第二百五十五条の事実».«再生計画認可の決定が確定した»
attribute [provision "255/1/4", term "第二百六十五条の罪について有罪の確定判決を受け" en "received a final judgment of conviction for the crime under Article 265"] «破産法».«破産法第二百五十五条の事実».«第二百六十五条の罪について有罪の確定判決を受けた»
attribute [provision "255/1", term "次条第一項の復権の決定が確定したとき" en "when an order of restoration of rights under paragraph (1) of the following Article has become final"] «破産法».«破産法第二百五十五条の事実».«次条第一項の復権の決定が確定した»
attribute [provision "255/3", term "免責取消しの決定" "が確定したとき" en "when an order revoking discharge has become final"] «破産法».«破産法第二百五十五条の事実».«免責取消しの決定が確定した»
attribute [provision "255/3", term "再生計画取消しの決定" "が確定したとき" en "when an order revoking a rehabilitation plan has become final"] «破産法».«破産法第二百五十五条の事実».«再生計画取消しの決定が確定した»

/-- 第一項第四号の「十年」。 -/
@[provision "255/1/4", term "十年" en "ten years"]
def «第二百五十五条第一項第四号_十年» : Period := .years 10

/-- 第一項第四号: 破産者が、破産手続開始の決定後、第二百六十五条の罪について有罪の確定判決を受けることなく十年を経過した
とき。決定の時の翌日を起算日とし（民法第百四十条）、その末日の終了をもつて十年を経過する（同第百四十一条）。その間に
第二百六十五条の罪の有罪の確定判決を受けていれば該当しない。 -/
@[provision "255/1/4", term "破産者が、破産手続開始の決定後、第二百六十五条の罪について有罪の確定判決を受けることなく十年を経過したとき" en "when ten years have passed since the order of commencement of bankruptcy proceedings without the bankrupt having received a final judgment of conviction for the crime under Article 265"]
def «第二百五十五条第一項第四号» (w : «破産法第二百五十五条の事実») («判断の日» : Date) («破産者» : Ref «民法».«人») : Prop :=
  ∃ t ∈ (w.«破産手続開始の決定の時» «破産者»).toList,
    «民法».«期間が満了した»
        { «期間» := «第二百五十五条第一項第四号_十年», «期間の初日» := t, «午前零時から始まる» := false } «判断の日» ∧
      ∀ c ∈ w.«第二百六十五条の罪について有罪の確定判決を受けた» «破産者»,
        ¬ (t < c ∧
          c ≤ «民法».«期間の末日»
            { «期間» := «第二百五十五条第一項第四号_十年», «期間の初日» := t, «午前零時から始まる» := false })

instance (w : «破産法第二百五十五条の事実») (d : Date) (p : Ref «民法».«人») :
    Decidable («第二百五十五条第一項第四号» w d p) := by
  unfold «第二百五十五条第一項第四号»; infer_instance

/-- 第三項: 免責取消しの決定又は再生計画取消しの決定が確定したときは、第一項第一号又は第三号の規定による復権は、将来に
向かつてその効力を失う。判断の日において、第一号の復権（免責許可）が免責取消しの決定の確定により、又は第三号の復権
（再生計画認可）が再生計画取消しの決定の確定により、効力を失つている。 -/
@[provision "255/3", term "免責取消しの決定又は再生計画取消しの決定が確定したときは、第一項第一号又は第三号の規定による復権は、将来に向かってその効力を失う" en "when an order revoking discharge or an order revoking a rehabilitation plan has become final, restoration of rights under item (i) or (iii) of paragraph (1) ceases to be effective for the future"]
def «第二百五十五条第三項_復権は、将来に向かってその効力を失う» (w : «破産法第二百五十五条の事実») («判断の日» : Date)
    («破産者» : Ref «民法».«人») : Prop :=
  ((∃ t ∈ (w.«免責許可の決定が確定した» «破産者»).toList, t ≤ «判断の日») ∧
      ∃ t ∈ (w.«免責取消しの決定が確定した» «破産者»).toList, t ≤ «判断の日») ∨
    ((∃ t ∈ (w.«再生計画認可の決定が確定した» «破産者»).toList, t ≤ «判断の日») ∧
      ∃ t ∈ (w.«再生計画取消しの決定が確定した» «破産者»).toList, t ≤ «判断の日»)

instance (w : «破産法第二百五十五条の事実») (d : Date) (p : Ref «民法».«人») :
    Decidable («第二百五十五条第三項_復権は、将来に向かってその効力を失う» w d p) := by
  unfold «第二百五十五条第三項_復権は、将来に向かってその効力を失う»; infer_instance

/-- 第一項: 破産者は、次に掲げる事由のいずれかに該当する場合には、復権する。次条第一項の復権の決定が確定したときも、
同様とする。判断の日において復権している（第一号・第三号の復権は、第三項により効力を失つていないものに限る。）。 -/
@[provision "255/1", term "破産者は、次に掲げる事由のいずれかに該当する場合には、復権する。次条第一項の復権の決定が確定したときも、同様とする" en "a bankrupt is restored to rights where any of the following grounds applies; the same applies when an order of restoration of rights under paragraph (1) of the following Article has become final"]
def «第二百五十五条第一項_復権する» (w : «破産法第二百五十五条の事実») («判断の日» : Date) («破産者» : Ref «民法».«人») : Prop :=
  (((∃ t ∈ (w.«免責許可の決定が確定した» «破産者»).toList, t ≤ «判断の日») ∨
        ∃ t ∈ (w.«再生計画認可の決定が確定した» «破産者»).toList, t ≤ «判断の日») ∧
      ¬ «第二百五十五条第三項_復権は、将来に向かってその効力を失う» w «判断の日» «破産者») ∨
    (∃ t ∈ (w.«第二百十八条第一項の規定による破産手続廃止の決定が確定した» «破産者»).toList, t ≤ «判断の日») ∨
    «第二百五十五条第一項第四号» w «判断の日» «破産者» ∨
    ∃ t ∈ (w.«次条第一項の復権の決定が確定した» «破産者»).toList, t ≤ «判断の日»

instance (w : «破産法第二百五十五条の事実») (d : Date) (p : Ref «民法».«人») :
    Decidable («第二百五十五条第一項_復権する» w d p) := by
  unfold «第二百五十五条第一項_復権する»; infer_instance

/-- 第二項: 前項の規定による復権の効果は、人の資格に関する法令の定めるところによる。復権した者をどう扱うかは、これを引く
各法令（人の資格に関する法令）の欠格条項が定める。 -/
@[provision "255/2", term "前項の規定による復権の効果は、人の資格に関する法令の定めるところによる" en "the effect of restoration of rights under the preceding paragraph is as provided by laws and regulations concerning the qualifications of persons", entity]
structure «第二百五十五条第二項_復権の効果» where
  deriving Repr, DecidableEq

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-- 外国の法令上の取扱いに関する事実。語は破産法のものではなく、これを引く各法令の欠格条項（銀行法第七条の二第二項第二号
ほか）のものなので、その条文を引く。 -/
@[provision "7_2/2/2", situation]
structure «外国の法令上の取扱いの事実» where
  /-- その者が外国の法令上、破産手続開始の決定を受けて復権を得ない者と同様に取り扱われているか（判断の日において）。 -/
  «外国の法令上破産者と同様に取り扱われている» : Ref «民法».«人» → Bool
attribute [provision "7_2/2/2", term "外国の法令上これと同様に取り扱われている者" en "person treated likewise under foreign laws" status "external"] «破産法».«外国の法令上の取扱いの事実».«外国の法令上破産者と同様に取り扱われている»

/-- 破産に関する事実。他の法令が共通に読む、第三十条・第二百五十五条の事実と、外国の法令上の取扱いの事実。 -/
@[provision "7_2/2/2", situation]
structure «破産の事実» extends «破産法第二百五十五条の事実», «外国の法令上の取扱いの事実»

/-- 判断の日において、破産手続開始の決定を受けて復権を得ない者である（第三十条第二項により決定が効力を生じており、
第二百五十五条第一項により復権していない。）。語は各法令の欠格条項（銀行法第七条の二第二項第二号ほか）のもの。 -/
@[provision "7_2/2/2", term "破産手続開始の決定を受けて復権を得ない者" en "person subject to an order of commencement of bankruptcy proceedings who has not been restored to rights"]
def «破産手続開始の決定を受けて復権を得ない者» (w : «破産の事実») («判断の日» : Date) (p : Ref «民法».«人») : Prop :=
  «第三十条第二項_前項の決定は、その決定の時から、効力を生ずる» w.«to破産法第二百五十五条の事実».«to破産法第三十条の事実» «判断の日» p ∧
    ¬ «第二百五十五条第一項_復権する» w.«to破産法第二百五十五条の事実» «判断の日» p

instance (w : «破産の事実») (d : Date) (p : Ref «民法».«人») :
    Decidable («破産手続開始の決定を受けて復権を得ない者» w d p) := by
  unfold «破産手続開始の決定を受けて復権を得ない者»; infer_instance

end «破産法»
