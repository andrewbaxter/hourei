import Horei
import Law.L129AC0000000089.Persons
import Law.L140AC0000000045.Sentences
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art12_3
import Law.L356AC0000000059.Art52_62
import Law.L357CO0000000040.Art16_14

/-! # 銀行法施行規則 第十三条の八（銀行業務に関する苦情処理措置及び紛争解決措置）

法第十二条の三第一項第二号の「苦情処理措置」「紛争解決措置」として内閣府令で定める措置（第一項・第二項の各号の
いずれか）と、第一項第五号・第二項第五号の法人のうち銀行が利用してはならない法人（第三項）を符号化する。

* 第一項・第二項の定義は、法第十二条の三の委任事項 `«第十二条の三_内閣府令で定める苦情処理措置»`・
  `«第十二条の三_内閣府令で定める紛争解決措置»` に答える（`defines` 属性）。
* 「銀行業務関連苦情」「銀行業務関連紛争」は法第二条の苦情又は紛争（実体 `«苦情又は紛争»`）の事実と `«銀行業務»` で
  定める。
* 第一項第四号・第二項第四号の「令第十六条の十四各号に掲げる指定を受けた者」は施行令第十六条の十四の
  `«第十六条の十四_政令で定める指定を受けた者»` でその者について判断する。
* 第一項第五号の「法人」（法第五十二条の六十二第一項第一号に規定する法人）は同号の `«第一号_法人である»` でその者に
  ついて判断する。「経理的基礎及び人的構成を有する」は判断を要する事項（`status "open"`）とする。
* 金融商品取引法の認可金融商品取引業協会（第二条第十三項）、認定金融商品取引業協会（第七十八条第二項）、
  認定投資者保護団体（第七十九条の十第一項）は未符号化であり、その者（団体）がそれぞれに当たるかを本条の状況の
  事実（`«第十三条の八_認可金融商品取引業協会である»` 等）とする PLACEHOLDER とする（同法の符号化で共通の事実に
  移すこと）。
  同法第七十七条第一項の苦情の解決・第七十七条の二第一項のあつせん、消費者基本法第十九条第一項・第二十五条の
  あつせん等、弁護士法第三十三条第一項の会則等に規定する機関のあつせん・仲裁手続は、手段の別とする。
* 第三項は禁止（「図つてはならない」）であり、違反の有無を判断する。同項に該当する法人が実施する手続は、第一項
  第五号・第二項第五号の措置に当たらない（「前二項の規定にかかわらず」）。

読み方（関係による符号化。`Horei.Relation`）:

* 措置を講ずる銀行、手続を実施する法人・団体・指定を受けた者、法人の役員、職務を行うべき者、指定を取り消された
  法人はいずれも人（`Ref «民法».«人»`）である。銀行が苦情の処理又は紛争の解決を図る一の手段は実体
  （`«第十三条の八の苦情の処理の手段»`・`«第十三条の八の紛争の解決の手段»`）であり、銀行がそれによることは銀行の
  事実（手段の一覧）、手段の別と実施する者は手段の事実とする。参照符号化は手段の列挙に手続を実施する法人の記録
  （法的地位、刑、取消し、役員の記録の一覧）や指定の状況の記録を持たせていたが、これらはその者の事実になつた。
  参照符号化の `«法的地位»` の項目名の用語はなくなり、法人であるかは共有の事実 `«人としての事実»` による。
* 第一項第一号の社内の措置は銀行の事実とする。
* 状況 `«第十三条の八の事実»` は法第五十二条の六十二の `«第五十二条の六十二の事実»`（第二条の紛争解決等業務の
  事実、刑法の刑の事実、指定の取消しの事実を含む。）と施行令第十六条の十四の `«第十六条の十四の事実»` を拡張する。
* 第三項第一号・第三号イの刑は刑法のプレースホルダーの共通の事実（`«処せられた刑»` 等）による。「法又は弁護士法の
  規定により」は違反した規定の属する法令が銀行法（`named% "銀行法"`）又は弁護士法（`named% "弁護士法"`）である
  こと（法第五十二条の六十二の定数を用いる。）とする。本条は外国の法令による刑を含めないので、拘禁刑以上の刑は
  外国の法令による刑でないものに限る。執行を終わつていない刑（その日が none）は、法第五十二条の六十二と同じく
  五年を経過しないものとする（参照符号化は法第五十二条の六十二の `«罰金の刑»` と法第五十二条の六十一の
  `«自然人»` の記録を読んでいた。）。
* 第三項第二号・第三号ロの指定の取消しは法第五十二条の六十二の実体 `«第五十二条の六十二の指定の取消し»` とその
  事実（根拠、取り消された他の法律の規定による指定が政令で定めるものであるか、取消しの日）により、要件は同条の `«第二号の取消し»`
  （法第五十二条の八十四第一項による取消し又は令第十六条の十四各号に掲げる指定の取消しで、取消しの日から五年を
  経過しないもの）と同じである。
* 第三項第三号の「その業務を行う役員」は、状況の人のうち、法第五十二条の六十二の `«第五十二条の六十二_役員である»`
  （役員の地位に就いている者）であつて、その法人の業務を行う者（`«第十三条の八_法人の業務を行う»`）である。
  「役員が法人であるときは、その職務を行うべき者を含む」は共有の事実 `«職務を行うべき者»` による。
* 第三項第三号ロの「その取消しの日前一月以内にその法人の役員であつた者」は、取消しを受けた法人を状況の人から
  探し、その者がその法人において役員の地位に現に就いているか、その地位を退いた日（共通の事実 `«地位を退いた日»`）の
  一月後の日が取消しの日以後であることとする（法第五十二条の六十二第一項第四号ニと同じ読み方。ただし本条は外国の
  法令上これと同様に取り扱われている者を含めない。参照符号化は役員ごとの真偽の入力であつた。）。
* 判断の基準日は規則の引数である。
* 参照符号化が import していた法第五十二条の六十一は、その `«自然人»` の記録を読まなくなつたので import しない。
-/

-- lint: allow reference 13_8/3/2 「令第十六条の十四各号に掲げる指定を取り消され」は法第五十二条の六十二第一項第二号の「他の法律の規定による指定であつて…政令で定めるものを取り消され」と同じ要件であり、同号の «第二号の取消し» を呼ぶ。令第十六条の十四の定義は指定を現に受けている者について同令の事実を読むもので、取り消された指定がその各号のものであるかは法第五十二条の六十二の事実（取消しごとの委任事項）が問う。
-- lint: allow reference 13_8/3/3/2 第三項第二号と同じ理由による（取り消された指定が令第十六条の十四各号のものであるかは法第五十二条の六十二の «第二号の取消し» で判断する。）。
open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 用語 -/

/-- 第一項第一号イ: 「銀行業務関連苦情」とは、銀行業務に関する苦情をいう（この項及び第三項において同じ。）。
苦情 x が当該銀行についてこれに当たる。 -/
@[provision "13_8/1/1/1", term "銀行業務関連苦情（銀行業務に関する苦情をいう。以下この項及び第三項において同じ。）" en "complaint related to banking services"]
def «第十三条の八_銀行業務関連苦情» (w : «紛争解決等業務の事実») («当該銀行» : Ref «民法».«人»)
    (x : Ref «苦情又は紛争») : Prop :=
  w.«苦情である» x = true ∧ «銀行業務» w.«to銀行業務等の事実» «当該銀行» (w.«苦情又は紛争に係る業務» x)

instance (w : «紛争解決等業務の事実») (b : Ref «民法».«人») (x : Ref «苦情又は紛争») :
    Decidable («第十三条の八_銀行業務関連苦情» w b x) := by
  unfold «第十三条の八_銀行業務関連苦情»; infer_instance

/-- 第二項第一号: 「銀行業務関連紛争」とは、銀行業務に関する紛争で当事者が和解をすることができるものをいう
（この条において同じ。）。 -/
@[provision "13_8/2/1", term "銀行業務関連紛争（銀行業務に関する紛争で当事者が和解をすることができるものをいう。以下この条において同じ。）" en "dispute related to banking services"]
def «第十三条の八_銀行業務関連紛争» (w : «紛争解決等業務の事実») («当該銀行» : Ref «民法».«人»)
    (x : Ref «苦情又は紛争») : Prop :=
  w.«紛争である» x = true ∧ «銀行業務» w.«to銀行業務等の事実» «当該銀行» (w.«苦情又は紛争に係る業務» x) ∧
    w.«当事者が和解をすることができる» x = true

