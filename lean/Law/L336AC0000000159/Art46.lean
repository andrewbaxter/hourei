import Horei
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art36
import Law.L322AC0000000005.Organs
import Law.L411AC0000000099.Organs

/-!
# 割賦販売法 第四十六条（主務大臣） — 事項ごとの主務大臣

第一項各号を符号化する。この法律の一の事項について、その主務大臣の一覧を返す `«主務大臣»` と、ある行政機関が
その事項の主務大臣であるかの `«主務大臣である»` を定める。第四十条・第四十七条・第四十八条はこれを用いる。

関係による符号化（`Horei.Relation`）:
* この法律の一の事項は実体（`«事項»`）であり、その事項が係る商品・権利・役務（第二条の `«目的物»`）、第三十六条
  の規定による諮問に関する事項であればその諮問を要するかもしれない立案等（第三十六条の `«立案等»`）、並びに
  当該商品の流通を所掌する大臣等は、その事項についての事実（`«第四十六条の事実»`）として問う。規定は事項を `«事項»`
  として受け取る。
* 大臣は行政機関（`«国家行政組織法».«行政機関»`）である。本条が名指す経済産業大臣・内閣総理大臣は既存の定数
  （`«経済産業省設置法».«経済産業大臣»`・`«内閣法».«内閣総理大臣»`）を用いる。参照符号化の列挙型 `«大臣»`
  （内閣総理大臣及び各省大臣）は、行政機関の実体に置き換えたので置かない。どの大臣が「当該商品の流通を所掌する」
  か、「当該権利に係る施設又は役務の提供を行う事業を所管する」か、「当該役務の提供を行う事業を所管する」かは
  各省設置法の定めによるもので、同法は符号化されていないので、事項ごとに行政機関の一覧を事実として問う（共管の
  場合は複数）。各一覧は事項が係る目的物がその別であるときだけ用いる。
* 事項が係る商品・権利・役務は第二条の `«目的物»`（他の人を含まない値）で表す。第二号の「指定権利」は第二条
  第五項の定義で判断する。第一号・第三号は「商品」「役務」であり、指定商品・指定役務に限らない。
* 参照符号化の `«事項の別»`（第三十六条の諮問に関する事項であるか、その他の事項であるかの列挙型で、前者が
  立案等の記録を持つもの）は、その事項に係る立案等を返す一の事実（`«諮問に関する立案等»`、その他の事項では
  none）とした。第四号・第五号の「第三十六条第一項（第二項）の規定による…諮問に関する事項」は、その立案等に
  ついて第三十六条の定義（`«第一項_諮問を要する立案等»`・`«第二項_諮問を要する立案»`）で判断する。第四号・
  第五号の「当該商品」「当該権利」「当該役務」は、その事項が係る目的物と読む。第五号の事項は第四号と別の事項と
  して内閣総理大臣を加え、第四号・第五号は第一号から第三号までに優先する（同じ目的物について主務大臣は同じで
  あり、第五号は内閣総理大臣を加える。）。
* 返す一覧は重複を除く（経済産業大臣が流通を所掌する大臣でもある場合等）。いずれの号にも当たらない事項
  （指定権利でない権利に係る事項で第三十六条の諮問に関しないもの）では空の一覧とする。
* 第三十六条は義務を負う主務大臣を引数として受け取り、それが主務大臣であるかを本条に委ねている。本条は第四号・
  第五号の事項について、受け取った行政機関がその事項の主務大臣であるときに限り同条の義務を課す定義
  （`«第四号の主務大臣の諮問の義務»`・`«第五号の主務大臣の諮問の義務»`）を置いて、これを判断する。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第四十六条»

/-! ## 事実 -/

/-- 第一項: この法律の一の事項（主務大臣が定まる単位）。 -/
@[provision "46/1/1", term "事項" en "matter", entity]
structure «事項» where
  deriving Repr, DecidableEq

