import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art24

/-! # 銀行法 第二十五条（立入検査）

* 第一項: 内閣総理大臣は、銀行の業務の健全かつ適切な運営を確保するため必要があると認めるときは、当該職員に
  銀行（当該銀行を所属銀行とする銀行代理業者を含む。）の施設に立ち入らせ、業務若しくは財産の状況に関し
  質問させ、又は帳簿書類その他の物件を検査させることができる。
* 第二項: 前項の立入り等を行う場合において特に必要があると認めるときは、その必要の限度において、銀行の
  子法人等又は当該銀行から業務の委託を受けた者（第二十四条第二項の定義）に対しても同様の措置をとることが
  できる。
* 第三項: 当該職員の身分証明書の携帯義務と、関係人の請求があつたときの提示義務。
* 第四項: 第一項・第二項の権限は犯罪捜査のために認められたものと解してはならない。
* 第五項: 第二十四条第三項（正当な理由があるときの拒否）を、第二項による子法人等又は業務の委託を受けた
  者に対する質問及び検査について準用する。

銀行、銀行代理業者、所属銀行は第二条、子法人等・当該銀行から業務の委託を受けた者は第二十四条の定義による。
「必要があると認める」「特に必要があると認める」「その必要の限度において」は評価を要する概念として入力とする。
立入検査を拒む等の罰則は第六十三条以下にあり、本条では符号化しない。

読み方（関係による符号化。`Horei.Relation`）:

* 当該銀行と立入検査を受ける者は人（`Ref «民法».«人»`）であり、規定はそれぞれを `«当該銀行»`・
  `«立入検査を受ける者»` として受け取る（参照符号化は `«関係者»` の中の `«主体»` の記録を持たせていた。）。状況
  `«第二十五条の立入検査の事実»` は第二十四条の `«第二十四条の事実»`（第二条、業務の委託、支配の関係、権限の委任）と
  行政機関の職員の事実を拡張する。
* 当該職員にさせる一の立入り、質問又は検査は実体（`«第二十五条の立入検査»`）であり、措置の別、質問の範囲、
  内閣総理大臣の認定、必要の限度、立入検査をする職員、証明書の携帯・提示、犯罪捜査のためのものであるか、拒む
  正当な理由はその立入検査の事実である（第五十二条の八十一と同じ形）。
* 立入検査の権限は `Ref «権限»` の定数（第一項・第二項ごと）とし、その権限を当該銀行について行う行政機関を第五十九条
  の `«権限を行う行政機関»` で定める（第二十四条と同じ）。「当該職員」は、立入検査をする職員のすべてがその行政機関の
  職員（`«国家行政組織法».«行政機関の職員の事実»`）であることとする（参照符号化は問わなかつた。）。
* 第三項の義務は立入検査をする職員（人）が負う。携帯義務は特定の者に対して負うものではなく、提示義務はその職員に
  請求した関係人ごとに生じ、その関係人に対して負う（参照符号化は請求の有無と提示の有無を一つずつの真偽で問い、
  義務を負う者を示さなかつた。）。
* 第五項: 第二十四条第三項の「正当な理由」の定義は同条第二項の報告又は資料の提出の求め（別の実体）についての
  ものなので、準用後の文言（第二項の質問・検査を拒むことができる）で、立入検査についての正当な理由を書く
  （参照符号化は第二十四条の記録を組み立てて同条の定義を呼んでいた。）。
-/


-- lint: allow party 25/1 「当該銀行を所属銀行とする銀行代理業者」は第二条の «所属銀行» の関係で判断している（«第二十五条第一項の相手方»）。«第十三条の三の二の当該銀行を所属銀行とする銀行代理業者» は同じ関係を第十三条の三の二の事実（第十六条の二の事実を含む）に束ねた同条用の定義で、本条の事実からは呼べない。
-- lint: allow subject 25/3 「当該職員」は内閣総理大臣（第五十九条の行政機関）の職員であり、国家行政組織法の行政機関の職員の事実で判断する（«第二十五条_当該職員による»）。«第五十二条の六十四_職員である» は指定紛争解決機関の職員、«その日に職員である» は他法の職員であり、別の者。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項・第二項: 当該職員にさせる措置の別。 -/
@[provision "25/2", term "立入り、質問又は検査" en "entry, questioning or inspection (kind of measure)"]
inductive «第二十五条の措置» where
  /-- 営業所その他の施設に立ち入らせること。 -/
  | «立入り»
  /-- 質問させること。 -/
  | «質問»
  /-- 帳簿書類その他の物件を検査させること。 -/
  | «検査»
  deriving Repr, DecidableEq
