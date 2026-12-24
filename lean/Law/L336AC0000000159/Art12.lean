import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L411AC0000000099.Organs
import Law.L336AC0000000159.Art11

/-!
# 割賦販売法 第十二条（許可の申請） — 申請書の記載事項・添付書類、電磁的記録の定義

関係による符号化（`Horei.Relation`）。

* 申請書は第十一条の実体 `«第十一条».«許可の申請»`（第十二条第一項の申請書による一の申請）であり、申請者が
  提出したことは同条の `«提出した許可の申請»` による。記載事項（第一項各号）と提出した先はその申請の事実と
  して `«第十二条の事実»`（第十一条の `«第十一条の事実»` を拡張する。）に置く。参照符号化の `«事実»`（
  `«前払式割賦販売業者»` の記録を含む。）と `«申請書»` の記録は廃し、申請者（`Ref «民法».«人»`）とその人・
  申請の事実になった。
* 第一項: 前条の許可を受けようとする者（人の事実 `«前条の許可を受けようとする»`）が、各号の事項を記載した
  申請書を経済産業大臣（`«経済産業省設置法».«経済産業大臣»`）に提出する義務。期限の定めがないので
  `.continuing`、経済産業大臣に対して負う。守つているかは、その者の申請のいずれかが経済産業大臣に提出され
  各号の事項を記載していること。
* 第二項・第三項: 添付書類は実体（`«添付書類»`）とし、申請ごとの事実 `«第十二条_申請書の添付書類»` で申請に結び付ける。
  第十九条第四項が変更の届出に準用するので、添付書類の述語は添付書類の実体についての述語とする。第二項の
  義務は、前条の許可を受けようとする者が提出した申請について生じる。
* 「電磁的記録」（第三項括弧書、以下同じ。）はこの法律の定義語であり、記録の実体（`«第十二条».«記録»`）に
  ついての述語とする。記録の事実（人の知覚によつては認識することができない方式で作られるか）は小さな状況
  `«記録の事実»` に置き、第三十二条・第三十五条の四・第三十五条の十七の三の定款の記録もこれを拡張して問う。
  第三項で書面に代えて添付した電磁的記録も記録の実体であり、経済産業省令で定めるものであるかはその記録の事実
  とする。
* 「経済産業省令で定める書類」「経済産業省令で定める場合」「経済産業省令で定めるもの」
  （割賦販売法施行規則）は委任事項（入力）。
* 第二項の「定款、登記事項証明書、前払式割賦販売契約約款その他経済産業省令で定める書類」は、
  定款・登記事項証明書・約款と、それ以外に省令が定める書類とを別々に読む（スケルトンの既定）。
* 第一項第三号は「資本金又は出資の額」と「役員の氏名」の二つの事項と読む。
* 参照符号化の `lint: allow duplicate-field 12/1`・`12/2`（第三十二条・第三十五条の十七の三の申請書との
  区別）は、それらが移行されていないので削除した。
* 定款の添付は `Option «定款の添付»`（`none` は添付しなかつたこと）とする。本文が定めるのは書面と、書面に代えて
  添付する電磁的記録の二つだけで、添付しなかつたことは第二項の「定款」を添付したかの否定であるため。
* 第一項第一号・第二号・第四号は各号の事項の一つの事実をそのまま述べるだけなので定義を置かず、第一項の
  「次の事項を記載した」が直接問う。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第十二条»

/-! ## 電磁的記録と添付書類（第十九条第四項が準用する。） -/

/-- 一の記録（定款、添付した電磁的記録等）。 -/
@[provision "12/3", term "記録" context "認識することができない方式で作られる記録" en "record", entity]
structure «記録» where
  deriving Repr, DecidableEq

/-- 記録の作られている方式に関する事実（記録ごと）。 -/
@[provision "12/3", situation]
structure «記録の事実» where
  /-- その記録が、電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録で
  あつて、電子計算機による情報処理の用に供されるものであるか。 -/
  «人の知覚によつては認識することができない方式で作られ電子計算機による情報処理の用に供される» :
    Ref «記録» → Bool
  /-- 第三項: その記録が経済産業省令（割賦販売法施行規則）で定める電磁的記録であるか（委任事項。書面に代えて
  添付した電磁的記録についてだけ問う。）。 -/
  «経済産業省令で定めるものである» : Ref «記録» → Bool
attribute [provision "12/3", term "電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるもの" en "a record made in an electronic form, a magnetic form or any other form not recognizable by human perception, which is used for information processing by computers"] «割賦販売法».«第十二条».«記録の事実».«人の知覚によつては認識することができない方式で作られ電子計算機による情報処理の用に供される»
attribute [provision "12/3", term "経済産業省令で定めるもの" en "one specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"] «割賦販売法».«第十二条».«記録の事実».«経済産業省令で定めるものである»

