import Horei
import Law.L323AC0000000120.Organs
import Law.L410AC1000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52

/-! # 銀行法施行規則 第三十四条（外国銀行の駐在員事務所の設置の届出事項）

法第五十二条第一項の「内閣府令で定める事項」（第一項第一号イ〜ハ・第二号イ〜ニ）と、届出書に添付する
書面と提出先（第二項第一号〜第三号）を符号化する。

* 法第五十二条の `«銀行法».«第五十二条第一項の内閣府令で定める事項»` は同条の入力
  （`«第五十二条第一項の内閣府令で定める事項を届け出た»`）を読む委任事項の定義のままである。
  本条の `«法第五十二条第一項の内閣府令で定める事項を記載した»` がその内容を定めるので、
  同条の定義はこれを呼ぶよう付け替えること（本条の定義は外国銀行と施設も受け取るので `defines` は置かない。）。
* 第二項の届出書の提出は法第五十二条第一項の届出の方法を定めるもので、期限は同項の届出義務
  （あらかじめ）による。記載内容の当否は問わない。

読み方（関係による符号化。`Horei.Relation`）:

* 届出は法第五十二条の実体 `«銀行法».«第五十二条第一項の届出»` であり、届出書に記載した事項、添付した書面、
  金融庁長官に提出したかは、その届出の事実（`«第三十四条の届出書の事実»`。法第五十二条の状況を拡張する。）
  とする（参照符号化は法第五十二条の事実の記録と届出書の記載を一つの記録に持つていた。）。
* 規定は外国銀行（人）、施設（`«商法».«営業所»`）、届出を受け取る。第一項第一号の外国銀行は法第五十二条の
  `«第五十二条の外国銀行»`、第二号の施設は同条の `«第五十二条第一項の施設»` で判断する。
* 第二項の義務は法第五十二条第一項の届出義務が生ずるときに生じ、その義務を負う者（外国銀行。外国銀行支店を
  設けているときは同条の届出等をする者）が、本項が名指す金融庁長官に対して負う。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項各号: 法第五十二条第一項の届出書に記載する事項。 -/
@[provision "34/1", term "次に掲げる事項" context "内閣府令で定める事項は、次に掲げる事項とする" en "the following matters"]
inductive «第三十四条の届出事項» where
  /-- 第一号イ: 外国銀行の名称。 -/
  | «外国銀行の名称»
  /-- 第一号ロ: 外国銀行の主たる営業所の所在地。 -/
  | «外国銀行の主たる営業所の所在地»
  /-- 第一号ハ: 外国銀行の業務の内容。 -/
  | «外国銀行の業務の内容»
  /-- 第二号イ: 国内に設置しようとする駐在員事務所その他の施設の名称。 -/
  | «施設の名称»
  /-- 第二号ロ: 当該施設の代表者の住所及び氏名。 -/
  | «施設の代表者の住所及び氏名»
  /-- 第二号ハ: 当該施設の設置の理由。 -/
  | «施設の設置の理由»
  /-- 第二号ニ: 当該施設の設置の年月日。 -/
  | «施設の設置の年月日»
  deriving Repr, DecidableEq
attribute [provision "34/1/1/1", term "名称" en "name"] «銀行法施行規則».«第三十四条の届出事項».«外国銀行の名称»
attribute [provision "34/1/1/2", term "主たる営業所の所在地" en "location of the principal business office"] «銀行法施行規則».«第三十四条の届出事項».«外国銀行の主たる営業所の所在地»
attribute [provision "34/1/1/3", term "業務の内容" en "description of business"] «銀行法施行規則».«第三十四条の届出事項».«外国銀行の業務の内容»
attribute [provision "34/1/2/1", term "名称" en "name"] «銀行法施行規則».«第三十四条の届出事項».«施設の名称»
attribute [provision "34/1/2/2", term "代表者の住所及び氏名" en "address and name of the representative"] «銀行法施行規則».«第三十四条の届出事項».«施設の代表者の住所及び氏名»
attribute [provision "34/1/2/3", term "設置の理由" en "reason for establishment"] «銀行法施行規則».«第三十四条の届出事項».«施設の設置の理由»
attribute [provision "34/1/2/4", term "設置の年月日" en "date of establishment"] «銀行法施行規則».«第三十四条の届出事項».«施設の設置の年月日»

/-- 第二項各号: 届出書に添付する書面。 -/
@[provision "34/2", term "次に掲げる書面" en "the following documents"]
inductive «第三十四条の添付書面» where
  /-- 第一号: 支店その他の営業所及び駐在員事務所の数を記載した書面。 -/
  | «支店その他の営業所及び駐在員事務所の数を記載した書面»
  /-- 第二号: 資本金の額又は出資の総額を記載した書面。 -/
  | «資本金の額又は出資の総額を記載した書面»
  /-- 第三号: 代表権を有する役員の役職名及び氏名を記載した書面。 -/
  | «代表権を有する役員の役職名及び氏名を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "34/2/1", term "支店その他の営業所及び駐在員事務所の数を記載した書面" en "a document stating the number of branches and other business offices and representative offices"] «銀行法施行規則».«第三十四条の添付書面».«支店その他の営業所及び駐在員事務所の数を記載した書面»