attribute [provision "25/2", term "立入り" en "entry"] «銀行法».«第二十五条の措置».«立入り»
attribute [provision "25/2", term "質問" en "questioning"] «銀行法».«第二十五条の措置».«質問»
attribute [provision "25/2", term "検査" en "inspection"] «銀行法».«第二十五条の措置».«検査»

/-- 第一項・第二項: 内閣総理大臣が当該職員にさせる一の立入り、質問又は検査。 -/
@[provision "25/1", term "当該職員に銀行（当該銀行を所属銀行とする銀行代理業者を含む。）の営業所その他の施設に立ち入らせ、その業務若しくは財産の状況に関し質問させ、又は帳簿書類その他の物件を検査させ"
    en "having officials enter the business offices or other facilities of a bank (including bank agents whose principal bank is that bank), ask questions concerning the status of its business or assets, or inspect books, documents or other articles", entity]
structure «第二十五条の立入検査» where
  deriving Repr, DecidableEq

/-- 第二十五条の判断に必要な、銀行と関係する者の事実（第二十四条）、行政機関の職員と、内閣総理大臣が当該職員に
させる立入り、質問又は検査に関する事実。 -/
@[provision "25", situation]
structure «第二十五条の立入検査の事実» extends «第二十四条の事実», «国家行政組織法».«行政機関の職員の事実» where
  /-- 措置の別。 -/
  «第二十五条_措置» : Ref «第二十五条の立入検査» → «第二十五条の措置»
  /-- 第一項: 質問が業務若しくは財産の状況に関するもの（第二項にあつては、銀行に対する質問若しくは検査に
  必要な事項に関するもの）であるか。措置が質問である場合に限つて問う。 -/
  «第二十五条_質問が所定の事項に関するものである» : Ref «第二十五条の立入検査» → Bool
  /-- 第一項: 内閣総理大臣が銀行の業務の健全かつ適切な運営を確保するため必要があると認めたか。 -/
  «第二十五条_健全かつ適切な運営を確保するため必要があると認めた» : Ref «第二十五条の立入検査» → Bool
  /-- 第二項: 当該銀行に対し第一項の規定による立入り、質問又は検査を行つているか。 -/
  «第二十五条_当該銀行に対し第一項の立入り質問又は検査を行う» : Ref «第二十五条の立入検査» → Bool
  /-- 第二項: 内閣総理大臣が特に必要があると認めたか。 -/
  «第二十五条_特に必要があると認めた» : Ref «第二十五条の立入検査» → Bool
  /-- 第二項: 措置がその必要の限度においてのものであるか。 -/
  «第二十五条第二項の措置がその必要の限度においてのものである» : Ref «第二十五条の立入検査» → Bool
  /-- 第一項・第二項・第三項: 立入検査をする職員（すべて）。 -/
  «第二十五条_立入検査をする職員» : Ref «第二十五条の立入検査» → List (Ref «民法».«人»)
  /-- 第三項: その職員が、その身分を示す証明書を携帯しているか。 -/
  «第二十五条_職員が身分を示す証明書を携帯している» :
    («立入検査» : Ref «第二十五条の立入検査») → («職員» : Ref «民法».«人») → Bool
  /-- 第三項: その立入検査について、その職員に証明書の提示を請求した関係人（すべて）。 -/
  «第二十五条_証明書の提示を請求した関係人» :
    («立入検査» : Ref «第二十五条の立入検査») → («職員» : Ref «民法».«人») → List (Ref «民法».«人»)
  /-- 第三項: その職員がその関係人に証明書を提示したか。 -/
  «第二十五条_職員が証明書を提示した» :
    («立入検査» : Ref «第二十五条の立入検査») → («職員» : Ref «民法».«人») → («関係人» : Ref «民法».«人») → Bool
  /-- 第四項: 措置が犯罪捜査のために行われるものであるか。 -/
  «第二十五条_措置が犯罪捜査のために行われる» : Ref «第二十五条の立入検査» → Bool
  /-- 第五項（第二十四条第三項の準用）: 質問又は検査を拒むことについて正当な理由があるか。 -/
  «第二十五条第五項_質問又は検査を拒む正当な理由がある» : Ref «第二十五条の立入検査» → Bool
