import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の十二（銀行主要株主に対する立入検査）

* 第一項: 内閣総理大臣は、銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるときは、その
  必要の限度において、当該職員に当該銀行の主要株主基準値以上の数の議決権の保有者である銀行主要株主の事務所
  その他の施設に立ち入らせ、当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関し質問させ、又は当該
  銀行主要株主の帳簿書類その他の物件を検査させることができる。
* 第二項: 当該職員の身分証明書の携帯義務と、関係人の請求があつたときの提示義務。
* 第三項: 第一項の権限は犯罪捜査のために認められたものと解してはならない。

銀行、銀行主要株主、主要株主基準値以上の数の議決権の保有者は第二条の定義による（第二条第十項の
「銀行主要株主」は主要株主基準値以上の数の議決権の保有者であることを含む。）。「特に必要があると認める」
「その必要の限度において」は評価を要する概念として入力とする。立入検査を拒む等の罰則は第六十三条以下に
あり、本条では符号化しない。

読み方（関係による符号化。`Horei.Relation`）:

* 当該銀行と銀行主要株主は人（`Ref «民法».«人»`）であり、規定はそれぞれを `«当該銀行»`・`«銀行主要株主»` として
  受け取る（旧符号化は `«関係者»` の中の `«主体»` の記録を持たせていた。）。議決権の保有、認可等は第二条の
  `«銀行主要株主の事実»` の事実である。
* 当該職員にさせる一の立入り、質問又は検査は実体（`«第五十二条の十二の立入検査»`）であり、措置の別、質問の範囲、
  内閣総理大臣の認定、必要の限度、証明書の携帯・提示、犯罪捜査のためのものであるかはその立入検査の事実である。
* 第二項の「関係人」は人であり、立入検査ごとに証明書の提示を請求した関係人を `«第五十二条の十二_証明書の提示を
  請求した関係人»` がすべて挙げ、提示したかは立入検査と関係人の事実とする。提示義務は請求した関係人ごとに生じ、
  その関係人に対して負う（旧符号化では請求の有無と提示の有無を一つずつの真偽で問うていた。）。
* 立入検査の権限は `Ref «権限»` の定数 `«第五十二条の十二の立入検査の権限»` とし、その権限を銀行主要株主について
  行う行政機関を第五十九条の `«権限を行う行政機関»` で定める。第二項の義務は文言どおり当該職員（人）が負う。当該職員は
  その行政機関の職員として権限を行うので、義務を負う者はその行政機関とする。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"


/-! ## 事実 -/

/-- 第一項: 当該職員にさせる措置の別。 -/
@[provision "52_12/1", term "立ち入らせ、当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関し質問させ、又は当該銀行主要株主の帳簿書類その他の物件を検査させ" en "entry, questioning or inspection (kind of measure)"]
inductive «第五十二条の十二の措置» where
  /-- 銀行主要株主の事務所その他の施設に立ち入らせること。 -/
  | «立入り»
  /-- 当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関し質問させること。 -/
  | «質問»
  /-- 当該銀行主要株主の帳簿書類その他の物件を検査させること。 -/
  | «検査»
  deriving Repr, DecidableEq
attribute [provision "52_12/1", term "立ち入らせ" en "have them enter"] «銀行法».«第五十二条の十二の措置».«立入り»
attribute [provision "52_12/1", term "質問させ" en "have them ask questions"] «銀行法».«第五十二条の十二の措置».«質問»
attribute [provision "52_12/1", term "検査させ" en "have them inspect"] «銀行法».«第五十二条の十二の措置».«検査»

/-- 第一項: 内閣総理大臣が当該職員にさせる一の立入り、質問又は検査。 -/
@[provision "52_12/1", term "当該職員に当該銀行の主要株主基準値以上の数の議決権の保有者である銀行主要株主の事務所その他の施設に立ち入らせ、当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関し質問させ、又は当該銀行主要株主の帳簿書類その他の物件を検査させ"
    en "having officials enter the offices or other facilities of a bank major shareholder holding voting rights equal to or above the major shareholder threshold of the bank, ask questions concerning the business or financial condition of the bank or the bank major shareholder, or inspect the bank major shareholder's books, documents or other articles", entity]
