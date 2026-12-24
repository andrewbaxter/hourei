import Horei
import Law.L129AC0000000089.Art141
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の十七（銀行持株会社に係る認可等）

第一項（銀行を子会社とする持株会社になろうとする会社・その設立をしようとする者の事前認可）、
第二項（特定持株会社の届出）、第三項（猶予期限日までに銀行を子会社とする持株会社でなくなる措置、
ただし書の認可）、第四項（持株会社でなくなつた旨の届出）、第五項（内閣総理大臣の措置命令）を
符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 会社が銀行を子会社とする持株会社になる原因となる取引若しくは行為又は事由は実体
  （`«持株会社となる取引等»`）であり、その類型、日付、認可・届出の日はその取引等の事実として問う。
  規定は、会社（設立の場合は設立される会社）を `Ref «民法».«人»` として、取引等を `Ref` として受け取る。
* 「銀行を子会社とする持株会社になる」かは、取引等の前の状況（`«取引等の前»`、第二条の
  `«持株会社の事実»`）と、取引等の後の状況（`«第五十二条の十七の事実»` が拡張する `«持株会社の事実»`）
  とで、同じ会社について第二条の `«持株会社»`・`«子会社の一覧»`・`«銀行»` により判断する。人は二つの
  状況を通じて同じ `Ref` である（旧符号化では番号で対応させていた。）。
* 第一項第一号の議決権を取得する者・取得される銀行、第二号の免許を取得する子会社、設立をしようとする者は、
  取引等の事実が指す人である（旧符号化では取引等の構成子が番号を持っていた。）。
* 第一項第一号括弧書の「内閣府令で定める事由」、第三号の「政令で定める取引又は行為」は委任事項として、
  一つの入力を読む定義とする。
* 第三項ただし書の認可を受けていることは、第二条の `«第五十二条の十七の認可を受けている»`
  （第一項又は第三項ただし書の認可）を取引等の後の状況における当該会社について用いる。
  特定持株会社は第一項の認可を受けて持株会社になつたものではないから、これは第三項ただし書の認可を指す。
* 義務は `Option (Duty …)` で、義務を負う会社（又は設立をしようとする者）と、認可・届出の相手方である
  行政機関（第五十九条により、その権限を行う行政機関）を示す。第三項の措置の義務は特定の者に対して
  負うものではない。第五項の命令は内閣総理大臣の権限であり、命ずることができるかを判断し、命令をする
  行政機関を第五十九条で定める。
* 第二項の届出期限（事業年度経過後三月以内）は、行政機関の休日に当たるときは翌開庁日に繰り延べる
  （行政機関の休日に関する法律第二条）。行政機関の休日は誰の事実でもないので、規定の引数とする。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項・第二項: 会社が銀行を子会社とする持株会社になる原因となる一の取引若しくは行為又は事由
（設立を含む。）。 -/
@[provision "52_17/1", term "取引若しくは行為" en "transaction or act (or event) by which a company becomes a holding company with a bank as its subsidiary", entity]
structure «持株会社となる取引等» where
  deriving Repr, DecidableEq

/-- 第一項・第二項: 取引若しくは行為又は事由の類型。 -/
@[provision "52_17/2", term "前項各号に掲げる取引又は行為" en "type of transaction or act (which of those listed in the items of paragraph (1), if any)"]
inductive «取引等の別» where
  /-- 第一項第一号: 当該会社又はその子会社による銀行の議決権の取得。 -/
  | «銀行の議決権の取得»
  /-- 第一項第二号: 当該会社の子会社による第四条第一項の免許の取得。 -/
  | «子会社による銀行の免許の取得»
  /-- 第一項第三号: その他政令で定める取引又は行為。 -/
  | «政令で定める取引又は行為»
  /-- 第一項: 銀行を子会社とする持株会社の設立。 -/
  | «銀行を子会社とする持株会社の設立»
  /-- 第二項: 前各号に掲げる取引又は行為以外の事由（他の株主による株式の処分その他）。 -/
  | «その他の事由»
  deriving Repr, DecidableEq
attribute [provision "52_17/1/1", term "銀行の議決権の取得" en "acquisition of voting rights in a bank"] «銀行法».«取引等の別».«銀行の議決権の取得»
attribute [provision "52_17/1/2", term "第四条第一項の免許の取得" en "acquisition of the licence under Article 4(1)"] «銀行法».«取引等の別».«子会社による銀行の免許の取得»
attribute [provision "52_17/1/3", term "政令で定める取引又は行為" en "transactions or acts specified by Cabinet Order"] «銀行法».«取引等の別».«政令で定める取引又は行為»
attribute [provision "52_17/1", term "銀行を子会社とする持株会社の設立" en "incorporation of a holding company with a bank as its subsidiary"] «銀行法».«取引等の別».«銀行を子会社とする持株会社の設立»
attribute [provision "52_17/2", term "前項各号に掲げる取引又は行為以外の事由" en "event other than the transactions or acts listed in the items of the preceding paragraph"] «銀行法».«取引等の別».«その他の事由»