attribute [provision "25/1", term "立ち入らせ、その業務若しくは財産の状況に関し質問させ、又は帳簿書類その他の物件を検査させ" en "enter, ask questions or inspect (which of these the measure is)"] «銀行法».«第二十五条の立入検査の事実».«第二十五条_措置»
attribute [provision "25/1", term "その業務若しくは財産の状況に関し" en "concerning the status of its business or assets"] «銀行法».«第二十五条の立入検査の事実».«第二十五条_質問が所定の事項に関するものである»
attribute [provision "25/1", term "銀行の業務の健全かつ適切な運営を確保するため必要があると認めるとき" actor "内閣総理大臣" en "when deemed necessary to ensure the sound and appropriate management of a bank's business" status "open"] «銀行法».«第二十五条の立入検査の事実».«第二十五条_健全かつ適切な運営を確保するため必要があると認めた»
attribute [provision "25/2", term "前項の規定による立入り、質問又は検査を行う" actor "内閣総理大臣" en "conducts entry, questioning or inspection under the preceding paragraph"] «銀行法».«第二十五条の立入検査の事実».«第二十五条_当該銀行に対し第一項の立入り質問又は検査を行う»
attribute [provision "25/2", term "特に必要があると認めるとき" actor "内閣総理大臣" en "when deemed particularly necessary" status "open"] «銀行法».«第二十五条の立入検査の事実».«第二十五条_特に必要があると認めた»
attribute [provision "25/2", term "その必要の限度において" en "to the extent necessary" status "open"] «銀行法».«第二十五条の立入検査の事実».«第二十五条第二項の措置がその必要の限度においてのものである»
attribute [provision "25/3", term "当該職員" en "the officials concerned (conducting the inspection)"] «銀行法».«第二十五条の立入検査の事実».«第二十五条_立入検査をする職員»
attribute [provision "25/3", term "その身分を示す証明書を携帯" en "carry a certificate showing their status"] «銀行法».«第二十五条の立入検査の事実».«第二十五条_職員が身分を示す証明書を携帯している»
attribute [provision "25/3", term "関係人の請求があつた" en "a person concerned has requested"] «銀行法».«第二十五条の立入検査の事実».«第二十五条_証明書の提示を請求した関係人»
attribute [provision "25/3", term "これを提示" en "present it"] «銀行法».«第二十五条の立入検査の事実».«第二十五条_職員が証明書を提示した»
attribute [provision "25/4", term "犯罪捜査のため" en "for a criminal investigation"] «銀行法».«第二十五条の立入検査の事実».«第二十五条_措置が犯罪捜査のために行われる»
attribute [provision "25/5", applies "24/3" reading "前項の規定による報告又は資料の提出" "第二項の規定による銀行の子法人等又は当該銀行から業務の委託を受けた者に対する質問及び検査", term "正当な理由" en "justifiable grounds (as applied)" status "open"] «銀行法».«第二十五条の立入検査の事実».«第二十五条第五項_質問又は検査を拒む正当な理由がある»

/-! ## 権限 -/

/-- 第一項: 当該職員に銀行（当該銀行を所属銀行とする銀行代理業者を含む。）の営業所その他の施設に立ち入らせ、
質問させ、又は検査させる権限。 -/
@[provision "25/1", term "当該職員に銀行（当該銀行を所属銀行とする銀行代理業者を含む。）の営業所その他の施設に立ち入らせ、その業務若しくは財産の状況に関し質問させ、又は帳簿書類その他の物件を検査させることができる"
    en "may have officials enter the business offices or other facilities of a bank (including bank agents whose principal bank is that bank), ask questions concerning the status of its business or assets, or inspect books, documents or other articles"]
