import Horei
import Law.L336AC0000000159.Art11

/-!
# 割賦販売法 第十二条（許可の申請） — 申請書の記載事項・添付書類、電磁的記録の定義

* 第一項: 前条の許可を受けようとする者の申請書提出義務と記載事項（各号）。期限の定めがないので
  `Deadline.continuing` とする。申請者は第十一条の `«前払式割賦販売業者»`。
* 第二項: 添付書類の義務とただし書（登記事項証明書の添付の省略）。第三項: 定款が電磁的記録で
  作られているときの電磁的記録の添付。第二項・第三項は第十九条第四項が変更の届出に準用するので、
  添付書類は申請書から独立した構造 `«添付書類»` とし、その上の述語として定義する。
* 「電磁的記録」（第三項括弧書、以下同じ。）はこの法律の定義語であり、`«記録»` 上の述語とする。
* 「経済産業省令で定める書類」「経済産業省令で定める場合」「経済産業省令で定めるもの」
  （割賦販売法施行規則）は委任事項（入力）。
* 第二項の「定款、登記事項証明書、前払式割賦販売契約約款その他経済産業省令で定める書類」は、
  定款・登記事項証明書・約款と、それ以外に省令が定める書類とを別々に読む（スケルトンの既定）。
* 第一項第三号は「資本金又は出資の額」と「役員の氏名」の二つの事項と読む。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

-- lint: allow duplicate-field 12/1 «申請書» の記載（名称、役員の氏名、資本金又は出資の額）と «事実» の申請書の提出は、第十一条の許可（前払式割賦販売業の許可）の申請書についての問いであり、第三十五条の十七の三（クレジットカード番号等取扱契約締結事業者の登録）・第三十二条（包括信用購入あつせん業者の登録）の同名の欄は別の申請の別の申請書についての問いである。同じ答えを再利用できない。
-- lint: allow duplicate-field 12/2 «添付書類» の登記事項証明書・経済産業省令で定める書類の添付は第十一条の許可の申請書（第十九条第四項により変更の届出書）への添付であり、第三十五条の十七の三の «第三十五条の十七の三の添付書類» は別の申請（クレジットカード番号等取扱契約締結事業者の登録）の申請書への添付である。省令で定める書類も別の規定に基づく別の書類である。

namespace «第十二条»

/-! ## 電磁的記録と添付書類（第十九条第四項が準用する。） -/

/-- 一の記録（定款等）の作られている方式に関する事実。 -/
@[provision "12/3"]
structure «記録» where
  /-- 電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録で
  あつて、電子計算機による情報処理の用に供されるものであるか。 -/
  «人の知覚によつては認識することができない方式で作られ電子計算機による情報処理の用に供される» : Bool
  deriving Repr, DecidableEq

end «第十二条»

/-- 第三項括弧書: 「電磁的記録」とは、電子的方式、磁気的方式その他人の知覚によつては認識すること
ができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるものをいう（以下同じ。）。 -/
@[provision "12/3", term "電磁的記録" en "electronic or magnetic record"]
def «電磁的記録» (r : «第十二条».«記録») : Prop :=
  r.«人の知覚によつては認識することができない方式で作られ電子計算機による情報処理の用に供される»

instance (r : «第十二条».«記録») : Decidable («電磁的記録» r) := by
  unfold «電磁的記録»; infer_instance

namespace «第十二条»

/-- 添付した電磁的記録に関する事実。 -/
@[provision "12/3"]
structure «添付した電磁的記録» where
  /-- 経済産業省令（割賦販売法施行規則）で定める電磁的記録であるか（委任事項）。 -/
  «経済産業省令で定めるものである» : Bool
  deriving Repr, DecidableEq

/-- 定款の添付の方法。 -/
@[provision "12/2"]
inductive «定款の添付» where
  /-- 書面を添付した。 -/
  | «書面を添付した»
  /-- 書面に代えて電磁的記録を添付した。 -/
  | «電磁的記録を添付した» («添付した電磁的記録» : «添付した電磁的記録»)
  /-- 添付しなかつた。 -/
  | «添付しなかつた»
  deriving Repr, DecidableEq

