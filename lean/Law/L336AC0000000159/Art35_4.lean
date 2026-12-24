import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art18_3
import Law.L336AC0000000159.Art12
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第三十五条の四（指定） — 供託委託契約の受託者の指定の申請、申請書の記載事項と添付書類

第三章の三（指定受託機関）の共通の事実と定義を置く。後続の第三十五条の五〜第三十五条の十五は次の状況を拡張し、
同じ事実を二度問わないこと。

関係による符号化（`Horei.Relation`）:
* 事業は実体（`«第三十五条の四の事業»`）であり、その事業において受託し、又は受託しようとする契約（第十八条の三の
  実体 `«第十八条の三».«第十八条の三の供託委託契約»`）はその事業の事実、ある者が営もうとする事業はその者の事実
  とする（`«第三十五条の四の受託事業の事実»`。第十八条の三の `«第十八条の三の事実»` を拡張する。）。
  `«受託事業»`（第一項の定義「前受金保全措置としての供託委託契約に係る受託の事業」）は事業についての述語である。
* 指定の申請は実体（`«第三十五条の四の指定の申請»`）であり、ある者が提出した申請、提出先、申請書に記載した
  事項（第二項各号）と添付書類はその者・その申請の事実とする（`«第三十五条の四の指定の申請の事実»`）。
  参照符号化の記録 `«受託事業の内容»`・`«受託事業の指定の申請»`・`«受託機関»`（申請者を `«民法».«人»` として持つ
  `party` の記録）は廃し、申請者（`Ref «民法».«人»`）とその人・事業・申請の事実になつた。両者を合わせた状況が
  `«第三十五条の四の事実»` である。
* 指定を受けた日は第十八条の三の人の事実 `«第十八条の三_経済産業大臣の指定を受けた日»` で問い（同条の
  `«経済産業大臣の指定する者»`）、本条では問わない（参照符号化の `«受託機関».«指定»` の記録に当たる。）。
* 「経済産業大臣」: 指定は経済産業大臣の権限であり（第十八条の三第四項）、第四十八条第一項により政令で地方支分部局の
  長に行わせることがある。申請書の提出・添付の義務は、その権限（`«第三十五条の四の指定の権限»`。第十八条の三が
  移行済みで置いていないので本条で置く。）を行使する行政機関（第四十八条の `«第四十八条_行使者»`）に対して負い、
  その行政機関に提出したことで満たされる（参照符号化は申請書を提出した日だけを問い、提出先を問うていなかつた。提出した日はどの規定も用いないので問わない。）。

第十八条の三との関係:
* 第一項の「前受金保全措置としての供託委託契約」は、第十八条の三第三項が「前受金保全措置として
  締結する前受業務保証金供託委託契約」の内容を定めたもの（`«第十八条の三».«前受業務保証金供託委託契約»`）
  である。受託事業は、受託する契約がいずれもその内容のものである事業（受託する契約のない事業は受託事業では
  ない。）。受託者が第十八条の三第四項の受託者となることができる者であること（`«第十八条の三».«有効な供託委託
  契約»`）は求めない。経済産業大臣の指定する者は本条の指定によつてはじめて受託者となることができるので、指定の
  申請者の営もうとする事業の判断にそれを求めると循環するからである。
* 第一項の「指定」は第十八条の三第四項の「経済産業大臣の指定する者」の指定である。
* 第十一条第一項第二号の新たな指定（指定商品の指定）とその申請（第十二条第一項の許可の申請）は、本条の指定
  （受託者としての経済産業大臣の指定）とその申請とは別の処分・別の申請（別の実体）である。参照符号化の
  `lint: allow duplicate-field 35_4/1`（第十一条・第十二条の欄との区別）は、申請が別の実体になつたので削除した。
* 「経済産業省令で定める書類」（第三項）、「経済産業省令で定めるもの」（第四項）は割賦販売法
  施行規則への委任事項であり、`status "delegated"` の定義とする。