end «第十二条»

/-- 第三項括弧書: 「電磁的記録」とは、電子的方式、磁気的方式その他人の知覚によつては認識すること
ができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるものをいう（以下同じ。）。 -/
@[provision "12/3", term "電磁的記録（電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるものをいう。以下同じ。）" en "electronic or magnetic record (a record made in an electronic form, a magnetic form or any other form not recognizable by human perception, which is used for information processing by computers; the same applies hereinafter)"]
def «電磁的記録» (w : «第十二条».«記録の事実») («記録» : Ref «第十二条».«記録») : Prop :=
  w.«人の知覚によつては認識することができない方式で作られ電子計算機による情報処理の用に供される» «記録» = true

instance (w : «第十二条».«記録の事実») (r : Ref «第十二条».«記録») : Decidable («電磁的記録» w r) := by
  unfold «電磁的記録»; infer_instance

namespace «第十二条»

/-- 申請書（又は第十九条第四項により準用する届出書）に添付する一組の書類。 -/
@[provision "12/2", term "書類" en "documents", entity]
structure «添付書類» where
  deriving Repr, DecidableEq

/-- 第三項: 定款の添付の方法（書面、又は書面に代えて経済産業省令で定める電磁的記録）。添付しなかつたことは
この型の値がないこと（`none`）とする。 -/
@[provision "12/3", term "書面に代えて電磁的記録（経済産業省令で定めるものに限る。）を添付" en "attaching an electronic or magnetic record (limited to one specified by Order of the Ministry of Economy, Trade and Industry) in lieu of a paper document"]
inductive «定款の添付» where
  /-- 書面を添付した。 -/
  | «書面を添付した»
  /-- 書面に代えて電磁的記録を添付した（添付した記録）。 -/
  | «電磁的記録を添付した» («添付した記録» : Ref «記録»)
  deriving Repr, DecidableEq
attribute [provision "12/3", term "書面" en "paper document"] «割賦販売法».«第十二条».«定款の添付».«書面を添付した»
attribute [provision "12/3", term "電磁的記録（経済産業省令で定めるものに限る。）を添付" en "attaching an electronic or magnetic record (limited to one specified by Order of the Ministry of Economy, Trade and Industry)"] «割賦販売法».«第十二条».«定款の添付».«電磁的記録を添付した»

/-- 第十二条の判断に必要な、許可を受けようとする者、その申請と添付書類に関する事実（人ごと、申請ごと、
添付書類ごと）。 -/
@[provision "12", situation]
structure «第十二条の事実» extends «第十一条».«第十一条の事実», «記録の事実» where
  /-- その者が前条の許可を受けようとする者であるか。 -/
  «前条の許可を受けようとする» : Ref «民法».«人» → Bool
  /-- 第一項: その申請書を経済産業大臣に提出したか。 -/
  «経済産業大臣に申請書を提出した» : Ref «第十一条».«許可の申請» → Bool
  /-- 第一号: 申請書に名称を記載したか。 -/
  «名称を記載した» : Ref «第十一条».«許可の申請» → Bool
  /-- 第二号: 申請書に本店その他の営業所及び代理店の名称及び所在地を記載したか。 -/
  «本店その他の営業所及び代理店の名称及び所在地を記載した» : Ref «第十一条».«許可の申請» → Bool
  /-- 第三号: 申請書に資本金又は出資の額を記載したか。 -/
  «資本金又は出資の額を記載した» : Ref «第十一条».«許可の申請» → Bool
  /-- 第三号: 申請書に役員の氏名を記載したか。 -/
  «役員の氏名を記載した» : Ref «第十一条».«許可の申請» → Bool
  /-- 第四号: 申請書に前払式割賦販売の方法により販売しようとする指定商品の種類を記載したか。 -/
  «販売しようとする指定商品の種類を記載した» : Ref «第十一条».«許可の申請» → Bool
  /-- 第二項: その申請書に添付した書類。 -/
  «第十二条_申請書の添付書類» : Ref «第十一条».«許可の申請» → Ref «添付書類»
  /-- 第三項: 定款が作られている記録。 -/
  «第十二条_定款の記録» : Ref «添付書類» → Ref «記録»
  /-- 第二項: 定款を添付したか、添付したときはその方法（`none` は添付しなかつた。）。 -/
  «第十二条_定款の添付» : Ref «添付書類» → Option «定款の添付»
  /-- 登記事項証明書を添付したか。 -/
  «第十二条_登記事項証明書を添付した» : Ref «添付書類» → Bool
  /-- 前払式割賦販売契約約款を添付したか。 -/
  «前払式割賦販売契約約款を添付した» : Ref «添付書類» → Bool
  /-- 経済産業省令（割賦販売法施行規則）で定める書類を添付したか（委任事項）。 -/
  «第十二条_経済産業省令で定める書類を添付した» : Ref «添付書類» → Bool
  /-- 登記事項証明書の添付を省略することができる場合として経済産業省令で定める場合に当たるか
  （委任事項）。 -/
  «登記事項証明書の添付を省略することができる経済産業省令で定める場合に当たる» : Ref «添付書類» → Bool
