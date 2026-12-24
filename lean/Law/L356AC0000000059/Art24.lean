import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art12_2
import Law.L356AC0000000059.Art59
import Law.L357M50000040010.Art21

/-! # 銀行法 第二十四条（報告又は資料の提出）

* 第一項: 内閣総理大臣は、銀行の業務の健全かつ適切な運営を確保するため必要があると認めるときは、銀行
  （当該銀行を所属銀行とする銀行代理業者を含む。）に対し、その業務又は財産の状況に関し報告又は資料の
  提出を求めることができる。
* 第二項: 特に必要があると認めるときは、その必要の限度において、当該銀行の子法人等又は当該銀行から業務の
  委託を受けた者に対し、当該銀行の業務又は財産の状況に関し参考となるべき報告又は資料の提出を求めることが
  できる。本項は「子法人等」と「当該銀行から業務の委託を受けた者」を定義する（次項、第二十五条第二項・
  第五項、第四十七条第二項も用いる。）。
* 第三項: 子法人等又は業務の委託を受けた者は、正当な理由があるときは、前項の求めを拒むことができる。

関係による符号化（`Horei.Relation`）:
* 当該銀行と求めを受ける者は人（`Ref «民法».«人»`）であり、規定はそれぞれを `«当該銀行»`・`«求めを受ける者»`
  として受け取る（旧符号化は `«関係者»` の中の `«主体»` の記録と番号で表した。）。銀行、子会社、銀行代理業者、
  所属銀行は第二条の定義による。
* 内閣総理大臣がする一の報告又は資料の提出の求めは実体（`«第二十四条の報告又は資料の提出の求め»`）であり、
  業務又は財産の状況に関するものであるか、必要（特に必要）があると認めたか、必要の限度においてのものであるか、
  拒む正当な理由があるかは、その求めの事実である（第五十二条の十一と同じ形）。
* 「子法人等」の「銀行がその経営を支配している法人として内閣府令で定めるもの」は内閣府令（銀行法施行規則
  第二十一条）の `«第二十一条_銀行がその経営を支配している法人»` を、銀行法施行令第四条の二の
  `«特定関係者の判断の事実»`（意思決定機関の支配等の関係）について呼ぶ。
* 業務の委託は、第十二条の二の実体 `«第十二条の二の業務の委託»`（人がその業務を第三者に委託する一の委託）と
  その事実（`«第十二条の二_その業務の委託»`・`«第十二条の二_委託を受ける者»`）をそのまま用いる（旧符号化は
  委託をした者と受けた者の番号の組の一覧を本条で問うた。）。二以上の段階にわたる委託は、当該銀行の委託を
  受けた者から、その者の委託を受けた者へと、増えなくなるまで（千回を上限として）たどつて求める。
* 求める権限は `Ref «権限»` の定数（第一項・第二項ごと）とし、その権限を行う行政機関を第五十九条の
  `«権限を行う行政機関»` で当該銀行について定める（どの財務局長に再委任されるかは施行令第十七条の二が当該銀行に
  ついて定めるため。同条の移行で確かめる。）。
* 「必要があると認める」「特に必要があると認める」「その必要の限度において」「正当な理由」は評価を要する
  概念（`status "open"`）として入力とする。報告・資料の提出の求めに応じない場合等の罰則は第六十三条以下にあり、
  本条では符号化しない。 -/



open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第二十四条: 内閣総理大臣がする一の報告又は資料の提出の求め。 -/
@[provision "24/1", term "報告又は資料の提出" en "request for reports or materials", entity]
structure «第二十四条の報告又は資料の提出の求め» where
  deriving Repr, DecidableEq