def «第二十五条第一項の立入検査の権限» : Ref «権限» :=
  named% "銀行法第二十五条第一項の立入り、質問又は検査"

/-- 第二項: 当該職員に銀行の子法人等又は当該銀行から業務の委託を受けた者の施設に立ち入らせ、質問させ、又は検査
させる権限。 -/
@[provision "25/2", term "当該職員に銀行の子法人等若しくは当該銀行から業務の委託を受けた者の施設に立ち入らせ、銀行に対する質問若しくは検査に必要な事項に関し質問させ、又は帳簿書類その他の物件を検査させることができる"
    en "may have officials enter the facilities of the bank's subsidiary corporations, etc. or persons entrusted with business by the bank, ask questions on matters necessary for the questioning or inspection of the bank, or inspect books, documents or other articles"]
def «第二十五条第二項の立入検査の権限» : Ref «権限» :=
  named% "銀行法第二十五条第二項の立入り、質問又は検査"

/-- 第一項・第二項・第五十九条: 立入検査をさせる行政機関（内閣総理大臣の権限を、第五十九条の委任により当該銀行に
ついて行う行政機関）。 -/
@[provision "25/1", term "内閣総理大臣" en "the Prime Minister (organ having the inspection conducted, under Article 59)"]
def «第二十五条の立入検査をさせる行政機関» (w : «第二十五条の立入検査の事実») («権限» : Ref «権限»)
    («当該銀行» : Ref «民法».«人») : Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実» «権限» «当該銀行»

/-- 第一項・第二項: 「当該職員に…させる」: 立入検査をする職員のすべてが、その権限を行う行政機関の職員である。 -/
@[provision "25/1", term "当該職員に" en "(have) the officials concerned"]
def «第二十五条_当該職員による» (w : «第二十五条の立入検査の事実») («権限» : Ref «権限»)
    («当該銀行» : Ref «民法».«人») («立入検査» : Ref «第二十五条の立入検査») : Prop :=
  ∀ s ∈ w.«第二十五条_立入検査をする職員» «立入検査»,
    w.«職員である» s («第二十五条の立入検査をさせる行政機関» w «権限» «当該銀行») = true

instance (w : «第二十五条の立入検査の事実») (k : Ref «権限») (b : Ref «民法».«人»)
    (x : Ref «第二十五条の立入検査») : Decidable («第二十五条_当該職員による» w k b x) := by
  unfold «第二十五条_当該職員による»; infer_instance

/-- 措置が質問であるときは、質問が所定の事項に関するものである（立入り・検査については問わない。）。 -/
@[provision "25/1", term "その業務若しくは財産の状況に関し質問させ" en "have them ask questions concerning the status of its business or assets"]
def «第二十五条_質問の範囲内である» (w : «第二十五条の立入検査の事実») («立入検査» : Ref «第二十五条の立入検査») :
    Prop :=
  w.«第二十五条_措置» «立入検査» = .«質問» →
    w.«第二十五条_質問が所定の事項に関するものである» «立入検査» = true

instance (w : «第二十五条の立入検査の事実») (x : Ref «第二十五条の立入検査») :
    Decidable («第二十五条_質問の範囲内である» w x) := by
  unfold «第二十五条_質問の範囲内である»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 銀行の業務の健全かつ適切な運営を確保するため必要があると認めるとき（評価を要する概念）。 -/
@[provision "25/1", term "銀行の業務の健全かつ適切な運営を確保するため必要があると認めるとき" actor "内閣総理大臣" en "when deemed necessary to ensure the sound and appropriate management of a bank's business" status "open"]
def «第二十五条第一項の必要があると認める» (w : «第二十五条の立入検査の事実»)
    («立入検査» : Ref «第二十五条の立入検査») : Prop :=
  w.«第二十五条_健全かつ適切な運営を確保するため必要があると認めた» «立入検査» = true