/-- 申請書（又は第十九条第四項により準用する届出書）に添付する書類に関する事実。 -/
@[provision "12/2"]
structure «添付書類» where
  /-- 定款が作られている記録の方式。 -/
  «定款の記録» : «記録»
  /-- 定款の添付の方法。 -/
  «定款の添付» : «定款の添付»
  /-- 登記事項証明書を添付したか。 -/
  «登記事項証明書を添付した» : Bool
  /-- 前払式割賦販売契約約款を添付したか。 -/
  «前払式割賦販売契約約款を添付した» : Bool
  /-- 経済産業省令（割賦販売法施行規則）で定める書類を添付したか（委任事項）。 -/
  «経済産業省令で定める書類を添付した» : Bool
  /-- 登記事項証明書の添付を省略することができる場合として経済産業省令で定める場合に当たるか
  （委任事項）。 -/
  «登記事項証明書の添付を省略することができる経済産業省令で定める場合に当たる» : Bool
  deriving Repr, DecidableEq
attribute [provision "12/3", term "定款の添付の方法" paraphrase "書面に代えて電磁的記録" en "method of attaching the articles of incorporation"] «割賦販売法».«第十二条».«添付書類».«定款の添付»
attribute [provision "12/2", term "登記事項証明書を添付した" paraphrase "登記事項証明書" en "has attached a certificate of registered matters"] «割賦販売法».«第十二条».«添付書類».«登記事項証明書を添付した»
attribute [provision "12/2", term "前払式割賦販売契約約款を添付した" paraphrase "前払式割賦販売契約約款" en "has attached the prepaid installment sale contract terms"] «割賦販売法».«第十二条».«添付書類».«前払式割賦販売契約約款を添付した»
attribute [provision "12/2", term "経済産業省令で定める書類を添付した" paraphrase "経済産業省令で定める書類" en "has attached the documents specified by Order of the Ministry of Economy, Trade and Industry"] «割賦販売法».«第十二条».«添付書類».«経済産業省令で定める書類を添付した»

/-- 第三項: 経済産業省令で定める電磁的記録（割賦販売法施行規則が定める。）。 -/
@[provision "12/3", term "経済産業省令で定める電磁的記録" paraphrase "電磁的記録（経済産業省令で定めるものに限る。）" en "electronic or magnetic record specified by Order of the Ministry of Economy, Trade and Industry" status "delegated"]
def «経済産業省令で定める電磁的記録» (e : «添付した電磁的記録») : Prop :=
  e.«経済産業省令で定めるものである»

instance (e : «添付した電磁的記録») : Decidable («経済産業省令で定める電磁的記録» e) := by
  unfold «経済産業省令で定める電磁的記録»; infer_instance

/-- 第三項: 前項の場合において、定款が電磁的記録で作られているときは、書面に代えて電磁的記録
（経済産業省令で定めるものに限る。）を添付することができる。 -/
@[provision "12/3"]
def «第三項_電磁的記録を添付することができる» (a : «添付書類») : Prop :=
  «電磁的記録» a.«定款の記録»

instance (a : «添付書類») : Decidable («第三項_電磁的記録を添付することができる» a) := by
  unfold «第三項_電磁的記録を添付することができる»; infer_instance

/-- 第二項・第三項: 定款を添付した（書面、又は第三項により書面に代えて経済産業省令で定める
電磁的記録）。 -/
@[provision "12/3"]
def «定款を添付した» (a : «添付書類») : Prop :=
  match a.«定款の添付» with
  | .«書面を添付した» => True
  | .«電磁的記録を添付した» e =>
      «第三項_電磁的記録を添付することができる» a ∧ «経済産業省令で定める電磁的記録» e
  | .«添付しなかつた» => False

instance (a : «添付書類») : Decidable («定款を添付した» a) := by
  unfold «定款を添付した»; split <;> infer_instance

/-- 第二項ただし書: 経済産業省令で定める場合（割賦販売法施行規則が定める。）。 -/
@[provision "12/2", term "経済産業省令で定める場合" context "登記事項証明書の添付の省略" en "cases specified by Order of the Ministry of Economy, Trade and Industry where the certificate of registered matters may be omitted" status "delegated"]
def «第二項ただし書» (a : «添付書類») : Prop :=
  a.«登記事項証明書の添付を省略することができる経済産業省令で定める場合に当たる»

