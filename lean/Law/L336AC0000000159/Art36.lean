import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs

/-!
# 割賦販売法 第三十六条（消費経済審議会及び消費者委員会への諮問） — 政令の立案等に先立つ主務大臣の諮問義務

第一項（消費経済審議会への諮問）と第二項（消費経済審議会及び消費者委員会への諮問）を符号化する。

関係による符号化（`Horei.Relation`）:
* 主務大臣が立案をし又は定めようとする一の政令又は定めは実体（`«立案等»`）であり、それがどの規定に規定する
  政令（又は第九条の割合・期間の定め）であるか、立案等をする日、政令で定めるところにより諮問したかは、
  その立案等についての事実（`«第三十六条の事実»`）として問う。立案等は列挙の政令の立案又は第九条の定めに限る（列挙は閉じており、「いずれにも当たらない」構成子も none も置かない。）。本条が名指すのは政令そのもの（立案の対象である
  法令）であつて、その政令が定める内容（金額、指定商品等）ではない。参照先の定義（第三十五条の三の十九
  第四項の `«第四項の政令で定める金額»` 等）は、個々の支払や取引についてその政令が定めるものを読むもので、
  ある立案がその政令の制定又は改廃の立案であるかを決めないので、呼ばない。
* 本条が名指す消費経済審議会及び消費者委員会は行政機関（`«国家行政組織法».«行政機関»`）の定数（`named%`）
  とし、本条で宣言する（設置する法令は符号化されていない。）。諮問は、立案等と諮問を受けた機関との関係
  （`«諮問した日»`）として問う。参照版の「消費経済審議会に諮問した日」「消費者委員会に諮問した日」は、それぞれ
  その機関についてのこの関係を読む定義とした。他の機関への諮問は、本条の諮問とならない。
* 主務大臣は義務を負う行政機関であり、規定はこれを `«主務大臣»` として受け取る（義務者）。誰が主務大臣で
  あるかは第四十六条（同条第一項第四号・第五号は本条の諮問に関する事項の主務大臣を定め、本条の定義を用いる）
  が定める。第四十六条が本条を参照するので、本条は同条を import せず、受け取った行政機関が主務大臣であるかは
  同条が判断する。
* 「立案をし、又は…定めようとするときは、…諮問しなければならない」は、その立案又は定めに先立つ義務
  （`.inAdvanceOf` 立案又は定めをする日）とする。諮問は審議会等の権利に対応する義務ではないので、特定の者に
  対して負うものとしない（`owedTo := .none`）。第二項は両機関への諮問を一の義務とし、両機関に期限内に
  諮問し、かつ、政令で定めるところによつたときに守られたとする。「政令で定めるところにより」は政令への
  委任事項であり、同令は符号化されていないので `status "delegated"` の入力とする。
* 括弧書「第三十五条の三の六十二において準用する場合を含む。」は第十五条第一項第二号を、「密接関係者の
  定めに係るものに限る。」は第四十条第十項を限定するものと読む（スケルトンの既定の読み方）。
* 未符号化の参照先: 第三十五条の三の二十六、第三十五条の三の六十二、第四十条はまだ符号化されていない。
  本条はそれらの政令を立案の対象として名指すだけであり、その内容を用いないので、列挙型の構成子として
  表す。
-/



open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十六条»

/-! ## 機関 -/

/-- 第一項: 消費経済審議会（主務大臣の諮問を受ける審議会）。 -/
@[provision "36/1", term "消費経済審議会" en "Consumer Economy Council"]
def «消費経済審議会» : Ref «国家行政組織法».«行政機関» := named% "消費経済審議会"

/-- 第二項: 消費者委員会（主務大臣の諮問を受ける委員会）。 -/
@[provision "36/2", term "消費者委員会" en "Consumer Commission"]
def «消費者委員会» : Ref «国家行政組織法».«行政機関» := named% "消費者委員会"

/-! ## 事実 -/

