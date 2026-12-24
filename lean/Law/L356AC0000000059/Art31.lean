import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art30

/-! # 銀行法 第三十一条（合併等の認可の基準）

第一項（前条の認可の申請があつたときの内閣総理大臣の審査義務と第一号〜第三号の基準）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 前条の認可の申請は、同じ者が繰り返しうる一の行為として実体（`«第三十一条の合併等の認可の申請»`）とし、
  申請をした者（人）、申請に係る合併等、内閣総理大臣にしたか、各号の判断、審査したかをその申請の事実とする
  （旧符号化は申請者と合併等の記録を一の審査の記録に持つていた。）。
* 「合併等」は前条第一項の合併（実体 `«合併»`）、同条第二項の認可を要する会社分割、同条第三項の認可を要する
  事業の全部又は一部の譲渡又は譲受け（実体 `«銀行法施行令».«会社分割等»`）とし、申請に係る合併等はその実体を
  持つ `«第三十一条の合併等の事実»` とする。会社分割か事業の譲渡又は譲受けかは前条の `«会社分割等の別»` による
  （旧符号化は三つの別を構成子で区別していた。）。会社分割が事業の全部を承継させるものか一部を承継させるものかは
  前条の事実にないので、本条でその会社分割等の事実として問う。
* 第一号括弧書の「銀行等」（銀行及び長期信用銀行。以下同じ。）を定義する。長期信用銀行は第十六条の二の
  `«長期信用銀行»`（長期信用銀行法第二条のプレースホルダー）をその人について呼ぶ。第四条第五項の
  `«銀行等»`（第三項の銀行等）とは範囲が異なるので別の名前とする。
* 第一号の審査の対象となる地域（会社分割により事業の一部を承継させ若しくは承継する場合又は事業の一部の
  譲渡若しくは譲受けに係る場合は、当該一部の事業が行われている地域に限る。）は値として計算する。
* 第一号「適当」、第二号「金融秩序を乱すおそれ」、第三号「見込みが確実」は内閣総理大臣の判断
  （`status "open"`）の入力とする。審査には期限の定めがないので `Deadline.continuing` とする。審査は前条の
  認可の権限の行使の一部であり、義務を負うのは第五十九条によりその認可の権限（合併は前条第一項、会社分割は
  第二項、事業の譲渡又は譲受けは第三項）を行う行政機関で、申請をした者に対して負う。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 銀行等 -/