instance (a : «添付書類») : Decidable («第二項ただし書» a) := by
  unfold «第二項ただし書»; infer_instance

/-- 第二項: 定款、登記事項証明書（ただし書の場合は省略することができる。）、前払式割賦販売契約約款
その他経済産業省令で定める書類が添付されている。 -/
@[provision "12/2", term "許可申請書の添付書類" paraphrase "定款、登記事項証明書、前払式割賦販売契約約款その他経済産業省令で定める書類" en "documents attached to the application for permission"]
def «第二項の書類が添付されている» (a : «添付書類») : Prop :=
  «定款を添付した» a ∧
  (a.«登記事項証明書を添付した» = true ∨ «第二項ただし書» a) ∧
  a.«前払式割賦販売契約約款を添付した» = true ∧
  a.«経済産業省令で定める書類を添付した» = true

instance (a : «添付書類») : Decidable («第二項の書類が添付されている» a) := by
  unfold «第二項の書類が添付されている»; infer_instance

/-- 許可申請書の記載に関する事実。 -/
@[provision "12/1"]
structure «申請書» where
  /-- 第一号: 名称を記載したか。 -/
  «名称を記載した» : Bool
  /-- 第二号: 本店その他の営業所及び代理店の名称及び所在地を記載したか。 -/
  «本店その他の営業所及び代理店の名称及び所在地を記載した» : Bool
  /-- 第三号: 資本金又は出資の額を記載したか。 -/
  «資本金又は出資の額を記載した» : Bool
  /-- 第三号: 役員の氏名を記載したか。 -/
  «役員の氏名を記載した» : Bool
  /-- 第四号: 前払式割賦販売の方法により販売しようとする指定商品の種類を記載したか。 -/
  «販売しようとする指定商品の種類を記載した» : Bool
  /-- 第二項: 添付書類。 -/
  «添付書類» : «添付書類»
  deriving Repr, DecidableEq
attribute [provision "12/1/1", term "名称を記載した" paraphrase "名称" en "has stated the name"] «割賦販売法».«第十二条».«申請書».«名称を記載した»
attribute [provision "12/1/2", term "本店その他の営業所及び代理店の名称及び所在地を記載した" paraphrase "本店その他の営業所及び代理店の名称及び所在地" en "has stated the names and locations of the head office, other business offices and agencies"] «割賦販売法».«第十二条».«申請書».«本店その他の営業所及び代理店の名称及び所在地を記載した»
attribute [provision "12/1/3", term "資本金又は出資の額を記載した" paraphrase "資本金又は出資の額" en "has stated the amount of stated capital or contributions"] «割賦販売法».«第十二条».«申請書».«資本金又は出資の額を記載した»
attribute [provision "12/1/3", term "役員の氏名を記載した" paraphrase "役員の氏名" en "has stated the names of the officers"] «割賦販売法».«第十二条».«申請書».«役員の氏名を記載した»
attribute [provision "12/1/4", term "販売しようとする指定商品の種類を記載した" paraphrase "前払式割賦販売の方法により販売しようとする指定商品の種類" en "has stated the kinds of designated goods to be sold by prepaid installment sale"] «割賦販売法».«第十二条».«申請書».«販売しようとする指定商品の種類を記載した»

/-- 第十二条の判断に必要な、一の申請に関する事実。 -/
@[provision "12/1"]
structure «事実» where
  /-- 申請をする者。 -/
  «申請者» : «前払式割賦販売業者»
  /-- 前条の許可を受けようとする者であるか。 -/
  «前条の許可を受けようとする» : Bool
  /-- 申請書を経済産業大臣に提出したか。 -/
  «申請書を経済産業大臣に提出した» : Bool
  /-- 提出した申請書。 -/
  «申請書» : «申請書»
  deriving Repr, DecidableEq
attribute [provision "12/1", term "前条の許可を受けようとする" en "seeks the permission under the preceding Article"] «割賦販売法».«第十二条».«事実».«前条の許可を受けようとする»
attribute [provision "12/1", term "申請書を経済産業大臣に提出した" paraphrase "申請書を経済産業大臣に提出しなければならない" en "has submitted the application to the Minister of Economy, Trade and Industry"] «割賦販売法».«第十二条».«事実».«申請書を経済産業大臣に提出した»