instance (w : «第二十五条の立入検査の事実») (x : Ref «第二十五条の立入検査») :
    Decidable («第二十五条第一項の必要があると認める» w x) := by
  unfold «第二十五条第一項の必要があると認める»; infer_instance

/-- 第一項: 立入検査を受ける者が当該銀行又は当該銀行を所属銀行とする銀行代理業者である。 -/
@[provision "25/1", term "銀行（当該銀行を所属銀行とする銀行代理業者を含む。）" en "a bank (including a bank agent whose principal bank is that bank)"]
def «第二十五条第一項の相手方» (w : «第二十五条の立入検査の事実») («当該銀行» «立入検査を受ける者» : Ref «民法».«人») :
    Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  («立入検査を受ける者» = «当該銀行» ∨ «所属銀行» w.«to銀行代理業の事実» «立入検査を受ける者» «当該銀行»)

instance (w : «第二十五条の立入検査の事実») (b p : Ref «民法».«人») : Decidable («第二十五条第一項の相手方» w b p) := by
  unfold «第二十五条第一項の相手方»; infer_instance

/-- 第一項: 内閣総理大臣は、銀行の業務の健全かつ適切な運営を確保するため必要があると認めるときは、当該職員に
銀行（当該銀行を所属銀行とする銀行代理業者を含む。）の営業所その他の施設に立ち入らせ、その業務若しくは財産の
状況に関し質問させ、又は帳簿書類その他の物件を検査させることができる。 -/
@[provision "25/1", term "内閣総理大臣は、銀行の業務の健全かつ適切な運営を確保するため必要があると認めるときは、当該職員に銀行（当該銀行を所属銀行とする銀行代理業者を含む。）の営業所その他の施設に立ち入らせ、その業務若しくは財産の状況に関し質問させ、又は帳簿書類その他の物件を検査させることができる"
    en "the Prime Minister may, when deemed necessary to ensure the sound and appropriate management of a bank's business, have officials enter the business offices or other facilities of a bank (including bank agents whose principal bank is that bank), ask questions concerning the status of its business or assets, or inspect books, documents or other articles"]
def «第二十五条第一項_立入検査をさせることができる» (w : «第二十五条の立入検査の事実»)
    («当該銀行» «立入検査を受ける者» : Ref «民法».«人») («立入検査» : Ref «第二十五条の立入検査») : Prop :=
  «第二十五条第一項の相手方» w «当該銀行» «立入検査を受ける者» ∧
  «第二十五条第一項の必要があると認める» w «立入検査» ∧
  «第二十五条_質問の範囲内である» w «立入検査» ∧
  «第二十五条_当該職員による» w «第二十五条第一項の立入検査の権限» «当該銀行» «立入検査»

instance (w : «第二十五条の立入検査の事実») (b p : Ref «民法».«人») (x : Ref «第二十五条の立入検査») :
    Decidable («第二十五条第一項_立入検査をさせることができる» w b p x) := by
  unfold «第二十五条第一項_立入検査をさせることができる»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項の規定による立入り、質問又は検査を行う場合において特に必要があると認めるとき（評価を要する
概念）。 -/
@[provision "25/2", term "特に必要があると認めるとき" actor "内閣総理大臣" en "when deemed particularly necessary" status "open"]
def «第二十五条第二項の特に必要があると認める» (w : «第二十五条の立入検査の事実»)
    («立入検査» : Ref «第二十五条の立入検査») : Prop :=
  w.«第二十五条_特に必要があると認めた» «立入検査» = true

instance (w : «第二十五条の立入検査の事実») (x : Ref «第二十五条の立入検査») :
    Decidable («第二十五条第二項の特に必要があると認める» w x) := by
  unfold «第二十五条第二項の特に必要があると認める»; infer_instance

/-- 第二項: その必要の限度において（評価を要する概念）。 -/
@[provision "25/2", term "その必要の限度において"
    en "to the extent necessary" status "open"]
def «第二十五条第二項の必要の限度において» (w : «第二十五条の立入検査の事実»)
    («立入検査» : Ref «第二十五条の立入検査») : Prop :=
  w.«第二十五条第二項の措置がその必要の限度においてのものである» «立入検査» = true