読み方:
* 第一項の括弧書（前条において準用する場合を含む。）は「第十八条の三第四項」を限定する。
* 第二項・第三項の提出・添付の義務には期限の定めがないので、指定を受けようとする間継続する
  義務（`.continuing`）とし、その履行は申請書を提出したこと及び記載事項・添付書類がそろつて
  いることで判断する（銀行法第五十二条の三十七と同じ扱い）。第三項の義務は、指定を受けようとする者が提出した
  申請ごとに生ずる。
* 第四項: 定款が電磁的記録で作られているときは、書面の定款に代えて経済産業省令で定める電磁的
  記録を添付したことで第三項の定款の添付を満たす。「電磁的記録」は第十二条第三項の定義（「以下同じ。」）
  による。定款が作られている記録は `«第十二条».«記録»`、その方式は同条の `«記録の事実»` で問い、定款の添付の方法は
  同条の `«第十二条».«定款の添付»`（書面、書面に代えて添付した電磁的記録、添付しなかつた）とする（参照符号化の
  添付書類の一覧の「定款」と、電磁的記録を添付したかの真偽値に当たる。）。添付した電磁的記録が経済産業省令で
  定めるものであるかは、その記録の事実（第十二条の `«経済産業省令で定めるものである»`）として問う。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 実体と事実 -/

/-- 第一項: 一の事業（受託事業であるかは `«受託事業»` で判断する。）。 -/
@[provision "35_4/1", term "事業" context "受託の事業" en "business", entity]
structure «第三十五条の四の事業» where
  deriving Repr, DecidableEq

/-- 第二項: 指定を受けようとする者が経済産業大臣に提出する一の申請（申請書）。 -/
@[provision "35_4/2", term "申請書" en "application", entity]
structure «第三十五条の四の指定の申請» where
  deriving Repr, DecidableEq

/-- 第二項各号: 申請書に記載すべき事項。 -/
@[provision "35_4/2", term "次の事項" en "the following matters"]
inductive «第三十五条の四第二項の記載事項» where
  /-- 第一号: 商号。 -/
  | «商号»
  /-- 第二号: 本店その他の営業所の名称及び所在地。 -/
  | «本店その他の営業所の名称及び所在地»
  /-- 第三号: 資本金の額及び役員の氏名。 -/
  | «資本金の額及び役員の氏名»
  deriving Repr, DecidableEq
attribute [provision "35_4/2/1", term "商号" en "trade name"] «割賦販売法».«第三十五条の四第二項の記載事項».«商号»
attribute [provision "35_4/2/2", term "本店その他の営業所の名称及び所在地" en "names and locations of the head office and other business offices"] «割賦販売法».«第三十五条の四第二項の記載事項».«本店その他の営業所の名称及び所在地»
attribute [provision "35_4/2/3", term "資本金の額及び役員の氏名" en "amount of stated capital and names of the officers"] «割賦販売法».«第三十五条の四第二項の記載事項».«資本金の額及び役員の氏名»

/-- 第三項: 申請書に添付すべき書類のうち、本条が名を挙げるもの（定款は第四項により電磁的記録に代えることが
できるので、定款の添付の方法として別に問う。）。 -/
@[provision "35_4/3", term "業務方法書、事業計画書、前受業務保証金供託委託契約約款" en "a statement of business methods, a business plan and the advance-receipt business security deposit entrustment contract terms"]
inductive «第三十五条の四第三項の添付書類» where
  /-- 業務方法書。 -/
  | «業務方法書»
  /-- 事業計画書。 -/
  | «事業計画書»
  /-- 前受業務保証金供託委託契約約款。 -/
  | «前受業務保証金供託委託契約約款»
  deriving Repr, DecidableEq
attribute [provision "35_4/3", term "業務方法書" en "statement of business methods"] «割賦販売法».«第三十五条の四第三項の添付書類».«業務方法書»
attribute [provision "35_4/3", term "事業計画書" en "business plan"] «割賦販売法».«第三十五条の四第三項の添付書類».«事業計画書»
attribute [provision "35_4/3", term "前受業務保証金供託委託契約約款" en "advance-receipt business security deposit entrustment contract terms"] «割賦販売法».«第三十五条の四第三項の添付書類».«前受業務保証金供託委託契約約款»