/-- 第四十六条の判断に必要な、この法律の事項とそれに係る目的物・大臣に関する事実。第四号・第五号の事項に
係る立案等は、第三十六条の事実で判断する。 -/
@[provision "46/1", situation]
structure «第四十六条の事実» extends «第三十六条».«第三十六条の事実» where
  /-- 第四号・第五号: その事項が第三十六条の規定による諮問に関する事項であるときは、諮問を要するかもしれない
  その立案又は定め（それ以外の事項では none）。 -/
  «諮問に関する立案等» : Ref «事項» → Option (Ref «第三十六条».«立案等»)
  /-- その事項が係る商品、権利又は役務。 -/
  «係る目的物» : Ref «事項» → «目的物»
  /-- 当該商品の流通を所掌する大臣（各省設置法による。商品に係る事項についてだけ問う。）。 -/
  «当該商品の流通を所掌する大臣» : Ref «事項» → List (Ref «国家行政組織法».«行政機関»)
  /-- 当該権利に係る施設又は役務の提供を行う事業を所管する大臣（各省設置法による。権利に係る事項に
  ついてだけ問う。）。 -/
  «当該権利に係る施設又は役務の提供を行う事業を所管する大臣» :
    Ref «事項» → List (Ref «国家行政組織法».«行政機関»)
  /-- 当該役務の提供を行う事業を所管する大臣（各省設置法による。役務に係る事項についてだけ問う。）。 -/
  «当該役務の提供を行う事業を所管する大臣» : Ref «事項» → List (Ref «国家行政組織法».«行政機関»)
attribute [provision "46/1/4", term "諮問に関する事項" en "drafting to which the matter of consultation relates"] «割賦販売法».«第四十六条».«第四十六条の事実».«諮問に関する立案等»
attribute [provision "46/1/1", term "商品に係る事項" en "goods, right or service to which the matter relates (a matter relating to goods)"] «割賦販売法».«第四十六条».«第四十六条の事実».«係る目的物»
attribute [provision "46/1/1", term "当該商品の流通を所掌する大臣" en "minister in charge of the distribution of the goods"] «割賦販売法».«第四十六条».«第四十六条の事実».«当該商品の流通を所掌する大臣»
attribute [provision "46/1/2", term "当該権利に係る施設又は役務の提供を行う事業を所管する大臣" en "minister with jurisdiction over the business providing the facilities or services relating to the right"] «割賦販売法».«第四十六条».«第四十六条の事実».«当該権利に係る施設又は役務の提供を行う事業を所管する大臣»
attribute [provision "46/1/3", term "当該役務の提供を行う事業を所管する大臣" en "minister with jurisdiction over the business providing the service"] «割賦販売法».«第四十六条».«第四十六条の事実».«当該役務の提供を行う事業を所管する大臣»

/-- 第一項各号: 当該商品の流通を所掌する大臣、当該権利に係る施設若しくは役務の提供を行う事業を所管する
大臣又は当該役務の提供を行う事業を所管する大臣（事項が係る目的物の別による）。 -/
@[provision "46/1/4", term "当該商品の流通を所掌する大臣、当該権利に係る施設若しくは役務の提供を行う事業を所管する大臣又は当該役務の提供を行う事業を所管する大臣"
    en "the minister in charge of the distribution of the goods, the minister with jurisdiction over the business providing the facilities or services relating to the right, or the minister with jurisdiction over the business providing the service"]
def «所掌し又は所管する大臣» (w : «第四十六条の事実») («事項» : Ref «事項») :
    List (Ref «国家行政組織法».«行政機関») :=
  match w.«係る目的物» «事項» with
  | .«商品» _ => w.«当該商品の流通を所掌する大臣» «事項»
  | .«権利» _ => w.«当該権利に係る施設又は役務の提供を行う事業を所管する大臣» «事項»
  | .«役務» _ => w.«当該役務の提供を行う事業を所管する大臣» «事項»

/-! ## 各号の事項 -/

/-- 第一号: 商品に係る事項。 -/
@[provision "46/1/1", term "商品に係る事項" en "matter relating to goods"]
def «第一号_商品に係る事項» (w : «第四十六条の事実») («事項» : Ref «事項») : Prop :=
  match w.«係る目的物» «事項» with
  | .«商品» _ => True
  | _ => False