instance (w : «第二十五条の立入検査の事実») (x : Ref «第二十五条の立入検査») :
    Decidable («第二十五条第二項の必要の限度において» w x) := by
  unfold «第二十五条第二項の必要の限度において»; infer_instance

/-- 第二項: 立入検査を受ける者が当該銀行の子法人等又は当該銀行から業務の委託を受けた者（第二十四条第二項）で
ある。 -/
@[provision "25/2", term "銀行の子法人等若しくは当該銀行から業務の委託を受けた者"
    en "a subsidiary corporation, etc. of the bank or a person entrusted with business by the bank"]
def «第二十五条第二項の相手方» (w : «第二十五条の立入検査の事実») («当該銀行» «立入検査を受ける者» : Ref «民法».«人») :
    Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  («子法人等» w.«to特定関係者の判断の事実» «当該銀行» «立入検査を受ける者» ∨
    «当該銀行から業務の委託を受けた者» w.«to第二十四条の事実» «当該銀行» «立入検査を受ける者»)

instance (w : «第二十五条の立入検査の事実») (b p : Ref «民法».«人») : Decidable («第二十五条第二項の相手方» w b p) := by
  unfold «第二十五条第二項の相手方»; infer_instance

/-- 第二項: 内閣総理大臣は、前項の規定による立入り、質問又は検査を行う場合において特に必要があると認めるときは、
その必要の限度において、当該職員に銀行の子法人等若しくは当該銀行から業務の委託を受けた者の施設に立ち入らせ、
銀行に対する質問若しくは検査に必要な事項に関し質問させ、又は帳簿書類その他の物件を検査させることができる。 -/
@[provision "25/2", term "内閣総理大臣は、前項の規定による立入り、質問又は検査を行う場合において特に必要があると認めるときは、その必要の限度において、当該職員に銀行の子法人等若しくは当該銀行から業務の委託を受けた者の施設に立ち入らせ、銀行に対する質問若しくは検査に必要な事項に関し質問させ、又は帳簿書類その他の物件を検査させることができる"
    en "the Prime Minister may, when conducting entry, questioning or inspection under the preceding paragraph and deemed particularly necessary, to the extent necessary, have officials enter the facilities of the bank's subsidiary corporations, etc. or persons entrusted with business by the bank, ask questions on matters necessary for the questioning or inspection of the bank, or inspect books, documents or other articles"]
def «第二十五条第二項_立入検査をさせることができる» (w : «第二十五条の立入検査の事実»)
    («当該銀行» «立入検査を受ける者» : Ref «民法».«人») («立入検査» : Ref «第二十五条の立入検査») : Prop :=
  w.«第二十五条_当該銀行に対し第一項の立入り質問又は検査を行う» «立入検査» = true ∧
  «第二十五条第二項の相手方» w «当該銀行» «立入検査を受ける者» ∧
  «第二十五条第二項の特に必要があると認める» w «立入検査» ∧
  «第二十五条第二項の必要の限度において» w «立入検査» ∧
  «第二十五条_質問の範囲内である» w «立入検査» ∧
  «第二十五条_当該職員による» w «第二十五条第二項の立入検査の権限» «当該銀行» «立入検査»

instance (w : «第二十五条の立入検査の事実») (b p : Ref «民法».«人») (x : Ref «第二十五条の立入検査») :
    Decidable («第二十五条第二項_立入検査をさせることができる» w b p x) := by
  unfold «第二十五条第二項_立入検査をさせることができる»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 前二項の場合（第一項又は第二項の規定により立入り、質問又は検査をする場合）である。 -/
@[provision "25/3", term "前二項の場合において" en "in the cases of the preceding two paragraphs"]
def «第二十五条第三項_前二項の規定による立入検査等» (w : «第二十五条の立入検査の事実»)
    («当該銀行» «立入検査を受ける者» : Ref «民法».«人») («立入検査» : Ref «第二十五条の立入検査») : Prop :=
  «第二十五条第一項_立入検査をさせることができる» w «当該銀行» «立入検査を受ける者» «立入検査» ∨
  «第二十五条第二項_立入検査をさせることができる» w «当該銀行» «立入検査を受ける者» «立入検査»