instance (w : «紛争解決等業務の事実») (b : Ref «民法».«人») (x : Ref «苦情又は紛争») :
    Decidable («第十三条の八_銀行業務関連紛争» w b x) := by
  unfold «第十三条の八_銀行業務関連紛争»; infer_instance

/-! ## 実体・事実 -/

/-- 第一項第二号から第五号まで: 銀行が銀行業務関連苦情の処理を図る一の措置（手段）。 -/
@[provision "13_8/1", term "措置" context "内閣府令で定める措置は" en "measure (a means by which complaints are handled)", entity]
structure «第十三条の八の苦情の処理の手段» where
  deriving Repr, DecidableEq

/-- 第二項各号: 銀行が銀行業務関連紛争の解決を図る一の措置（手段）。 -/
@[provision "13_8/2", term "措置" context "内閣府令で定める措置は" en "measure (a means by which disputes are resolved)", entity]
structure «第十三条の八の紛争の解決の手段» where
  deriving Repr, DecidableEq

/-- 第一項第二号から第五号まで: 銀行業務関連苦情の処理を図る手段の別（各号のいずれによるか）。 -/
@[provision "13_8/1", term "次の各号" en "the following items (kinds of means of handling complaints)"]
inductive «第十三条の八_苦情の処理の手段の別» where
  /-- 第二号: 金融商品取引法第七十七条第一項の規定により団体が行う苦情の解決。 -/
  | «第十三条の八_団体が行う苦情の解決»
  /-- 第三号: 消費者基本法第十九条第一項又は第二十五条に規定するあつせん。 -/
  | «第十三条の八_消費者基本法のあつせんによる苦情の処理»
  /-- 第四号: 指定を受けた者が実施する苦情を処理する手続。 -/
  | «第十三条の八_指定を受けた者が実施する苦情を処理する手続»
  /-- 第五号: 法人が実施する苦情を処理する手続。 -/
  | «第十三条の八_法人が実施する苦情を処理する手続»
  deriving Repr, DecidableEq
attribute [provision "13_8/1/2", term "苦情の解決" en "resolution of complaints"] «銀行法施行規則».«第十三条の八_苦情の処理の手段の別».«第十三条の八_団体が行う苦情の解決»
attribute [provision "13_8/1/3", term "消費者基本法（昭和四十三年法律第七十八号）第十九条第一項又は第二十五条に規定するあつせん" en "mediation prescribed in Article 19(1) or Article 25 of the Consumer Basic Act (Act No. 78 of 1968)"] «銀行法施行規則».«第十三条の八_苦情の処理の手段の別».«第十三条の八_消費者基本法のあつせんによる苦情の処理»
attribute [provision "13_8/1/4", term "苦情を処理する手続" en "complaint handling procedure"] «銀行法施行規則».«第十三条の八_苦情の処理の手段の別».«第十三条の八_指定を受けた者が実施する苦情を処理する手続»
attribute [provision "13_8/1/5", term "苦情を処理する手続" en "complaint handling procedure"] «銀行法施行規則».«第十三条の八_苦情の処理の手段の別».«第十三条の八_法人が実施する苦情を処理する手続»

/-- 第二項各号: 銀行業務関連紛争の解決を図る手段の別（各号のいずれによるか）。 -/
@[provision "13_8/2", term "次の各号" en "the following items (kinds of means of resolving disputes)"]
inductive «第十三条の八_紛争の解決の手段の別» where
  /-- 第一号: 団体のあつせん（金融商品取引法第七十七条の二第一項に規定するあつせん）。 -/
  | «第十三条の八_団体のあつせん»
  /-- 第二号: 弁護士法第三十三条第一項に規定する会則等に規定する機関におけるあつせん。 -/
  | «第十三条の八_弁護士会の機関におけるあつせん»
  /-- 第二号: 当該機関における仲裁手続。 -/
  | «第十三条の八_弁護士会の機関における仲裁手続»
  /-- 第三号: 消費者基本法第十九条第一項若しくは第二十五条に規定するあつせん。 -/
  | «第十三条の八_消費者基本法のあつせんによる紛争の解決»
  /-- 第三号: 消費者基本法第二十五条に規定する合意による解決。 -/
  | «第十三条の八_消費者基本法の合意による解決»
  /-- 第四号: 指定を受けた者が実施する紛争の解決を図る手続。 -/
  | «第十三条の八_指定を受けた者が実施する紛争の解決を図る手続»
  /-- 第五号: 法人が実施する紛争の解決を図る手続。 -/
  | «第十三条の八_法人が実施する紛争の解決を図る手続»
  deriving Repr, DecidableEq
attribute [provision "13_8/2/1", term "金融商品取引法第七十七条の二第一項（同法第七十八条の七及び第七十九条の十三において準用する場合を含む。）に規定するあつせん" en "mediation prescribed in Article 77-2(1) of the Financial Instruments and Exchange Act (including as applied mutatis mutandis under Articles 78-7 and 79-13)"] «銀行法施行規則».«第十三条の八_紛争の解決の手段の別».«第十三条の八_団体のあつせん»
attribute [provision "13_8/2/2", term "弁護士法（昭和二十四年法律第二百五号）第三十三条第一項に規定する会則若しくは当該会則の規定により定められた規則に規定する機関におけるあつせん" en "mediation at an organ prescribed in the articles under Article 33(1) of the Attorney Act (Act No. 205 of 1949) or rules established under them"] «銀行法施行規則».«第十三条の八_紛争の解決の手段の別».«第十三条の八_弁護士会の機関におけるあつせん»
attribute [provision "13_8/2/2", term "当該機関における仲裁手続" en "arbitration proceedings at that organ"] «銀行法施行規則».«第十三条の八_紛争の解決の手段の別».«第十三条の八_弁護士会の機関における仲裁手続»
attribute [provision "13_8/2/3", term "消費者基本法第十九条第一項若しくは第二十五条に規定するあつせん" en "mediation prescribed in Article 19(1) or Article 25 of the Consumer Basic Act"] «銀行法施行規則».«第十三条の八_紛争の解決の手段の別».«第十三条の八_消費者基本法のあつせんによる紛争の解決»
attribute [provision "13_8/2/3", term "同条に規定する合意による解決" en "resolution by agreement prescribed in that Article"] «銀行法施行規則».«第十三条の八_紛争の解決の手段の別».«第十三条の八_消費者基本法の合意による解決»
attribute [provision "13_8/2/4", term "紛争の解決を図る手続" en "dispute resolution procedure"] «銀行法施行規則».«第十三条の八_紛争の解決の手段の別».«第十三条の八_指定を受けた者が実施する紛争の解決を図る手続»
attribute [provision "13_8/2/5", term "紛争の解決を図る手続" en "dispute resolution procedure"] «銀行法施行規則».«第十三条の八_紛争の解決の手段の別».«第十三条の八_法人が実施する紛争の解決を図る手続»