structure «第五十二条の十二の立入検査» where
  deriving Repr, DecidableEq

/-- 第五十二条の十二の判断に必要な、銀行と議決権の保有者の事実（第二条）、権限の委任の事実（第五十九条）と、
当該職員にさせる立入り、質問又は検査に関する事実。 -/
@[provision "52_12", situation]
structure «第五十二条の十二の立入検査の事実» extends «銀行主要株主の事実», «権限の委任の事実» where
  /-- 措置の別。 -/
  «第五十二条の十二_措置» : Ref «第五十二条の十二の立入検査» → «第五十二条の十二の措置»
  /-- 第一項: 質問が当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関するものであるか。措置が
  質問である場合に限つて問う。 -/
  «第五十二条の十二_質問が銀行又は銀行主要株主の業務又は財産の状況に関するものである» :
    Ref «第五十二条の十二の立入検査» → Bool
  /-- 第一項: 内閣総理大臣が銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めたか。 -/
  «第五十二条の十二_特に必要があると認めた» : Ref «第五十二条の十二の立入検査» → Bool
  /-- 第一項: 措置がその必要の限度においてのものであるか。 -/
  «第五十二条の十二_措置がその必要の限度においてのものである» : Ref «第五十二条の十二の立入検査» → Bool
  /-- 第一項・第二項: 立入検査をする職員（すべて）。 -/
  «第五十二条の十二_立入検査をする職員» : Ref «第五十二条の十二の立入検査» → List (Ref «民法».«人»)
  /-- 第二項: 当該職員が、その身分を示す証明書を携帯しているか。 -/
  «第五十二条の十二_当該職員が身分を示す証明書を携帯している» : Ref «第五十二条の十二の立入検査» → Bool
  /-- 第二項: その立入検査について証明書の提示を請求した関係人（すべて）。 -/
  «第五十二条の十二_証明書の提示を請求した関係人» : Ref «第五十二条の十二の立入検査» → List (Ref «民法».«人»)
  /-- 第二項: 当該職員がその関係人に証明書を提示したか。 -/
  «第五十二条の十二_当該職員が証明書を提示した» :
    («立入検査» : Ref «第五十二条の十二の立入検査») → («関係人» : Ref «民法».«人») → Bool
  /-- 第三項: 措置が犯罪捜査のために行われるものであるか。 -/
  «第五十二条の十二_措置が犯罪捜査のために行われる» : Ref «第五十二条の十二の立入検査» → Bool
attribute [provision "52_12/1", term "立ち入らせ、当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関し質問させ、又は当該銀行主要株主の帳簿書類その他の物件を検査させ" en "enter, ask questions or inspect (which of these the measure is)"] «銀行法».«第五十二条の十二の立入検査の事実».«第五十二条の十二_措置»
attribute [provision "52_12/1", term "当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関し" en "concerning the business or financial condition of the bank or the bank major shareholder"] «銀行法».«第五十二条の十二の立入検査の事実».«第五十二条の十二_質問が銀行又は銀行主要株主の業務又は財産の状況に関するものである»
attribute [provision "52_12/1", term "銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるとき" actor "内閣総理大臣" en "when deemed particularly necessary to ensure the sound and appropriate management of a bank's business" status "open"] «銀行法».«第五十二条の十二の立入検査の事実».«第五十二条の十二_特に必要があると認めた»
attribute [provision "52_12/1", term "その必要の限度において" en "to the extent necessary" status "open"] «銀行法».«第五十二条の十二の立入検査の事実».«第五十二条の十二_措置がその必要の限度においてのものである»
attribute [provision "52_12/2", term "当該職員" en "the officials concerned (conducting the inspection)"] «銀行法».«第五十二条の十二の立入検査の事実».«第五十二条の十二_立入検査をする職員»
attribute [provision "52_12/2", term "その身分を示す証明書を携帯" en "carry a certificate showing their status"] «銀行法».«第五十二条の十二の立入検査の事実».«第五十二条の十二_当該職員が身分を示す証明書を携帯している»
attribute [provision "52_12/2", term "関係人の請求があつた" en "a person concerned has requested"] «銀行法».«第五十二条の十二の立入検査の事実».«第五十二条の十二_証明書の提示を請求した関係人»
attribute [provision "52_12/2", term "これを提示" en "present it"] «銀行法».«第五十二条の十二の立入検査の事実».«第五十二条の十二_当該職員が証明書を提示した»
attribute [provision "52_12/3", term "犯罪捜査のため" en "for a criminal investigation"] «銀行法».«第五十二条の十二の立入検査の事実».«第五十二条の十二_措置が犯罪捜査のために行われる»

