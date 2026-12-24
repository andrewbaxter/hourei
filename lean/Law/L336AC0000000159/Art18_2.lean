import Horei
import Law.L336AC0000000159.Art17
import Law.L336AC0000000159.Art21
import Law.L129AC0000000089.Art141

/-!
# 割賦販売法 第十八条の二 — 営業所又は代理店の一部廃止による営業保証金の超過額の取戻し、公告、省令委任

* 第一項: 一部の営業所又は代理店を廃止した許可割賦販売業者の営業保証金の額（供託している供託物により
  充てた額、第十七条第二項の `«供託物により充てた額»`）が、廃止後の営業所及び代理店についての第十七条
  第一項の額（`«営業保証金の額»`）をこえるときは、そのこえる額を取り戻すことができる。
* 第二項: 取戻しは、第二十一条第一項の権利を有する者に六月を下らない一定期間内に申し出るべき旨を公告し、
  その期間内に申出がなかつた場合でなければすることができない。ただし、取り戻すことができる理由が発生した
  時から十年を経過したときは、この限りでない。公告と申出とその判断（`«公告の要件を満たす»`）は第二十九条第二項も
  用いる（理由が発生した日を引数とする。）。申出をした者が第二十一条第一項の権利を有するかは
  `«第二十一条».«第一項_権利を有する»` による。
* 読み方: 「六月を下らない一定期間」は、公告の日の翌日から起算して六月の期間の末日以後に末日がある期間。
  「十年を経過したとき」は、理由が発生した日から十年の期間（初日不算入）の末日の翌日以後。
* 第三項: 公告その他取戻しに関し必要な事項は法務省令・経済産業省令（営業保証金規則等）で定める（委任事項。
  その定めに従うかを入力とする。）。

読み方（関係による符号化。`Horei.Relation`）:

* 許可割賦販売業者は人（`Ref «民法».«人»`）。廃止の前と後は二つの状況（`«廃止前»` と `w`、同じ `Ref` は同じ
  実体）であり、その者の営業所（`«置く営業所»`）と代理店（`«第十七条_代理店»`）は各時点の事実である。「一部の営業所
  又は代理店を廃止した」は、廃止前にあつた営業所又は代理店のうち廃止後にないものがあり、かつ廃止後にも営業所又は
  代理店が残ること（参照符号化は真偽値の入力と廃止後の数の記録だつた。）。第十七条第一項の額は廃止後の状況で
  求める。営業保証金の額は、廃止後の状況でその者がした営業保証金の供託（第十六条 `«第十六条_した供託»`）の
  供託物により充てた額の合計とする。
* 公告と申出は実体（`«第十八条の二の公告»`、`«第十八条の二の申出»`）。公告の日・期間の末日・公告に応じてされた
  申出は公告の事実、申出の日・申出をした者・その債権・契約・弁済を受けようとする保証金は申出の事実である
  （参照符号化の記録 `«公告»`・`«申出»`・`«取戻しの公告等»` はなくなつた。）。その者が保証金の取戻しのためにした
  公告はその者の事実（`«保証金の取戻しのためにした公告»`、すべてを挙げる。）。
* 取り戻すことができる理由が発生した日（営業所又は代理店を廃止した日）と第三項の省令の定めに従うかは、その者の
  事実とする。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第十八条の二»


/-! ## 公告と申出（第二十九条第二項も用いる。） -/

/-- 第二項: 権利を有する者に対し一定期間内に申し出るべき旨の一の公告。 -/
@[provision "18_2/2", term "公告" en "public notice", entity]
structure «第十八条の二の公告» where
  deriving Repr, DecidableEq

/-- 第二項: 公告に応じてされた一の申出。 -/
@[provision "18_2/2", term "申出" en "claim", entity]
structure «第十八条の二の申出» where
  deriving Repr, DecidableEq