instance (w : «第四十六条の事実») (x : Ref «事項») : Decidable («第一号_商品に係る事項» w x) := by
  unfold «第一号_商品に係る事項»; split <;> infer_instance

/-- 第二号: 指定権利に係る事項。 -/
@[provision "46/1/2", term "指定権利に係る事項" en "matter relating to designated rights"]
def «第二号_指定権利に係る事項» (w : «第四十六条の事実») («事項» : Ref «事項») : Prop :=
  match w.«係る目的物» «事項» with
  | .«権利» r => «指定権利» r
  | _ => False

instance (w : «第四十六条の事実») (x : Ref «事項») : Decidable («第二号_指定権利に係る事項» w x) := by
  unfold «第二号_指定権利に係る事項»; split <;> infer_instance

/-- 第三号: 役務に係る事項。 -/
@[provision "46/1/3", term "役務に係る事項" en "matter relating to services"]
def «第三号_役務に係る事項» (w : «第四十六条の事実») («事項» : Ref «事項») : Prop :=
  match w.«係る目的物» «事項» with
  | .«役務» _ => True
  | _ => False

instance (w : «第四十六条の事実») (x : Ref «事項») : Decidable («第三号_役務に係る事項» w x) := by
  unfold «第三号_役務に係る事項»; split <;> infer_instance

/-- 第四号: 第三十六条第一項の規定による消費経済審議会への諮問に関する事項。 -/
@[provision "46/1/4", term "第三十六条第一項の規定による消費経済審議会への諮問に関する事項"
    en "matter concerning consultation with the Consumer Economy Council under Article 36(1)"]
def «第四号_第三十六条第一項の諮問に関する事項» (w : «第四十六条の事実») («事項» : Ref «事項») : Prop :=
  ∃ r ∈ (w.«諮問に関する立案等» «事項»).toList, «第三十六条».«第一項_諮問を要する立案等» w.«to第三十六条の事実» r

instance (w : «第四十六条の事実») (x : Ref «事項») :
    Decidable («第四号_第三十六条第一項の諮問に関する事項» w x) := by
  unfold «第四号_第三十六条第一項の諮問に関する事項»; infer_instance

/-- 第五号: 第三十六条第二項の規定による消費経済審議会及び消費者委員会への諮問に関する事項。 -/
@[provision "46/1/5", term "第三十六条第二項の規定による消費経済審議会及び消費者委員会への諮問に関する事項"
    en "matter concerning consultation with the Consumer Economy Council and the Consumer Commission under Article 36(2)"]
def «第五号_第三十六条第二項の諮問に関する事項» (w : «第四十六条の事実») («事項» : Ref «事項») : Prop :=
  ∃ r ∈ (w.«諮問に関する立案等» «事項»).toList, «第三十六条».«第二項_諮問を要する立案» w.«to第三十六条の事実» r

instance (w : «第四十六条の事実») (x : Ref «事項») :
    Decidable («第五号_第三十六条第二項の諮問に関する事項» w x) := by
  unfold «第五号_第三十六条第二項の諮問に関する事項»; infer_instance

/-! ## 各号の主務大臣 -/

/-- 第一号: 商品に係る事項については、経済産業大臣及び当該商品の流通を所掌する大臣（商品に係る事項でなければ空）。 -/
@[provision "46/1/1", term "商品に係る事項については、経済産業大臣及び当該商品の流通を所掌する大臣"
    en "for matters relating to goods, the Minister of Economy, Trade and Industry and the minister in charge of the distribution of the goods"]
def «第一号の主務大臣» (w : «第四十六条の事実») («事項» : Ref «事項») : List (Ref «国家行政組織法».«行政機関») :=
  if «第一号_商品に係る事項» w «事項» then «経済産業省設置法».«経済産業大臣» :: w.«当該商品の流通を所掌する大臣» «事項» else []