/-- 第三十六条: 主務大臣が制定若しくは改廃の立案をしようとする政令の別、又は定めようとする第九条の
割合若しくは期間。 -/
@[provision "36/1", term "に規定する政令" en "the Cabinet Order prescribed in (the listed provisions)"]
inductive «立案等の対象» where
  /-- 第一項: 第七条に規定する政令。 -/
  | «第七条の政令»
  /-- 第一項: 第十一条第一号に規定する政令。 -/
  | «第十一条第一号の政令»
  /-- 第一項: 第十五条第一項第二号に規定する政令。 -/
  | «第十五条第一項第二号の政令»
  /-- 第一項括弧書: 第三十五条の三の六十二において準用する第十五条第一項第二号に規定する政令。 -/
  | «第三十五条の三の六十二において準用する第十五条第一項第二号の政令»
  /-- 第一項: 第三十三条の二第一項第三号に規定する政令。 -/
  | «第三十三条の二第一項第三号の政令»
  /-- 第一項: 第三十五条の三の二十六第一項第二号に規定する政令。 -/
  | «第三十五条の三の二十六第一項第二号の政令»
  /-- 第一項: 第三十五条の三の六十一第一号に規定する政令。 -/
  | «第三十五条の三の六十一第一号の政令»
  /-- 第一項: 第四十条第十項に規定する政令（密接関係者の定めに係るものに限る。）。 -/
  | «第四十条第十項の政令_密接関係者の定めに係るもの»
  /-- 第一項: 第九条の割合又は期間の定め。 -/
  | «第九条の割合又は期間»
  /-- 第二項: 第二条第五項に規定する政令。 -/
  | «第二条第五項の政令»
  /-- 第二項: 第二条第六項に規定する政令。 -/
  | «第二条第六項の政令»
  /-- 第二項: 第三十条の四第四項に規定する政令。 -/
  | «第三十条の四第四項の政令»
  /-- 第二項: 第三十条の五第二項に規定する政令。 -/
  | «第三十条の五第二項の政令»
  /-- 第二項: 第三十五条の三の十九第四項に規定する政令。 -/
  | «第三十五条の三の十九第四項の政令»
  deriving Repr, DecidableEq

attribute [provision "36/1", term "第七条" en "Article 7"] «割賦販売法».«第三十六条».«立案等の対象».«第七条の政令»
attribute [provision "36/1", term "第十一条第一号" en "Article 11(i)"] «割賦販売法».«第三十六条».«立案等の対象».«第十一条第一号の政令»
attribute [provision "36/1", term "第十五条第一項第二号" en "Article 15(1)(ii)"] «割賦販売法».«第三十六条».«立案等の対象».«第十五条第一項第二号の政令»
attribute [provision "36/1", term "第三十五条の三の六十二において準用する場合" en "where applied mutatis mutandis under Article 35-3-62"] «割賦販売法».«第三十六条».«立案等の対象».«第三十五条の三の六十二において準用する第十五条第一項第二号の政令»
attribute [provision "36/1", term "第三十三条の二第一項第三号" en "Article 33-2(1)(iii)"] «割賦販売法».«第三十六条».«立案等の対象».«第三十三条の二第一項第三号の政令»
attribute [provision "36/1", term "第三十五条の三の二十六第一項第二号" en "Article 35-3-26(1)(ii)"] «割賦販売法».«第三十六条».«立案等の対象».«第三十五条の三の二十六第一項第二号の政令»
attribute [provision "36/1", term "第三十五条の三の六十一第一号" en "Article 35-3-61(i)"] «割賦販売法».«第三十六条».«立案等の対象».«第三十五条の三の六十一第一号の政令»
attribute [provision "36/1", term "第四十条第十項（密接関係者の定めに係るものに限る。）" en "Article 40(10) (limited to the provisions on closely related persons)"] «割賦販売法».«第三十六条».«立案等の対象».«第四十条第十項の政令_密接関係者の定めに係るもの»
attribute [provision "36/1", term "第九条の割合若しくは期間" en "the rate or period under Article 9"] «割賦販売法».«第三十六条».«立案等の対象».«第九条の割合又は期間»
attribute [provision "36/2", term "第二条第五項" en "Article 2(5)"] «割賦販売法».«第三十六条».«立案等の対象».«第二条第五項の政令»
attribute [provision "36/2", term "第六項" en "paragraph (6) (of Article 2)"] «割賦販売法».«第三十六条».«立案等の対象».«第二条第六項の政令»
attribute [provision "36/2", term "第三十条の四第四項" en "Article 30-4(4)"] «割賦販売法».«第三十六条».«立案等の対象».«第三十条の四第四項の政令»
attribute [provision "36/2", term "第三十条の五第二項" en "Article 30-5(2)"] «割賦販売法».«第三十六条».«立案等の対象».«第三十条の五第二項の政令»
attribute [provision "36/2", term "第三十五条の三の十九第四項" en "Article 35-3-19(4)"] «割賦販売法».«第三十六条».«立案等の対象».«第三十五条の三の十九第四項の政令»