attribute [provision "34/2/2", term "資本金の額又は出資の総額を記載した書面" en "a document stating the amount of stated capital or total amount of contributions"] «銀行法施行規則».«第三十四条の添付書面».«資本金の額又は出資の総額を記載した書面»
attribute [provision "34/2/3", term "代表権を有する役員の役職名及び氏名を記載した書面" en "a document stating the titles and names of the officers with representative authority"] «銀行法施行規則».«第三十四条の添付書面».«代表権を有する役員の役職名及び氏名を記載した書面»

/-- 第三十四条: 法第五十二条第一項の届出と、その届出書に関する事実（届出ごと）。 -/
@[provision "34", situation]
structure «第三十四条の届出書の事実» extends «第五十二条の事実» where
  /-- 第一項: 届出書に記載した事項。 -/
  «届出書に記載した第三十四条の事項» : Ref «第五十二条第一項の届出» → List «第三十四条の届出事項»
  /-- 第二項: 届出書に添付した書面。 -/
  «届出書に添付した第三十四条の書面» : Ref «第五十二条第一項の届出» → List «第三十四条の添付書面»
  /-- 第二項: 届出書を金融庁長官に提出したか（他の者に宛てたものでないか）。 -/
  «届出書を金融庁長官に提出した» : Ref «第五十二条第一項の届出» → Bool