/-- 第五十二条の十七の判断に必要な、取引等の後の状況（第二条の持株会社の事実）と、取引等・認可・届出に
関する事実。 -/
@[provision "52_17", situation]
structure «第五十二条の十七の事実» extends «持株会社の事実», «権限の委任の事実» where
  /-- 取引若しくは行為又は事由の類型。 -/
  «取引等の類型» : Ref «持株会社となる取引等» → «取引等の別»
  /-- 第一項第一号: 銀行の議決権を取得する者（議決権の取得である場合に限つて問う。）。 -/
  «議決権を取得する者» : Ref «持株会社となる取引等» → Ref «民法».«人»
  /-- 第一項第一号: 議決権を取得される銀行（議決権の取得である場合に限つて問う。）。 -/
  «議決権を取得される銀行» : Ref «持株会社となる取引等» → Ref «民法».«人»
  /-- 第一項第一号括弧書: その取得が担保権の実行による株式の取得その他の内閣府令で定める事由によるもので
  あるか（委任事項）。 -/
  «担保権の実行による株式の取得その他の内閣府令で定める事由による» : Ref «持株会社となる取引等» → Bool
  /-- 第一項第二号: 第四条第一項の免許を取得する子会社（免許の取得である場合に限つて問う。）。 -/
  «免許を取得する子会社» : Ref «持株会社となる取引等» → Ref «民法».«人»
  /-- 第一項: 銀行を子会社とする持株会社の設立をしようとする者（設立である場合に限つて問う。すべてを
  挙げる。）。 -/
  «設立をしようとする者» : Ref «持株会社となる取引等» → List (Ref «民法».«人»)
  /-- 取引若しくは行為をし、又は事由の生じた日（設立の場合は、設立の日）。 -/
  «取引等をし又は事由の生じた日» : Ref «持株会社となる取引等» → Date
  /-- 第一項: その取引等について内閣総理大臣の認可を受けた日。受けていなければ none。 -/
  «第一項の認可を受けた日» : Ref «持株会社となる取引等» → Option Date
  /-- 第二項・第三項: 当該事由の生じた日の属する事業年度の終了の日。 -/
  «事由の生じた日の属する事業年度の終了の日» : Ref «持株会社となる取引等» → Date
  /-- 第二項: 当該会社が銀行を子会社とする持株会社になつた旨その他の内閣府令で定める事項を
  内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «持株会社になつた旨を届け出た日» : Ref «持株会社となる取引等» → Option Date
  /-- 第三項・第四項: その取引等により銀行を子会社とする持株会社になつた会社が、その後銀行を子会社とする
  持株会社でなくなつた日（措置によるかどうかを問わない。）。 -/
  «銀行を子会社とする持株会社でなくなつた日» : Ref «持株会社となる取引等» → Option Date
  /-- 第四項: 持株会社でなくなつた旨を内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «持株会社でなくなつた旨を届け出た日» : Ref «持株会社となる取引等» → Option Date
  /-- 第四項: その届出が遅滞なくされたか（不確定概念）。 -/
  «持株会社でなくなつた旨を遅滞なく届け出た» : Ref «持株会社となる取引等» → Bool