instance (w : «第二十五条の立入検査の事実») (b p : Ref «民法».«人») (x : Ref «第二十五条の立入検査») :
    Decidable («第二十五条第三項_前二項の規定による立入検査等» w b p x) := by
  unfold «第二十五条第三項_前二項の規定による立入検査等»; infer_instance

/-- 第三項: 前二項の場合において、当該職員は、その身分を示す証明書を携帯しなければならない（期限の定めの
ない、立入検査等の間を通じての義務。その職員が負い、特定の者に対して負うものではない。）。 -/
@[provision "25/3", term "当該職員は、その身分を示す証明書を携帯し" en "the officials concerned shall carry a certificate showing their status"]
def «第二十五条第三項_証明書の携帯義務» (w : «第二十五条の立入検査の事実»)
    («当該銀行» «立入検査を受ける者» «当該職員» : Ref «民法».«人») («立入検査» : Ref «第二十五条の立入検査») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十五条第三項_前二項の規定による立入検査等» w «当該銀行» «立入検査を受ける者» «立入検査» ∧
      «当該職員» ∈ w.«第二十五条_立入検査をする職員» «立入検査» then
    some { obligor := .person «当該職員», owedTo := .none, deadline := .continuing }
  else none

/-- 第三項: 関係人の請求があつたときは、当該職員は、証明書を提示しなければならない（請求した関係人に対して
負う。）。 -/
@[provision "25/3", term "関係人の請求があつたときは、これを提示しなければならない" en "shall present it when requested by a person concerned"]
def «第二十五条第三項_証明書の提示義務» (w : «第二十五条の立入検査の事実»)
    («当該銀行» «立入検査を受ける者» «当該職員» «関係人» : Ref «民法».«人») («立入検査» : Ref «第二十五条の立入検査») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十五条第三項_前二項の規定による立入検査等» w «当該銀行» «立入検査を受ける者» «立入検査» ∧
      «当該職員» ∈ w.«第二十五条_立入検査をする職員» «立入検査» ∧
      «関係人» ∈ w.«第二十五条_証明書の提示を請求した関係人» «立入検査» «当該職員» then
    some { obligor := .person «当該職員», owedTo := .person «関係人», deadline := .continuing }
  else none

/-- 第三項: 立入検査をするすべての職員について、携帯義務及び請求したすべての関係人に対する提示義務が果たされて
いる。 -/
@[provision "25/3"]
def «第二十五条第三項の義務を満たす» (w : «第二十五条の立入検査の事実»)
    («当該銀行» «立入検査を受ける者» : Ref «民法».«人») («立入検査» : Ref «第二十五条の立入検査») : Prop :=
  ∀ s ∈ w.«第二十五条_立入検査をする職員» «立入検査»,
    (∀ _d ∈ («第二十五条第三項_証明書の携帯義務» w «当該銀行» «立入検査を受ける者» s «立入検査»).toList,
      w.«第二十五条_職員が身分を示す証明書を携帯している» «立入検査» s = true) ∧
    (∀ r ∈ w.«第二十五条_証明書の提示を請求した関係人» «立入検査» s,
      ∀ _d ∈ («第二十五条第三項_証明書の提示義務» w «当該銀行» «立入検査を受ける者» s r «立入検査»).toList,
        w.«第二十五条_職員が証明書を提示した» «立入検査» s r = true)

instance (w : «第二十五条の立入検査の事実») (b p : Ref «民法».«人») (x : Ref «第二十五条の立入検査») :
    Decidable («第二十五条第三項の義務を満たす» w b p x) := by
  unfold «第二十五条第三項の義務を満たす»; infer_instance

/-! ## 第四項 -/

/-- 第四項: 第一項及び第二項の規定による権限は、犯罪捜査のために認められたものと解してはならない。この
定義は、当該措置がこれらの規定の権限の範囲内のもの（犯罪捜査のためのものでない。）であることをいう。 -/
@[provision "25/4", term "第一項及び第二項の規定による権限は、犯罪捜査のために認められたものと解してはならない"
    en "the authority under paragraphs 1 and 2 shall not be construed as granted for criminal investigation"]