/-- 第二号: 指定権利に係る事項については、経済産業大臣及び当該権利に係る施設又は役務の提供を行う事業を所管する大臣（指定権利に係る事項でなければ空）。 -/
@[provision "46/1/2", term "指定権利に係る事項については、経済産業大臣及び当該権利に係る施設又は役務の提供を行う事業を所管する大臣"
    en "for matters relating to designated rights, the Minister of Economy, Trade and Industry and the minister with jurisdiction over the business providing the facilities or services relating to the right"]
def «第二号の主務大臣» (w : «第四十六条の事実») («事項» : Ref «事項») : List (Ref «国家行政組織法».«行政機関») :=
  if «第二号_指定権利に係る事項» w «事項» then «経済産業省設置法».«経済産業大臣» :: w.«当該権利に係る施設又は役務の提供を行う事業を所管する大臣» «事項» else []

/-- 第三号: 役務に係る事項については、経済産業大臣及び当該役務の提供を行う事業を所管する大臣（役務に係る事項でなければ空）。 -/
@[provision "46/1/3", term "役務に係る事項については、経済産業大臣及び当該役務の提供を行う事業を所管する大臣"
    en "for matters relating to services, the Minister of Economy, Trade and Industry and the minister with jurisdiction over the business providing the service"]
def «第三号の主務大臣» (w : «第四十六条の事実») («事項» : Ref «事項») : List (Ref «国家行政組織法».«行政機関») :=
  if «第三号_役務に係る事項» w «事項» then «経済産業省設置法».«経済産業大臣» :: w.«当該役務の提供を行う事業を所管する大臣» «事項» else []

/-- 第四号: 経済産業大臣及び当該商品の流通を所掌する大臣、当該権利に係る施設若しくは役務の提供を行う
事業を所管する大臣又は当該役務の提供を行う事業を所管する大臣。 -/
@[provision "46/1/4", term "経済産業大臣及び当該商品の流通を所掌する大臣、当該権利に係る施設若しくは役務の提供を行う事業を所管する大臣又は当該役務の提供を行う事業を所管する大臣"
    en "the Minister of Economy, Trade and Industry and the minister in charge of the distribution of the goods, the minister with jurisdiction over the business providing the facilities or services relating to the right, or the minister with jurisdiction over the business providing the service"]
def «第四号の主務大臣» (w : «第四十六条の事実») («事項» : Ref «事項») : List (Ref «国家行政組織法».«行政機関») :=
  «経済産業省設置法».«経済産業大臣» :: «所掌し又は所管する大臣» w «事項»

/-- 第五号: 経済産業大臣、内閣総理大臣及び当該商品の流通を所掌する大臣、当該権利に係る施設若しくは役務
の提供を行う事業を所管する大臣又は当該役務の提供を行う事業を所管する大臣。 -/
@[provision "46/1/5", term "経済産業大臣、内閣総理大臣及び当該商品の流通を所掌する大臣、当該権利に係る施設若しくは役務の提供を行う事業を所管する大臣又は当該役務の提供を行う事業を所管する大臣"
    en "the Minister of Economy, Trade and Industry, the Prime Minister and the minister in charge of the distribution of the goods, the minister with jurisdiction over the business providing the facilities or services relating to the right, or the minister with jurisdiction over the business providing the service"]
def «第五号の主務大臣» (w : «第四十六条の事実») («事項» : Ref «事項») : List (Ref «国家行政組織法».«行政機関») :=
  «経済産業省設置法».«経済産業大臣» :: «内閣法».«内閣総理大臣» :: «所掌し又は所管する大臣» w «事項»

/-! ## 第一項 -/