attribute [provision "34/1", term "次に掲げる事項" context "内閣府令で定める事項は、次に掲げる事項とする" en "the following matters (as stated in the notification)"] «銀行法施行規則».«第三十四条の届出書の事実».«届出書に記載した第三十四条の事項»
attribute [provision "34/2", term "届出書に次に掲げる書面を添付" en "attach the following documents to the written notification"] «銀行法施行規則».«第三十四条の届出書の事実».«届出書に添付した第三十四条の書面»
attribute [provision "34/2", term "金融庁長官に提出" en "submit to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第三十四条の届出書の事実».«届出書を金融庁長官に提出した»

/-! ## 第一項 -/

/-- 第一項第一号: 外国銀行に関する次に掲げる事項（イ〜ハ）を記載した。外国銀行であるかは法第五十二条
（法第十条第二項第八号）による。 -/
@[provision "34/1/1", term "外国銀行に関する次に掲げる事項" en "the following matters concerning the foreign bank"]
def «第三十四条第一項第一号» (w : «第三十四条の届出書の事実») («外国銀行» : Ref «民法».«人»)
    («届出» : Ref «第五十二条第一項の届出») : Prop :=
  «第五十二条の外国銀行» w.«to第五十二条の事実» «外国銀行» ∧
  .«外国銀行の名称» ∈ w.«届出書に記載した第三十四条の事項» «届出» ∧
  .«外国銀行の主たる営業所の所在地» ∈ w.«届出書に記載した第三十四条の事項» «届出» ∧
  .«外国銀行の業務の内容» ∈ w.«届出書に記載した第三十四条の事項» «届出»

instance (w : «第三十四条の届出書の事実») (f : Ref «民法».«人») (n : Ref «第五十二条第一項の届出») :
    Decidable («第三十四条第一項第一号» w f n) := by
  unfold «第三十四条第一項第一号»; infer_instance

/-- 第一項第二号: 国内に設置しようとする駐在員事務所その他の施設（法第五十二条第一項の施設）に関する
次に掲げる事項（イ〜ニ）を記載した。 -/
@[provision "34/1/2", term "国内に設置しようとする駐在員事務所その他の施設に関する次に掲げる事項" en "the following matters concerning the representative office or other facility to be established in Japan"]
def «第三十四条第一項第二号» (w : «第三十四条の届出書の事実») («外国銀行» : Ref «民法».«人»)
    («施設» : Ref «商法».«営業所») («届出» : Ref «第五十二条第一項の届出») : Prop :=
  «第五十二条第一項の施設» w.«to第五十二条の事実» «外国銀行» «施設» ∧
  .«施設の名称» ∈ w.«届出書に記載した第三十四条の事項» «届出» ∧
  .«施設の代表者の住所及び氏名» ∈ w.«届出書に記載した第三十四条の事項» «届出» ∧
  .«施設の設置の理由» ∈ w.«届出書に記載した第三十四条の事項» «届出» ∧
  .«施設の設置の年月日» ∈ w.«届出書に記載した第三十四条の事項» «届出»

instance (w : «第三十四条の届出書の事実») (f : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (n : Ref «第五十二条第一項の届出») : Decidable («第三十四条第一項第二号» w f o n) := by
  unfold «第三十四条第一項第二号»; infer_instance

/-- 第一項: 法第五十二条第一項に規定する内閣府令で定める事項は、次に掲げる事項（第一号・第二号）と
する。届出書にそのすべてを記載した。 -/
@[provision "34/1", term "法第五十二条第一項に規定する内閣府令で定める事項は、次に掲げる事項とする" en "the matters specified by Cabinet Office Ordinance under Article 52(1) of the Act are the following"]
def «法第五十二条第一項の内閣府令で定める事項を記載した» (w : «第三十四条の届出書の事実») («外国銀行» : Ref «民法».«人»)
    («施設» : Ref «商法».«営業所») («届出» : Ref «第五十二条第一項の届出») : Prop :=
  «第三十四条第一項第一号» w «外国銀行» «届出» ∧ «第三十四条第一項第二号» w «外国銀行» «施設» «届出»

instance (w : «第三十四条の届出書の事実») (f : Ref «民法».«人») (o : Ref «商法».«営業所»)
    (n : Ref «第五十二条第一項の届出») :
    Decidable («法第五十二条第一項の内閣府令で定める事項を記載した» w f o n) := by
  unfold «法第五十二条第一項の内閣府令で定める事項を記載した»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 届出書に次に掲げる書面（第一号〜第三号）のすべてを添付した。 -/
@[provision "34/2", term "届出書に次に掲げる書面を添付" en "attach the following documents to the written notification"]
def «第三十四条第二項の書面をすべて添付した» (w : «第三十四条の届出書の事実») («届出» : Ref «第五十二条第一項の届出») :
    Prop :=
  .«支店その他の営業所及び駐在員事務所の数を記載した書面» ∈ w.«届出書に添付した第三十四条の書面» «届出» ∧
  .«資本金の額又は出資の総額を記載した書面» ∈ w.«届出書に添付した第三十四条の書面» «届出» ∧
  .«代表権を有する役員の役職名及び氏名を記載した書面» ∈ w.«届出書に添付した第三十四条の書面» «届出»

instance (w : «第三十四条の届出書の事実») (n : Ref «第五十二条第一項の届出») :
    Decidable («第三十四条第二項の書面をすべて添付した» w n) := by
  unfold «第三十四条第二項の書面をすべて添付した»; infer_instance

/-- 第二項: 外国銀行は、法第五十二条第一項の規定による駐在員事務所その他の施設に係る届出をしようと
するときは、届出書に次に掲げる書面を添付して金融庁長官に提出しなければならない。期限は同項の届出義務
（あらかじめ）により、その義務を負う者が金融庁長官に対して負う。 -/
@[provision "34/2", term "外国銀行は、法第五十二条第一項の規定による駐在員事務所その他の施設に係る届出をしようとするときは、届出書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "a foreign bank, when it intends to make a notification concerning a representative office or other facility under Article 52(1) of the Act, must submit the written notification to the Commissioner of the Financial Services Agency with the following documents attached"]
def «第三十四条第二項の届出書提出義務» (w : «第三十四条の届出書の事実») («外国銀行» : Ref «民法».«人»)
    («施設» : Ref «商法».«営業所») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の外国銀行» w.«to第五十二条の事実» «外国銀行» then
    match «第五十二条第一項の届出義務» w.«to第五十二条の事実» «外国銀行» «施設» with
    | some d =>
      some { obligor := d.obligor
             owedTo := .organ «金融庁設置法».«金融庁長官»
             deadline := d.deadline }
    | none => none
  else none

/-- 第二項の義務を果たした: 期限内に、書面をすべて添付した届出書を金融庁長官に提出した（その施設についての
届出のいずれかによる。）。 -/
@[provision "34/2"]
def «第三十四条第二項の届出書提出義務を満たす» (w : «第三十四条の届出書の事実») («外国銀行» : Ref «民法».«人»)
    («施設» : Ref «商法».«営業所») : Prop :=
  ∀ d ∈ («第三十四条第二項の届出書提出義務» w «外国銀行» «施設»).toList,
    ∃ n ∈ w.«第五十二条_施設についての第一項の届出» «施設»,
      d.deadline.metBy (w.«第五十二条第一項の届出をした日» n) false = true ∧
      w.«届出書を金融庁長官に提出した» n = true ∧
      «第三十四条第二項の書面をすべて添付した» w n

instance (w : «第三十四条の届出書の事実») (f : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第三十四条第二項の届出書提出義務を満たす» w f o) := by
  unfold «第三十四条第二項の届出書提出義務を満たす»; infer_instance

end «銀行法施行規則»