def «第二十五条第四項_立入検査が権限の範囲内である» (w : «第二十五条の立入検査の事実»)
    («当該銀行» «立入検査を受ける者» : Ref «民法».«人») («立入検査» : Ref «第二十五条の立入検査») : Prop :=
  «第二十五条第三項_前二項の規定による立入検査等» w «当該銀行» «立入検査を受ける者» «立入検査» ∧
  w.«第二十五条_措置が犯罪捜査のために行われる» «立入検査» = false

instance (w : «第二十五条の立入検査の事実») (b p : Ref «民法».«人») (x : Ref «第二十五条の立入検査») :
    Decidable («第二十五条第四項_立入検査が権限の範囲内である» w b p x) := by
  unfold «第二十五条第四項_立入検査が権限の範囲内である»; infer_instance

/-! ## 第五項 第二十四条第三項の準用 -/

/-- 第五項: 第二十四条第三項の規定を、第二項の規定による質問及び検査について準用する。 -/
@[provision "25/5", term "前条第三項の規定は、第二項の規定による銀行の子法人等又は当該銀行から業務の委託を受けた者に対する質問及び検査について準用する"
    en "Article 24(3) applies mutatis mutandis to questioning and inspection under paragraph 2 of a subsidiary corporation, etc. of a bank or a person entrusted with business by the bank", entity]
structure «第二十五条第五項の準用» where
  deriving Repr, DecidableEq

/-- 第五項（第二十四条第三項の準用）: 質問又は検査を拒むことについての正当な理由（評価を要する概念）。 -/
@[provision "25/5", applies "24/3" reading "前項の規定による報告又は資料の提出" "第二項の規定による銀行の子法人等又は当該銀行から業務の委託を受けた者に対する質問及び検査", term "正当な理由"
    en "justifiable grounds (as applied)" status "open"]
def «第二十五条第五項の正当な理由» (w : «第二十五条の立入検査の事実») («立入検査» : Ref «第二十五条の立入検査») :
    Prop :=
  w.«第二十五条第五項_質問又は検査を拒む正当な理由がある» «立入検査» = true

instance (w : «第二十五条の立入検査の事実») (x : Ref «第二十五条の立入検査») :
    Decidable («第二十五条第五項の正当な理由» w x) := by
  unfold «第二十五条第五項の正当な理由»; infer_instance

/-- 第五項: 第二十四条第三項の規定は、第二項の規定による銀行の子法人等又は当該銀行から業務の委託を受けた者に
対する質問及び検査について準用する。準用後の文言: 銀行の子法人等又は当該銀行から業務の委託を受けた者は、
正当な理由があるときは、第二項の規定による質問及び検査を拒むことができる（立入りについては準用されない。）。 -/
@[provision "25/5", applies "24/3" reading "前項の規定による報告又は資料の提出" "第二項の規定による銀行の子法人等又は当該銀行から業務の委託を受けた者に対する質問及び検査", term "拒むことができる" en "may refuse (the questioning and inspection, as applied)"]
def «第二十五条第五項_質問及び検査を拒むことができる» (w : «第二十五条の立入検査の事実»)
    («当該銀行» «立入検査を受ける者» : Ref «民法».«人») («立入検査» : Ref «第二十五条の立入検査») : Prop :=
  (w.«第二十五条_措置» «立入検査» = .«質問» ∨ w.«第二十五条_措置» «立入検査» = .«検査») ∧
  «第二十五条第二項_立入検査をさせることができる» w «当該銀行» «立入検査を受ける者» «立入検査» ∧
  «第二十五条第五項の正当な理由» w «立入検査»

instance (w : «第二十五条の立入検査の事実») (b p : Ref «民法».«人») (x : Ref «第二十五条の立入検査») :
    Decidable («第二十五条第五項_質問及び検査を拒むことができる» w b p x) := by
  unfold «第二十五条第五項_質問及び検査を拒むことができる»; infer_instance

end «銀行法»