/-- 第三十六条: 主務大臣がしようとする一の政令の制定若しくは改廃の立案又は第九条の割合若しくは期間の
定め。 -/
@[provision "36/1", term "立案" en "drafting", entity]
structure «立案等» where
  deriving Repr, DecidableEq

/-- 第三十六条の判断に必要な、立案等とそれについての諮問に関する事実。 -/
@[provision "36", situation]
structure «第三十六条の事実» where
  /-- 立案をし、又は定めようとする政令又は定めの別。 -/
  «対象» : Ref «立案等» → «立案等の対象»
  /-- その立案をし、又は定めをする日。 -/
  «立案等をする日» : Ref «立案等» → Date
  /-- その立案等について、その機関に諮問した日（諮問していなければ none）。 -/
  «諮問した日» : («立案等» : Ref «立案等») → («諮問を受けた機関» : Ref «国家行政組織法».«行政機関») →
    Option Date
  /-- 第二項: 政令（割賦販売法施行令）で定めるところにより諮問したか（委任事項。第二項の諮問について
  だけ問う。）。 -/
  «政令で定めるところにより諮問した» : Ref «立案等» → Bool
attribute [provision "36/1", term "に規定する政令の制定若しくは改廃の立案をし、又は第九条の割合若しくは期間を定め" en "drafting the enactment, amendment or repeal of the Cabinet Order prescribed in (the listed provisions), or determining the rate or period under Article 9 (what is drafted)"] «割賦販売法».«第三十六条».«第三十六条の事実».«対象»
attribute [provision "36/1", term "立案をし、又は第九条の割合若しくは期間を定め" actor "主務大臣" en "draft, or determine the rate or period under Article 9 (the date of doing so)"] «割賦販売法».«第三十六条».«第三十六条の事実».«立案等をする日»
attribute [provision "36/2", term "消費経済審議会及び消費者委員会に諮問し" actor "主務大臣" en "consult the Consumer Economy Council and the Consumer Commission (the date of consulting an organ)"] «割賦販売法».«第三十六条».«第三十六条の事実».«諮問した日»
attribute [provision "36/2", term "政令で定めるところにより" en "as prescribed by Cabinet Order" status "delegated"] «割賦販売法».«第三十六条».«第三十六条の事実».«政令で定めるところにより諮問した»

/-- 第一項: 消費経済審議会に諮問した日（諮問していなければ none）。 -/
@[provision "36/1", term "消費経済審議会に諮問し" actor "主務大臣"
    en "consult the Consumer Economy Council (the date of consulting it)"]
def «消費経済審議会に諮問した日» (w : «第三十六条の事実») («立案等» : Ref «立案等») : Option Date :=
  w.«諮問した日» «立案等» «消費経済審議会»

/-- 第二項: 消費者委員会に諮問した日（諮問していなければ none）。 -/
@[provision "36/2", term "消費者委員会に諮問し" actor "主務大臣"
    en "consult the Consumer Commission (the date of consulting it)"]
def «消費者委員会に諮問した日» (w : «第三十六条の事実») («立案等» : Ref «立案等») : Option Date :=
  w.«諮問した日» «立案等» «消費者委員会»

/-! ## 第一項 -/