/-- 第十八条の二の判断に必要な、営業保証金の取戻しのための公告と申出、取戻しに関する事実（第二十一条の事実を
拡張する。）。 -/
@[provision "18_2", situation]
structure «第十八条の二の事実» extends «第二十一条».«第二十一条の事実» where
  /-- 第二項: その者が保証金の取戻しのためにした公告（すべてを挙げる。）。 -/
  «保証金の取戻しのためにした公告» : Ref «民法».«人» → List (Ref «第十八条の二の公告»)
  /-- 第二項: 公告の日。 -/
  «公告の日» : Ref «第十八条の二の公告» → Date
  /-- 第二項: 申し出るべき一定期間の末日。 -/
  «期間の末日» : Ref «第十八条の二の公告» → Date
  /-- 第二項: 公告に応じてされた申出（すべてを挙げる。）。 -/
  «公告に応じてされた申出» : Ref «第十八条の二の公告» → List (Ref «第十八条の二の申出»)
  /-- 第二項: 申出の日。 -/
  «申出の日» : Ref «第十八条の二の申出» → Date
  /-- 第二項: 申出をした者。 -/
  «申出をした者» : Ref «第十八条の二の申出» → Ref «民法».«人»
  /-- 第二項: 申出に係る前払式割賦販売の契約（第二十一条第一項）。 -/
  «申出に係る契約» : Ref «第十八条の二の申出» → Ref «取引»
  /-- 第二項: 申出に係る債権（第二十一条第一項）。 -/
  «申出に係る債権» : Ref «第十八条の二の申出» → Ref «第二十一条».«第二十一条の債権»
  /-- 第二項: 申出において弁済を受けようとする保証金（第二十一条第一項）。 -/
  «申出に係る保証金» : Ref «第十八条の二の申出» → «第二十一条».«供託された保証金»
  /-- 第二項: その者が営業保証金を取り戻すことができる理由が発生した日（営業所又は代理店を廃止した日）。 -/
  «第十八条の二_取り戻すことができる理由が発生した日» : Ref «民法».«人» → Date
  /-- 第三項: その者の取戻しが法務省令・経済産業省令（営業保証金規則等）で定めるところに従うか（委任事項）。 -/
  «第十八条の二_法務省令経済産業省令で定めるところに従う» : Ref «民法».«人» → Bool
attribute [provision "18_2/2", term "申し出るべき旨を公告" en "public notices made (for recovery of the deposit)"] «割賦販売法».«第十八条の二».«第十八条の二の事実».«保証金の取戻しのためにした公告»
attribute [provision "18_2/2", term "公告" en "date of the public notice"] «割賦販売法».«第十八条の二».«第十八条の二の事実».«公告の日»
attribute [provision "18_2/2", term "一定期間" en "(last day of) the fixed period for filing claims"] «割賦販売法».«第十八条の二».«第十八条の二の事実».«期間の末日»
attribute [provision "18_2/2", term "その申出" en "claims made in response to the public notice"] «割賦販売法».«第十八条の二».«第十八条の二の事実».«公告に応じてされた申出»
attribute [provision "18_2/2", term "その期間内にその申出" en "(date of) the claim (within the period)"] «割賦販売法».«第十八条の二».«第十八条の二の事実».«申出の日»
attribute [provision "18_2/2", term "第二十一条第一項の権利を有する者" en "claimant (as a person who may hold the right under Article 21(1))"] «割賦販売法».«第十八条の二».«第十八条の二の事実».«申出をした者»
attribute [provision "18_2/2", term "第二十一条第一項の権利" en "contract on which the claimed right under Article 21(1) rests"] «割賦販売法».«第十八条の二».«第十八条の二の事実».«申出に係る契約»
attribute [provision "18_2/2", term "権利" en "claim (debt) on which the right rests"] «割賦販売法».«第十八条の二».«第十八条の二の事実».«申出に係る債権»
attribute [provision "18_2/2", term "当該営業保証金" en "the security deposit against which the right is claimed"] «割賦販売法».«第十八条の二».«第十八条の二の事実».«申出に係る保証金»
attribute [provision "18_2/2", term "営業保証金を取り戻すことができる理由が発生した時" en "time at which the grounds for recovering the business security deposit arose"] «割賦販売法».«第十八条の二».«第十八条の二の事実».«第十八条の二_取り戻すことができる理由が発生した日»
attribute [provision "18_2/3", term "法務省令・経済産業省令で定める" en "follows what is specified by Order of the Ministry of Justice and Order of the Ministry of Economy, Trade and Industry"] «割賦販売法».«第十八条の二».«第十八条の二の事実».«第十八条の二_法務省令経済産業省令で定めるところに従う»