attribute [provision "12/1", term "前条の許可を受けようとする" en "seeks the permission under the preceding Article"] «割賦販売法».«第十二条».«第十二条の事実».«前条の許可を受けようとする»
attribute [provision "12/1", term "経済産業大臣に提出" en "submitted to the Minister of Economy, Trade and Industry"] «割賦販売法».«第十二条».«第十二条の事実».«経済産業大臣に申請書を提出した»
attribute [provision "12/1/1", term "名称" en "name"] «割賦販売法».«第十二条».«第十二条の事実».«名称を記載した»
attribute [provision "12/1/2", term "本店その他の営業所及び代理店の名称及び所在地" en "names and locations of the head office, other business offices and agencies"] «割賦販売法».«第十二条».«第十二条の事実».«本店その他の営業所及び代理店の名称及び所在地を記載した»
attribute [provision "12/1/3", term "資本金又は出資の額" en "amount of stated capital or contributions"] «割賦販売法».«第十二条».«第十二条の事実».«資本金又は出資の額を記載した»
attribute [provision "12/1/3", term "役員の氏名" en "names of the officers"] «割賦販売法».«第十二条».«第十二条の事実».«役員の氏名を記載した»
attribute [provision "12/1/4", term "前払式割賦販売の方法により販売しようとする指定商品の種類" en "kinds of designated goods to be sold by prepaid installment sale"] «割賦販売法».«第十二条».«第十二条の事実».«販売しようとする指定商品の種類を記載した»
attribute [provision "12/2", term "前項の申請書には" en "to the application under the preceding paragraph"] «割賦販売法».«第十二条».«第十二条の事実».«第十二条_申請書の添付書類»
attribute [provision "12/3", term "定款" en "articles of incorporation"] «割賦販売法».«第十二条».«第十二条の事実».«第十二条_定款の記録»
attribute [provision "12/2", term "定款" en "articles of incorporation"] «割賦販売法».«第十二条».«第十二条の事実».«第十二条_定款の添付»
attribute [provision "12/2", term "登記事項証明書" context "定款、登記事項証明書、前払式割賦販売契約約款" en "certificate of registered matters"] «割賦販売法».«第十二条».«第十二条の事実».«第十二条_登記事項証明書を添付した»
attribute [provision "12/2", term "前払式割賦販売契約約款" en "prepaid installment sale contract terms"] «割賦販売法».«第十二条».«第十二条の事実».«前払式割賦販売契約約款を添付した»
attribute [provision "12/2", term "経済産業省令で定める書類" en "documents specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"] «割賦販売法».«第十二条».«第十二条の事実».«第十二条_経済産業省令で定める書類を添付した»
attribute [provision "12/2", term "経済産業省令で定める場合" en "cases specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"] «割賦販売法».«第十二条».«第十二条の事実».«登記事項証明書の添付を省略することができる経済産業省令で定める場合に当たる»

/-- 第三項: 経済産業省令で定める電磁的記録（割賦販売法施行規則が定める。）。 -/
@[provision "12/3", term "電磁的記録（経済産業省令で定めるものに限る。）" en "electronic or magnetic record (limited to one specified by Order of the Ministry of Economy, Trade and Industry)" status "delegated"]
def «経済産業省令で定める電磁的記録» (w : «記録の事実») («記録» : Ref «記録») : Prop :=
  w.«経済産業省令で定めるものである» «記録» = true

instance (w : «記録の事実») (r : Ref «記録») : Decidable («経済産業省令で定める電磁的記録» w r) := by
  unfold «経済産業省令で定める電磁的記録»; infer_instance

/-- 第三項: 定款が電磁的記録で作られているとき（書面に代えて電磁的記録を添付することができる。）。 -/
@[provision "12/3", term "定款が電磁的記録（電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるものをいう。以下同じ。）で作られているときは" en "where the articles of incorporation are made in an electronic or magnetic record"]
def «第三項_電磁的記録を添付することができる» (w : «第十二条の事実») («添付書類» : Ref «添付書類») : Prop :=
  «電磁的記録» w.«to記録の事実» (w.«第十二条_定款の記録» «添付書類»)