/-- 第二十四条の判断に必要な、銀行と関係する者の事実（第二条、第十二条の二の業務の委託、施行令第四条の二の支配の
関係）、権限の委任の事実（第五十九条）と、報告又は資料の提出の求めに関する事実。 -/
@[provision "24", situation]
structure «第二十四条の事実» extends «第十二条の二の事実», «銀行法施行令».«特定関係者の判断の事実»,
    «権限の委任の事実» where
  /-- 第一項・第二項: 求めが求めを受ける者の業務又は財産の状況に関するもの（第二項にあつては、当該銀行の業務又は
  財産の状況に関し参考となるべきもの）であるか。 -/
  «第二十四条_求めが業務又は財産の状況に関するものである» :
    Ref «第二十四条の報告又は資料の提出の求め» → Bool
  /-- 第一項: 内閣総理大臣が、その求めについて、銀行の業務の健全かつ適切な運営を確保するため必要があると認めたか。 -/
  «銀行の業務の健全かつ適切な運営を確保するため必要があると認めた» :
    Ref «第二十四条の報告又は資料の提出の求め» → Bool
  /-- 第二項: 内閣総理大臣が、その求めについて、銀行の業務の健全かつ適切な運営を確保するため特に必要があると
  認めたか。 -/
  «銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めた» :
    Ref «第二十四条の報告又は資料の提出の求め» → Bool
  /-- 第二項: 求めがその必要の限度においてのものであるか。 -/
  «第二十四条第二項の求めがその必要の限度においてのものである» :
    Ref «第二十四条の報告又は資料の提出の求め» → Bool
  /-- 第三項: 求めを受けた者に、その求めに係る報告又は資料の提出を拒むことについて正当な理由があるか。 -/
  «第二十四条第三項_報告又は資料の提出を拒む正当な理由がある» :
    Ref «第二十四条の報告又は資料の提出の求め» → Bool
attribute [provision "24/1", term "その業務又は財産の状況に関し" en "concerning the status of its business or assets"] «銀行法».«第二十四条の事実».«第二十四条_求めが業務又は財産の状況に関するものである»
attribute [provision "24/1", term "銀行の業務の健全かつ適切な運営を確保するため必要があると認めるとき" actor "内閣総理大臣" en "when deemed necessary to ensure the sound and appropriate management of a bank's business" status "open"] «銀行法».«第二十四条の事実».«銀行の業務の健全かつ適切な運営を確保するため必要があると認めた»
attribute [provision "24/2", term "銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるとき" actor "内閣総理大臣" en "when deemed particularly necessary to ensure the sound and appropriate management of a bank's business" status "open"] «銀行法».«第二十四条の事実».«銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めた»
attribute [provision "24/2", term "その必要の限度において" en "to the extent necessary" status "open"] «銀行法».«第二十四条の事実».«第二十四条第二項の求めがその必要の限度においてのものである»
attribute [provision "24/3", term "正当な理由" en "justifiable grounds" status "open"] «銀行法».«第二十四条の事実».«第二十四条第三項_報告又は資料の提出を拒む正当な理由がある»

/-! ## 権限 -/

/-- 第一項: 銀行（当該銀行を所属銀行とする銀行代理業者を含む。）に対し、報告又は資料の提出を求める権限。 -/
@[provision "24/1", term "報告又は資料の提出を求めることができる"
    en "may request reports or materials (authority, paragraph 1)"]
def «第二十四条第一項の報告又は資料の提出の求めの権限» : Ref «権限» :=
  named% "銀行法第二十四条第一項の報告又は資料の提出の求め"

/-- 第二項: 当該銀行の子法人等又は当該銀行から業務の委託を受けた者に対し、報告又は資料の提出を求める権限。 -/
@[provision "24/2", term "報告又は資料の提出を求めることができる"
    en "may request reports or materials (authority, paragraph 2)"]
def «第二十四条第二項の報告又は資料の提出の求めの権限» : Ref «権限» :=
  named% "銀行法第二十四条第二項の報告又は資料の提出の求め"

/-! ## 子法人等・業務の委託を受けた者 -/

/-- 第二項括弧書: 法人が、銀行がその経営を支配している法人として内閣府令（銀行法施行規則第二十一条）で定める
ものである。同条の定義を呼ぶ。 -/
@[provision "24/2", term "銀行がその経営を支配している法人として内閣府令で定めるもの"
    en "corporation controlled by the bank as specified by Cabinet Office Order" status "delegated"]