attribute [provision "52_17/2", term "前項各号に掲げる取引又は行為" en "type of the transaction or act (which of those listed in the items of the preceding paragraph, if any)"] «銀行法».«第五十二条の十七の事実».«取引等の類型»
attribute [provision "52_17/1/1", term "当該会社又はその子会社による銀行の議決権の取得" en "acquisition of voting rights in a bank by the company or its subsidiary (the acquirer)"] «銀行法».«第五十二条の十七の事実».«議決権を取得する者»
attribute [provision "52_17/1/1", term "銀行の議決権" en "voting rights in a bank (the bank)"] «銀行法».«第五十二条の十七の事実».«議決権を取得される銀行»
attribute [provision "52_17/1/1", term "担保権の実行による株式の取得その他の内閣府令で定める事由による" en "is due to acquisition of shares by enforcement of a security interest or other grounds specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の十七の事実».«担保権の実行による株式の取得その他の内閣府令で定める事由による»
attribute [provision "52_17/1/2", term "当該会社の子会社による第四条第一項の免許の取得" en "acquisition of the licence under Article 4(1) by a subsidiary of the company (the subsidiary)"] «銀行法».«第五十二条の十七の事実».«免許を取得する子会社»
attribute [provision "52_17/1", term "銀行を子会社とする持株会社の設立をしようとする者" en "person intending to incorporate a holding company with a bank as its subsidiary"] «銀行法».«第五十二条の十七の事実».«設立をしようとする者»
attribute [provision "52_17/2", term "事由の生じた日" en "date on which the event occurred (for a transaction or act, the date on which it is done)"] «銀行法».«第五十二条の十七の事実».«取引等をし又は事由の生じた日»
attribute [provision "52_17/1", term "内閣総理大臣の認可を受け" en "obtained the authorization of the Prime Minister (date)"] «銀行法».«第五十二条の十七の事実».«第一項の認可を受けた日»
attribute [provision "52_17/3", term "事由の生じた日の属する事業年度の終了の日" en "last day of the business year in which the event occurred"] «銀行法».«第五十二条の十七の事実».«事由の生じた日の属する事業年度の終了の日»
attribute [provision "52_17/2", term "当該会社が銀行を子会社とする持株会社になつた旨その他の内閣府令で定める事項を内閣総理大臣に届け出" en "notified the Prime Minister that the company has become a holding company with a bank as its subsidiary and other matters specified by Cabinet Office Ordinance (date)"] «銀行法».«第五十二条の十七の事実».«持株会社になつた旨を届け出た日»
attribute [provision "52_17/4", term "銀行を子会社とする持株会社でなくなつた" context "措置により銀行を子会社とする持株会社でなくなつたときは" en "has ceased to be a holding company with a bank as its subsidiary (date)"] «銀行法».«第五十二条の十七の事実».«銀行を子会社とする持株会社でなくなつた日»
attribute [provision "52_17/4", term "その旨を内閣総理大臣に届け出" en "notified the Prime Minister to that effect (date)"] «銀行法».«第五十二条の十七の事実».«持株会社でなくなつた旨を届け出た日»
attribute [provision "52_17/4", term "遅滞なく" en "without delay (the notification was so made)"] «銀行法».«第五十二条の十七の事実».«持株会社でなくなつた旨を遅滞なく届け出た»

/-! ## 権限 -/

/-- 第一項: 銀行を子会社とする持株会社になろうとする会社又はその設立をしようとする者に認可をする権限。 -/
@[provision "52_17/1", term "内閣総理大臣の認可"
    en "authorization of the Prime Minister (to become or incorporate a holding company with a bank as its subsidiary)"]
def «第五十二条の十七第一項の認可の権限» : Ref «権限» := named% "銀行法第五十二条の十七第一項の認可"

/-- 第二項: 特定持株会社の届出を受ける権限。 -/
@[provision "52_17/2", term "内閣総理大臣に届け出"
    en "notify the Prime Minister (receiving the notification of a specified holding company)"]
def «第五十二条の十七第二項の届出の受理の権限» : Ref «権限» := named% "銀行法第五十二条の十七第二項の届出の受理"

/-- 第三項ただし書: 猶予期限日後も引き続き銀行を子会社とする持株会社であることについて認可をする権限。 -/
@[provision "52_17/3", term "内閣総理大臣の認可"
    en "authorization of the Prime Minister (to remain a holding company with a bank as its subsidiary after the grace deadline)"]
def «第五十二条の十七第三項ただし書の認可の権限» : Ref «権限» := named% "銀行法第五十二条の十七第三項ただし書の認可"

/-- 第四項: 持株会社でなくなつた旨の届出を受ける権限。 -/
@[provision "52_17/4", term "内閣総理大臣に届け出"
    en "notify the Prime Minister (receiving the notification of ceasing to be a holding company)"]
def «第五十二条の十七第四項の届出の受理の権限» : Ref «権限» := named% "銀行法第五十二条の十七第四項の届出の受理"

/-- 第五項: 銀行を子会社とする持株会社でなくなるよう所要の措置を講ずることを命ずる権限。 -/
@[provision "52_17/5", term "所要の措置を講ずることを命ずることができる"
    en "may order the necessary measures to be taken"]
def «第五十二条の十七第五項の命令の権限» : Ref «権限» := named% "銀行法第五十二条の十七第五項の命令"

/-! ## 銀行を子会社とする持株会社 -/

/-- 第一項: 状況 w において、その会社が銀行を子会社とする持株会社（第二条第十二項の持株会社であつて、
銀行（第二条第一項）を子会社（同条第八項）とするもの）である。 -/
@[provision "52_17/1", term "銀行を子会社とする持株会社" context "銀行を子会社とする持株会社になろうとする" en "holding company with a bank subsidiary"]
def «銀行を子会社とする持株会社である» (w : «持株会社の事実») («会社» : Ref «民法».«人») : Prop :=
  «持株会社» w «会社» ∧ ∃ b ∈ «子会社の一覧» w.«to子会社の事実» «会社», «銀行» w.«to銀行の事実» b

instance (w : «持株会社の事実») (p : Ref «民法».«人») : Decidable («銀行を子会社とする持株会社である» w p) := by
  unfold «銀行を子会社とする持株会社である»; infer_instance

/-- 取引等により、当該会社が銀行を子会社とする持株会社でなかつたもの（取引等の前の状況）から、銀行を
子会社とする持株会社（取引等の後の状況）になる。 -/
@[provision "52_17/2", term "銀行を子会社とする持株会社になつた" context "事由により銀行を子会社とする持株会社になつた会社"
    en "has become a holding company with a bank as its subsidiary"]
def «銀行を子会社とする持株会社になる» («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実»)
    («会社» : Ref «民法».«人») : Prop :=
  ¬ «銀行を子会社とする持株会社である» «取引等の前» «会社» ∧
  «銀行を子会社とする持株会社である» w.«to持株会社の事実» «会社»

instance («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人») :
    Decidable («銀行を子会社とする持株会社になる» «取引等の前» w p) := by
  unfold «銀行を子会社とする持株会社になる»; infer_instance

/-! ## 第一項 認可 -/

/-- 第一項第一号括弧書: 担保権の実行による株式の取得その他の内閣府令で定める事由（委任事項）。 -/
@[provision "52_17/1/1", term "担保権の実行による株式の取得その他の内閣府令で定める事由"
    en "grounds specified by Cabinet Office Ordinance, such as acquisition of shares by enforcement of a security interest"
    status "delegated"]
def «五十二条の十七_内閣府令で定める事由» (w : «第五十二条の十七の事実») («取引等» : Ref «持株会社となる取引等») :
    Prop :=
  w.«担保権の実行による株式の取得その他の内閣府令で定める事由による» «取引等» = true

instance (w : «第五十二条の十七の事実») (t : Ref «持株会社となる取引等») :
    Decidable («五十二条の十七_内閣府令で定める事由» w t) := by
  unfold «五十二条の十七_内閣府令で定める事由»; infer_instance

/-- 第一項第一号: 当該会社又はその子会社（取引等の前の状況による。）による銀行の議決権の取得（担保権の
実行による株式の取得その他の内閣府令で定める事由によるものを除く。）。 -/
@[provision "52_17/1/1", term "当該会社又はその子会社による銀行の議決権の取得（担保権の実行による株式の取得その他の内閣府令で定める事由によるものを除く。）"
    en "acquisition of voting rights in a bank by the company or its subsidiary (excluding acquisition due to enforcement of a security interest or other grounds specified by Cabinet Office Ordinance)"]
def «五十二条の十七第一項第一号の取引» («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実»)
    («会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  w.«取引等の類型» «取引等» = .«銀行の議決権の取得» ∧
  (w.«議決権を取得する者» «取引等» = «会社» ∨
    «子会社» «取引等の前».«to子会社の事実» «会社» (w.«議決権を取得する者» «取引等»)) ∧
  «銀行» «取引等の前».«to銀行の事実» (w.«議決権を取得される銀行» «取引等») ∧
  ¬ «五十二条の十七_内閣府令で定める事由» w «取引等»

instance («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») : Decidable («五十二条の十七第一項第一号の取引» «取引等の前» w p t) := by
  unfold «五十二条の十七第一項第一号の取引»; infer_instance

/-- 第一項第二号: 当該会社の子会社（取引等の前の状況による。）による第四条第一項の免許の取得（取得の後に
当該子会社が銀行であるものに限る。）。 -/
@[provision "52_17/1/2", term "当該会社の子会社による第四条第一項の免許の取得"
    en "acquisition of the licence under Article 4(1) by a subsidiary of the company"]
def «五十二条の十七第一項第二号の行為» («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実»)
    («会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  w.«取引等の類型» «取引等» = .«子会社による銀行の免許の取得» ∧
  «子会社» «取引等の前».«to子会社の事実» «会社» (w.«免許を取得する子会社» «取引等») ∧
  «銀行» w.«to銀行の事実» (w.«免許を取得する子会社» «取引等»)

instance («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») : Decidable («五十二条の十七第一項第二号の行為» «取引等の前» w p t) := by
  unfold «五十二条の十七第一項第二号の行為»; infer_instance

/-- 第一項第三号: その他政令で定める取引又は行為（委任事項）。第一号・第二号と同じく、取引等の前の状況と
当該会社（銀行を子会社とする持株会社になろうとする会社）を受け取る: 政令（施行令第十六条の二）の定める取引又は
行為はいずれも当該会社についてのものであり、答える定義はそれらを読む。法自身はその取引等の類型のみを読む。 -/
@[provision "52_17/1/3", term "その他政令で定める取引又は行為"
    en "other transactions or acts specified by Cabinet Order"
    status "delegated"]
def «五十二条の十七第一項第三号の取引又は行為» («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実»)
    («会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  w.«取引等の類型» «取引等» = .«政令で定める取引又は行為»

instance («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») : Decidable («五十二条の十七第一項第三号の取引又は行為» «取引等の前» w p t) := by
  unfold «五十二条の十七第一項第三号の取引又は行為»; infer_instance

/-- 第一項各号: 次に掲げる取引若しくは行為のいずれかである。 -/
@[provision "52_17/1", term "次に掲げる取引若しくは行為"
    en "the following transactions or acts"]
def «五十二条の十七第一項各号の取引又は行為» («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実»)
    («会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  «五十二条の十七第一項第一号の取引» «取引等の前» w «会社» «取引等» ∨
  «五十二条の十七第一項第二号の行為» «取引等の前» w «会社» «取引等» ∨
  «五十二条の十七第一項第三号の取引又は行為» «取引等の前» w «会社» «取引等»

instance («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») : Decidable («五十二条の十七第一項各号の取引又は行為» «取引等の前» w p t) := by
  unfold «五十二条の十七第一項各号の取引又は行為»; infer_instance

/-- 第一項: 次に掲げる取引若しくは行為により銀行を子会社とする持株会社になろうとする会社である。 -/
@[provision "52_17/1", term "次に掲げる取引若しくは行為により銀行を子会社とする持株会社になろうとする会社"
    en "company that is to become a holding company with a bank as its subsidiary through any of the following transactions or acts"]
def «各号の取引等により銀行を子会社とする持株会社になろうとする会社» («取引等の前» : «持株会社の事実»)
    (w : «第五十二条の十七の事実») («会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  «五十二条の十七第一項各号の取引又は行為» «取引等の前» w «会社» «取引等» ∧
  «銀行を子会社とする持株会社になる» «取引等の前» w «会社»

instance («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») :
    Decidable («各号の取引等により銀行を子会社とする持株会社になろうとする会社» «取引等の前» w p t) := by
  unfold «各号の取引等により銀行を子会社とする持株会社になろうとする会社»; infer_instance

/-- 第五項（第一項でも用いる。）: 銀行を子会社とする持株会社として設立された会社（その取引等が銀行を子会社と
する持株会社の設立であり、設立される会社が設立後に銀行を子会社とする持株会社である。）。 -/
@[provision "52_17/5", term "銀行を子会社とする持株会社として設立された会社"
    en "company incorporated as a holding company with a bank as its subsidiary"]
def «銀行を子会社とする持株会社の設立» (w : «第五十二条の十七の事実») («会社» : Ref «民法».«人»)
    («取引等» : Ref «持株会社となる取引等») : Prop :=
  w.«取引等の類型» «取引等» = .«銀行を子会社とする持株会社の設立» ∧
  «銀行を子会社とする持株会社である» w.«to持株会社の事実» «会社»

instance (w : «第五十二条の十七の事実») (p : Ref «民法».«人») (t : Ref «持株会社となる取引等») :
    Decidable («銀行を子会社とする持株会社の設立» w p t) := by
  unfold «銀行を子会社とする持株会社の設立»; infer_instance

/-- 第一項: 銀行を子会社とする持株会社（会社）の設立をしようとする者である。 -/
@[provision "52_17/1", term "銀行を子会社とする持株会社の設立をしようとする者"
    en "person intending to incorporate a holding company with a bank as its subsidiary"]
def «銀行を子会社とする持株会社の設立をしようとする者» (w : «第五十二条の十七の事実»)
    («設立をしようとする者» «会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  «銀行を子会社とする持株会社の設立» w «会社» «取引等» ∧
  «設立をしようとする者» ∈ w.«設立をしようとする者» «取引等»

instance (w : «第五十二条の十七の事実») (s p : Ref «民法».«人») (t : Ref «持株会社となる取引等») :
    Decidable («銀行を子会社とする持株会社の設立をしようとする者» w s p t) := by
  unfold «銀行を子会社とする持株会社の設立をしようとする者»; infer_instance

/-- 第一項: 各号に掲げる取引若しくは行為により銀行を子会社とする持株会社になろうとする会社は、
あらかじめ、内閣総理大臣の認可を受けなければならない（認可の権限を行う行政機関に対して負う。）。 -/
@[provision "52_17/1", term "次に掲げる取引若しくは行為により銀行を子会社とする持株会社になろうとする会社" "は、あらかじめ、内閣総理大臣の認可を受けなければならない"
    en "a company that is to become a holding company with a bank as its subsidiary through any of the following transactions or acts must obtain the authorization of the Prime Minister in advance"]
def «第五十二条の十七第一項_会社の認可を受ける義務» («取引等の前» : «持株会社の事実»)
    (w : «第五十二条の十七の事実») («会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «各号の取引等により銀行を子会社とする持株会社になろうとする会社» «取引等の前» w «会社» «取引等» then
    some { obligor := .person «会社»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の十七第一項の認可の権限» «会社»)
           deadline := .inAdvanceOf (w.«取引等をし又は事由の生じた日» «取引等») }
  else none

/-- 第一項: 銀行を子会社とする持株会社の設立をしようとする者は、あらかじめ、内閣総理大臣の認可を
受けなければならない（認可の権限を行う行政機関に対して負う。）。 -/
@[provision "52_17/1", term "銀行を子会社とする持株会社の設立をしようとする者は、あらかじめ、内閣総理大臣の認可を受けなければならない"
    en "a person intending to incorporate a holding company with a bank as its subsidiary must obtain the authorization of the Prime Minister in advance"]
def «第五十二条の十七第一項_設立をしようとする者の認可を受ける義務» (w : «第五十二条の十七の事実»)
    («設立をしようとする者» «会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行を子会社とする持株会社の設立をしようとする者» w «設立をしようとする者» «会社» «取引等» then
    some { obligor := .person «設立をしようとする者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の十七第一項の認可の権限»
             «設立をしようとする者»)
           deadline := .inAdvanceOf (w.«取引等をし又は事由の生じた日» «取引等») }
  else none

/-- 第一項: 会社があらかじめ認可を受ける義務を果たした（義務が生じない場合を含む。）。 -/
@[provision "52_17/1", term "次に掲げる取引若しくは行為により銀行を子会社とする持株会社になろうとする会社" "は、あらかじめ、内閣総理大臣の認可を受け"
    en "the company that is to become a holding company with a bank as its subsidiary obtained the authorization of the Prime Minister in advance"]
def «第五十二条の十七第一項の認可をあらかじめ受けた» («取引等の前» : «持株会社の事実»)
    (w : «第五十二条の十七の事実») («会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  ∀ d ∈ («第五十二条の十七第一項_会社の認可を受ける義務» «取引等の前» w «会社» «取引等»).toList,
    ∃ f ∈ (w.«第一項の認可を受けた日» «取引等»).toList, d.deadline.metBy f false = true

instance («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») : Decidable («第五十二条の十七第一項の認可をあらかじめ受けた» «取引等の前» w p t) := by
  unfold «第五十二条の十七第一項の認可をあらかじめ受けた»; infer_instance

/-- 第一項: 設立をしようとする者があらかじめ認可を受ける義務を果たした（義務が生じない場合を含む。）。 -/
@[provision "52_17/1", term "銀行を子会社とする持株会社の設立をしようとする者" "は、あらかじめ、内閣総理大臣の認可を受け"
    en "the person intending to incorporate a holding company with a bank as its subsidiary obtained the authorization of the Prime Minister in advance"]
def «第五十二条の十七第一項の設立の認可をあらかじめ受けた» (w : «第五十二条の十七の事実»)
    («設立をしようとする者» «会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  ∀ d ∈ («第五十二条の十七第一項_設立をしようとする者の認可を受ける義務» w «設立をしようとする者» «会社»
      «取引等»).toList,
    ∃ f ∈ (w.«第一項の認可を受けた日» «取引等»).toList, d.deadline.metBy f false = true

instance (w : «第五十二条の十七の事実») (s p : Ref «民法».«人») (t : Ref «持株会社となる取引等») :
    Decidable («第五十二条の十七第一項の設立の認可をあらかじめ受けた» w s p t) := by
  unfold «第五十二条の十七第一項の設立の認可をあらかじめ受けた»; infer_instance

/-! ## 第二項 特定持株会社の届出 -/

/-- 第二項: 「特定持株会社」とは、前項各号に掲げる取引又は行為以外の事由により銀行を子会社とする
持株会社になつた会社をいう（設立されたものを除く。）。 -/
@[provision "52_17/2", term "前項各号に掲げる取引又は行為以外の事由により銀行を子会社とする持株会社になつた会社（以下「特定持株会社」という"
    en "a company that has become a holding company with a bank as its subsidiary due to an event other than the transactions or acts listed in the items of the preceding paragraph (\"specified holding company\")"]
def «特定持株会社» («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実»)
    («会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  «銀行を子会社とする持株会社になる» «取引等の前» w «会社» ∧
  w.«取引等の類型» «取引等» ≠ .«銀行を子会社とする持株会社の設立» ∧
  ¬ «五十二条の十七第一項各号の取引又は行為» «取引等の前» w «会社» «取引等»

instance («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») : Decidable («特定持株会社» «取引等の前» w p t) := by
  unfold «特定持株会社»; infer_instance

/-- 第二項: 届出の期間（事業年度経過後三月以内）。 -/
@[provision "52_17/2", term "事業年度経過後三月以内" en "within three months after the end of the business year"]
def «特定持株会社の届出期間» : Period := .months 3

/-- 第二項: 特定持株会社は、当該事由の生じた日の属する事業年度経過後三月以内に、当該会社が銀行を
子会社とする持株会社になつた旨その他の内閣府令で定める事項を内閣総理大臣に届け出なければならない
（届出を受ける権限を行う行政機関に対して負う。期限は行政機関の休日に当たるときは翌開庁日に延びる。）。 -/
@[provision "52_17/2", term "前項各号に掲げる取引又は行為以外の事由により銀行を子会社とする持株会社になつた会社（以下「特定持株会社」という。）は、当該事由の生じた日の属する事業年度経過後三月以内に、当該会社が銀行を子会社とする持株会社になつた旨その他の内閣府令で定める事項を内閣総理大臣に届け出なければならない"
    en "a specified holding company must, within three months after the end of the business year in which the event occurred, notify the Prime Minister that it has become a holding company with a bank as its subsidiary and of other matters specified by Cabinet Office Ordinance"]
def «特定持株会社の届出義務» («行政機関の休日» : List Date) («取引等の前» : «持株会社の事実»)
    (w : «第五十二条の十七の事実») («特定持株会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«特定持株会社» «取引等の前» w «特定持株会社» «取引等» then
    some { obligor := .person «特定持株会社»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の十七第二項の届出の受理の権限»
             «特定持株会社»)
           deadline := .between (w.«事由の生じた日の属する事業年度の終了の日» «取引等»)
             (Date.rollForward («民法».«期間の末日» { «期間» := «特定持株会社の届出期間», «期間の初日» := w.«事由の生じた日の属する事業年度の終了の日» «取引等», «午前零時から始まる» := false }) «行政機関の休日» true) }
  else none

/-- 第二項: 届出義務が期間内に果たされた（義務が生じない場合を含む。）。 -/
@[provision "52_17/2", term "事業年度経過後三月以内に、当該会社が銀行を子会社とする持株会社になつた旨その他の内閣府令で定める事項を内閣総理大臣に届け出"
    en "notified, within three months after the end of the business year, that the company has become a holding company with a bank as its subsidiary and other matters specified by Cabinet Office Ordinance"]
def «特定持株会社の届出義務を果たした» («行政機関の休日» : List Date) («取引等の前» : «持株会社の事実»)
    (w : «第五十二条の十七の事実») («特定持株会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») :
    Prop :=
  ∀ d ∈ («特定持株会社の届出義務» «行政機関の休日» «取引等の前» w «特定持株会社» «取引等»).toList,
    ∃ f ∈ (w.«持株会社になつた旨を届け出た日» «取引等»).toList, d.deadline.metBy f false = true

instance (hs : List Date) («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») : Decidable («特定持株会社の届出義務を果たした» hs «取引等の前» w p t) := by
  unfold «特定持株会社の届出義務を果たした»; infer_instance

/-! ## 第三項 猶予期限日までの措置 -/

/-- 第三項: 「猶予期限日」とは、前項の事由の生じた日の属する事業年度の終了の日から一年を経過する日をいう。 -/
@[provision "52_17/3", term "前項の事由の生じた日の属する事業年度の終了の日から一年を経過する日（以下この項及び第五項において「猶予期限日」という"
    en "the day on which one year elapses from the last day of the business year in which the event occurred (\"grace deadline\")"]
def «猶予期限日» (w : «第五十二条の十七の事実») («取引等» : Ref «持株会社となる取引等») : Date :=
  «民法».«期間の末日» { «期間» := .years 1, «期間の初日» := w.«事由の生じた日の属する事業年度の終了の日» «取引等», «午前零時から始まる» := false }

/-- 第三項ただし書: 当該特定持株会社が、猶予期限日後も引き続き銀行を子会社とする持株会社であることに
ついて内閣総理大臣の認可を受けた（第二条第十三項の「同条第三項ただし書の認可を受けている」を、取引等の
後の状況における当該会社について用いる。）。 -/
@[provision "52_17/3", term "当該特定持株会社が、猶予期限日後も引き続き銀行を子会社とする持株会社であることについて内閣総理大臣の認可を受け"
    en "the specified holding company obtained the authorization of the Prime Minister to remain a holding company with a bank as its subsidiary after the grace deadline"]
def «第三項ただし書の認可を受けた» (w : «第五十二条の十七の事実») («特定持株会社» : Ref «民法».«人») : Prop :=
  «第五十二条の十七の認可を受けている» w.«to持株会社の事実» «特定持株会社»

instance (w : «第五十二条の十七の事実») (p : Ref «民法».«人») : Decidable («第三項ただし書の認可を受けた» w p) := by
  unfold «第三項ただし書の認可を受けた»; infer_instance

/-- 第三項: 特定持株会社は、猶予期限日までに銀行を子会社とする持株会社でなくなるよう、所要の措置を
講じなければならない。ただし、猶予期限日後も引き続き銀行を子会社とする持株会社であることについて
内閣総理大臣の認可を受けた場合は、この限りでない（特定の者に対して負う義務ではない。）。 -/
@[provision "52_17/3", term "特定持株会社は、前項の事由の生じた日の属する事業年度の終了の日から一年を経過する日（以下この項及び第五項において「猶予期限日」という。）までに銀行を子会社とする持株会社でなくなるよう、所要の措置を講じなければならない。ただし、当該特定持株会社が、猶予期限日後も引き続き銀行を子会社とする持株会社であることについて内閣総理大臣の認可を受けた場合は、この限りでない"
    en "a specified holding company must take the necessary measures to cease to be a holding company with a bank as its subsidiary by the grace deadline, unless it has obtained the authorization of the Prime Minister to remain one after the grace deadline"]
def «猶予期限日までに持株会社でなくなる措置を講ずる義務» («取引等の前» : «持株会社の事実»)
    (w : «第五十二条の十七の事実») («特定持株会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«特定持株会社» «取引等の前» w «特定持株会社» «取引等» ∧ ¬ «第三項ただし書の認可を受けた» w «特定持株会社» then
    some { obligor := .person «特定持株会社», owedTo := .none, deadline := .onOrBefore («猶予期限日» w «取引等») }
  else none

/-- 第三項: 措置を講ずる義務が果たされた（猶予期限日までに銀行を子会社とする持株会社でなくなつた。
義務が生じない場合を含む。）。 -/
@[provision "52_17/3", term "銀行を子会社とする持株会社でなくなるよう、所要の措置を講じ"
    en "took the necessary measures to cease to be a holding company with a bank as its subsidiary"]
def «猶予期限日までに持株会社でなくなつた» («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実»)
    («特定持株会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  ∀ d ∈ («猶予期限日までに持株会社でなくなる措置を講ずる義務» «取引等の前» w «特定持株会社» «取引等»).toList,
    ∃ f ∈ (w.«銀行を子会社とする持株会社でなくなつた日» «取引等»).toList, d.deadline.metBy f false = true

instance («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») : Decidable («猶予期限日までに持株会社でなくなつた» «取引等の前» w p t) := by
  unfold «猶予期限日までに持株会社でなくなつた»; infer_instance

/-! ## 第四項 持株会社でなくなつた旨の届出 -/

/-- 第四項: 特定持株会社は、前項の規定による措置により銀行を子会社とする持株会社でなくなつたときは、
遅滞なく、その旨を内閣総理大臣に届け出なければならない。当該措置によることなく銀行を子会社とする
持株会社でなくなつたときも、同様とする（届出を受ける権限を行う行政機関に対して負う。）。 -/
@[provision "52_17/4", term "特定持株会社は、前項の規定による措置により銀行を子会社とする持株会社でなくなつたときは、遅滞なく、その旨を内閣総理大臣に届け出なければならない。当該措置によることなく銀行を子会社とする持株会社でなくなつたときも、同様とする"
    en "when a specified holding company has ceased to be a holding company with a bank as its subsidiary, through the measures under the preceding paragraph or otherwise, it must notify the Prime Minister to that effect without delay"]
def «持株会社でなくなつた旨の届出義務» («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実»)
    («特定持株会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«特定持株会社» «取引等の前» w «特定持株会社» «取引等» ∧
      (w.«銀行を子会社とする持株会社でなくなつた日» «取引等»).isSome then
    some { obligor := .person «特定持株会社»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の十七第四項の届出の受理の権限»
             «特定持株会社»)
           deadline := .withoutDelay }
  else none

/-- 第四項: 届出義務が遅滞なく果たされた（義務が生じない場合を含む。）。 -/
@[provision "52_17/4", term "遅滞なく、その旨を内閣総理大臣に届け出"
    en "notified the Prime Minister to that effect without delay"]
def «持株会社でなくなつた旨の届出義務を果たした» («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実»)
    («特定持株会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  ∀ d ∈ («持株会社でなくなつた旨の届出義務» «取引等の前» w «特定持株会社» «取引等»).toList,
    ∃ f ∈ (w.«持株会社でなくなつた旨を届け出た日» «取引等»).toList,
      d.deadline.metBy f (w.«持株会社でなくなつた旨を遅滞なく届け出た» «取引等») = true

instance («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») : Decidable («持株会社でなくなつた旨の届出義務を果たした» «取引等の前» w p t) := by
  unfold «持株会社でなくなつた旨の届出義務を果たした»; infer_instance

/-! ## 第五項 措置命令 -/

/-- 第五項: 第一項の認可を受けずに同項各号に掲げる取引若しくは行為により銀行を子会社とする持株会社に
なつた会社、又は銀行を子会社とする持株会社として（第一項の認可を受けずに）設立された会社。 -/
@[provision "52_17/5", term "第一項の認可を受けずに同項各号に掲げる取引若しくは行為により銀行を子会社とする持株会社になつた会社若しくは銀行を子会社とする持株会社として設立された会社"
    en "a company that has become a holding company with a bank as its subsidiary through a transaction or act listed in the items of paragraph (1) without the authorization under that paragraph, or a company incorporated as such a holding company"]
def «認可を受けずに銀行を子会社とする持株会社になつた会社» («取引等の前» : «持株会社の事実»)
    (w : «第五十二条の十七の事実») («会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  («各号の取引等により銀行を子会社とする持株会社になろうとする会社» «取引等の前» w «会社» «取引等» ∨
    «銀行を子会社とする持株会社の設立» w «会社» «取引等») ∧
  ¬ ∃ f ∈ (w.«第一項の認可を受けた日» «取引等»).toList, f ≤ w.«取引等をし又は事由の生じた日» «取引等»

instance («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») :
    Decidable («認可を受けずに銀行を子会社とする持株会社になつた会社» «取引等の前» w p t) := by
  unfold «認可を受けずに銀行を子会社とする持株会社になつた会社»; infer_instance

/-- 第五項: 第三項ただし書の認可を受けることなく、猶予期限日後（基準日において）も銀行を子会社とする
持株会社である会社（特定持株会社）。 -/
@[provision "52_17/5", term "第三項ただし書の認可を受けることなく猶予期限日後も銀行を子会社とする持株会社である会社"
    en "a company that remains a holding company with a bank as its subsidiary after the grace deadline without the authorization under the proviso to paragraph (3)"]
def «猶予期限日後も銀行を子会社とする持株会社である会社» («基準日» : Date) («取引等の前» : «持株会社の事実»)
    (w : «第五十二条の十七の事実») («会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  «特定持株会社» «取引等の前» w «会社» «取引等» ∧ ¬ «第三項ただし書の認可を受けた» w «会社» ∧
  «猶予期限日» w «取引等» < «基準日» ∧
  ¬ ∃ d ∈ (w.«銀行を子会社とする持株会社でなくなつた日» «取引等»).toList, d ≤ «基準日»

instance («基準日» : Date) («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») :
    Decidable («猶予期限日後も銀行を子会社とする持株会社である会社» «基準日» «取引等の前» w p t) := by
  unfold «猶予期限日後も銀行を子会社とする持株会社である会社»; infer_instance

/-- 第五項: 内閣総理大臣は、第一項の認可を受けずに同項各号に掲げる取引若しくは行為により銀行を子会社
とする持株会社になつた会社若しくは銀行を子会社とする持株会社として設立された会社又は第三項ただし書の
認可を受けることなく猶予期限日後も銀行を子会社とする持株会社である会社に対し、銀行を子会社とする
持株会社でなくなるよう、所要の措置を講ずることを命ずることができる（基準日において）。 -/
@[provision "52_17/5", term "内閣総理大臣は、第一項の認可を受けずに同項各号に掲げる取引若しくは行為により銀行を子会社とする持株会社になつた会社若しくは銀行を子会社とする持株会社として設立された会社又は第三項ただし書の認可を受けることなく猶予期限日後も銀行を子会社とする持株会社である会社に対し、銀行を子会社とする持株会社でなくなるよう、所要の措置を講ずることを命ずることができる"
    en "the Prime Minister may order such a company to take the necessary measures to cease to be a holding company with a bank as its subsidiary"]
def «持株会社でなくなるよう措置を講ずることを命ずることができる» («基準日» : Date) («取引等の前» : «持株会社の事実»)
    (w : «第五十二条の十七の事実») («会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  («認可を受けずに銀行を子会社とする持株会社になつた会社» «取引等の前» w «会社» «取引等» ∧
    w.«取引等をし又は事由の生じた日» «取引等» ≤ «基準日») ∨
  «猶予期限日後も銀行を子会社とする持株会社である会社» «基準日» «取引等の前» w «会社» «取引等»

instance («基準日» : Date) («取引等の前» : «持株会社の事実») (w : «第五十二条の十七の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») :
    Decidable («持株会社でなくなるよう措置を講ずることを命ずることができる» «基準日» «取引等の前» w p t) := by
  unfold «持株会社でなくなるよう措置を講ずることを命ずることができる»; infer_instance

/-- 第五項: 措置を命ずる行政機関（第五十九条により、命令の権限を行う行政機関）。 -/
@[provision "52_17/5", term "内閣総理大臣"
    en "the Prime Minister (the organ exercising the power under Article 59)"]
def «措置を命ずる行政機関» (w : «第五十二条の十七の事実») («会社» : Ref «民法».«人») :
    Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の十七第五項の命令の権限» «会社»

end «銀行法»