/-- 第二項: 公告で定めた期間が六月を下らない一定期間である。 -/
@[provision "18_2/2", term "六月を下らない一定期間" en "a fixed period of not less than six months"]
def «六月を下らない期間» (w : «第十八条の二の事実») («公告» : Ref «第十八条の二の公告») : Prop :=
  «民法».«期間の末日» { «期間» := .months 6, «期間の初日» := w.«公告の日» «公告», «午前零時から始まる» := false } ≤
    w.«期間の末日» «公告»

instance (w : «第十八条の二の事実») (a : Ref «第十八条の二の公告») : Decidable («六月を下らない期間» w a) := by
  unfold «六月を下らない期間»; infer_instance

/-- 第二項: その期間内に、当該営業保証金につき第二十一条第一項の権利を有する者（その者（業者）の保証金について
権利を有する者）の申出がなかつた。 -/
@[provision "18_2/2", term "その期間内にその申出がなかつた" en "no claim was made within that period"]
def «期間内に申出がなかつた» (w : «第十八条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («公告» : Ref «第十八条の二の公告») : Prop :=
  ¬ ∃ m ∈ w.«公告に応じてされた申出» «公告»,
    «第二十一条».«第一項_権利を有する» w.«to第二十一条の事実» (w.«申出をした者» m) «許可割賦販売業者»
      (w.«申出に係る契約» m) (w.«申出に係る債権» m) (w.«申出に係る保証金» m) ∧
    w.«公告の日» «公告» ≤ w.«申出の日» m ∧ w.«申出の日» m ≤ w.«期間の末日» «公告»

instance (w : «第十八条の二の事実») (p : Ref «民法».«人») (a : Ref «第十八条の二の公告») :
    Decidable («期間内に申出がなかつた» w p a) := by
  unfold «期間内に申出がなかつた»; infer_instance

/-- 第二項本文: 第二十一条第一項の権利を有する者に対し、六月を下らない一定期間内に申し出るべき旨を公告し、
その期間内にその申出がなかつた（「日」にその期間が満了している。）。 -/
@[provision "18_2/2", term "当該営業保証金につき第二十一条第一項の権利を有する者に対し、六月を下らない一定期間内に申し出るべき旨を公告し、その期間内にその申出がなかつた" en "a public notice was given to persons holding the right under Article 21(1) to file claims within a fixed period of not less than six months, and no claim was made within that period"]
def «公告し申出がなかつた» («日» : Date) (w : «第十八条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («公告» : Ref «第十八条の二の公告») : Prop :=
  «六月を下らない期間» w «公告» ∧ w.«期間の末日» «公告» < «日» ∧
    «期間内に申出がなかつた» w «許可割賦販売業者» «公告»

instance («日» : Date) (w : «第十八条の二の事実») (p : Ref «民法».«人») (a : Ref «第十八条の二の公告») :
    Decidable («公告し申出がなかつた» «日» w p a) := by
  unfold «公告し申出がなかつた»; infer_instance

/-- 第二項ただし書: 取り戻すことができる理由が発生した時から十年を経過した（「日」に）。 -/
@[provision "18_2/2", term "営業保証金を取り戻すことができる理由が発生した時から十年を経過した" en "ten years have elapsed since the grounds for recovering the business security deposit arose"]
def «十年を経過した» («日» : Date) («理由が発生した日» : Date) : Prop :=
  «民法».«期間が満了した» { «期間» := .years 10, «期間の初日» := «理由が発生した日», «午前零時から始まる» := false } «日»

instance («日» : Date) (d : Date) : Decidable («十年を経過した» «日» d) := by
  unfold «十年を経過した»; infer_instance

/-- 第二項: 取戻しは、公告し期間内に申出がなかつた場合でなければすることができない。ただし、理由が発生した
時から十年を経過したときは、この限りでない。「日」に取り戻すことについてこの要件を満たす（その者が取戻しのために
した公告のいずれかによる。）。 -/
@[provision "18_2/2", term "ただし、営業保証金を取り戻すことができる理由が発生した時から十年を経過したときは、この限りでない" en "provided that this does not apply when ten years have elapsed since the grounds for recovery arose"]
def «公告の要件を満たす» («日» : Date) (w : «第十八条の二の事実») («許可割賦販売業者» : Ref «民法».«人»)
    («理由が発生した日» : Date) : Prop :=
  «十年を経過した» «日» «理由が発生した日» ∨
    ∃ a ∈ w.«保証金の取戻しのためにした公告» «許可割賦販売業者»,
      «公告し申出がなかつた» «日» w «許可割賦販売業者» a

instance («日» : Date) (w : «第十八条の二の事実») (p : Ref «民法».«人») (d : Date) :
    Decidable («公告の要件を満たす» «日» w p d) := by
  unfold «公告の要件を満たす»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 一部の営業所又は代理店を廃止した（廃止前にあつた営業所又は代理店のうち廃止後にないものがあり、
廃止後にも営業所又は代理店が残る。）。 -/
@[provision "18_2/1", term "一部の営業所又は代理店を廃止した" en "has abolished some of its business offices or agencies"]
def «一部の営業所又は代理店を廃止した» («廃止前» w : «第十八条の二の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Prop :=
  (∃ o ∈ «廃止前».«置く営業所» «許可割賦販売業者» ++ «廃止前».«第十七条_代理店» «許可割賦販売業者»,
    o ∉ w.«置く営業所» «許可割賦販売業者» ++ w.«第十七条_代理店» «許可割賦販売業者») ∧
    w.«置く営業所» «許可割賦販売業者» ++ w.«第十七条_代理店» «許可割賦販売業者» ≠ []

instance («廃止前» w : «第十八条の二の事実») (p : Ref «民法».«人») :
    Decidable («一部の営業所又は代理店を廃止した» «廃止前» w p) := by
  unfold «一部の営業所又は代理店を廃止した»; infer_instance

/-- 第一項: 営業保証金の額（その者がした営業保証金の供託の供託物により充てた額の合計）。 -/
@[provision "18_2/1", term "営業保証金の額" en "amount of the business security deposit (deposited)"]
def «営業保証金の額» (w : «第十八条の二の事実») («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  ((w.«第十六条_した供託» «許可割賦販売業者»).map
    (fun k => «第十七条».«供託物により充てた額» w.«to第十七条の事実» (w.«第十六条_供託物» k))).sum

/-- 第一項: 第十七条第一項に規定する額（廃止後の営業所及び代理店について）。 -/
@[provision "18_2/1", term "第十七条第一項に規定する額" en "amount prescribed in Article 17(1)"]
def «第十七条第一項に規定する額» (w : «第十八条の二の事実») («許可割賦販売業者» : Ref «民法».«人») : Nat :=
  «第十七条».«営業保証金の額» w.«to第十七条の事実» «許可割賦販売業者»

/-- 第一項: 許可割賦販売業者が一部の営業所又は代理店を廃止した場合において、営業保証金の額が第十七条
第一項に規定する額をこえることとなつた。 -/
@[provision "18_2/1", term "許可割賦販売業者が一部の営業所又は代理店を廃止した場合において、営業保証金の額が第十七条第一項に規定する額をこえることとなつたとき" en "where a licensed instalment seller has abolished some of its business offices or agencies and the amount of the business security deposit comes to exceed the amount prescribed in Article 17(1)"]
def «第一項の要件» («廃止前» w : «第十八条の二の事実») («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «許可割賦販売業者» ∧
  «一部の営業所又は代理店を廃止した» «廃止前» w «許可割賦販売業者» ∧
  «第十七条第一項に規定する額» w «許可割賦販売業者» < «営業保証金の額» w «許可割賦販売業者»

instance («廃止前» w : «第十八条の二の事実») (p : Ref «民法».«人») : Decidable («第一項の要件» «廃止前» w p) := by
  unfold «第一項の要件»; infer_instance

/-- 第一項: 当該許可割賦販売業者は、そのこえる額を取り戻すことができる。取り戻すことができる額（要件を
満たさないときは none）。 -/
@[provision "18_2/1", term "許可割賦販売業者が一部の営業所又は代理店を廃止した場合において、営業保証金の額が第十七条第一項に規定する額をこえることとなつたときは、当該許可割賦販売業者は、そのこえる額を取り戻すことができる" en "where a licensed instalment seller has abolished some of its offices or agencies and its deposit comes to exceed the amount under Article 17(1), it may recover the excess"]
def «第一項_取り戻すことができる額» («廃止前» w : «第十八条の二の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Option Nat :=
  if «第一項の要件» «廃止前» w «許可割賦販売業者» then
    some («営業保証金の額» w «許可割賦販売業者» - «第十七条第一項に規定する額» w «許可割賦販売業者»)
  else none

/-- 第三項: 前項の公告その他第一項の規定による営業保証金の取戻しに関し必要な事項は、法務省令・経済産業省令
で定める（委任事項）。 -/
@[provision "18_2/3", term "前項の公告その他第一項の規定による営業保証金の取戻しに関し必要な事項は、法務省令・経済産業省令で定める" en "matters on recovery of business security deposit specified by Ordinance" status "delegated"]
def «第三項_省令で定めるところに従う» («廃止前» w : «第十八条の二の事実») («許可割賦販売業者» : Ref «民法».«人») :
    Prop :=
  «第一項の要件» «廃止前» w «許可割賦販売業者» →
  w.«第十八条の二_法務省令経済産業省令で定めるところに従う» «許可割賦販売業者» = true

instance («廃止前» w : «第十八条の二の事実») (p : Ref «民法».«人») :
    Decidable («第三項_省令で定めるところに従う» «廃止前» w p) := by
  unfold «第三項_省令で定めるところに従う»; infer_instance

/-- 第二項: 前項の営業保証金の取戻し（第一項の要件を満たす者のもの）は、「日」に、公告の要件（ただし書を含む。）を
満たさなければ、することができない（第三項の省令の定めは `«第三項_省令で定めるところに従う»` が別に問う。）。 -/
@[provision "18_2/2", term "前項の営業保証金の取戻しは、当該営業保証金につき第二十一条第一項の権利を有する者に対し、六月を下らない一定期間内に申し出るべき旨を公告し、その期間内にその申出がなかつた場合でなければ、することができない" en "the recovery of the business security deposit under the preceding paragraph may not be made unless a public notice has been given to persons holding the right under Article 21(1) to file claims within a fixed period of not less than six months and no claim has been made within that period"]
def «第二項_取戻しをすることができない» («日» : Date) («廃止前» w : «第十八条の二の事実»)
    («許可割賦販売業者» : Ref «民法».«人») : Prop :=
  «第一項の要件» «廃止前» w «許可割賦販売業者» ∧
  ¬ «公告の要件を満たす» «日» w «許可割賦販売業者»
    (w.«第十八条の二_取り戻すことができる理由が発生した日» «許可割賦販売業者»)

instance («日» : Date) («廃止前» w : «第十八条の二の事実») (p : Ref «民法».«人») :
    Decidable («第二項_取戻しをすることができない» «日» «廃止前» w p) := by
  unfold «第二項_取戻しをすることができない»; infer_instance

end «第十八条の二»

end «割賦販売法»