def «銀行がその経営を支配している法人として内閣府令で定めるもの»
    (w : «銀行法施行令».«特定関係者の判断の事実») («当該銀行» «法人» : Ref «民法».«人») : Prop :=
  «銀行法施行規則».«第二十一条_銀行がその経営を支配している法人» w «当該銀行» «法人»

instance (w : «銀行法施行令».«特定関係者の判断の事実») (b c : Ref «民法».«人») :
    Decidable («銀行がその経営を支配している法人として内閣府令で定めるもの» w b c) := by
  unfold «銀行がその経営を支配している法人として内閣府令で定めるもの»; infer_instance

/-- 第二項括弧書: 「子法人等」とは、子会社その他銀行がその経営を支配している法人として内閣府令で定める
ものをいう。「子法人等」は「当該銀行」の子法人等である。 -/
@[provision "24/2", term "当該銀行の子法人等（子会社その他銀行がその経営を支配している法人として内閣府令で定めるものをいう。次項、次条第二項及び第五項並びに第四十七条第二項において同じ。）"
    en "subsidiary corporation, etc. of the bank (a subsidiary company or other corporation controlled by the bank as specified by Cabinet Office Order; the same applies in the next paragraph, Article 25(2) and (5) and Article 47(2))"]
def «子法人等» (w : «銀行法施行令».«特定関係者の判断の事実») («当該銀行» «子法人等» : Ref «民法».«人») : Prop :=
  «子会社» w.«to子会社の事実» «当該銀行» «子法人等» ∨
    («民法».«法人» (w.«人としての事実» «子法人等») ∧
      «銀行がその経営を支配している法人として内閣府令で定めるもの» w «当該銀行» «子法人等»)

instance (w : «銀行法施行令».«特定関係者の判断の事実») (b c : Ref «民法».«人») : Decidable («子法人等» w b c) := by
  unfold «子法人等»; infer_instance

/-- 第二項括弧書: 一覧の者がその業務を委託した委託を受けた者（委託の一段階）。 -/
@[provision "24/2", term "業務の委託を受けた者" en "person entrusted with business (one stage of entrustment)"]
def «第二十四条_委託を受けた者» (w : «第十二条の二の事実») (s : List (Ref «民法».«人»)) :
    List (Ref «民法».«人») :=
  (s.flatMap w.«第十二条の二_その業務の委託»).map w.«第十二条の二_委託を受ける者»

/-- 第二項括弧書: 委託を受けた者の一覧に、その者から委託（二以上の段階にわたる委託）を受けた者を加える。増えなく
なれば、そこで止まる（`n` は繰返しの上限）。 -/
@[provision "24/2", term "その者から委託（二以上の段階にわたる委託を含む。）を受けた者"
    en "persons entrusted by that person (including entrustment over two or more stages)"]
def «第二十四条_委託の連鎖» (w : «第十二条の二の事実») :
    Nat → List (Ref «民法».«人») → List (Ref «民法».«人»)
  | 0, s => s
  | n + 1, s =>
    let t := (s ++ «第二十四条_委託を受けた者» w s).eraseDups
    if t.length ≤ s.length then s else «第二十四条_委託の連鎖» w n t

/-- 第二項括弧書: 「当該銀行から業務の委託を受けた者」は、その者から委託（二以上の段階にわたる委託を
含む。）を受けた者を含み、前項の銀行代理業者（当該銀行を所属銀行とする銀行代理業者）を除く。 -/
@[provision "24/2", term "当該銀行から業務の委託を受けた者（その者から委託（二以上の段階にわたる委託を含む。）を受けた者を含み、前項の銀行代理業者を除く。次項並びに次条第二項及び第五項において同じ。）"
    en "person entrusted with business by the bank (including persons entrusted by that person, including over two or more stages, and excluding the bank agents of the preceding paragraph; the same applies in the next paragraph and Article 25(2) and (5))"]