/-- 第一項の判断に必要な、事業とその事業において受託する契約、ある者が営もうとする事業に関する事実（事業ごと、
人ごと）。受託する契約が前受業務保証金供託委託契約であるかは第十八条の三の事実で判断する。 -/
@[provision "35_4/1", situation]
structure «第三十五条の四の受託事業の事実» extends «第十八条の三».«第十八条の三の事実» where
  /-- 第一項: その事業において受託し、又は受託しようとする契約（前受業務保証金供託委託契約約款による契約）。 -/
  «第三十五条の四_事業において受託する契約» :
    Ref «第三十五条の四の事業» → List (Ref «第十八条の三».«第十八条の三の供託委託契約»)
  /-- 第一項: その者が営もうとする事業（すべて）。 -/
  «第三十五条の四_営もうとする事業» : Ref «民法».«人» → List (Ref «第三十五条の四の事業»)
attribute [provision "35_4/1", term "供託委託契約に係る受託の事業" en "the business of accepting deposit entrustment contracts in trust"] «割賦販売法».«第三十五条の四の受託事業の事実».«第三十五条の四_事業において受託する契約»
attribute [provision "35_4/1", term "営もうとする" en "intends to conduct"] «割賦販売法».«第三十五条の四の受託事業の事実».«第三十五条の四_営もうとする事業»

/-- 第二項から第四項までの判断に必要な、指定を受けようとする者とその申請（申請書と添付書類）に関する事実（人ごと、
申請ごと）。定款の記録の方式は第十二条の記録の事実、提出先の行政機関は第四十八条の権限の事実で判断する。 -/
@[provision "35_4", situation]
structure «第三十五条の四の指定の申請の事実» extends «第十二条».«記録の事実», «第四十八条の権限の事実» where
  /-- 第二項: その者が指定を受けようとするか（申請者の意思であり入力。）。 -/
  «第三十五条の四_指定を受けようとする» : Ref «民法».«人» → Bool
  /-- 第一項・第二項: その者が提出した指定の申請（すべて）。 -/
  «第三十五条の四_提出した指定の申請» : Ref «民法».«人» → List (Ref «第三十五条の四の指定の申請»)
  /-- 第二項: その申請書を提出した先の行政機関。 -/
  «第三十五条の四_申請書を提出した先» : Ref «第三十五条の四の指定の申請» → Ref «国家行政組織法».«行政機関»
  /-- 第二項各号: その申請書に記載した事項。 -/
  «第三十五条の四_申請書に記載した事項» : Ref «第三十五条の四の指定の申請» → List «第三十五条の四第二項の記載事項»
  /-- 第三項: その申請書に添付した書類（本条が名を挙げるもののうち定款以外のもの）。 -/
  «第三十五条の四_申請書に添付した書類» : Ref «第三十五条の四の指定の申請» → List «第三十五条の四第三項の添付書類»
  /-- 第三項: その申請書に、その他経済産業省令で定める書類を添付したか（委任事項）。 -/
  «第三十五条の四_経済産業省令で定める書類を添付した» : Ref «第三十五条の四の指定の申請» → Bool
  /-- 第四項: その申請に係る定款が作られている記録（電磁的記録であるかは第十二条第三項の `«電磁的記録»` で判断
  する。）。 -/
  «第三十五条の四_定款の記録» : Ref «第三十五条の四の指定の申請» → Ref «第十二条».«記録»
  /-- 第三項・第四項: その申請書への定款の添付の方法（書面、書面に代えて添付した電磁的記録、添付しなかつた）。 -/
  «第三十五条の四_定款の添付» : Ref «第三十五条の四の指定の申請» → Option «第十二条».«定款の添付»