/-- 第十三条の八の判断に必要な、銀行が講じている措置、苦情の処理又は紛争の解決を図る手段、それを実施する者、
その法人の役員、刑と指定の取消しに関する事実。 -/
@[provision "13_8", situation]
structure «第十三条の八の事実» extends «第五十二条の六十二の事実», «銀行法施行令».«第十六条の十四の事実» where
  /-- 第一項第一号イ: その銀行が銀行業務関連苦情の処理に関する業務を公正かつ的確に遂行するに足りる業務運営体制を
  整備しているか（判断を要する事項）。 -/
  «第十三条の八_業務運営体制を整備している» : Ref «民法».«人» → Bool
  /-- 第一項第一号ロ: その銀行が銀行業務関連苦情の処理に関する業務を公正かつ的確に遂行するための社内規則を整備して
  いるか（判断を要する事項）。 -/
  «第十三条の八_社内規則を整備している» : Ref «民法».«人» → Bool
  /-- 第一項第一号ロ括弧書: その銀行の当該社内規則が当該業務に関する社内における責任分担を明確化する規定を含むか。 -/
  «第十三条の八_社内規則が責任分担を明確化する規定を含む» : Ref «民法».«人» → Bool
  /-- 第一項第一号ハ: その銀行が銀行業務関連苦情の申出先を顧客に周知しているか。 -/
  «第十三条の八_申出先を顧客に周知している» : Ref «民法».«人» → Bool
  /-- 第一項第一号ハ: その銀行がイの業務運営体制及びロの社内規則を公表しているか。 -/
  «第十三条の八_業務運営体制及び社内規則を公表している» : Ref «民法».«人» → Bool
  /-- 第一項第二号から第五号まで: その銀行が銀行業務関連苦情の処理を図る手段（すべてを挙げる。）。 -/
  «第十三条の八_苦情の処理を図る手段» : («銀行» : Ref «民法».«人») → List (Ref «第十三条の八の苦情の処理の手段»)
  /-- その手段の別（第一項各号のいずれによるか）。 -/
  «第十三条の八_苦情の処理の手段の別» : Ref «第十三条の八の苦情の処理の手段» → «第十三条の八_苦情の処理の手段の別»
  /-- 第一項第二号・第四号・第五号: その手段を実施する者（苦情の解決を行う団体、指定を受けた者又は法人）。 -/
  «第十三条の八_苦情の処理の手段を実施する者» : Ref «第十三条の八の苦情の処理の手段» → Ref «民法».«人»
  /-- 第二項各号: その銀行が銀行業務関連紛争の解決を図る手段（すべてを挙げる。）。 -/
  «第十三条の八_紛争の解決を図る手段» : («銀行» : Ref «民法».«人») → List (Ref «第十三条の八の紛争の解決の手段»)
  /-- その手段の別（第二項各号のいずれによるか）。 -/
  «第十三条の八_紛争の解決の手段の別» : Ref «第十三条の八の紛争の解決の手段» → «第十三条の八_紛争の解決の手段の別»
  /-- 第二項第一号・第四号・第五号: その手段を実施する者（あつせんを行う団体、指定を受けた者又は法人）。 -/
  «第十三条の八_紛争の解決の手段を実施する者» : Ref «第十三条の八の紛争の解決の手段» → Ref «民法».«人»
  /-- 第一項第二号: その者が金融商品取引法第二条第十三項に規定する認可金融商品取引業協会であるか（同法は未符号化。
  PLACEHOLDER）。 -/
  «第十三条の八_認可金融商品取引業協会である» : Ref «民法».«人» → Bool
  /-- 第一項第二号: その者が金融商品取引法第七十八条第二項に規定する認定金融商品取引業協会であるか（PLACEHOLDER）。 -/
  «第十三条の八_認定金融商品取引業協会である» : Ref «民法».«人» → Bool
  /-- 第一項第二号: その者が金融商品取引法第七十九条の十第一項に規定する認定投資者保護団体であるか（PLACEHOLDER）。 -/
  «第十三条の八_認定投資者保護団体である» : Ref «民法».«人» → Bool
  /-- 第一項第五号: その法人が銀行業務関連苦情の処理に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び
  人的構成を有するか（判断を要する事項）。 -/
  «第十三条の八_苦情の処理に足りる経理的基礎及び人的構成を有する» : Ref «民法».«人» → Bool
  /-- 第二項第五号: その法人が銀行業務関連紛争の解決に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び
  人的構成を有するか（判断を要する事項）。 -/
  «第十三条の八_紛争の解決に足りる経理的基礎及び人的構成を有する» : Ref «民法».«人» → Bool
  /-- 第三項第三号: その役員がその法人の業務（苦情の処理又は紛争の解決の手続の業務）を行うか（役員である者に
  限つて問う。）。 -/
  «第十三条の八_法人の業務を行う» : («法人» : Ref «民法».«人») → («役員» : Ref «民法».«人») → Bool