def «当該銀行から業務の委託を受けた者» (w : «第二十四条の事実») («当該銀行» «業務の委託を受けた者» : Ref «民法».«人») :
    Prop :=
  «業務の委託を受けた者» ∈ «第二十四条_委託の連鎖» w.«to第十二条の二の事実» 1000
    («第二十四条_委託を受けた者» w.«to第十二条の二の事実» [«当該銀行»]).eraseDups ∧
  ¬ «所属銀行» w.«to銀行代理業の事実» «業務の委託を受けた者» «当該銀行»

instance (w : «第二十四条の事実») (b c : Ref «民法».«人») :
    Decidable («当該銀行から業務の委託を受けた者» w b c) := by
  unfold «当該銀行から業務の委託を受けた者»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 銀行の業務の健全かつ適切な運営を確保するため必要があると認めるとき（評価を要する概念）。 -/
@[provision "24/1", term "銀行の業務の健全かつ適切な運営を確保するため必要があると認めるとき"
    en "when deemed necessary to ensure the sound and appropriate management of a bank's business"
    status "open"]
def «第二十四条第一項の必要があると認める» (w : «第二十四条の事実»)
    («求め» : Ref «第二十四条の報告又は資料の提出の求め») : Prop :=
  w.«銀行の業務の健全かつ適切な運営を確保するため必要があると認めた» «求め» = true

instance (w : «第二十四条の事実») (r : Ref «第二十四条の報告又は資料の提出の求め») :
    Decidable («第二十四条第一項の必要があると認める» w r) := by
  unfold «第二十四条第一項の必要があると認める»; infer_instance

/-- 第一項: 求めを受ける者が当該銀行又は当該銀行を所属銀行とする銀行代理業者である。 -/
@[provision "24/1", term "銀行（当該銀行を所属銀行とする銀行代理業者を含む。）に対し"
    en "to a bank (including a bank agent whose principal bank is that bank)"]