/-- 第一項第一号括弧書: 「銀行等」とは、銀行及び長期信用銀行（長期信用銀行法第二条）をいう（第五十二条の
六十の二を除き、以下同じ。）。 -/
@[provision "31/1/1", term "銀行等（銀行及び長期信用銀行をいう。第五十二条の六十の二を除き、以下同じ。）" en "banks, etc. (meaning banks and long-term credit banks; the same applies hereinafter except in Article 52-60-2)"]
def «第三十一条の銀行等» (w : «第十六条の二の事実») (p : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» p ∨ «長期信用銀行» w p

instance (w : «第十六条の二の事実») (p : Ref «民法».«人») : Decidable («第三十一条の銀行等» w p) := by
  unfold «第三十一条の銀行等»; infer_instance

/-! ## 事実 -/

/-- 第一項第一号: 前条の規定による合併、又は会社分割若しくは事業の全部若しくは一部の譲渡若しくは譲受け
（会社分割か事業の譲渡又は譲受けかは前条の `«会社分割等の別»` による。）。 -/
@[provision "31/1/1", term "合併、会社分割、事業の全部又は一部の譲渡又は譲受け" en "merger, company split, or transfer or acquisition of all or part of a business"]
inductive «第三十一条の合併等の事実» where
  /-- 前条第一項の合併。 -/
  | «合併» (x : Ref «合併»)
  /-- 前条第二項の会社分割又は同条第三項の事業の全部又は一部の譲渡又は譲受け。 -/
  | «会社分割等» (x : Ref «銀行法施行令».«会社分割等»)
  deriving Repr, DecidableEq
attribute [provision "31/1/1", term "合併" context "前条の規定による合併、" en "merger"] «銀行法».«第三十一条の合併等の事実».«合併»
attribute [provision "31/1/1", term "会社分割、事業の全部又は一部の譲渡又は譲受け" en "company split, or transfer or acquisition of all or part of a business"] «銀行法».«第三十一条の合併等の事実».«会社分割等»

/-- 前条の一の認可の申請。 -/
@[provision "31/1", term "前条の認可の申請" context "前条の認可の申請があつたときは" en "application for the authorization under the preceding Article", entity]
structure «第三十一条の合併等の認可の申請» where
  deriving Repr, DecidableEq

/-- 第一項: 前条の認可の申請と審査に関する事実（申請ごと）。合併等の事実は前条の、長期信用銀行であるか及び
権限の委任は第十六条の二・第五十九条の事実による。 -/
@[provision "31/1", situation]
structure «第三十一条の合併等の認可の審査の事実»
    extends «第三十条第一項の合併の事実», «第三十条の会社分割等の事実», «第十六条の二の事実» where
  /-- 認可の申請に係る合併等。 -/
  «第三十一条_認可の申請に係る合併等» : Ref «第三十一条の合併等の認可の申請» → «第三十一条の合併等の事実»
  /-- 前条の認可の申請をした者。 -/
  «第三十一条_前条の認可の申請をした者» : Ref «第三十一条の合併等の認可の申請» → Ref «民法».«人»
  /-- 前条の認可の申請を内閣総理大臣にしたか。 -/
  «第三十一条_前条の認可の申請を内閣総理大臣にした» : Ref «第三十一条の合併等の認可の申請» → Bool
  /-- 第一号括弧書: 会社分割により承継させ又は承継する事業が全部か一部か（会社分割である場合に限つて問う。）。 -/
  «第三十一条_会社分割により承継させ又は承継する事業の範囲» :
    Ref «銀行法施行令».«会社分割等» → «第三十条の譲渡される事業の範囲»
  /-- 第一号: 合併等が、当事者である銀行等又は信用金庫等が業務を行つている地域（一部の事業に係る場合は
  当該一部の事業が行われている地域に限る。）における資金の円滑な需給及び利用者の利便に照らして、適当な
  ものであるか。 -/
  «合併等が地域における資金の円滑な需給及び利用者の利便に照らして適当なものである» :
    Ref «第三十一条の合併等の認可の申請» → Bool
  /-- 第二号: 合併等が金融機関相互間の適正な競争関係を阻害する等金融秩序を乱すおそれがあるか。 -/
  «合併等が金融機関相互間の適正な競争関係を阻害する等金融秩序を乱すおそれがある» :
    Ref «第三十一条の合併等の認可の申請» → Bool
  /-- 第三号: 認可の申請をした銀行又は合併により設立される銀行が、合併等の後に、その業務を的確、公正
  かつ効率的に遂行する見込みが確実であるか。 -/
  «合併等の後に業務を的確公正かつ効率的に遂行する見込みが確実である» :
    Ref «第三十一条の合併等の認可の申請» → Bool
  /-- 第一項: 内閣総理大臣が各号の基準に適合するかどうかを審査したか。 -/
  «第三十一条第一項の基準に適合するかどうかを審査した» : Ref «第三十一条の合併等の認可の申請» → Bool
attribute [provision "31/1/1", term "前条の規定による合併、会社分割、事業の全部又は一部の譲渡又は譲受け" en "the merger, company split, or transfer or acquisition of all or part of a business under the preceding Article (that the application concerns)"] «銀行法».«第三十一条の合併等の認可の審査の事実».«第三十一条_認可の申請に係る合併等»
attribute [provision "31/1/3", term "前条の認可の申請をした" en "(the one who) applied for the authorization under the preceding Article"] «銀行法».«第三十一条の合併等の認可の審査の事実».«第三十一条_前条の認可の申請をした者»
attribute [provision "31/1", term "前条の認可の申請があつた" en "an application for the authorization under the preceding Article has been filed"] «銀行法».«第三十一条の合併等の認可の審査の事実».«第三十一条_前条の認可の申請を内閣総理大臣にした»
attribute [provision "31/1/1", term "会社分割により事業の一部を承継させ、若しくは承継する" en "a company split has a part of a business succeeded to, or succeeds to it (whether the whole or a part)"] «銀行法».«第三十一条の合併等の認可の審査の事実».«第三十一条_会社分割により承継させ又は承継する事業の範囲»
attribute [provision "31/1/1", term "資金の円滑な需給及び利用者の利便に照らして、適当なもの" en "appropriate in light of the smooth supply and demand of funds and users' convenience" status "open"] «銀行法».«第三十一条の合併等の認可の審査の事実».«合併等が地域における資金の円滑な需給及び利用者の利便に照らして適当なものである»
attribute [provision "31/1/2", term "金融機関相互間の適正な競争関係を阻害する等金融秩序を乱すおそれ" en "risk of disturbing the financial order, such as by impeding appropriate competition among financial institutions" status "open"] «銀行法».«第三十一条の合併等の認可の審査の事実».«合併等が金融機関相互間の適正な競争関係を阻害する等金融秩序を乱すおそれがある»
attribute [provision "31/1/3", term "合併等の後に、その業務を的確、公正かつ効率的に遂行する見込みが確実" en "certain prospect of performing its business properly, fairly and efficiently after the merger, etc." status "open"] «銀行法».«第三十一条の合併等の認可の審査の事実».«合併等の後に業務を的確公正かつ効率的に遂行する見込みが確実である»
attribute [provision "31/1", term "次に掲げる基準に適合するかどうかを審査し" actor "内閣総理大臣" en "examine whether the following standards are met"] «銀行法».«第三十一条の合併等の認可の審査の事実».«第三十一条第一項の基準に適合するかどうかを審査した»

/-! ## 合併等 -/

/-- 第一項第一号: 「合併等」とは、前条の規定による合併、会社分割、事業の全部又は一部の譲渡又は譲受け
（それぞれ前条の認可を要するもの）をいう（この条において）。 -/
@[provision "31/1/1", term "前条の規定による合併、会社分割、事業の全部又は一部の譲渡又は譲受け（以下この条において「合併等」という" en "merger, company split, or transfer or acquisition of all or part of a business under the preceding Article (\"merger, etc.\" in this Article)"]
def «第三十一条の合併等» (w : «第三十一条の合併等の認可の審査の事実») (m : «第三十一条の合併等の事実») : Prop :=
  match m with
  | .«合併» x => «第三十条第一項の合併» w.«to第三十条第一項の合併の事実» x
  | .«会社分割等» x =>
    «第三十条第二項の認可を要する会社分割» w.«to第三十条の会社分割等の事実» x ∨
    «第三十条第三項の認可を要する事業の譲渡又は譲受け» w.«to第三十条の会社分割等の事実» x

instance (w : «第三十一条の合併等の認可の審査の事実») (m : «第三十一条の合併等の事実») :
    Decidable («第三十一条の合併等» w m) := by
  unfold «第三十一条の合併等»; split <;> infer_instance

/-- 第一項第一号: 資金の需給及び利用者の利便を判断する地域の範囲。 -/
@[provision "31/1/1", term "当該合併等の当事者である銀行等（銀行及び長期信用銀行をいう。第五十二条の六十の二を除き、以下同じ。）又は信用金庫等が業務を行つている地域（会社分割により事業の一部を承継させ、若しくは承継する場合又は事業の一部の譲渡若しくは譲受けに係る場合にあつては、当該一部の事業が行われている地域に限る。）" en "the area where the banks, etc. or shinkin banks, etc. that are parties operate (limited to the area of the part of the business in the cases stated)"]
inductive «第三十一条第一項第一号の地域の範囲» where
  /-- 当事者である銀行等又は信用金庫等が業務を行つている地域。 -/
  | «当事者が業務を行つている地域»
  /-- 当該一部の事業が行われている地域に限る。 -/
  | «当該一部の事業が行われている地域»
  deriving Repr, DecidableEq
attribute [provision "31/1/1", term "当該合併等の当事者である銀行等（銀行及び長期信用銀行をいう。第五十二条の六十の二を除き、以下同じ。）又は信用金庫等が業務を行つている地域" en "the area where the banks, etc. or shinkin banks, etc. that are parties to the merger, etc. operate"] «銀行法».«第三十一条第一項第一号の地域の範囲».«当事者が業務を行つている地域»
attribute [provision "31/1/1", term "当該一部の事業が行われている地域" en "the area where that part of the business is carried on"] «銀行法».«第三十一条第一項第一号の地域の範囲».«当該一部の事業が行われている地域»

/-- 第一項第一号括弧書: 会社分割により事業の一部を承継させ、若しくは承継する場合又は事業の一部の譲渡
若しくは譲受けに係る場合にあつては、当該一部の事業が行われている地域に限る。それ以外は当事者である
銀行等又は信用金庫等が業務を行つている地域。 -/
@[provision "31/1/1", term "会社分割により事業の一部を承継させ、若しくは承継する場合又は事業の一部の譲渡若しくは譲受けに係る場合にあつては、当該一部の事業が行われている地域に限る" en "in the case of a company split having a part of a business succeeded to or succeeding to it, or a transfer or acquisition of a part of a business, limited to the area where that part of the business is carried on"]
def «第三十一条第一項第一号の審査の対象となる地域» (w : «第三十一条の合併等の認可の審査の事実»)
    (m : «第三十一条の合併等の事実») : «第三十一条第一項第一号の地域の範囲» :=
  match m with
  | .«合併» _ => .«当事者が業務を行つている地域»
  | .«会社分割等» x =>
    if w.«会社分割等の別» x = .«会社分割» then
      if w.«第三十一条_会社分割により承継させ又は承継する事業の範囲» x = .«一部» then
        .«当該一部の事業が行われている地域»
      else .«当事者が業務を行つている地域»
    else if w.«譲渡又は譲受けの対象となる事業の範囲» x = .«一部» then .«当該一部の事業が行われている地域»
    else .«当事者が業務を行つている地域»

/-! ## 第一項 審査 -/

/-- 第一項: 前条の認可の申請があつた（合併等について申請者が内閣総理大臣に申請した。）。 -/
@[provision "31/1", term "前条の認可の申請があつたときは" en "when an application for the authorization under the preceding Article has been filed"]
def «第三十一条第一項の前条の認可の申請があつた» (w : «第三十一条の合併等の認可の審査の事実»)
    («申請» : Ref «第三十一条の合併等の認可の申請») : Prop :=
  «第三十一条の合併等» w (w.«第三十一条_認可の申請に係る合併等» «申請») ∧
    w.«第三十一条_前条の認可の申請を内閣総理大臣にした» «申請» = true

instance (w : «第三十一条の合併等の認可の審査の事実») (x : Ref «第三十一条の合併等の認可の申請») :
    Decidable («第三十一条第一項の前条の認可の申請があつた» w x) := by
  unfold «第三十一条第一項の前条の認可の申請があつた»; infer_instance

/-- 第一項第一号: 合併等が、当該合併等の当事者である銀行等又は信用金庫等が業務を行つている地域（第一号の
審査の対象となる地域）における資金の円滑な需給及び利用者の利便に照らして、適当なものであること。 -/
@[provision "31/1/1", term "前条の規定による合併、会社分割、事業の全部又は一部の譲渡又は譲受け（以下この条において「合併等」という。）が、当該合併等の当事者である銀行等（銀行及び長期信用銀行をいう。第五十二条の六十の二を除き、以下同じ。）又は信用金庫等が業務を行つている地域（会社分割により事業の一部を承継させ、若しくは承継する場合又は事業の一部の譲渡若しくは譲受けに係る場合にあつては、当該一部の事業が行われている地域に限る。）における資金の円滑な需給及び利用者の利便に照らして、適当なものであること" en "the merger, etc. is appropriate in light of the smooth supply and demand of funds and users' convenience in the area where the parties operate"]
def «第三十一条第一項第一号の基準» (w : «第三十一条の合併等の認可の審査の事実»)
    («申請» : Ref «第三十一条の合併等の認可の申請») : Prop :=
  w.«合併等が地域における資金の円滑な需給及び利用者の利便に照らして適当なものである» «申請» = true

instance (w : «第三十一条の合併等の認可の審査の事実») (x : Ref «第三十一条の合併等の認可の申請») :
    Decidable («第三十一条第一項第一号の基準» w x) := by
  unfold «第三十一条第一項第一号の基準»; infer_instance

/-- 第一項第二号: 合併等が金融機関相互間の適正な競争関係を阻害する等金融秩序を乱すおそれがないもので
あること。 -/
@[provision "31/1/2", term "合併等が金融機関相互間の適正な競争関係を阻害する等金融秩序を乱すおそれがないものであること"
    en "the merger, etc. is not likely to disturb the financial order, such as by impeding appropriate competition among financial institutions"]
def «第三十一条第一項第二号の基準» (w : «第三十一条の合併等の認可の審査の事実»)
    («申請» : Ref «第三十一条の合併等の認可の申請») : Prop :=
  ¬ w.«合併等が金融機関相互間の適正な競争関係を阻害する等金融秩序を乱すおそれがある» «申請» = true

instance (w : «第三十一条の合併等の認可の審査の事実») (x : Ref «第三十一条の合併等の認可の申請») :
    Decidable («第三十一条第一項第二号の基準» w x) := by
  unfold «第三十一条第一項第二号の基準»; infer_instance

/-- 第一項第三号: 見込みを審査する銀行がある。合併にあつては合併後存続し又は合併により設立される銀行
（前条第一項の合併の判断と同じく、合併後存続し又は合併により設立される会社が銀行であること。）、その他の
合併等にあつては前条の認可の申請をした者が銀行であること。 -/
@[provision "31/1/3", term "前条の認可の申請をした銀行又は合併により設立される銀行" en "the bank that applied for the authorization under the preceding Article or the bank incorporated through the merger"]
def «第三十一条第一項第三号の審査の対象となる銀行がある» (w : «第三十一条の合併等の認可の審査の事実»)
    («申請» : Ref «第三十一条の合併等の認可の申請») : Prop :=
  match w.«第三十一条_認可の申請に係る合併等» «申請» with
  | .«合併» y => «銀行» w.«to銀行の事実» (w.«合併後存続し又は合併により設立される会社» y)
  | .«会社分割等» _ => «銀行» w.«to銀行の事実» (w.«第三十一条_前条の認可の申請をした者» «申請»)

instance (w : «第三十一条の合併等の認可の審査の事実») (x : Ref «第三十一条の合併等の認可の申請») :
    Decidable («第三十一条第一項第三号の審査の対象となる銀行がある» w x) := by
  unfold «第三十一条第一項第三号の審査の対象となる銀行がある»; split <;> infer_instance

/-- 第一項第三号: 前条の認可の申請をした銀行又は合併により設立される銀行が、合併等の後に、その業務を
的確、公正かつ効率的に遂行する見込みが確実であること。 -/
@[provision "31/1/3", term "前条の認可の申請をした銀行又は合併により設立される銀行が、合併等の後に、その業務を的確、公正かつ効率的に遂行する見込みが確実であること" en "the bank that applied or the bank incorporated through the merger is certain to perform its business properly, fairly and efficiently after the merger, etc."]
def «第三十一条第一項第三号の基準» (w : «第三十一条の合併等の認可の審査の事実»)
    («申請» : Ref «第三十一条の合併等の認可の申請») : Prop :=
  «第三十一条第一項第三号の審査の対象となる銀行がある» w «申請» ∧
  w.«合併等の後に業務を的確公正かつ効率的に遂行する見込みが確実である» «申請» = true

instance (w : «第三十一条の合併等の認可の審査の事実») (x : Ref «第三十一条の合併等の認可の申請») :
    Decidable («第三十一条第一項第三号の基準» w x) := by
  unfold «第三十一条第一項第三号の基準»; infer_instance

/-- 第一項: 合併等が次に掲げる基準（第一号〜第三号）のすべてに適合する。 -/
@[provision "31/1", term "次に掲げる基準に適合する" en "meets the following standards"]
def «第三十一条第一項の基準に適合する» (w : «第三十一条の合併等の認可の審査の事実»)
    («申請» : Ref «第三十一条の合併等の認可の申請») : Prop :=
  «第三十一条第一項第一号の基準» w «申請» ∧ «第三十一条第一項第二号の基準» w «申請» ∧
    «第三十一条第一項第三号の基準» w «申請»

instance (w : «第三十一条の合併等の認可の審査の事実») (x : Ref «第三十一条の合併等の認可の申請») :
    Decidable («第三十一条第一項の基準に適合する» w x) := by
  unfold «第三十一条第一項の基準に適合する»; infer_instance

/-- 第一項: 審査は前条の認可の権限の行使の一部である。申請に係る合併等の認可の権限（合併は前条第一項、
会社分割は第二項、事業の譲渡又は譲受けは第三項）。 -/
@[provision "31/1", term "前条の認可" context "前条の認可の申請があつたときは" en "the authorization under the preceding Article (the power under its paragraph that the application concerns)"]
def «第三十一条_審査に係る認可の権限» (w : «第三十一条の合併等の認可の審査の事実»)
    («申請» : Ref «第三十一条の合併等の認可の申請») : Ref «権限» :=
  match w.«第三十一条_認可の申請に係る合併等» «申請» with
  | .«合併» _ => «第三十条第一項の認可の権限»
  | .«会社分割等» x =>
    if w.«会社分割等の別» x = .«会社分割» then «第三十条第二項の認可の権限» else «第三十条第三項の認可の権限»

/-- 第一項: 内閣総理大臣は、前条の認可の申請があつたときは、次に掲げる基準に適合するかどうかを審査
しなければならない（期限の定めはない。）。義務を負うのは第五十九条によりその認可の権限を行う行政機関で、
申請をした者に対して負う。 -/
@[provision "31/1", term "内閣総理大臣は、前条の認可の申請があつたときは、次に掲げる基準に適合するかどうかを審査しなければならない" en "the Prime Minister, when an application for the authorization under the preceding Article has been filed, must examine whether the following standards are met"]
def «第三十一条第一項の審査義務» (w : «第三十一条の合併等の認可の審査の事実»)
    («申請» : Ref «第三十一条の合併等の認可の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十一条第一項の前条の認可の申請があつた» w «申請» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» («第三十一条_審査に係る認可の権限» w «申請»)
             (w.«第三十一条_前条の認可の申請をした者» «申請»))
           owedTo := .person (w.«第三十一条_前条の認可の申請をした者» «申請»)
           deadline := .continuing }
  else none

/-- 第一項: 審査義務が果たされた。 -/
@[provision "31/1"]
def «第三十一条第一項の審査義務を満たす» (w : «第三十一条の合併等の認可の審査の事実»)
    («申請» : Ref «第三十一条の合併等の認可の申請») : Prop :=
  ∀ _d ∈ («第三十一条第一項の審査義務» w «申請»).toList,
    w.«第三十一条第一項の基準に適合するかどうかを審査した» «申請» = true

instance (w : «第三十一条の合併等の認可の審査の事実») (x : Ref «第三十一条の合併等の認可の申請») :
    Decidable («第三十一条第一項の審査義務を満たす» w x) := by
  unfold «第三十一条第一項の審査義務を満たす»; infer_instance

end «銀行法»