/-! ## 権限 -/

/-- 第一項: 当該職員に銀行主要株主の事務所その他の施設に立ち入らせ、質問させ、又は検査させる権限。 -/
@[provision "52_12/1", term "当該職員に当該銀行の主要株主基準値以上の数の議決権の保有者である銀行主要株主の事務所その他の施設に立ち入らせ、当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関し質問させ、又は当該銀行主要株主の帳簿書類その他の物件を検査させることができる"
    en "may have officials enter the offices or other facilities of a bank major shareholder, ask questions or inspect books, documents or other articles (authority)"]
def «第五十二条の十二の立入検査の権限» : Ref «権限» :=
  named% "銀行法第五十二条の十二第一項の立入り、質問又は検査"

/-- 第一項・第五十九条: 立入検査をさせる行政機関（内閣総理大臣の権限を、第五十九条の委任により行う行政機関）。 -/
@[provision "52_12/1", term "内閣総理大臣" en "the Prime Minister (organ having the inspection conducted, under Article 59)"]
def «第五十二条の十二の立入検査をさせる行政機関» (w : «第五十二条の十二の立入検査の事実»)
    («銀行主要株主» : Ref «民法».«人») : Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の十二の立入検査の権限» «銀行主要株主»

/-! ## 第一項 -/

/-- 第一項: 銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるとき（評価を要する概念）。 -/
@[provision "52_12/1", term "銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるとき" actor "内閣総理大臣"
    en "when deemed particularly necessary to ensure the sound and appropriate management of a bank's business" status "open"]
def «第五十二条の十二第一項の特に必要があると認める» (w : «第五十二条の十二の立入検査の事実»)
    («立入検査» : Ref «第五十二条の十二の立入検査») : Prop :=
  w.«第五十二条の十二_特に必要があると認めた» «立入検査» = true

instance (w : «第五十二条の十二の立入検査の事実») (x : Ref «第五十二条の十二の立入検査») :
    Decidable («第五十二条の十二第一項の特に必要があると認める» w x) := by
  unfold «第五十二条の十二第一項の特に必要があると認める»; infer_instance

/-- 第一項: その必要の限度において（評価を要する概念）。 -/
@[provision "52_12/1", term "その必要の限度において"
    en "to the extent necessary" status "open"]
def «第五十二条の十二第一項の必要の限度において» (w : «第五十二条の十二の立入検査の事実»)
    («立入検査» : Ref «第五十二条の十二の立入検査») : Prop :=
  w.«第五十二条の十二_措置がその必要の限度においてのものである» «立入検査» = true

instance (w : «第五十二条の十二の立入検査の事実») (x : Ref «第五十二条の十二の立入検査») :
    Decidable («第五十二条の十二第一項の必要の限度において» w x) := by
  unfold «第五十二条の十二第一項の必要の限度において»; infer_instance

/-- 第一項: 立入検査を受ける者が、当該銀行の主要株主基準値以上の数の議決権の保有者である銀行主要株主である
（第二条第十項。銀行主要株主の定義が主要株主基準値以上の数の議決権の保有者であることを含む。）。 -/
@[provision "52_12/1", term "当該銀行の主要株主基準値以上の数の議決権の保有者である銀行主要株主"
    en "a bank major shareholder holding voting rights equal to or above the major shareholder threshold of the bank"]