def «第二十四条第一項の相手方» (w : «第二十四条の事実») («当該銀行» «求めを受ける者» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  («求めを受ける者» = «当該銀行» ∨ «所属銀行» w.«to銀行代理業の事実» «求めを受ける者» «当該銀行»)

instance (w : «第二十四条の事実») (b p : Ref «民法».«人») : Decidable («第二十四条第一項の相手方» w b p) := by
  unfold «第二十四条第一項の相手方»; infer_instance

/-- 第一項: 内閣総理大臣は、銀行の業務の健全かつ適切な運営を確保するため必要があると認めるときは、銀行
（当該銀行を所属銀行とする銀行代理業者を含む。）に対し、その業務又は財産の状況に関し報告又は資料の提出を
求めることができる。 -/
@[provision "24/1", term "内閣総理大臣は、銀行の業務の健全かつ適切な運営を確保するため必要があると認めるときは、銀行（当該銀行を所属銀行とする銀行代理業者を含む。）に対し、その業務又は財産の状況に関し報告又は資料の提出を求めることができる"
    en "the Prime Minister may, when deemed necessary to ensure the sound and appropriate management of a bank's business, request a bank (including bank agents whose principal bank is that bank) to report or submit materials concerning the status of its business or assets"]
def «第二十四条第一項_報告又は資料の提出を求めることができる» (w : «第二十四条の事実»)
    («当該銀行» «求めを受ける者» : Ref «民法».«人») («求め» : Ref «第二十四条の報告又は資料の提出の求め») : Prop :=
  «第二十四条第一項の相手方» w «当該銀行» «求めを受ける者» ∧
  «第二十四条第一項の必要があると認める» w «求め» ∧
  w.«第二十四条_求めが業務又は財産の状況に関するものである» «求め» = true

instance (w : «第二十四条の事実») (b p : Ref «民法».«人») (r : Ref «第二十四条の報告又は資料の提出の求め») :
    Decidable («第二十四条第一項_報告又は資料の提出を求めることができる» w b p r) := by
  unfold «第二十四条第一項_報告又は資料の提出を求めることができる»; infer_instance

/-- 第一項・第五十九条: 第一項の求めをする行政機関（内閣総理大臣の権限を、第五十九条の委任により当該銀行に
ついて行う行政機関）。 -/
@[provision "24/1", term "内閣総理大臣" en "the Prime Minister (organ making the request, under Article 59)"]
def «第二十四条第一項の求めをする行政機関» (w : «第二十四条の事実») («当該銀行» : Ref «民法».«人») :
    Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実» «第二十四条第一項の報告又は資料の提出の求めの権限» «当該銀行»

/-! ## 第二項 -/

/-- 第二項: 銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるとき（評価を要する概念）。 -/
@[provision "24/2", term "銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるとき"
    en "when deemed particularly necessary to ensure the sound and appropriate management of a bank's business"
    status "open"]
def «第二十四条第二項の特に必要があると認める» (w : «第二十四条の事実»)
    («求め» : Ref «第二十四条の報告又は資料の提出の求め») : Prop :=
  w.«銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めた» «求め» = true

instance (w : «第二十四条の事実») (r : Ref «第二十四条の報告又は資料の提出の求め») :
    Decidable («第二十四条第二項の特に必要があると認める» w r) := by
  unfold «第二十四条第二項の特に必要があると認める»; infer_instance

/-- 第二項: その必要の限度において（評価を要する概念）。 -/
@[provision "24/2", term "その必要の限度において"
    en "to the extent necessary" status "open"]
def «第二十四条第二項の必要の限度において» (w : «第二十四条の事実»)
    («求め» : Ref «第二十四条の報告又は資料の提出の求め») : Prop :=
  w.«第二十四条第二項の求めがその必要の限度においてのものである» «求め» = true

instance (w : «第二十四条の事実») (r : Ref «第二十四条の報告又は資料の提出の求め») :
    Decidable («第二十四条第二項の必要の限度において» w r) := by
  unfold «第二十四条第二項の必要の限度において»; infer_instance

/-- 第二項: 求めを受ける者が当該銀行の子法人等又は当該銀行から業務の委託を受けた者である。 -/
@[provision "24/2", term "当該銀行の子法人等（子会社その他銀行がその経営を支配している法人として内閣府令で定めるものをいう。次項、次条第二項及び第五項並びに第四十七条第二項において同じ。）又は当該銀行から業務の委託を受けた者（その者から委託（二以上の段階にわたる委託を含む。）を受けた者を含み、前項の銀行代理業者を除く。次項並びに次条第二項及び第五項において同じ。）に対し"
    en "to a subsidiary corporation, etc. of the bank or a person entrusted with business by the bank"]
def «第二十四条第二項の相手方» (w : «第二十四条の事実») («当該銀行» «求めを受ける者» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  («子法人等» w.«to特定関係者の判断の事実» «当該銀行» «求めを受ける者» ∨
    «当該銀行から業務の委託を受けた者» w «当該銀行» «求めを受ける者»)

instance (w : «第二十四条の事実») (b p : Ref «民法».«人») : Decidable («第二十四条第二項の相手方» w b p) := by
  unfold «第二十四条第二項の相手方»; infer_instance

/-- 第二項: 内閣総理大臣は、銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるときは、
その必要の限度において、当該銀行の子法人等又は当該銀行から業務の委託を受けた者に対し、当該銀行の業務又は
財産の状況に関し参考となるべき報告又は資料の提出を求めることができる。 -/
@[provision "24/2", term "内閣総理大臣は、銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるときは、その必要の限度において、当該銀行の子法人等（子会社その他銀行がその経営を支配している法人として内閣府令で定めるものをいう。次項、次条第二項及び第五項並びに第四十七条第二項において同じ。）又は当該銀行から業務の委託を受けた者（その者から委託（二以上の段階にわたる委託を含む。）を受けた者を含み、前項の銀行代理業者を除く。次項並びに次条第二項及び第五項において同じ。）に対し、当該銀行の業務又は財産の状況に関し参考となるべき報告又は資料の提出を求めることができる"
    en "the Prime Minister may, when deemed particularly necessary to ensure the sound and appropriate management of a bank's business, to the extent necessary, request the bank's subsidiary corporations, etc. or persons entrusted with business by the bank to report or submit materials that serve as a reference concerning the status of the bank's business or assets"]
def «第二十四条第二項_報告又は資料の提出を求めることができる» (w : «第二十四条の事実»)
    («当該銀行» «求めを受ける者» : Ref «民法».«人») («求め» : Ref «第二十四条の報告又は資料の提出の求め») : Prop :=
  «第二十四条第二項の相手方» w «当該銀行» «求めを受ける者» ∧
  «第二十四条第二項の特に必要があると認める» w «求め» ∧
  «第二十四条第二項の必要の限度において» w «求め» ∧
  w.«第二十四条_求めが業務又は財産の状況に関するものである» «求め» = true

instance (w : «第二十四条の事実») (b p : Ref «民法».«人») (r : Ref «第二十四条の報告又は資料の提出の求め») :
    Decidable («第二十四条第二項_報告又は資料の提出を求めることができる» w b p r) := by
  unfold «第二十四条第二項_報告又は資料の提出を求めることができる»; infer_instance

/-- 第二項・第五十九条: 第二項の求めをする行政機関（内閣総理大臣の権限を、第五十九条の委任により当該銀行に
ついて行う行政機関）。 -/
@[provision "24/2", term "内閣総理大臣" en "the Prime Minister (organ making the request, under Article 59)"]
def «第二十四条第二項の求めをする行政機関» (w : «第二十四条の事実») («当該銀行» : Ref «民法».«人») :
    Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実» «第二十四条第二項の報告又は資料の提出の求めの権限» «当該銀行»

/-! ## 第三項 -/

/-- 第三項: 報告又は資料の提出を拒むことについての正当な理由（評価を要する概念）。 -/
@[provision "24/3", term "正当な理由" en "justifiable grounds"
    status "open"]
def «第二十四条第三項の正当な理由» (w : «第二十四条の事実»)
    («求め» : Ref «第二十四条の報告又は資料の提出の求め») : Prop :=
  w.«第二十四条第三項_報告又は資料の提出を拒む正当な理由がある» «求め» = true

instance (w : «第二十四条の事実») (r : Ref «第二十四条の報告又は資料の提出の求め») :
    Decidable («第二十四条第三項の正当な理由» w r) := by
  unfold «第二十四条第三項の正当な理由»; infer_instance

/-- 第三項: 銀行の子法人等又は当該銀行から業務の委託を受けた者は、正当な理由があるときは、前項の規定に
よる報告又は資料の提出を拒むことができる。 -/
@[provision "24/3", term "銀行の子法人等又は当該銀行から業務の委託を受けた者は、正当な理由があるときは、前項の規定による報告又は資料の提出を拒むことができる"
    en "a subsidiary corporation, etc. of a bank or a person entrusted with business by the bank may, when it has justifiable grounds, refuse to report or submit materials under the preceding paragraph"]
def «第二十四条第三項_提出を拒むことができる» (w : «第二十四条の事実»)
    («当該銀行» «求めを受ける者» : Ref «民法».«人») («求め» : Ref «第二十四条の報告又は資料の提出の求め») : Prop :=
  «第二十四条第二項_報告又は資料の提出を求めることができる» w «当該銀行» «求めを受ける者» «求め» ∧
  «第二十四条第三項の正当な理由» w «求め»

instance (w : «第二十四条の事実») (b p : Ref «民法».«人») (r : Ref «第二十四条の報告又は資料の提出の求め») :
    Decidable («第二十四条第三項_提出を拒むことができる» w b p r) := by
  unfold «第二十四条第三項_提出を拒むことができる»; infer_instance

end «銀行法»