instance (w : «第十二条の事実») (a : Ref «添付書類») :
    Decidable («第三項_電磁的記録を添付することができる» w a) := by
  unfold «第三項_電磁的記録を添付することができる»; infer_instance

/-- 第二項・第三項: 定款を添付した（書面、又は前項の場合において、定款が電磁的記録で作られているときは、
書面に代えて経済産業省令で定める電磁的記録）。 -/
@[provision "12/3", term "前項の場合において、定款が電磁的記録（電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるものをいう。以下同じ。）で作られているときは、書面に代えて電磁的記録（経済産業省令で定めるものに限る。）を添付することができる" en "in the case of the preceding paragraph, where the articles of incorporation are made in an electronic or magnetic record, an electronic or magnetic record (limited to one specified by Order of the Ministry of Economy, Trade and Industry) may be attached in lieu of a paper document"]
def «定款を添付した» (w : «第十二条の事実») («添付書類» : Ref «添付書類») : Prop :=
  match w.«第十二条_定款の添付» «添付書類» with
  | some .«書面を添付した» => True
  | some (.«電磁的記録を添付した» r) =>
      «第三項_電磁的記録を添付することができる» w «添付書類» ∧
      «経済産業省令で定める電磁的記録» w.«to記録の事実» r
  | none => False

instance (w : «第十二条の事実») (a : Ref «添付書類») : Decidable («定款を添付した» w a) := by
  unfold «定款を添付した»; split <;> infer_instance

/-- 第二項ただし書: 経済産業省令で定める場合（割賦販売法施行規則が定める。）は、登記事項証明書の添付を
省略することができる。 -/
@[provision "12/2", term "ただし、経済産業省令で定める場合は、登記事項証明書の添付を省略することができる" en "provided, however, that the certificate of registered matters may be omitted in the cases specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"]
def «第二項ただし書» (w : «第十二条の事実») («添付書類» : Ref «添付書類») : Prop :=
  w.«登記事項証明書の添付を省略することができる経済産業省令で定める場合に当たる» «添付書類» = true

instance (w : «第十二条の事実») (a : Ref «添付書類») : Decidable («第二項ただし書» w a) := by
  unfold «第二項ただし書»; infer_instance

/-- 第二項: 定款、登記事項証明書（ただし書の場合は省略することができる。）、前払式割賦販売契約約款
その他経済産業省令で定める書類が添付されている。 -/
@[provision "12/2", term "定款、登記事項証明書、前払式割賦販売契約約款その他経済産業省令で定める書類を添付" en "attaching the articles of incorporation, a certificate of registered matters, the prepaid installment sale contract terms and other documents specified by Order of the Ministry of Economy, Trade and Industry"]
def «第二項の書類が添付されている» (w : «第十二条の事実») («添付書類» : Ref «添付書類») : Prop :=
  «定款を添付した» w «添付書類» ∧
  (w.«第十二条_登記事項証明書を添付した» «添付書類» = true ∨ «第二項ただし書» w «添付書類») ∧
  w.«前払式割賦販売契約約款を添付した» «添付書類» = true ∧
  w.«第十二条_経済産業省令で定める書類を添付した» «添付書類» = true

instance (w : «第十二条の事実») (a : Ref «添付書類») : Decidable («第二項の書類が添付されている» w a) := by
  unfold «第二項の書類が添付されている»; infer_instance

/-- 第一項第三号: 資本金又は出資の額及び役員の氏名。 -/
@[provision "12/1/3", term "資本金又は出資の額及び役員の氏名" en "amount of stated capital or contributions and names of the officers"]
def «第一項第三号» (w : «第十二条の事実») («許可の申請» : Ref «第十一条».«許可の申請») : Prop :=
  w.«資本金又は出資の額を記載した» «許可の申請» = true ∧ w.«役員の氏名を記載した» «許可の申請» = true

instance (w : «第十二条の事実») (a : Ref «第十一条».«許可の申請») : Decidable («第一項第三号» w a) := by
  unfold «第一項第三号»; infer_instance

/-- 第一項: 次の事項（各号のすべて）を記載した申請書である。 -/
@[provision "12/1", term "次の事項を記載した" en "stating the following matters"]
def «第一項各号の事項を記載した» (w : «第十二条の事実») («許可の申請» : Ref «第十一条».«許可の申請») : Prop :=
  w.«名称を記載した» «許可の申請» = true ∧
  w.«本店その他の営業所及び代理店の名称及び所在地を記載した» «許可の申請» = true ∧
  «第一項第三号» w «許可の申請» ∧
  w.«販売しようとする指定商品の種類を記載した» «許可の申請» = true