def «第五十二条の十二第一項の相手方» (w : «第五十二条の十二の立入検査の事実»)
    («当該銀行» «銀行主要株主» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  «銀行の主要株主基準値以上の数の議決権の保有者» w.«to銀行主要株主の事実» «銀行主要株主» «当該銀行» ∧
  «銀行法».«銀行主要株主» w.«to銀行主要株主の事実» «銀行主要株主» «当該銀行»

instance (w : «第五十二条の十二の立入検査の事実») (b h : Ref «民法».«人») :
    Decidable («第五十二条の十二第一項の相手方» w b h) := by
  unfold «第五十二条の十二第一項の相手方»; infer_instance

/-- 第一項: 措置が質問であるときは、当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関するもの
である（立入り・検査については問わない。）。 -/
@[provision "52_12/1", term "当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関し質問させ"
    en "have them ask questions concerning the business or financial condition of the bank or the bank major shareholder"]
def «第五十二条の十二_質問の範囲内である» (w : «第五十二条の十二の立入検査の事実»)
    («立入検査» : Ref «第五十二条の十二の立入検査») : Prop :=
  w.«第五十二条の十二_措置» «立入検査» = .«質問» →
    w.«第五十二条の十二_質問が銀行又は銀行主要株主の業務又は財産の状況に関するものである» «立入検査» = true

instance (w : «第五十二条の十二の立入検査の事実») (x : Ref «第五十二条の十二の立入検査») :
    Decidable («第五十二条の十二_質問の範囲内である» w x) := by
  unfold «第五十二条の十二_質問の範囲内である»; infer_instance

/-- 第一項: 内閣総理大臣は、銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるときは、その
必要の限度において、当該職員に当該銀行の主要株主基準値以上の数の議決権の保有者である銀行主要株主の事務所その
他の施設に立ち入らせ、当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関し質問させ、又は当該銀行
主要株主の帳簿書類その他の物件を検査させることができる。 -/
@[provision "52_12/1", term "内閣総理大臣は、銀行の業務の健全かつ適切な運営を確保するため特に必要があると認めるときは、その必要の限度において、当該職員に当該銀行の主要株主基準値以上の数の議決権の保有者である銀行主要株主の事務所その他の施設に立ち入らせ、当該銀行若しくは当該銀行主要株主の業務若しくは財産の状況に関し質問させ、又は当該銀行主要株主の帳簿書類その他の物件を検査させることができる"
    en "the Prime Minister may, when deemed particularly necessary to ensure the sound and appropriate management of a bank's business, to the extent necessary, have officials enter the offices or other facilities of a bank major shareholder holding voting rights equal to or above the major shareholder threshold of the bank, ask questions concerning the business or financial condition of the bank or the bank major shareholder, or inspect the bank major shareholder's books, documents or other articles"]
def «第五十二条の十二第一項_立入検査をさせることができる» (w : «第五十二条の十二の立入検査の事実»)
    («当該銀行» «銀行主要株主» : Ref «民法».«人») («立入検査» : Ref «第五十二条の十二の立入検査») : Prop :=
  «第五十二条の十二第一項の相手方» w «当該銀行» «銀行主要株主» ∧
  «第五十二条の十二第一項の特に必要があると認める» w «立入検査» ∧
  «第五十二条の十二第一項の必要の限度において» w «立入検査» ∧
  «第五十二条の十二_質問の範囲内である» w «立入検査»

instance (w : «第五十二条の十二の立入検査の事実») (b h : Ref «民法».«人») (x : Ref «第五十二条の十二の立入検査») :
    Decidable («第五十二条の十二第一項_立入検査をさせることができる» w b h x) := by
  unfold «第五十二条の十二第一項_立入検査をさせることができる»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項の場合において、当該職員は、その身分を示す証明書を携帯しなければならない（期限の定めのない、
立入検査等の間を通じての義務。文言どおり当該職員（人）が負い、特定の者に対して負うものではない。）。 -/
@[provision "52_12/2", term "前項の場合において、当該職員は、その身分を示す証明書を携帯し" en "the officials concerned shall carry a certificate showing their status"]
def «第五十二条の十二第二項_証明書の携帯義務» (w : «第五十二条の十二の立入検査の事実»)
    («当該銀行» «銀行主要株主» «当該職員» : Ref «民法».«人») («立入検査» : Ref «第五十二条の十二の立入検査») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の十二第一項_立入検査をさせることができる» w «当該銀行» «銀行主要株主» «立入検査» ∧
      «当該職員» ∈ w.«第五十二条の十二_立入検査をする職員» «立入検査» then
    some { obligor := .person «当該職員», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 関係人の請求があつたときは、当該職員は、証明書を提示しなければならない（請求した関係人に対して
負う。）。 -/
@[provision "52_12/2", term "関係人の請求があつたときは、これを提示しなければならない" en "shall present it when requested by a person concerned"]
def «第五十二条の十二第二項_証明書の提示義務» (w : «第五十二条の十二の立入検査の事実»)
    («当該銀行» «銀行主要株主» «当該職員» : Ref «民法».«人») («立入検査» : Ref «第五十二条の十二の立入検査»)
    («関係人» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の十二第一項_立入検査をさせることができる» w «当該銀行» «銀行主要株主» «立入検査» ∧
      «当該職員» ∈ w.«第五十二条の十二_立入検査をする職員» «立入検査» ∧
      «関係人» ∈ w.«第五十二条の十二_証明書の提示を請求した関係人» «立入検査» then
    some { obligor := .person «当該職員», owedTo := .person «関係人», deadline := .continuing }
  else none

/-- 第二項: 立入検査をするすべての職員について、携帯義務及び請求したすべての関係人に対する提示義務が果たされて
いる。 -/
@[provision "52_12/2"]
def «第五十二条の十二第二項の義務を満たす» (w : «第五十二条の十二の立入検査の事実»)
    («当該銀行» «銀行主要株主» : Ref «民法».«人») («立入検査» : Ref «第五十二条の十二の立入検査») : Prop :=
  ∀ s ∈ w.«第五十二条の十二_立入検査をする職員» «立入検査»,
    (∀ _d ∈ («第五十二条の十二第二項_証明書の携帯義務» w «当該銀行» «銀行主要株主» s «立入検査»).toList,
      w.«第五十二条の十二_当該職員が身分を示す証明書を携帯している» «立入検査» = true) ∧
    (∀ r ∈ w.«第五十二条の十二_証明書の提示を請求した関係人» «立入検査»,
      ∀ _d ∈ («第五十二条の十二第二項_証明書の提示義務» w «当該銀行» «銀行主要株主» s «立入検査» r).toList,
        w.«第五十二条の十二_当該職員が証明書を提示した» «立入検査» r = true)

instance (w : «第五十二条の十二の立入検査の事実») (b h : Ref «民法».«人») (x : Ref «第五十二条の十二の立入検査») :
    Decidable («第五十二条の十二第二項の義務を満たす» w b h x) := by
  unfold «第五十二条の十二第二項の義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 第一項の規定による権限は、犯罪捜査のために認められたものと解してはならない。この定義は、当該
措置が同項の権限の範囲内のもの（犯罪捜査のためのものでない。）であることをいう。 -/
@[provision "52_12/3", term "第一項の規定による権限は、犯罪捜査のために認められたものと解してはならない"
    en "the authority under paragraph 1 shall not be construed as granted for criminal investigation"]
def «第五十二条の十二第三項_立入検査が犯罪捜査のために認められたものでない» (w : «第五十二条の十二の立入検査の事実»)
    («当該銀行» «銀行主要株主» : Ref «民法».«人») («立入検査» : Ref «第五十二条の十二の立入検査») : Prop :=
  «第五十二条の十二第一項_立入検査をさせることができる» w «当該銀行» «銀行主要株主» «立入検査» ∧
  w.«第五十二条の十二_措置が犯罪捜査のために行われる» «立入検査» = false

instance (w : «第五十二条の十二の立入検査の事実») (b h : Ref «民法».«人») (x : Ref «第五十二条の十二の立入検査») :
    Decidable («第五十二条の十二第三項_立入検査が犯罪捜査のために認められたものでない» w b h x) := by
  unfold «第五十二条の十二第三項_立入検査が犯罪捜査のために認められたものでない»; infer_instance

end «銀行法»