/-- 第一項: 第七条、第十一条第一号、第十五条第一項第二号（第三十五条の三の六十二において準用する場合を
含む。）、第三十三条の二第一項第三号、第三十五条の三の二十六第一項第二号、第三十五条の三の六十一第一号
若しくは第四十条第十項（密接関係者の定めに係るものに限る。）に規定する政令の制定若しくは改廃の立案を
し、又は第九条の割合若しくは期間を定めようとするとき。 -/
@[provision "36/1", term "第七条、第十一条第一号、第十五条第一項第二号（第三十五条の三の六十二において準用する場合を含む。）、第三十三条の二第一項第三号、第三十五条の三の二十六第一項第二号、第三十五条の三の六十一第一号若しくは第四十条第十項（密接関係者の定めに係るものに限る。）に規定する政令の制定若しくは改廃の立案をし、又は第九条の割合若しくは期間を定めようとするときは"
    en "when drafting the enactment, amendment or repeal of the Cabinet Order prescribed in Article 7, 11(i), 15(1)(ii) (including where applied under Article 35-3-62), 33-2(1)(iii), 35-3-26(1)(ii), 35-3-61(i) or 40(10) (limited to closely related persons), or when intending to determine the rate or period under Article 9"]
def «第一項_諮問を要する立案等» (w : «第三十六条の事実») («立案等» : Ref «立案等») : Prop :=
  w.«対象» «立案等» ∈ [.«第七条の政令», .«第十一条第一号の政令», .«第十五条第一項第二号の政令»,
    .«第三十五条の三の六十二において準用する第十五条第一項第二号の政令»,
    .«第三十三条の二第一項第三号の政令», .«第三十五条の三の二十六第一項第二号の政令»,
    .«第三十五条の三の六十一第一号の政令», .«第四十条第十項の政令_密接関係者の定めに係るもの»,
    .«第九条の割合又は期間»]

instance (w : «第三十六条の事実») (x : Ref «立案等») : Decidable («第一項_諮問を要する立案等» w x) := by
  unfold «第一項_諮問を要する立案等»; infer_instance

/-- 第一項: 主務大臣は、前記の立案をし、又は定めようとするときは、（あらかじめ）消費経済審議会に
諮問しなければならない。義務者: 主務大臣。特定の者に対して負う義務ではない。 -/
@[provision "36/1", term "主務大臣は、第七条、第十一条第一号、第十五条第一項第二号（第三十五条の三の六十二において準用する場合を含む。）、第三十三条の二第一項第三号、第三十五条の三の二十六第一項第二号、第三十五条の三の六十一第一号若しくは第四十条第十項（密接関係者の定めに係るものに限る。）に規定する政令の制定若しくは改廃の立案をし、又は第九条の割合若しくは期間を定めようとするときは、消費経済審議会に諮問しなければならない"
    en "the competent minister must consult the Consumer Economy Council when drafting the enactment, amendment or repeal of the listed Cabinet Orders or when intending to determine the rate or period under Article 9"]
def «第一項の義務» (w : «第三十六条の事実») («立案等» : Ref «立案等»)
    («主務大臣» : Ref «国家行政組織法».«行政機関») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一項_諮問を要する立案等» w «立案等» then
    some { obligor := .organ «主務大臣», owedTo := .none,
           deadline := .inAdvanceOf (w.«立案等をする日» «立案等») }
  else none

/-- 第一項の義務が生じているときは、立案又は定めの日までに消費経済審議会に諮問した。 -/
@[provision "36/1", term "消費経済審議会に諮問しなければならない"
    en "must consult the Consumer Economy Council"]
def «第一項の義務を守った» (w : «第三十六条の事実») («立案等» : Ref «立案等»)
    («主務大臣» : Ref «国家行政組織法».«行政機関») : Prop :=
  ∀ d ∈ («第一項の義務» w «立案等» «主務大臣»).toList,
    ∃ f ∈ («消費経済審議会に諮問した日» w «立案等»).toList, d.deadline.metBy f false = true

instance (w : «第三十六条の事実») (x : Ref «立案等») (m : Ref «国家行政組織法».«行政機関») :
    Decidable («第一項の義務を守った» w x m) := by
  unfold «第一項の義務を守った»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 第二条第五項若しくは第六項、第三十条の四第四項、第三十条の五第二項又は第三十五条の三の十九