/-- 第一項: この法律において主務大臣は、次のとおりとする（その事項に当たる各号の主務大臣の和。各号は重なり得る。
重複を除く。いずれの号にも当たらない事項では空）。 -/
@[provision "46/1", term "この法律において主務大臣は、次のとおりとする" en "in this Act, the competent ministers are as follows"]
def «主務大臣» (w : «第四十六条の事実») («事項» : Ref «事項») : List (Ref «国家行政組織法».«行政機関») :=
  List.eraseDups
    ((if «第五号_第三十六条第二項の諮問に関する事項» w «事項» then «第五号の主務大臣» w «事項» else []) ++
    (if «第四号_第三十六条第一項の諮問に関する事項» w «事項» then «第四号の主務大臣» w «事項» else []) ++
    «第一号の主務大臣» w «事項» ++ «第二号の主務大臣» w «事項» ++ «第三号の主務大臣» w «事項»)

/-- 第一項: 行政機関 `«主務大臣»` が事項 `«事項»` の主務大臣である。 -/
@[provision "46/1", term "主務大臣" en "is a competent minister"]
def «主務大臣である» (w : «第四十六条の事実») («事項» : Ref «事項»)
    («主務大臣» : Ref «国家行政組織法».«行政機関») : Prop :=
  «主務大臣» ∈ «第四十六条».«主務大臣» w «事項»

instance (w : «第四十六条の事実») (x : Ref «事項») (m : Ref «国家行政組織法».«行政機関») :
    Decidable («主務大臣である» w x m) := by
  unfold «主務大臣である»; infer_instance

/-! ## 第三十六条の義務を負う主務大臣 -/

/-- 第四号: 第三十六条第一項の規定による消費経済審議会への諮問に関する事項の主務大臣は、同項の諮問の義務を
負う（受け取った行政機関がその事項の主務大臣であるときに限り、その事項に係る立案等について同項の義務を課す。）。 -/
@[provision "46/1/4", term "第三十六条第一項の規定による消費経済審議会への諮問に関する事項については、経済産業大臣及び当該商品の流通を所掌する大臣、当該権利に係る施設若しくは役務の提供を行う事業を所管する大臣又は当該役務の提供を行う事業を所管する大臣"
    en "for matters concerning consultation with the Consumer Economy Council under Article 36(1), the Minister of Economy, Trade and Industry and the minister in charge of the distribution of the goods, the minister with jurisdiction over the business providing the facilities or services relating to the right, or the minister with jurisdiction over the business providing the service (who bear that duty to consult)"]
def «第四号の主務大臣の諮問の義務» (w : «第四十六条の事実») («事項» : Ref «事項»)
    («主務大臣» : Ref «国家行政組織法».«行政機関») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match w.«諮問に関する立案等» «事項» with
  | some r =>
    if «主務大臣である» w «事項» «主務大臣» then «第三十六条».«第一項の義務» w.«to第三十六条の事実» r «主務大臣»
    else none
  | none => none

/-- 第五号: 第三十六条第二項の規定による消費経済審議会及び消費者委員会への諮問に関する事項の主務大臣は、
同項の諮問の義務を負う（受け取った行政機関がその事項の主務大臣であるときに限る。）。 -/
@[provision "46/1/5", term "第三十六条第二項の規定による消費経済審議会及び消費者委員会への諮問に関する事項については、経済産業大臣、内閣総理大臣及び当該商品の流通を所掌する大臣、当該権利に係る施設若しくは役務の提供を行う事業を所管する大臣又は当該役務の提供を行う事業を所管する大臣"
    en "for matters concerning consultation with the Consumer Economy Council and the Consumer Commission under Article 36(2), the Minister of Economy, Trade and Industry, the Prime Minister and the minister in charge of the distribution of the goods, the minister with jurisdiction over the business providing the facilities or services relating to the right, or the minister with jurisdiction over the business providing the service (who bear that duty to consult)"]
def «第五号の主務大臣の諮問の義務» (w : «第四十六条の事実») («事項» : Ref «事項»)
    («主務大臣» : Ref «国家行政組織法».«行政機関») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  match w.«諮問に関する立案等» «事項» with
  | some r =>
    if «主務大臣である» w «事項» «主務大臣» then «第三十六条».«第二項の義務» w.«to第三十六条の事実» r «主務大臣»
    else none
  | none => none

end «第四十六条»

end «割賦販売法»