attribute [provision "35_4/2", term "指定を受けようとする" en "seeks designation"] «割賦販売法».«第三十五条の四の指定の申請の事実».«第三十五条の四_指定を受けようとする»
attribute [provision "35_4/2", term "提出" en "submission"] «割賦販売法».«第三十五条の四の指定の申請の事実».«第三十五条の四_提出した指定の申請»
attribute [provision "35_4/2", term "経済産業大臣に提出" en "submission to the Minister of Economy, Trade and Industry"] «割賦販売法».«第三十五条の四の指定の申請の事実».«第三十五条の四_申請書を提出した先»
attribute [provision "35_4/2", term "次の事項を記載した" en "stating the following matters"] «割賦販売法».«第三十五条の四の指定の申請の事実».«第三十五条の四_申請書に記載した事項»
attribute [provision "35_4/3", term "前項の申請書には" en "to the application under the preceding paragraph"] «割賦販売法».«第三十五条の四の指定の申請の事実».«第三十五条の四_申請書に添付した書類»
attribute [provision "35_4/4", term "定款" en "articles of incorporation"] «割賦販売法».«第三十五条の四の指定の申請の事実».«第三十五条の四_定款の記録»
attribute [provision "35_4/3", term "定款" en "articles of incorporation"] «割賦販売法».«第三十五条の四の指定の申請の事実».«第三十五条の四_定款の添付»
attribute [provision "35_4/3", term "経済産業省令で定める書類" en "documents specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"] «割賦販売法».«第三十五条の四の指定の申請の事実».«第三十五条の四_経済産業省令で定める書類を添付した»

/-- 第三十五条の四の判断に必要な事実（受託事業と指定の申請）。第三章の三の後続の条はこれを拡張する。 -/
@[provision "35_4", situation]
structure «第三十五条の四の事実» extends «第三十五条の四の受託事業の事実», «第三十五条の四の指定の申請の事実»

/-- 第一項: 第十八条の三第四項（前条において準用する場合を含む。）の指定（経済産業大臣の権限。第十八条の三が置いて
いないので本条で置く。本条第二項の申請書はこの権限を行使する行政機関に提出する。）。 -/
@[provision "35_4/1", term "第十八条の三第四項（前条において準用する場合を含む。）の指定（以下この章において「指定」という" en "the designation under Article 18-3, paragraph (4) (including as applied mutatis mutandis under the preceding Article) (hereinafter referred to as \"designation\" in this Chapter)"]
def «第三十五条の四の指定の権限» : Ref «第四十八条の権限» := named% "割賦販売法第十八条の三第四項の指定"

/-! ## 第三十五条の四第一項 -/

/-- 第一項: 「受託事業」とは、前受金保全措置としての供託委託契約に係る受託の事業をいう。受託
する契約があり、そのいずれもが前受金保全措置として締結する前受業務保証金供託委託契約（第十八条の
三第三項）であるもの。 -/
@[provision "35_4/1", term "前受金保全措置としての供託委託契約に係る受託の事業（以下「受託事業」という" en "the business of accepting in trust deposit entrustment contracts as advance-receipt preservation measures (hereinafter referred to as \"trust business\")"]
def «受託事業» (w : «第三十五条の四の受託事業の事実») («事業» : Ref «第三十五条の四の事業») : Prop :=
  w.«第三十五条の四_事業において受託する契約» «事業» ≠ [] ∧
    ∀ k ∈ w.«第三十五条の四_事業において受託する契約» «事業»,
      «第十八条の三».«前受業務保証金供託委託契約» w.«to第十八条の三の事実» k

instance (w : «第三十五条の四の受託事業の事実») (e : Ref «第三十五条の四の事業») :
    Decidable («受託事業» w e) := by
  unfold «受託事業»; infer_instance