第四項に規定する政令の制定又は改廃の立案をしようとするとき。 -/
@[provision "36/2", term "第二条第五項若しくは第六項、第三十条の四第四項、第三十条の五第二項又は第三十五条の三の十九第四項に規定する政令の制定又は改廃の立案をしようとするときは"
    en "when intending to draft the enactment, amendment or repeal of the Cabinet Order prescribed in Article 2(5) or (6), 30-4(4), 30-5(2) or 35-3-19(4)"]
def «第二項_諮問を要する立案» (w : «第三十六条の事実») («立案等» : Ref «立案等») : Prop :=
  w.«対象» «立案等» ∈ [.«第二条第五項の政令», .«第二条第六項の政令», .«第三十条の四第四項の政令»,
    .«第三十条の五第二項の政令», .«第三十五条の三の十九第四項の政令»]

instance (w : «第三十六条の事実») (x : Ref «立案等») : Decidable («第二項_諮問を要する立案» w x) := by
  unfold «第二項_諮問を要する立案»; infer_instance

/-- 第二項: 政令で定めるところにより（諮問の手続。委任事項。政令が符号化されるまでは入力）。 -/
@[provision "36/2", term "政令で定めるところにより"
    en "as prescribed by Cabinet Order" status "delegated"]
def «第二項_政令で定めるところにより» (w : «第三十六条の事実») («立案等» : Ref «立案等») : Prop :=
  w.«政令で定めるところにより諮問した» «立案等» = true

instance (w : «第三十六条の事実») (x : Ref «立案等») : Decidable («第二項_政令で定めるところにより» w x) := by
  unfold «第二項_政令で定めるところにより»; infer_instance

/-- 第二項: 主務大臣は、前記の立案をしようとするときは、政令で定めるところにより、（あらかじめ）消費経済
審議会及び消費者委員会に諮問しなければならない。義務者: 主務大臣。特定の者に対して負う義務ではない。 -/
@[provision "36/2", term "主務大臣は、第二条第五項若しくは第六項、第三十条の四第四項、第三十条の五第二項又は第三十五条の三の十九第四項に規定する政令の制定又は改廃の立案をしようとするときは、政令で定めるところにより、消費経済審議会及び消費者委員会に諮問しなければならない"
    en "the competent minister must, when intending to draft the enactment, amendment or repeal of the listed Cabinet Orders, consult the Consumer Economy Council and the Consumer Commission as prescribed by Cabinet Order"]
def «第二項の義務» (w : «第三十六条の事実») («立案等» : Ref «立案等»)
    («主務大臣» : Ref «国家行政組織法».«行政機関») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二項_諮問を要する立案» w «立案等» then
    some { obligor := .organ «主務大臣», owedTo := .none,
           deadline := .inAdvanceOf (w.«立案等をする日» «立案等») }
  else none

/-- 第二項の義務が生じているときは、立案の日までに消費経済審議会及び消費者委員会の双方に、政令で定める
ところにより諮問した。 -/
@[provision "36/2", term "政令で定めるところにより、消費経済審議会及び消費者委員会に諮問しなければならない"
    en "must consult the Consumer Economy Council and the Consumer Commission as prescribed by Cabinet Order"]
def «第二項の義務を守った» (w : «第三十六条の事実») («立案等» : Ref «立案等»)
    («主務大臣» : Ref «国家行政組織法».«行政機関») : Prop :=
  ∀ d ∈ («第二項の義務» w «立案等» «主務大臣»).toList,
    (∃ f ∈ («消費経済審議会に諮問した日» w «立案等»).toList, d.deadline.metBy f false = true) ∧
    (∃ f ∈ («消費者委員会に諮問した日» w «立案等»).toList, d.deadline.metBy f false = true) ∧
    «第二項_政令で定めるところにより» w «立案等»

instance (w : «第三十六条の事実») (x : Ref «立案等») (m : Ref «国家行政組織法».«行政機関») :
    Decidable («第二項の義務を守った» w x m) := by
  unfold «第二項の義務を守った»; infer_instance

end «第三十六条»

end «割賦販売法»