instance (w : «第十二条の事実») (a : Ref «第十一条».«許可の申請») :
    Decidable («第一項各号の事項を記載した» w a) := by
  unfold «第一項各号の事項を記載した»; infer_instance

/-- 第一項: 前条の許可を受けようとする者である。 -/
@[provision "12/1", term "前条の許可を受けようとする者" en "person who seeks the permission under the preceding Article"]
def «前条の許可を受けようとする者» (w : «第十二条の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«前条の許可を受けようとする» «申請者» = true

instance (w : «第十二条の事実») (p : Ref «民法».«人») : Decidable («前条の許可を受けようとする者» w p) := by
  unfold «前条の許可を受けようとする者»; infer_instance

/-- 第一項: 前条の許可を受けようとする者は、次の事項を記載した申請書を経済産業大臣に提出しなければ
ならない（期限の定めはない。経済産業大臣に対して負う。）。 -/
@[provision "12/1", term "前条の許可を受けようとする者は、次の事項を記載した申請書を経済産業大臣に提出しなければならない" en "a person who seeks the permission under the preceding Article shall submit to the Minister of Economy, Trade and Industry an application stating the following matters"]
def «第一項の義務» (w : «第十二条の事実») («申請者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «前条の許可を受けようとする者» w «申請者» then
    some { obligor := .person «申請者», owedTo := .organ «経済産業省設置法».«経済産業大臣»,
           deadline := .continuing }
  else none

/-- 第一項の義務を守つている: 各号の事項を記載した申請書を経済産業大臣に提出した（その者の申請のいずれか）。 -/
@[provision "12/1", term "次の事項を記載した申請書を経済産業大臣に提出" en "submitting to the Minister of Economy, Trade and Industry an application stating the following matters"]
def «第一項の義務を守つている» (w : «第十二条の事実») («申請者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第一項の義務» w «申請者»).toList,
    ∃ a ∈ w.«提出した許可の申請» «申請者»,
      w.«経済産業大臣に申請書を提出した» a = true ∧ «第一項各号の事項を記載した» w a

instance (w : «第十二条の事実») (p : Ref «民法».«人») : Decidable («第一項の義務を守つている» w p) := by
  unfold «第一項の義務を守つている»; infer_instance

/-- 第二項: 前項の申請書には、定款、登記事項証明書、前払式割賦販売契約約款その他経済産業省令で
定める書類を添付しなければならない。ただし、経済産業省令で定める場合は、登記事項証明書の添付を
省略することができる。義務は前項の申請書（前条の許可を受けようとする者が提出したもの）について、
申請者が経済産業大臣に対して負う。 -/
@[provision "12/2", term "前項の申請書には、定款、登記事項証明書、前払式割賦販売契約約款その他経済産業省令で定める書類を添付しなければならない" en "the application under the preceding paragraph shall be accompanied by the articles of incorporation, a certificate of registered matters, the prepaid installment sale contract terms and other documents specified by Order of the Ministry of Economy, Trade and Industry"]
def «第二項の義務» (w : «第十二条の事実») («申請者» : Ref «民法».«人»)
    («許可の申請» : Ref «第十一条».«許可の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «前条の許可を受けようとする者» w «申請者» ∧ «許可の申請» ∈ w.«提出した許可の申請» «申請者» then
    some { obligor := .person «申請者», owedTo := .organ «経済産業省設置法».«経済産業大臣»,
           deadline := .continuing }
  else none

/-- 第二項の義務を守つている: 前項の申請書に第二項の書類を添付した。 -/
@[provision "12/2", term "前項の申請書には、定款、登記事項証明書、前払式割賦販売契約約款その他経済産業省令で定める書類を添付" en "accompanying the application under the preceding paragraph with the documents"]
def «第二項の義務を守つている» (w : «第十二条の事実») («申請者» : Ref «民法».«人»)
    («許可の申請» : Ref «第十一条».«許可の申請») : Prop :=
  ∀ _d ∈ («第二項の義務» w «申請者» «許可の申請»).toList,
    «第二項の書類が添付されている» w (w.«第十二条_申請書の添付書類» «許可の申請»)

instance (w : «第十二条の事実») (p : Ref «民法».«人») (a : Ref «第十一条».«許可の申請») :
    Decidable («第二項の義務を守つている» w p a) := by
  unfold «第二項の義務を守つている»; infer_instance

end «第十二条»

end «割賦販売法»