attribute [provision "13_8/1/1/1", term "業務を公正かつ的確に遂行するに足りる業務運営体制を整備" en "establish an operational system sufficient to carry out the business fairly and accurately"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_業務運営体制を整備している»
attribute [provision "13_8/1/1/2", term "業務を公正かつ的確に遂行するための社内規則（当該業務に関する社内における責任分担を明確化する規定を含むものに限る。）を整備" en "establish internal rules for carrying out the business fairly and accurately (limited to those including provisions clarifying the internal allocation of responsibilities for the business)"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_社内規則を整備している»
attribute [provision "13_8/1/1/2", term "当該業務に関する社内における責任分担を明確化する規定を含む" en "include provisions clarifying the internal allocation of responsibilities for the business"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_社内規則が責任分担を明確化する規定を含む»
attribute [provision "13_8/1/1/3", term "銀行業務関連苦情の申出先を顧客に周知し" en "inform customers of where to submit banking-related complaints"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_申出先を顧客に周知している»
attribute [provision "13_8/1/1/3", term "イの業務運営体制及びロの社内規則を公表" en "publish the operational system under (a) and the internal rules under (b)"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_業務運営体制及び社内規則を公表している»
attribute [provision "13_8/1/2", term "銀行業務関連苦情の処理を図る" en "seek to handle banking-related complaints (the means used)"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_苦情の処理を図る手段»
attribute [provision "13_8/1", term "次の各号のいずれか" en "which of the following items (the kind of the means)"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_苦情の処理の手段の別»
attribute [provision "13_8/1/4", term "指定を受けた者が実施する苦情を処理する手続" en "complaint handling procedure carried out by a designated person (who carries out the means)"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_苦情の処理の手段を実施する者»
attribute [provision "13_8/2/2", term "銀行業務関連紛争の解決を図る" en "seek to resolve banking-related disputes (the means used)"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_紛争の解決を図る手段»
attribute [provision "13_8/2", term "次の各号のいずれか" en "which of the following items (the kind of the means)"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_紛争の解決の手段の別»
attribute [provision "13_8/2/4", term "指定を受けた者が実施する紛争の解決を図る手続" en "dispute resolution procedure carried out by a designated person (who carries out the means)"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_紛争の解決の手段を実施する者»
attribute [provision "13_8/1/2", term "同法第二条第十三項に規定する認可金融商品取引業協会" en "authorized financial instruments firms association prescribed in Article 2(13) of that Act" status "external"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_認可金融商品取引業協会である»
attribute [provision "13_8/1/2", term "同法第七十八条第二項に規定する認定金融商品取引業協会" en "certified financial instruments firms association prescribed in Article 78(2) of that Act" status "external"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_認定金融商品取引業協会である»
attribute [provision "13_8/1/2", term "同法第七十九条の十第一項に規定する認定投資者保護団体" en "certified investor protection organization prescribed in Article 79-10(1) of that Act"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_認定投資者保護団体である»
attribute [provision "13_8/1/5", term "銀行業務関連苦情の処理に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び人的構成を有する" en "has the financial basis and personnel structure sufficient to carry out the business of handling banking-related complaints fairly and accurately"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_苦情の処理に足りる経理的基礎及び人的構成を有する»
attribute [provision "13_8/2/5", term "銀行業務関連紛争の解決に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び人的構成を有する" en "has the financial basis and personnel structure sufficient to carry out the business of resolving banking-related disputes fairly and accurately"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_紛争の解決に足りる経理的基礎及び人的構成を有する»
attribute [provision "13_8/3/3", term "その業務を行う" en "conducts its business"] «銀行法施行規則».«第十三条の八の事実».«第十三条の八_法人の業務を行う»

/-! ## 他の法律の用語 -/

-- PLACEHOLDER 323AC0000000025:2/13 «第十三条の八_金融商品取引業協会»
/-- 第一項第二号括弧書: 「金融商品取引業協会」とは、金融商品取引法第二条第十三項に規定する認可金融商品取引業協会
又は同法第七十八条第二項に規定する認定金融商品取引業協会をいう（次項第一号において同じ。同法が符号化されるまでは
その者がそれぞれに当たるかの事実による。）。 -/
@[provision "13_8/1/2", term "金融商品取引業協会（同法第二条第十三項に規定する認可金融商品取引業協会又は同法第七十八条第二項に規定する認定金融商品取引業協会をいう。次項第一号において同じ。）" en "financial instruments firms association (an authorized financial instruments firms association prescribed in Article 2(13) of that Act or a certified financial instruments firms association prescribed in Article 78(2) of that Act; the same applies in item 1 of the following paragraph)"]
def «第十三条の八_金融商品取引業協会» (w : «第十三条の八の事実») («団体» : Ref «民法».«人») : Prop :=
  w.«第十三条の八_認可金融商品取引業協会である» «団体» = true ∨
    w.«第十三条の八_認定金融商品取引業協会である» «団体» = true

instance (w : «第十三条の八の事実») (p : Ref «民法».«人») : Decidable («第十三条の八_金融商品取引業協会» w p) := by
  unfold «第十三条の八_金融商品取引業協会»; infer_instance

-- PLACEHOLDER 323AC0000000025:79_10/1 «第十三条の八_認定投資者保護団体»
/-- 第一項第二号括弧書: 「認定投資者保護団体」とは、金融商品取引法第七十九条の十第一項に規定する認定投資者保護団体を
いう（以下同じ。同法が符号化されるまではその者がそれに当たるかの事実による。）。 -/
@[provision "13_8/1/2", term "認定投資者保護団体（同法第七十九条の十第一項に規定する認定投資者保護団体をいう。以下同じ。）" en "certified investor protection organization (a certified investor protection organization prescribed in Article 79-10(1) of that Act; the same applies hereinafter)" status "external"]
def «第十三条の八_認定投資者保護団体» (w : «第十三条の八の事実») («団体» : Ref «民法».«人») : Prop :=
  w.«第十三条の八_認定投資者保護団体である» «団体» = true

instance (w : «第十三条の八の事実») (p : Ref «民法».«人») : Decidable («第十三条の八_認定投資者保護団体» w p) := by
  unfold «第十三条の八_認定投資者保護団体»; infer_instance

/-- 第一項第五号括弧書: 法第五十二条の六十二第一項第一号に規定する法人である（同号の定義をその者について適用する。）。 -/
@[provision "13_8/1/5", term "法人（法第五十二条の六十二第一項第一号に規定する法人をいう。次項第五号並びに第三十四条の六十三の二十八第一項第四号及び第二項第四号において同じ。）"
    en "juridical person (a juridical person prescribed in Article 52-62(1)(i) of the Act; the same applies in item 5 of the following paragraph and Article 34-63-28(1)(iv) and (2)(iv))"]
def «第十三条の八_法第五十二条の六十二第一項第一号に規定する法人» (w : «第十三条の八の事実»)
    («法人» : Ref «民法».«人») : Prop :=
  «第一号_法人である» w.«to第五十二条の六十二の事実» «法人»

instance (w : «第十三条の八の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の八_法第五十二条の六十二第一項第一号に規定する法人» w p) := by
  unfold «第十三条の八_法第五十二条の六十二第一項第一号に規定する法人»; infer_instance

/-! ## 第三項 利用してはならない法人 -/

/-- 第三項第一号: 法又は弁護士法の規定により罰金の刑に処せられ、その執行を終わり、又は執行を受けることがなくなつた
日から五年を経過しない法人（「法又は弁護士法の規定により」は違反した規定の属する法令が銀行法又は弁護士法である
こと。）。 -/
@[provision "13_8/3/1", term "法又は弁護士法の規定により罰金の刑に処せられ、その執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない法人"
    en "juridical person that was sentenced to a fine under the Act or the Attorney Act and for whom five years have not passed since the date the sentence was fully served or ceased to be enforceable"]
def «第十三条の八第三項第一号の法人» («基準日» : Date) (w : «第十三条の八の事実») («法人» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«処せられた刑» «法人»,
    w.«to刑の事実».«刑の種類» k = «刑法».«刑の種類».«罰金» ∧
    «刑法».«法令の規定に違反した刑である» w.«to刑の事実» k [«第五十二条の六十二_この法律», «第五十二条の六十二_弁護士法»] ∧
    «第五十二条の六十二_執行を終わつた日から五年を経過しない» «基準日» w.«to第五十二条の六十二の事実» k

instance («基準日» : Date) (w : «第十三条の八の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の八第三項第一号の法人» «基準日» w p) := by
  unfold «第十三条の八第三項第一号の法人»; infer_instance

/-- 第三項第二号・第三号ロ: 法第五十二条の八十四第一項の規定による法第五十二条の六十二第一項の指定の取消し又は
令第十六条の十四各号に掲げる指定の取消しであつて、その取消しの日から五年を経過しないもの（法第五十二条の六十二
第一項第二号の取消しと同じ要件）。 -/
@[provision "13_8/3/2", term "法第五十二条の八十四第一項の規定により法第五十二条の六十二第一項の規定による指定を取り消され、その取消しの日から五年を経過しない" "令第十六条の十四各号に掲げる指定を取り消され、その取消しの日から五年を経過しない"
    en "had the designation under Article 52-62(1) of the Act revoked under Article 52-84(1) of the Act, or a designation listed in the items of Article 16-14 of the Order revoked, and five years have not passed since the date of the revocation"]
def «第十三条の八第三項第二号の取消し» («基準日» : Date) (w : «第十三条の八の事実»)
    («取消し» : Ref «第五十二条の六十二の指定の取消し») : Prop :=
  «第二号の取消し» «基準日» w.«to第五十二条の六十二の事実» «取消し»

instance («基準日» : Date) (w : «第十三条の八の事実») (c : Ref «第五十二条の六十二の指定の取消し») :
    Decidable («第十三条の八第三項第二号の取消し» «基準日» w c) := by
  unfold «第十三条の八第三項第二号の取消し»; infer_instance

/-- 第三項第二号: 法第五十二条の八十四第一項の規定により法第五十二条の六十二第一項の規定による指定を取り消され、
又は令第十六条の十四各号に掲げる指定を取り消され、その取消しの日から五年を経過しない法人。 -/
@[provision "13_8/3/2", term "法第五十二条の八十四第一項の規定により法第五十二条の六十二第一項の規定による指定を取り消され、その取消しの日から五年を経過しない法人又は令第十六条の十四各号に掲げる指定を取り消され、その取消しの日から五年を経過しない法人"
    en "juridical person whose designation under Article 52-62(1) of the Act was revoked under Article 52-84(1) of the Act, or whose designation listed in the items of Article 16-14 of the Order was revoked, and for which five years have not passed since the date of the revocation"]
def «第十三条の八第三項第二号の法人» («基準日» : Date) (w : «第十三条の八の事実») («法人» : Ref «民法».«人») : Prop :=
  ∃ c ∈ w.«受けた指定の取消し» «法人», «第十三条の八第三項第二号の取消し» «基準日» w c

instance («基準日» : Date) (w : «第十三条の八の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の八第三項第二号の法人» «基準日» w p) := by
  unfold «第十三条の八第三項第二号の法人»; infer_instance

/-- 第三項第三号: その者がその法人の業務を行う役員である（役員の地位に就いており、その業務を行う。）。 -/
@[provision "13_8/3/3", term "その業務を行う役員" en "officer conducting its business"]
def «第十三条の八_業務を行う役員である» (w : «第十三条の八の事実») («法人» «役員» : Ref «民法».«人») : Prop :=
  «第五十二条の六十二_役員である» w.«to第五十二条の六十二の事実» «法人» «役員» ∧
    w.«第十三条の八_法人の業務を行う» «法人» «役員» = true

instance (w : «第十三条の八の事実») (c p : Ref «民法».«人») : Decidable («第十三条の八_業務を行う役員である» w c p) := by
  unfold «第十三条の八_業務を行う役員である»; infer_instance

/-- 第三項第三号括弧書: その業務を行う役員（役員が法人であるときは、その職務を行うべき者を含む。）。その者が
それに当たる（状況の人から法人である役員を探す。）。 -/
@[provision "13_8/3/3", term "その業務を行う役員（役員が法人であるときは、その職務を行うべき者を含む。以下この号において同じ。）"
    en "officer conducting its business (including, where the officer is a juridical person, the person who is to perform its duties; the same applies in this item)"]
def «第十三条の八第三項第三号の役員» (w : «第十三条の八の事実») («法人» «者» : Ref «民法».«人») : Prop :=
  «第十三条の八_業務を行う役員である» w «法人» «者» ∨
  ∃ r ∈ w.«この状況の人», «第十三条の八_業務を行う役員である» w «法人» r ∧
    «民法».«法人» (w.«人としての事実» r) ∧ w.«職務を行うべき者» «法人» r «者» = true

instance (w : «第十三条の八の事実») (c p : Ref «民法».«人») : Decidable («第十三条の八第三項第三号の役員» w c p) := by
  unfold «第十三条の八第三項第三号の役員»; infer_instance

/-- 第三項第三号イ: 拘禁刑以上の刑に処せられ、又は法若しくは弁護士法の規定により刑に処せられ、その執行を終わり、
又は執行を受けることがなくなつた日から五年を経過しない者（外国の法令による刑を含めない。）。 -/
@[provision "13_8/3/3/1", term "拘禁刑以上の刑に処せられ、又は法若しくは弁護士法の規定により刑に処せられ、その執行を終わり、又は執行を受けることがなくなつた日から五年を経過しない者"
    en "person who was sentenced to imprisonment or a heavier punishment, or sentenced to a punishment under the Act or the Attorney Act, and for whom five years have not passed since the date the sentence was fully served or ceased to be enforceable"]
def «第十三条の八第三項第三号イの者» («基準日» : Date) (w : «第十三条の八の事実») («者» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«処せられた刑» «者»,
    ((w.«外国の法令による刑である» k = false ∧ «刑法».«拘禁刑以上の刑である» w.«to刑の事実» k) ∨
      «刑法».«法令の規定に違反した刑である» w.«to刑の事実» k
        [«第五十二条の六十二_この法律», «第五十二条の六十二_弁護士法»]) ∧
    «第五十二条の六十二_執行を終わつた日から五年を経過しない» «基準日» w.«to第五十二条の六十二の事実» k

instance («基準日» : Date) (w : «第十三条の八の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の八第三項第三号イの者» «基準日» w p) := by
  unfold «第十三条の八第三項第三号イの者»; infer_instance

/-- 第三項第三号ロ: その者がその取消しの日前一月以内にその法人の役員であつた（現にその地位に就いているか、その地位を
退いた日の一月後の日が取消しの日以後である。外国の法令上これと同様に取り扱われている者を含めない。）。 -/
@[provision "13_8/3/3/2", term "その取消しの日前一月以内にその法人の役員であつた" context "取り消された法人において、その取消しの日前一月以内にその法人の役員であつた者でその取消しの日から五年を経過しない者又は"
    en "was an officer of the juridical person within one month before the date of the revocation"]
def «第十三条の八_取消しの日前一月以内に役員であつた» (w : «第十三条の八の事実») («法人» «者» : Ref «民法».«人»)
    («取消し» : Ref «第五十二条の六十二の指定の取消し») : Prop :=
  «第五十二条の六十二_役員である» w.«to第五十二条の六十二の事実» «法人» «者» ∨
  ∃ k ∈ «第五十二条の六十二_役員の地位», ∃ d ∈ (w.«地位を退いた日» «法人» «者» k).toList,
    w.«指定の取消しの日» «取消し» ≤ d.addMonths 1

instance (w : «第十三条の八の事実») (c p : Ref «民法».«人») (r : Ref «第五十二条の六十二の指定の取消し») :
    Decidable («第十三条の八_取消しの日前一月以内に役員であつた» w c p r) := by
  unfold «第十三条の八_取消しの日前一月以内に役員であつた»; infer_instance

/-- 第三項第三号ロ: 法第五十二条の八十四第一項の規定により指定を取り消された法人又は令第十六条の十四各号に掲げる
指定を取り消された法人（状況の人から探す。）において、その取消しの日前一月以内にその法人の役員であつた者でその
取消しの日から五年を経過しない者。 -/
@[provision "13_8/3/3/2", term "法第五十二条の八十四第一項の規定により法第五十二条の六十二第一項の規定による指定を取り消された法人において、その取消しの日前一月以内にその法人の役員であつた者でその取消しの日から五年を経過しない者又は令第十六条の十四各号に掲げる指定を取り消された法人において、その取消しの日前一月以内にその法人の役員であつた者でその取消しの日から五年を経過しない者"
    en "person who was an officer of a juridical person within one month before the date its designation under Article 52-62(1) of the Act was revoked under Article 52-84(1) of the Act, or its designation listed in the items of Article 16-14 of the Order was revoked, and for whom five years have not passed since the date of the revocation"]
def «第十三条の八第三項第三号ロの者» («基準日» : Date) (w : «第十三条の八の事実») («者» : Ref «民法».«人») : Prop :=
  ∃ q ∈ w.«この状況の人», ∃ c ∈ w.«受けた指定の取消し» q,
    «第十三条の八第三項第二号の取消し» «基準日» w c ∧ «第十三条の八_取消しの日前一月以内に役員であつた» w q «者» c

instance («基準日» : Date) (w : «第十三条の八の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の八第三項第三号ロの者» «基準日» w p) := by
  unfold «第十三条の八第三項第三号ロの者»; infer_instance

/-- 第三項第三号: イ又はロのいずれかに該当する者。 -/
@[provision "13_8/3/3", term "次のいずれかに該当する者" en "person who falls under any of the following"]
def «第十三条の八第三項第三号_次のいずれかに該当する者» («基準日» : Date) (w : «第十三条の八の事実»)
    («者» : Ref «民法».«人») : Prop :=
  «第十三条の八第三項第三号イの者» «基準日» w «者» ∨ «第十三条の八第三項第三号ロの者» «基準日» w «者»

instance («基準日» : Date) (w : «第十三条の八の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の八第三項第三号_次のいずれかに該当する者» «基準日» w p) := by
  unfold «第十三条の八第三項第三号_次のいずれかに該当する者»; infer_instance

/-- 第三項第三号: その業務を行う役員のうちに、イ又はロのいずれかに該当する者がある法人。 -/
@[provision "13_8/3/3", term "その業務を行う役員（役員が法人であるときは、その職務を行うべき者を含む。以下この号において同じ。）のうちに、次のいずれかに該当する者がある法人"
    en "juridical person among whose officers conducting its business (including, where the officer is a juridical person, the person who is to perform its duties) there is a person who falls under any of the following"]
def «第十三条の八第三項第三号の法人» («基準日» : Date) (w : «第十三条の八の事実») («法人» : Ref «民法».«人») : Prop :=
  ∃ r ∈ w.«この状況の人», «第十三条の八第三項第三号の役員» w «法人» r ∧
    «第十三条の八第三項第三号_次のいずれかに該当する者» «基準日» w r

instance («基準日» : Date) (w : «第十三条の八の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の八第三項第三号の法人» «基準日» w p) := by
  unfold «第十三条の八第三項第三号の法人»; infer_instance

/-- 第三項各号: 次の各号のいずれかに該当する法人。 -/
@[provision "13_8/3", term "次の各号のいずれかに該当する法人" en "juridical person that falls under any of the following items"]
def «第十三条の八第三項各号に該当する法人» («基準日» : Date) (w : «第十三条の八の事実») («法人» : Ref «民法».«人») :
    Prop :=
  «第十三条の八第三項第一号の法人» «基準日» w «法人» ∨ «第十三条の八第三項第二号の法人» «基準日» w «法人» ∨
    «第十三条の八第三項第三号の法人» «基準日» w «法人»

instance («基準日» : Date) (w : «第十三条の八の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の八第三項各号に該当する法人» «基準日» w p) := by
  unfold «第十三条の八第三項各号に該当する法人»; infer_instance

/-! ## 第一項 苦情処理措置 -/

/-- 第一項第一号イ: 業務運営体制を整備すること（公正かつ的確に遂行するに足りるかは判断を要する。）。 -/
@[provision "13_8/1/1/1", term "銀行業務関連苦情（銀行業務に関する苦情をいう。以下この項及び第三項において同じ。）の処理に関する業務を公正かつ的確に遂行するに足りる業務運営体制を整備すること"
    en "establishing an operational system sufficient to carry out the business of handling banking-related complaints (complaints concerning banking business; the same applies hereinafter in this paragraph and paragraph 3) fairly and accurately" status "open"]
def «第十三条の八第一項第一号イ» (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«第十三条の八_業務運営体制を整備している» «銀行» = true

instance (w : «第十三条の八の事実») (b : Ref «民法».«人») : Decidable («第十三条の八第一項第一号イ» w b) := by
  unfold «第十三条の八第一項第一号イ»; infer_instance

/-- 第一項第一号ロ: 社内規則（当該業務に関する社内における責任分担を明確化する規定を含むものに限る。）を整備すること。 -/
@[provision "13_8/1/1/2", term "銀行業務関連苦情の処理に関する業務を公正かつ的確に遂行するための社内規則（当該業務に関する社内における責任分担を明確化する規定を含むものに限る。）を整備すること"
    en "establishing internal rules for carrying out the business of handling banking-related complaints fairly and accurately (limited to those including provisions clarifying the internal allocation of responsibilities for the business)" status "open"]
def «第十三条の八第一項第一号ロ» (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«第十三条の八_社内規則が責任分担を明確化する規定を含む» «銀行» = true ∧
    w.«第十三条の八_社内規則を整備している» «銀行» = true

instance (w : «第十三条の八の事実») (b : Ref «民法».«人») : Decidable («第十三条の八第一項第一号ロ» w b) := by
  unfold «第十三条の八第一項第一号ロ»; infer_instance

/-- 第一項第一号ハ: 銀行業務関連苦情の申出先を顧客に周知し、並びにイの業務運営体制及びロの社内規則を公表すること。 -/
@[provision "13_8/1/1/3", term "銀行業務関連苦情の申出先を顧客に周知し、並びにイの業務運営体制及びロの社内規則を公表すること"
    en "informing customers of where to submit banking-related complaints, and publishing the operational system under (a) and the internal rules under (b)"]
def «第十三条の八第一項第一号ハ» (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«第十三条の八_申出先を顧客に周知している» «銀行» = true ∧
    w.«第十三条の八_業務運営体制及び社内規則を公表している» «銀行» = true

instance (w : «第十三条の八の事実») (b : Ref «民法».«人») : Decidable («第十三条の八第一項第一号ハ» w b) := by
  unfold «第十三条の八第一項第一号ハ»; infer_instance

/-- 第一項第一号: イからハまでに掲げる全ての措置を講じること。 -/
@[provision "13_8/1/1", term "次に掲げる全ての措置を講じること" en "taking all of the following measures"]
def «第十三条の八第一項第一号» (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  «第十三条の八第一項第一号イ» w «銀行» ∧ «第十三条の八第一項第一号ロ» w «銀行» ∧ «第十三条の八第一項第一号ハ» w «銀行»

instance (w : «第十三条の八の事実») (b : Ref «民法».«人») : Decidable («第十三条の八第一項第一号» w b) := by
  unfold «第十三条の八第一項第一号»; infer_instance

/-- 第一項第二号: 金融商品取引業協会又は認定投資者保護団体が行う苦情の解決（金融商品取引法第七十七条第一項）による
手段である。 -/
@[provision "13_8/1/2", term "金融商品取引法第七十七条第一項（同法第七十八条の六及び第七十九条の十二において準用する場合を含む。）の規定により金融商品取引業協会（同法第二条第十三項に規定する認可金融商品取引業協会又は同法第七十八条第二項に規定する認定金融商品取引業協会をいう。次項第一号において同じ。）又は認定投資者保護団体（同法第七十九条の十第一項に規定する認定投資者保護団体をいう。以下同じ。）が行う苦情の解決"
    en "resolution of complaints carried out by a financial instruments firms association or a certified investor protection organization under Article 77(1) of the Financial Instruments and Exchange Act (including as applied mutatis mutandis under Articles 78-6 and 79-12)"]
def «第十三条の八第一項第二号の手段» (w : «第十三条の八の事実») (m : Ref «第十三条の八の苦情の処理の手段») : Prop :=
  w.«第十三条の八_苦情の処理の手段の別» m = .«第十三条の八_団体が行う苦情の解決» ∧
    («第十三条の八_金融商品取引業協会» w (w.«第十三条の八_苦情の処理の手段を実施する者» m) ∨
      «第十三条の八_認定投資者保護団体» w (w.«第十三条の八_苦情の処理の手段を実施する者» m))

instance (w : «第十三条の八の事実») (m : Ref «第十三条の八の苦情の処理の手段») :
    Decidable («第十三条の八第一項第二号の手段» w m) := by
  unfold «第十三条の八第一項第二号の手段»; infer_instance

/-- 第一項第二号: 金融商品取引業協会又は認定投資者保護団体が行う苦情の解決により銀行業務関連苦情の処理を図ること。 -/
@[provision "13_8/1/2", term "金融商品取引法第七十七条第一項（同法第七十八条の六及び第七十九条の十二において準用する場合を含む。）の規定により金融商品取引業協会（同法第二条第十三項に規定する認可金融商品取引業協会又は同法第七十八条第二項に規定する認定金融商品取引業協会をいう。次項第一号において同じ。）又は認定投資者保護団体（同法第七十九条の十第一項に規定する認定投資者保護団体をいう。以下同じ。）が行う苦情の解決により銀行業務関連苦情の処理を図ること"
    en "seeking to handle banking-related complaints through resolution of complaints carried out by a financial instruments firms association or a certified investor protection organization under Article 77(1) of the Financial Instruments and Exchange Act"]
def «第十三条の八第一項第二号» (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«第十三条の八_苦情の処理を図る手段» «銀行», «第十三条の八第一項第二号の手段» w m

instance (w : «第十三条の八の事実») (b : Ref «民法».«人») : Decidable («第十三条の八第一項第二号» w b) := by
  unfold «第十三条の八第一項第二号»; infer_instance

/-- 第一項第三号: 消費者基本法第十九条第一項又は第二十五条に規定するあつせんにより銀行業務関連苦情の処理を図ること。 -/
@[provision "13_8/1/3", term "消費者基本法（昭和四十三年法律第七十八号）第十九条第一項又は第二十五条に規定するあつせんにより銀行業務関連苦情の処理を図ること"
    en "seeking to handle banking-related complaints through mediation prescribed in Article 19(1) or Article 25 of the Consumer Basic Act (Act No. 78 of 1968)"]
def «第十三条の八第一項第三号» (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«第十三条の八_苦情の処理を図る手段» «銀行»,
    w.«第十三条の八_苦情の処理の手段の別» m = .«第十三条の八_消費者基本法のあつせんによる苦情の処理»

instance (w : «第十三条の八の事実») (b : Ref «民法».«人») : Decidable («第十三条の八第一項第三号» w b) := by
  unfold «第十三条の八第一項第三号»; infer_instance

/-- 第一項第四号: 令第十六条の十四各号に掲げる指定を受けた者が実施する苦情を処理する手続である。 -/
@[provision "13_8/1/4", term "令第十六条の十四各号に掲げる指定を受けた者が実施する苦情を処理する手続"
    en "complaint handling procedure carried out by a person who has received a designation listed in the items of Article 16-14 of the Order"]
def «第十三条の八第一項第四号の手段» (w : «第十三条の八の事実») (m : Ref «第十三条の八の苦情の処理の手段») : Prop :=
  w.«第十三条の八_苦情の処理の手段の別» m = .«第十三条の八_指定を受けた者が実施する苦情を処理する手続» ∧
    «銀行法施行令».«第十六条の十四_政令で定める指定を受けた者» w.«to第十六条の十四の事実»
      (w.«第十三条の八_苦情の処理の手段を実施する者» m)

instance (w : «第十三条の八の事実») (m : Ref «第十三条の八の苦情の処理の手段») :
    Decidable («第十三条の八第一項第四号の手段» w m) := by
  unfold «第十三条の八第一項第四号の手段»; infer_instance

/-- 第一項第四号: 令第十六条の十四各号に掲げる指定を受けた者が実施する苦情を処理する手続により銀行業務関連苦情の
処理を図ること。 -/
@[provision "13_8/1/4", term "令第十六条の十四各号に掲げる指定を受けた者が実施する苦情を処理する手続により銀行業務関連苦情の処理を図ること"
    en "seeking to handle banking-related complaints through a complaint handling procedure carried out by a person who has received a designation listed in the items of Article 16-14 of the Order"]
def «第十三条の八第一項第四号» (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«第十三条の八_苦情の処理を図る手段» «銀行», «第十三条の八第一項第四号の手段» w m

instance (w : «第十三条の八の事実») (b : Ref «民法».«人») : Decidable («第十三条の八第一項第四号» w b) := by
  unfold «第十三条の八第一項第四号»; infer_instance

/-- 第一項第五号: 銀行業務関連苦情の処理に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び人的構成を有する
（判断を要する事項）。 -/
@[provision "13_8/1/5", term "銀行業務関連苦情の処理に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び人的構成を有する"
    en "having the financial basis and personnel structure sufficient to carry out the business of handling banking-related complaints fairly and accurately" status "open"]
def «第十三条の八第一項第五号_経理的基礎及び人的構成» (w : «第十三条の八の事実») («法人» : Ref «民法».«人») : Prop :=
  w.«第十三条の八_苦情の処理に足りる経理的基礎及び人的構成を有する» «法人» = true

instance (w : «第十三条の八の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の八第一項第五号_経理的基礎及び人的構成» w p) := by
  unfold «第十三条の八第一項第五号_経理的基礎及び人的構成»; infer_instance

/-- 第一項第五号: 経理的基礎及び人的構成を有する法人であつて第三項各号に該当しないもの（第三項）が実施する苦情を
処理する手続である。 -/
@[provision "13_8/1/5", term "銀行業務関連苦情の処理に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び人的構成を有する法人（法第五十二条の六十二第一項第一号に規定する法人をいう。次項第五号並びに第三十四条の六十三の二十八第一項第四号及び第二項第四号において同じ。）が実施する苦情を処理する手続"
    en "complaint handling procedure carried out by a juridical person (prescribed in Article 52-62(1)(i) of the Act) having the financial basis and personnel structure sufficient to carry out the business of handling banking-related complaints fairly and accurately"]
def «第十三条の八第一項第五号の手段» («基準日» : Date) (w : «第十三条の八の事実»)
    (m : Ref «第十三条の八の苦情の処理の手段») : Prop :=
  w.«第十三条の八_苦情の処理の手段の別» m = .«第十三条の八_法人が実施する苦情を処理する手続» ∧
    «第十三条の八_法第五十二条の六十二第一項第一号に規定する法人» w (w.«第十三条の八_苦情の処理の手段を実施する者» m) ∧
    «第十三条の八第一項第五号_経理的基礎及び人的構成» w (w.«第十三条の八_苦情の処理の手段を実施する者» m) ∧
    ¬ «第十三条の八第三項各号に該当する法人» «基準日» w (w.«第十三条の八_苦情の処理の手段を実施する者» m)

instance («基準日» : Date) (w : «第十三条の八の事実») (m : Ref «第十三条の八の苦情の処理の手段») :
    Decidable («第十三条の八第一項第五号の手段» «基準日» w m) := by
  unfold «第十三条の八第一項第五号の手段»; infer_instance

/-- 第一項第五号: 当該法人が実施する苦情を処理する手続により銀行業務関連苦情の処理を図ること。 -/
@[provision "13_8/1/5", term "銀行業務関連苦情の処理に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び人的構成を有する法人（法第五十二条の六十二第一項第一号に規定する法人をいう。次項第五号並びに第三十四条の六十三の二十八第一項第四号及び第二項第四号において同じ。）が実施する苦情を処理する手続により銀行業務関連苦情の処理を図ること"
    en "seeking to handle banking-related complaints through a complaint handling procedure carried out by such a juridical person"]
def «第十三条の八第一項第五号» («基準日» : Date) (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«第十三条の八_苦情の処理を図る手段» «銀行», «第十三条の八第一項第五号の手段» «基準日» w m

instance («基準日» : Date) (w : «第十三条の八の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の八第一項第五号» «基準日» w b) := by
  unfold «第十三条の八第一項第五号»; infer_instance

/-- 第一項: 法第十二条の三第一項第二号に規定する苦情処理措置として内閣府令で定める措置は、次の各号のいずれかとする。
銀行がそのいずれかを講じている。 -/
@[provision "13_8/1", term "法第十二条の三第一項第二号に規定する苦情処理措置として内閣府令で定める措置は、次の各号のいずれかとする"
    en "the complaint handling measures specified by Cabinet Office Ordinance under Article 12-3(1)(ii) of the Act are any of the following", defines «銀行法».«第十二条の三_内閣府令で定める苦情処理措置»]
def «第十三条の八_苦情処理措置» («基準日» : Date) (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  «第十三条の八第一項第一号» w «銀行» ∨ «第十三条の八第一項第二号» w «銀行» ∨ «第十三条の八第一項第三号» w «銀行» ∨
    «第十三条の八第一項第四号» w «銀行» ∨ «第十三条の八第一項第五号» «基準日» w «銀行»

instance («基準日» : Date) (w : «第十三条の八の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の八_苦情処理措置» «基準日» w b) := by
  unfold «第十三条の八_苦情処理措置»; infer_instance

/-! ## 第二項 紛争解決措置 -/

/-- 第二項第一号: 金融商品取引業協会又は認定投資者保護団体のあつせん（金融商品取引法第七十七条の二第一項）である。 -/
@[provision "13_8/2/1", term "金融商品取引業協会又は認定投資者保護団体のあつせん（金融商品取引法第七十七条の二第一項（同法第七十八条の七及び第七十九条の十三において準用する場合を含む。）に規定するあつせんをいう。）"
    en "mediation by a financial instruments firms association or a certified investor protection organization (mediation prescribed in Article 77-2(1) of the Financial Instruments and Exchange Act, including as applied mutatis mutandis under Articles 78-7 and 79-13)"]
def «第十三条の八第二項第一号の手段» (w : «第十三条の八の事実») (m : Ref «第十三条の八の紛争の解決の手段») : Prop :=
  w.«第十三条の八_紛争の解決の手段の別» m = .«第十三条の八_団体のあつせん» ∧
    («第十三条の八_金融商品取引業協会» w (w.«第十三条の八_紛争の解決の手段を実施する者» m) ∨
      «第十三条の八_認定投資者保護団体» w (w.«第十三条の八_紛争の解決の手段を実施する者» m))

instance (w : «第十三条の八の事実») (m : Ref «第十三条の八の紛争の解決の手段») :
    Decidable («第十三条の八第二項第一号の手段» w m) := by
  unfold «第十三条の八第二項第一号の手段»; infer_instance

/-- 第二項第一号: 金融商品取引業協会又は認定投資者保護団体のあつせんにより銀行業務関連紛争の解決を図ること。 -/
@[provision "13_8/2/1", term "金融商品取引業協会又は認定投資者保護団体のあつせん（金融商品取引法第七十七条の二第一項（同法第七十八条の七及び第七十九条の十三において準用する場合を含む。）に規定するあつせんをいう。）により銀行業務関連紛争（銀行業務に関する紛争で当事者が和解をすることができるものをいう。以下この条において同じ。）の解決を図ること"
    en "seeking to resolve banking-related disputes (disputes concerning banking business that the parties can settle; the same applies hereinafter in this Article) through mediation by a financial instruments firms association or a certified investor protection organization"]
def «第十三条の八第二項第一号» (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«第十三条の八_紛争の解決を図る手段» «銀行», «第十三条の八第二項第一号の手段» w m

instance (w : «第十三条の八の事実») (b : Ref «民法».«人») : Decidable («第十三条の八第二項第一号» w b) := by
  unfold «第十三条の八第二項第一号»; infer_instance

/-- 第二項第二号: 弁護士法第三十三条第一項に規定する会則若しくは当該会則の規定により定められた規則に規定する機関に
おけるあつせん又は当該機関における仲裁手続により銀行業務関連紛争の解決を図ること。 -/
@[provision "13_8/2/2", term "弁護士法（昭和二十四年法律第二百五号）第三十三条第一項に規定する会則若しくは当該会則の規定により定められた規則に規定する機関におけるあつせん又は当該機関における仲裁手続により銀行業務関連紛争の解決を図ること"
    en "seeking to resolve banking-related disputes through mediation at an organ prescribed in the articles under Article 33(1) of the Attorney Act (Act No. 205 of 1949) or rules established under them, or arbitration proceedings at that organ"]
def «第十三条の八第二項第二号» (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«第十三条の八_紛争の解決を図る手段» «銀行»,
    w.«第十三条の八_紛争の解決の手段の別» m = .«第十三条の八_弁護士会の機関におけるあつせん» ∨
      w.«第十三条の八_紛争の解決の手段の別» m = .«第十三条の八_弁護士会の機関における仲裁手続»

instance (w : «第十三条の八の事実») (b : Ref «民法».«人») : Decidable («第十三条の八第二項第二号» w b) := by
  unfold «第十三条の八第二項第二号»; infer_instance

/-- 第二項第三号: 消費者基本法第十九条第一項若しくは第二十五条に規定するあつせん又は同条に規定する合意による解決に
より銀行業務関連紛争の解決を図ること。 -/
@[provision "13_8/2/3", term "消費者基本法第十九条第一項若しくは第二十五条に規定するあつせん又は同条に規定する合意による解決により銀行業務関連紛争の解決を図ること"
    en "seeking to resolve banking-related disputes through mediation prescribed in Article 19(1) or Article 25 of the Consumer Basic Act or resolution by agreement prescribed in that Article"]
def «第十三条の八第二項第三号» (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«第十三条の八_紛争の解決を図る手段» «銀行»,
    w.«第十三条の八_紛争の解決の手段の別» m = .«第十三条の八_消費者基本法のあつせんによる紛争の解決» ∨
      w.«第十三条の八_紛争の解決の手段の別» m = .«第十三条の八_消費者基本法の合意による解決»

instance (w : «第十三条の八の事実») (b : Ref «民法».«人») : Decidable («第十三条の八第二項第三号» w b) := by
  unfold «第十三条の八第二項第三号»; infer_instance

/-- 第二項第四号: 令第十六条の十四各号に掲げる指定を受けた者が実施する紛争の解決を図る手続である。 -/
@[provision "13_8/2/4", term "令第十六条の十四各号に掲げる指定を受けた者が実施する紛争の解決を図る手続"
    en "dispute resolution procedure carried out by a person who has received a designation listed in the items of Article 16-14 of the Order"]
def «第十三条の八第二項第四号の手段» (w : «第十三条の八の事実») (m : Ref «第十三条の八の紛争の解決の手段») : Prop :=
  w.«第十三条の八_紛争の解決の手段の別» m = .«第十三条の八_指定を受けた者が実施する紛争の解決を図る手続» ∧
    «銀行法施行令».«第十六条の十四_政令で定める指定を受けた者» w.«to第十六条の十四の事実»
      (w.«第十三条の八_紛争の解決の手段を実施する者» m)

instance (w : «第十三条の八の事実») (m : Ref «第十三条の八の紛争の解決の手段») :
    Decidable («第十三条の八第二項第四号の手段» w m) := by
  unfold «第十三条の八第二項第四号の手段»; infer_instance

/-- 第二項第四号: 令第十六条の十四各号に掲げる指定を受けた者が実施する紛争の解決を図る手続により銀行業務関連紛争の
解決を図ること。 -/
@[provision "13_8/2/4", term "令第十六条の十四各号に掲げる指定を受けた者が実施する紛争の解決を図る手続により銀行業務関連紛争の解決を図ること"
    en "seeking to resolve banking-related disputes through a dispute resolution procedure carried out by a person who has received a designation listed in the items of Article 16-14 of the Order"]
def «第十三条の八第二項第四号» (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«第十三条の八_紛争の解決を図る手段» «銀行», «第十三条の八第二項第四号の手段» w m

instance (w : «第十三条の八の事実») (b : Ref «民法».«人») : Decidable («第十三条の八第二項第四号» w b) := by
  unfold «第十三条の八第二項第四号»; infer_instance

/-- 第二項第五号: 銀行業務関連紛争の解決に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び人的構成を有する
（判断を要する事項）。 -/
@[provision "13_8/2/5", term "銀行業務関連紛争の解決に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び人的構成を有する"
    en "having the financial basis and personnel structure sufficient to carry out the business of resolving banking-related disputes fairly and accurately" status "open"]
def «第十三条の八第二項第五号_経理的基礎及び人的構成» (w : «第十三条の八の事実») («法人» : Ref «民法».«人») : Prop :=
  w.«第十三条の八_紛争の解決に足りる経理的基礎及び人的構成を有する» «法人» = true

instance (w : «第十三条の八の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の八第二項第五号_経理的基礎及び人的構成» w p) := by
  unfold «第十三条の八第二項第五号_経理的基礎及び人的構成»; infer_instance

/-- 第二項第五号: 経理的基礎及び人的構成を有する法人であつて第三項各号に該当しないもの（第三項）が実施する紛争の
解決を図る手続である。 -/
@[provision "13_8/2/5", term "銀行業務関連紛争の解決に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び人的構成を有する法人が実施する紛争の解決を図る手続"
    en "dispute resolution procedure carried out by a juridical person having the financial basis and personnel structure sufficient to carry out the business of resolving banking-related disputes fairly and accurately"]
def «第十三条の八第二項第五号の手段» («基準日» : Date) (w : «第十三条の八の事実»)
    (m : Ref «第十三条の八の紛争の解決の手段») : Prop :=
  w.«第十三条の八_紛争の解決の手段の別» m = .«第十三条の八_法人が実施する紛争の解決を図る手続» ∧
    «第十三条の八_法第五十二条の六十二第一項第一号に規定する法人» w (w.«第十三条の八_紛争の解決の手段を実施する者» m) ∧
    «第十三条の八第二項第五号_経理的基礎及び人的構成» w (w.«第十三条の八_紛争の解決の手段を実施する者» m) ∧
    ¬ «第十三条の八第三項各号に該当する法人» «基準日» w (w.«第十三条の八_紛争の解決の手段を実施する者» m)

instance («基準日» : Date) (w : «第十三条の八の事実») (m : Ref «第十三条の八の紛争の解決の手段») :
    Decidable («第十三条の八第二項第五号の手段» «基準日» w m) := by
  unfold «第十三条の八第二項第五号の手段»; infer_instance

/-- 第二項第五号: 当該法人が実施する紛争の解決を図る手続により銀行業務関連紛争の解決を図ること。 -/
@[provision "13_8/2/5", term "銀行業務関連紛争の解決に関する業務を公正かつ的確に遂行するに足りる経理的基礎及び人的構成を有する法人が実施する紛争の解決を図る手続により銀行業務関連紛争の解決を図ること"
    en "seeking to resolve banking-related disputes through a dispute resolution procedure carried out by such a juridical person"]
def «第十三条の八第二項第五号» («基準日» : Date) (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«第十三条の八_紛争の解決を図る手段» «銀行», «第十三条の八第二項第五号の手段» «基準日» w m

instance («基準日» : Date) (w : «第十三条の八の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の八第二項第五号» «基準日» w b) := by
  unfold «第十三条の八第二項第五号»; infer_instance

/-- 第二項: 法第十二条の三第一項第二号に規定する紛争解決措置として内閣府令で定める措置は、次の各号のいずれかとする。
銀行がそのいずれかを講じている。 -/
@[provision "13_8/2", term "法第十二条の三第一項第二号に規定する紛争解決措置として内閣府令で定める措置は、次の各号のいずれかとする"
    en "the dispute resolution measures specified by Cabinet Office Ordinance under Article 12-3(1)(ii) of the Act are any of the following", defines «銀行法».«第十二条の三_内閣府令で定める紛争解決措置»]
def «第十三条の八_紛争解決措置» («基準日» : Date) (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  «第十三条の八第二項第一号» w «銀行» ∨ «第十三条の八第二項第二号» w «銀行» ∨ «第十三条の八第二項第三号» w «銀行» ∨
    «第十三条の八第二項第四号» w «銀行» ∨ «第十三条の八第二項第五号» «基準日» w «銀行»

instance («基準日» : Date) (w : «第十三条の八の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の八_紛争解決措置» «基準日» w b) := by
  unfold «第十三条の八_紛争解決措置»; infer_instance

/-! ## 第三項 禁止 -/

/-- 第三項: 前二項（第一項第五号及び第二項第五号に限る。）の規定にかかわらず、銀行は、各号のいずれかに該当する法人が
実施する手続により銀行業務関連苦情の処理又は銀行業務関連紛争の解決を図つてはならない。銀行がこれに違反している
（法人が実施する苦情を処理する手続又は紛争の解決を図る手続で、その法人が各号のいずれかに該当するものによる。）。 -/
@[provision "13_8/3", term "前二項（第一項第五号及び前項第五号に限る。）の規定にかかわらず、銀行は、次の各号のいずれかに該当する法人が実施する手続により銀行業務関連苦情の処理又は銀行業務関連紛争の解決を図つてはならない"
    en "notwithstanding the preceding two paragraphs (limited to item 5 of paragraph 1 and item 5 of the preceding paragraph), a bank must not seek to handle banking-related complaints or resolve banking-related disputes through procedures carried out by a juridical person falling under any of the following items"]
def «第十三条の八第三項に違反する» («基準日» : Date) (w : «第十三条の八の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  ((∃ m ∈ w.«第十三条の八_苦情の処理を図る手段» «銀行»,
      w.«第十三条の八_苦情の処理の手段の別» m = .«第十三条の八_法人が実施する苦情を処理する手続» ∧
        «第十三条の八第三項各号に該当する法人» «基準日» w (w.«第十三条の八_苦情の処理の手段を実施する者» m)) ∨
    ∃ m ∈ w.«第十三条の八_紛争の解決を図る手段» «銀行»,
      w.«第十三条の八_紛争の解決の手段の別» m = .«第十三条の八_法人が実施する紛争の解決を図る手続» ∧
        «第十三条の八第三項各号に該当する法人» «基準日» w (w.«第十三条の八_紛争の解決の手段を実施する者» m))

instance («基準日» : Date) (w : «第十三条の八の事実») (b : Ref «民法».«人») :
    Decidable («第十三条の八第三項に違反する» «基準日» w b) := by
  unfold «第十三条の八第三項に違反する»; infer_instance

end «銀行法施行規則»