/-- 第一項第一号: 名称。 -/
@[provision "12/1/1"]
def «第一項第一号» (s : «申請書») : Prop := s.«名称を記載した»

instance (s : «申請書») : Decidable («第一項第一号» s) := by
  unfold «第一項第一号»; infer_instance

/-- 第一項第二号: 本店その他の営業所及び代理店の名称及び所在地。 -/
@[provision "12/1/2"]
def «第一項第二号» (s : «申請書») : Prop :=
  s.«本店その他の営業所及び代理店の名称及び所在地を記載した»

instance (s : «申請書») : Decidable («第一項第二号» s) := by
  unfold «第一項第二号»; infer_instance

/-- 第一項第三号: 資本金又は出資の額及び役員の氏名。 -/
@[provision "12/1/3"]
def «第一項第三号» (s : «申請書») : Prop :=
  s.«資本金又は出資の額を記載した» ∧ s.«役員の氏名を記載した»

instance (s : «申請書») : Decidable («第一項第三号» s) := by
  unfold «第一項第三号»; infer_instance

/-- 第一項第四号: 前払式割賦販売の方法により販売しようとする指定商品の種類。 -/
@[provision "12/1/4"]
def «第一項第四号» (s : «申請書») : Prop := s.«販売しようとする指定商品の種類を記載した»

instance (s : «申請書») : Decidable («第一項第四号» s) := by
  unfold «第一項第四号»; infer_instance

/-- 第一項: 次の事項（各号のすべて）を記載した申請書である。 -/
@[provision "12/1"]
def «第一項各号の事項を記載した» (s : «申請書») : Prop :=
  «第一項第一号» s ∧ «第一項第二号» s ∧ «第一項第三号» s ∧ «第一項第四号» s

instance (s : «申請書») : Decidable («第一項各号の事項を記載した» s) := by
  unfold «第一項各号の事項を記載した»; infer_instance

/-- 第一項: 前条の許可を受けようとする者である。 -/
@[provision "12/1"]
def «前条の許可を受けようとする者» (x : «事実») : Prop := x.«前条の許可を受けようとする»

instance (x : «事実») : Decidable («前条の許可を受けようとする者» x) := by
  unfold «前条の許可を受けようとする者»; infer_instance

/-- 第一項: 前条の許可を受けようとする者は、次の事項を記載した申請書を経済産業大臣に提出しなければ
ならない（期限の定めはない。）。 -/
@[provision "12/1", term "前払式割賦販売業の許可の申請" paraphrase "申請書を経済産業大臣に提出しなければならない" en "application for permission for prepaid installment sale business"]
def «第一項の義務» (x : «事実») : Option Deadline :=
  if «前条の許可を受けようとする者» x then some .continuing else none

/-- 第一項の義務を守つている: 各号の事項を記載した申請書を経済産業大臣に提出した。 -/
@[provision "12/1"]
def «第一項の義務を守つている» (x : «事実») : Prop :=
  ∀ _d ∈ («第一項の義務» x).toList,
    x.«申請書を経済産業大臣に提出した» = true ∧ «第一項各号の事項を記載した» x.«申請書»

instance (x : «事実») : Decidable («第一項の義務を守つている» x) := by
  unfold «第一項の義務を守つている»; infer_instance

/-- 第二項: 前項の申請書には、定款、登記事項証明書、前払式割賦販売契約約款その他経済産業省令で
定める書類を添付しなければならない。ただし、経済産業省令で定める場合は、登記事項証明書の添付を
省略することができる。義務は前項の申請書を提出する者に生ずる。 -/
@[provision "12/2"]
def «第二項の義務» (x : «事実») : Option Deadline :=
  if «前条の許可を受けようとする者» x then some .continuing else none

/-- 第二項の義務を守つている。 -/
@[provision "12/2"]
def «第二項の義務を守つている» (x : «事実») : Prop :=
  ∀ _d ∈ («第二項の義務» x).toList, «第二項の書類が添付されている» x.«申請書».«添付書類»

instance (x : «事実») : Decidable («第二項の義務を守つている» x) := by
  unfold «第二項の義務を守つている»; infer_instance

end «第十二条»

end «割賦販売法»