/-- 第一項: 受託事業を営もうとする者である。 -/
@[provision "35_4/1", term "前受金保全措置としての供託委託契約に係る受託の事業（以下「受託事業」という。）を営もうとする者" en "a person who intends to conduct the trust business"]
def «受託事業を営もうとする者» (w : «第三十五条の四の受託事業の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∃ e ∈ w.«第三十五条の四_営もうとする事業» «申請者», «受託事業» w e

instance (w : «第三十五条の四の受託事業の事実») (p : Ref «民法».«人») :
    Decidable («受託事業を営もうとする者» w p) := by
  unfold «受託事業を営もうとする者»; infer_instance

/-- 第二項: 申請書を経済産業大臣（指定の権限を第四十八条により行使する行政機関）に提出した。 -/
@[provision "35_4/2", term "申請書を経済産業大臣に提出" en "submitting the application to the Minister of Economy, Trade and Industry"]
def «指定の申請書を経済産業大臣に提出した» (w : «第三十五条の四の指定の申請の事実») («申請者» : Ref «民法».«人»)
    («指定の申請» : Ref «第三十五条の四の指定の申請») : Prop :=
  w.«第三十五条の四_申請書を提出した先» «指定の申請» =
    «第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十五条の四の指定の権限» «申請者»

instance (w : «第三十五条の四の指定の申請の事実») (p : Ref «民法».«人») (a : Ref «第三十五条の四の指定の申請») :
    Decidable («指定の申請書を経済産業大臣に提出した» w p a) := by
  unfold «指定の申請書を経済産業大臣に提出した»; infer_instance

/-- 第一項・第二項: 指定の申請をした（その者の申請のいずれかの申請書を経済産業大臣に提出した。）。 -/
@[provision "35_4/1", term "申請" en "application"]
def «指定を申請した» (w : «第三十五条の四の指定の申請の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«第三十五条の四_提出した指定の申請» «申請者», «指定の申請書を経済産業大臣に提出した» w «申請者» a

instance (w : «第三十五条の四の指定の申請の事実») (p : Ref «民法».«人») : Decidable («指定を申請した» w p) := by
  unfold «指定を申請した»; infer_instance

/-- 第一項: 第十八条の三第四項（前条において準用する場合を含む。）の指定（「指定」）は、
受託事業を営もうとする者の申請により行う。指定をすることができるのは、受託事業を営もうと
する者が申請をした場合に限る。 -/
@[provision "35_4/1", term "第十八条の三第四項（前条において準用する場合を含む。）の指定（以下この章において「指定」という。）は、前受金保全措置としての供託委託契約に係る受託の事業（以下「受託事業」という。）を営もうとする者の申請により行う" en "designation under Article 18-3, paragraph (4) (including as applied mutatis mutandis under the preceding Article) (hereinafter referred to as \"designation\" in this Chapter) is made upon application by a person who intends to conduct the business of accepting in trust deposit entrustment contracts as advance-receipt preservation measures (hereinafter referred to as \"trust business\")"]
def «申請による指定» (w : «第三十五条の四の事実») («申請者» : Ref «民法».«人») : Prop :=
  «指定を申請した» w.«to第三十五条の四の指定の申請の事実» «申請者» ∧
    «受託事業を営もうとする者» w.«to第三十五条の四の受託事業の事実» «申請者»

instance (w : «第三十五条の四の事実») (p : Ref «民法».«人») : Decidable («申請による指定» w p) := by
  unfold «申請による指定»; infer_instance

/-! ## 第三十五条の四第二項 -/

/-- 第二項: 指定を受けようとする者である（受けようとすることは申請者の意思であり入力。）。 -/
@[provision "35_4/2", term "指定を受けようとする者" en "person who seeks designation"]
def «指定を受けようとする者» (w : «第三十五条の四の指定の申請の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«第三十五条の四_指定を受けようとする» «申請者» = true

instance (w : «第三十五条の四の指定の申請の事実») (p : Ref «民法».«人») :
    Decidable («指定を受けようとする者» w p) := by
  unfold «指定を受けようとする者»; infer_instance

/-- 第二項各号: 申請書に次の事項がすべて記載されている。 -/
@[provision "35_4/2", term "次の事項を記載した" en "stating the following matters"]
def «指定申請書の記載事項を満たす» (w : «第三十五条の四の指定の申請の事実»)
    («指定の申請» : Ref «第三十五条の四の指定の申請») : Prop :=
  .«商号» ∈ w.«第三十五条の四_申請書に記載した事項» «指定の申請» ∧
    .«本店その他の営業所の名称及び所在地» ∈ w.«第三十五条の四_申請書に記載した事項» «指定の申請» ∧
    .«資本金の額及び役員の氏名» ∈ w.«第三十五条の四_申請書に記載した事項» «指定の申請»

instance (w : «第三十五条の四の指定の申請の事実») (a : Ref «第三十五条の四の指定の申請») :
    Decidable («指定申請書の記載事項を満たす» w a) := by
  unfold «指定申請書の記載事項を満たす»; infer_instance

/-- 第二項: 指定を受けようとする者は、次の事項を記載した申請書を経済産業大臣に提出しなければ
ならない。期限の定めはなく、指定を受けようとする間継続する。その者が、指定の権限を行使する行政機関（第四十八条）
に対して負う。 -/
@[provision "35_4/2", term "指定を受けようとする者は、次の事項を記載した申請書を経済産業大臣に提出しなければならない" en "a person who seeks designation shall submit to the Minister of Economy, Trade and Industry an application stating the following matters"]
def «指定申請書提出義務» (w : «第三十五条の四の指定の申請の事実») («申請者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «指定を受けようとする者» w «申請者» then
    some { obligor := .person «申請者»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十五条の四の指定の権限» «申請者»)
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 記載事項をすべて記載した申請書を経済産業大臣（指定の権限を行使する行政機関）に提出した
（その者の申請のいずれか）。 -/
@[provision "35_4/2"]
def «指定申請書提出義務を満たす» (w : «第三十五条の四の指定の申請の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («指定申請書提出義務» w «申請者»).toList,
    ∃ a ∈ w.«第三十五条の四_提出した指定の申請» «申請者»,
      «指定の申請書を経済産業大臣に提出した» w «申請者» a ∧ «指定申請書の記載事項を満たす» w a

instance (w : «第三十五条の四の指定の申請の事実») (p : Ref «民法».«人») :
    Decidable («指定申請書提出義務を満たす» w p) := by
  unfold «指定申請書提出義務を満たす»; infer_instance

/-! ## 第三十五条の四第三項・第四項 -/

/-- 第三項: その他経済産業省令で定める書類（委任事項。施行規則が符号化されるまでは入力。）。 -/
@[provision "35_4/3", term "経済産業省令で定める書類"
    en "documents specified by Ordinance of METI (application for designation, trust business)"
    status "delegated"]
def «指定申請書添付_経済産業省令で定める書類» (w : «第三十五条の四の指定の申請の事実»)
    («指定の申請» : Ref «第三十五条の四の指定の申請») : Prop :=
  w.«第三十五条の四_経済産業省令で定める書類を添付した» «指定の申請» = true

instance (w : «第三十五条の四の指定の申請の事実») (a : Ref «第三十五条の四の指定の申請») :
    Decidable («指定申請書添付_経済産業省令で定める書類» w a) := by
  unfold «指定申請書添付_経済産業省令で定める書類»; infer_instance

/-- 第四項括弧書: 電磁的記録（経済産業省令で定めるものに限る。）（委任事項。書面に代えて添付した記録について
問う。）。 -/
@[provision "35_4/4", term "電磁的記録（経済産業省令で定めるものに限る。）" en "electromagnetic record specified by Ordinance of METI (articles of incorporation)" status "delegated"]
def «指定申請書添付_経済産業省令で定める電磁的記録» (w : «第十二条».«記録の事実») («記録» : Ref «第十二条».«記録») :
    Prop :=
  w.«経済産業省令で定めるものである» «記録» = true

instance (w : «第十二条».«記録の事実») (r : Ref «第十二条».«記録») :
    Decidable («指定申請書添付_経済産業省令で定める電磁的記録» w r) := by
  unfold «指定申請書添付_経済産業省令で定める電磁的記録»; infer_instance

/-- 第四項: 前項の場合において、定款が電磁的記録で作られているときは、書面に代えて電磁的記録
（経済産業省令で定めるものに限る。）を添付することができる。その電磁的記録を添付したことで
定款の添付に当たる。 -/
@[provision "35_4/4", term "前項の場合において、定款が電磁的記録で作られているときは、書面に代えて電磁的記録（経済産業省令で定めるものに限る。）を添付することができる" en "in the case of the preceding paragraph, where the articles of incorporation are made in an electronic or magnetic record, an electronic or magnetic record (limited to one specified by Order of the Ministry of Economy, Trade and Industry) may be attached in lieu of a paper document"]
def «定款に代えて電磁的記録を添付した» (w : «第三十五条の四の指定の申請の事実»)
    («指定の申請» : Ref «第三十五条の四の指定の申請») : Prop :=
  match w.«第三十五条の四_定款の添付» «指定の申請» with
  | some (.«電磁的記録を添付した» r) =>
      «電磁的記録» w.«to記録の事実» (w.«第三十五条の四_定款の記録» «指定の申請») ∧
      «指定申請書添付_経済産業省令で定める電磁的記録» w.«to記録の事実» r
  | _ => False

instance (w : «第三十五条の四の指定の申請の事実») (a : Ref «第三十五条の四の指定の申請») :
    Decidable («定款に代えて電磁的記録を添付した» w a) := by
  unfold «定款に代えて電磁的記録を添付した»; split <;> infer_instance

/-- 第三項: 前項の申請書に、定款（書面。第四項により電磁的記録に代えることができる。）、業務方法書、
事業計画書、前受業務保証金供託委託契約約款その他経済産業省令で定める書類が添付されている。 -/
@[provision "35_4/3", term "定款、業務方法書、事業計画書、前受業務保証金供託委託契約約款その他経済産業省令で定める書類を添付" en "attaching the articles of incorporation, a statement of business methods, a business plan, the advance-receipt business security deposit entrustment contract terms and other documents specified by Order of the Ministry of Economy, Trade and Industry"]
def «指定申請書の添付書類を満たす» (w : «第三十五条の四の指定の申請の事実»)
    («指定の申請» : Ref «第三十五条の四の指定の申請») : Prop :=
  (w.«第三十五条の四_定款の添付» «指定の申請» = some .«書面を添付した» ∨
      «定款に代えて電磁的記録を添付した» w «指定の申請») ∧
    .«業務方法書» ∈ w.«第三十五条の四_申請書に添付した書類» «指定の申請» ∧
    .«事業計画書» ∈ w.«第三十五条の四_申請書に添付した書類» «指定の申請» ∧
    .«前受業務保証金供託委託契約約款» ∈ w.«第三十五条の四_申請書に添付した書類» «指定の申請» ∧
    «指定申請書添付_経済産業省令で定める書類» w «指定の申請»

instance (w : «第三十五条の四の指定の申請の事実») (a : Ref «第三十五条の四の指定の申請») :
    Decidable («指定申請書の添付書類を満たす» w a) := by
  unfold «指定申請書の添付書類を満たす»; infer_instance

/-- 第三項: 前項の申請書には、定款、業務方法書、事業計画書、前受業務保証金供託委託契約約款
その他経済産業省令で定める書類を添付しなければならない。指定を受けようとする者が提出した申請ごとに、その者が
指定の権限を行使する行政機関（第四十八条）に対して負う。期限の定めはなく、申請書の提出に伴い継続する。 -/
@[provision "35_4/3", term "前項の申請書には、定款、業務方法書、事業計画書、前受業務保証金供託委託契約約款その他経済産業省令で定める書類を添付しなければならない" en "the application under the preceding paragraph shall be accompanied by the articles of incorporation, a statement of business methods, a business plan, the advance-receipt business security deposit entrustment contract terms and other documents specified by Order of the Ministry of Economy, Trade and Industry"]
def «指定申請書添付義務» (w : «第三十五条の四の指定の申請の事実») («申請者» : Ref «民法».«人»)
    («指定の申請» : Ref «第三十五条の四の指定の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «指定を受けようとする者» w «申請者» ∧ «指定の申請» ∈ w.«第三十五条の四_提出した指定の申請» «申請者» then
    some { obligor := .person «申請者»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実» «第三十五条の四の指定の権限» «申請者»)
           deadline := .continuing }
  else none

/-- 第三項の義務を満たす: 必要な書類がすべて添付されている。 -/
@[provision "35_4/3"]
def «指定申請書添付義務を満たす» (w : «第三十五条の四の指定の申請の事実») («申請者» : Ref «民法».«人»)
    («指定の申請» : Ref «第三十五条の四の指定の申請») : Prop :=
  ∀ _d ∈ («指定申請書添付義務» w «申請者» «指定の申請»).toList, «指定申請書の添付書類を満たす» w «指定の申請»

instance (w : «第三十五条の四の指定の申請の事実») (p : Ref «民法».«人») (a : Ref «第三十五条の四の指定の申請») :
    Decidable («指定申請書添付義務を満たす» w p a) := by
  unfold «指定申請書添付義務を満たす»; infer_instance

end «割賦販売法»
