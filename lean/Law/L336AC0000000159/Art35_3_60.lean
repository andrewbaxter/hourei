import Horei
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art8

/-!
# 割賦販売法 第三十五条の三の六十（適用除外） — 第三章（信用購入あつせん）の規定を適用しない取引

第一項（包括信用購入あつせん）・第二項（個別信用購入あつせん）の各号（第四号イ〜ハを含む。）と、第三項
（第三十五条の三の五・七・九・十・十二・十三の適用除外）・第四項（第三十五条の三の十の適用除外）の各号を
符号化する。各号・各項は一つずつ呼べる定義とし、信用購入あつせんであることは各号に含めず、各項の
`«第一項の適用除外»` 等で `«包括信用購入あつせん»`・`«個別信用購入あつせん»` と組み合わせる。各規定を
これらで限定すること（第三章の規定の側の変更）は本条ではしない。

関係による符号化（`Horei.Relation`）:
* 各項・各号は、状況 `«第三章の適用除外に係る事実»`（第八条の `«適用除外に係る事実»` を拡張する。）と
  取引（第二条の `Ref «取引»`）を受け取る。第一号から第五号までの文言は第八条第一項第一号から第五号までと同じ
  （割賦販売が信用購入あつせんに代わる。）なので、同条の事実（営業のための契約、連鎖販売業・業務提供誘引販売業に
  係る契約、本邦外に在る、国・地方公共団体・団体の別、構成員である、構成員以外の者に利用させることができる、
  従業者である）を同じ人について問い、同条の号の定義・語を呼ぶ。本条が加える事実は、取引の商品が不動産であるか
  と、特定商取引に関する法律第二十六条の各規定に当たるか（いずれも取引についての事実）だけである。
* 信用購入あつせんでは、取引の販売業者等のほかに、あつせんをする者（販売業者等に代金に相当する額の交付をし、
  購入者等から受領する者。第二条の `«代金に相当する額の交付をする者»`）がいる。第三号から第五号までの「…が行う
  包括信用購入あつせん及び包括信用購入あつせんに係る販売又は提供の方法による販売又は提供」は、あつせんをする者が
  行うあつせん（とそれに係る販売）と、販売業者等が行うその方法による販売の両方を含むと読む。
* 参照符号化は、あつせんをする者の別（国・地方公共団体・第四号の団体・その他、構成員以外の者に利用させることが
  できるか）を本条の型 `«あつせんをする者の別»` として各定義の引数とし、購入者等がその構成員・従業者であるかを
  本条の記録で問うていた。関係による符号化では、これらは第八条がすべての人について問う事実（その者の別、
  構成員である（構成員と団体の間）、従業者である（従業者と事業者の間））であり、あつせんをする者についてそのまま
  問う。そこで本条の型と記録、及び第八条の行う者の別を組み立てる補助定義（`«あつせんをする者についての行う者の
  別»`）は廃した。参照符号化が記録の欄に付していた語（直接又は間接の構成員である、従業者である、本邦外に在る）は
  第八条の同じ事実の語による（同じ事実を二度宣言しない。）。
* 第四号の団体（イ〜ハ）`«第一項第四号の団体»`・`«第二項第四号の団体»` は、ある人について、その者の別で
  判断する。第三十一条ただし書・第三十五条の三の二十三ただし書（登録を要しない団体）は、登録を受けるべき者に
  ついてこれを呼ぶ。
* 第六号の「不動産」（民法第八十六条第一項）は民法の語で、民法の不動産の定義・PLACEHOLDER がまだない。
  取引の目的物である商品が不動産であるかの事実を読む `status "external"` の定義とした（PLACEHOLDER 行を
  付す。）。第二条の `«商品»` に不動産の問いがないので、問いは本条の状況に取引の事実として置く。
* 特定商取引に関する法律（昭和五十一年法律第五十七号）第二十六条（第一項第六号〜第八号、第三項〜第七項）は
  同法が符号化されていないので、それぞれの該当を読む `status "external"` の定義とし、その事実を取引の事実として
  本条の状況に置く（第三項・第四項の場合にだけ読む。参照符号化は一つの記録にまとめていた。）。
* 訪問販売・電話勧誘販売（同法第二条第一項・第三項）は第三十五条の三の五の `«訪問販売»`・`«電話勧誘販売»`
  が定める。第三章の規定は本条で限定されるので本条は第三章の条文を import できない（循環する）。取引が訪問販売・
  電話勧誘販売に係るかは本条の状況の事実 `«取引が訪問販売に係る»`・`«取引が電話勧誘販売に係る»`（同法が符号化される
  までは事実として問う。第三十五条の三の五の `«特定契約の事実»` はこれを継承する。）とし、第三項・第四項の定義はこれを読む。
* 読み方: 第一号の「（連鎖販売個人契約及び業務提供誘引販売個人契約に係るものを除く。）」は直前の「商品
  若しくは指定権利を販売する契約又は役務を提供する契約」を限定する。各項の「次の…販売又は提供」は各号の
  いずれかに当たるものであるので、信用購入あつせんであることと各号の選言にした（スケルトンは連言）。
  第四項第一号は役務の提供に限る（「提供の方法による提供」）。第三項第二号は、訪問販売で同法第二十六条
  第六項各号に当たるもの、又は電話勧誘販売で同条第七項各号に当たるもの。第二項第四号は第二項第四号イ〜ハの団体
  による（参照符号化は第一項第四号を呼んでいた。内容は同じ。）。
* カード等の交付等（第三十条第一項〜第三項、第三十条の二等）: 第一項第二号〜第五号（利用者が本邦外に在る、
  交付等をする者が国・地方公共団体、団体がその構成員に、事業者がその従業者に）は、包括信用購入あつせんを
  するカード等の交付又は付与の時に定まり、そのカード等による包括信用購入あつせんのすべてに及ぶので、その
  交付等に係るこの章の規定も適用されないと読む。`«カード等の交付等に係る第一項の適用除外»` は一の交付又は付与
  （第二条の `Ref «カード等の交付又は付与»`）を受け取り、交付し又は付与した者と受けた者（利用者）について第八条の
  同じ事実を問う（参照符号化は利用者についての事実を交付等ごとの記録で問うていた。）。第一号（営業のための
  契約）・第六号（不動産を販売する契約）は個々の販売契約ごとに定まり、カード等の交付等の規定を外さない（個々の
  購入等の規定で外す。）。
-/

open Horei

-- lint: allow party 35_3_60/1/3 「国又は地方公共団体」は第八条第一項第三号と同じ文言で、同条の «国又は地方公共団体が行う»（共通の事実 «国又は地方公共団体である»）を呼んで判断する。«第三十四条の三十六_地方公共団体» は銀行法施行規則第三十四条の三十六第二項第二号（銀行代理業の許可申請者の財産的基礎）の定義で、同条の事実を読み、別の法令体系の規定なので本条から呼ぶ定義ではない。
-- lint: allow party 35_3_60/2/3 第一項第三号と同じ（第八条の «国又は地方公共団体が行う» で判断する。«第三十四条の三十六_地方公共団体» は銀行法施行規則の定義で本条から呼ぶものではない。）。
namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第三十五条の三の六十»

/-! ## 事実 -/

/-- 第三十五条の三の六十の判断に必要な、信用購入あつせんに係る取引とその当事者に関する事実。第一号から
第五号までは第八条の事実（取引の販売業者等・購入者等、あつせんをする者について問う。）による。 -/
@[provision "35_3_60", situation]
structure «第三章の適用除外に係る事実» extends «適用除外に係る事実» where
  /-- 第六号: 取引の目的物である商品が不動産であるか。 -/
  «目的物である商品が不動産である» : Ref «取引» → Bool
  /-- 第三項・第四項: 取引が特定商取引に関する法律第二条第一項に規定する訪問販売（第三十五条の三の五第一項第一号の
  「訪問販売」）に係るか（同法が符号化されるまでは事実として問う。）。 -/
  «取引が訪問販売に係る» : Ref «取引» → Bool := fun _ => false
  /-- 第三項・第四項: 取引が同法第二条第三項に規定する電話勧誘販売（第三十五条の三の五第一項第二号の「電話勧誘販売」）に
  係るか。 -/
  «取引が電話勧誘販売に係る» : Ref «取引» → Bool := fun _ => false
  /-- 第三項第一号: 取引の販売又は役務の提供が特定商取引に関する法律第二十六条第一項第六号から第八号までの
  販売又は役務の提供に当たるか。 -/
  «特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供に当たる» :
    Ref «取引» → Bool
  /-- 第三項第二号: 取引が特定商取引に関する法律第二十六条第六項各号の訪問販売に当たるか。 -/
  «特定商取引に関する法律第二十六条第六項各号の訪問販売に当たる» : Ref «取引» → Bool
  /-- 第三項第二号: 取引が特定商取引に関する法律第二十六条第七項各号の電話勧誘販売に当たるか。 -/
  «特定商取引に関する法律第二十六条第七項各号の電話勧誘販売に当たる» : Ref «取引» → Bool
  /-- 第四項第一号: 取引の役務の提供が特定商取引に関する法律第二十六条第三項に規定する役務の提供に当たるか。 -/
  «特定商取引に関する法律第二十六条第三項に規定する役務の提供に当たる» : Ref «取引» → Bool
  /-- 第四項第一号: 取引の役務の提供が特定商取引に関する法律第二十六条第三項に規定する主務省令で定める場合に
  該当するか。 -/
  «特定商取引に関する法律第二十六条第三項に規定する主務省令で定める場合に該当する» : Ref «取引» → Bool
  /-- 第四項第二号: 取引の販売又は役務の提供が特定商取引に関する法律第二十六条第四項各号に規定する販売又は
  役務の提供に当たるか。 -/
  «特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供に当たる» : Ref «取引» → Bool
  /-- 第四項第三号: 取引の販売又は役務の提供が特定商取引に関する法律第二十六条第五項第一号又は第二号の場合に
  該当するか。 -/
  «特定商取引に関する法律第二十六条第五項第一号又は第二号の場合に該当する» : Ref «取引» → Bool
attribute [provision "35_3_60/1/6", term "不動産" en "real property"] «割賦販売法».«第三十五条の三の六十».«第三章の適用除外に係る事実».«目的物である商品が不動産である»
attribute [provision "35_3_60/3/1", term "訪問販売" en "door-to-door sales (whether the transaction is one)" status "external"] «割賦販売法».«第三十五条の三の六十».«第三章の適用除外に係る事実».«取引が訪問販売に係る»
attribute [provision "35_3_60/3/1", term "電話勧誘販売" en "telemarketing sales (whether the transaction is one)" status "external"] «割賦販売法».«第三十五条の三の六十».«第三章の適用除外に係る事実».«取引が電話勧誘販売に係る»
attribute [provision "35_3_60/3/1", term "特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供" en "sales or services under Art. 26(1)(vi)-(viii) of the Act on Specified Commercial Transactions"] «割賦販売法».«第三十五条の三の六十».«第三章の適用除外に係る事実».«特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供に当たる»
attribute [provision "35_3_60/3/2", term "特定商取引に関する法律第二十六条第六項各号の訪問販売" en "door-to-door sales under Art. 26(6) of the Act on Specified Commercial Transactions"] «割賦販売法».«第三十五条の三の六十».«第三章の適用除外に係る事実».«特定商取引に関する法律第二十六条第六項各号の訪問販売に当たる»
attribute [provision "35_3_60/3/2", term "同条第七項各号の電話勧誘販売" en "telemarketing sales under Art. 26(7) of that Act"] «割賦販売法».«第三十五条の三の六十».«第三章の適用除外に係る事実».«特定商取引に関する法律第二十六条第七項各号の電話勧誘販売に当たる»
attribute [provision "35_3_60/4/1", term "特定商取引に関する法律第二十六条第三項に規定する役務の提供" en "services under Art. 26(3) of the Act on Specified Commercial Transactions"] «割賦販売法».«第三十五条の三の六十».«第三章の適用除外に係る事実».«特定商取引に関する法律第二十六条第三項に規定する役務の提供に当たる»
attribute [provision "35_3_60/4/1", term "同項に規定する主務省令で定める場合" en "cases specified by ministerial ordinance under that paragraph"] «割賦販売法».«第三十五条の三の六十».«第三章の適用除外に係る事実».«特定商取引に関する法律第二十六条第三項に規定する主務省令で定める場合に該当する»
attribute [provision "35_3_60/4/2", term "特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供" en "sales or services under Art. 26(4) of the Act on Specified Commercial Transactions"] «割賦販売法».«第三十五条の三の六十».«第三章の適用除外に係る事実».«特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供に当たる»
attribute [provision "35_3_60/4/3", term "特定商取引に関する法律第二十六条第五項第一号又は第二号の場合" en "cases under Art. 26(5)(i) or (ii) of the Act on Specified Commercial Transactions"] «割賦販売法».«第三十五条の三の六十».«第三章の適用除外に係る事実».«特定商取引に関する法律第二十六条第五項第一号又は第二号の場合に該当する»

/-! ## 第四号の団体 -/

/-- 第一項第四号イ: 特別の法律に基づいて設立された組合並びにその連合会及び中央会（第八条第一項第四号イと
同じ。）。 -/
@[provision "35_3_60/1/4/1", term "特別の法律に基づいて設立された組合並びにその連合会及び中央会"
    en "unions established under special laws and their federations and central associations"]
def «第一項第四号イ» (k : «行う者の別») : Prop := k = .«特別の法律に基づいて設立された組合又はその連合会若しくは中央会»

instance (k : «行う者の別») : Decidable («第一項第四号イ» k) := by
  unfold «第一項第四号イ»; infer_instance

/-- 第一項第四号ロ: 国家公務員法第百八条の二又は地方公務員法第五十二条の団体（第八条第一項第四号ロと
同じ。）。 -/
@[provision "35_3_60/1/4/2", term "国家公務員法第百八条の二又は地方公務員法第五十二条の団体"
    en "organizations under Art. 108-2 of the National Public Service Act or Art. 52 of the Local Public Service Act"]
def «第一項第四号ロ» (k : «行う者の別») : Prop := k = .«国家公務員法第百八条の二又は地方公務員法第五十二条の団体»

instance (k : «行う者の別») : Decidable («第一項第四号ロ» k) := by
  unfold «第一項第四号ロ»; infer_instance

/-- 第一項第四号ハ: 労働組合（第八条第一項第四号ハと同じ。）。 -/
@[provision "35_3_60/1/4/3", term "労働組合"
    en "labor union"]
def «第一項第四号ハ» (k : «行う者の別») : Prop := k = .«労働組合»

instance (k : «行う者の別») : Decidable («第一項第四号ハ» k) := by
  unfold «第一項第四号ハ»; infer_instance

/-- 第一項第四号: その者が次の団体（イからハまで）である（その者の別による。）。第三十一条ただし書の
「第三十五条の三の六十第一項第四号の団体」。 -/
@[provision "35_3_60/1/4", term "次の団体"
    en "the following organizations"]
def «第一項第四号の団体» (w : «第三章の適用除外に係る事実») («団体» : Ref «民法».«人») : Prop :=
  w.«次の団体である» «団体» = true ∧
  («第一項第四号イ» (w.«団体の別» «団体») ∨ «第一項第四号ロ» (w.«団体の別» «団体») ∨ «第一項第四号ハ» (w.«団体の別» «団体»))

instance (w : «第三章の適用除外に係る事実») (p : Ref «民法».«人») :
    Decidable («第一項第四号の団体» w p) := by
  unfold «第一項第四号の団体»; infer_instance

/-- 第二項第四号イ: 特別の法律に基づいて設立された組合並びにその連合会及び中央会（第八条第一項第四号イと
同じ。）。 -/
@[provision "35_3_60/2/4/1", term "特別の法律に基づいて設立された組合並びにその連合会及び中央会"
    en "unions established under special laws and their federations and central associations"]
def «第二項第四号イ» (k : «行う者の別») : Prop := k = .«特別の法律に基づいて設立された組合又はその連合会若しくは中央会»

instance (k : «行う者の別») : Decidable («第二項第四号イ» k) := by
  unfold «第二項第四号イ»; infer_instance

/-- 第二項第四号ロ: 国家公務員法第百八条の二又は地方公務員法第五十二条の団体（第八条第一項第四号ロと
同じ。）。 -/
@[provision "35_3_60/2/4/2", term "国家公務員法第百八条の二又は地方公務員法第五十二条の団体"
    en "organizations under Art. 108-2 of the National Public Service Act or Art. 52 of the Local Public Service Act"]
def «第二項第四号ロ» (k : «行う者の別») : Prop := k = .«国家公務員法第百八条の二又は地方公務員法第五十二条の団体»

instance (k : «行う者の別») : Decidable («第二項第四号ロ» k) := by
  unfold «第二項第四号ロ»; infer_instance

/-- 第二項第四号ハ: 労働組合（第八条第一項第四号ハと同じ。）。 -/
@[provision "35_3_60/2/4/3", term "労働組合"
    en "labor union"]
def «第二項第四号ハ» (k : «行う者の別») : Prop := k = .«労働組合»

instance (k : «行う者の別») : Decidable («第二項第四号ハ» k) := by
  unfold «第二項第四号ハ»; infer_instance

/-- 第二項第四号: その者が次の団体（イからハまで）である（その者の別による。）。第三十五条の三の二十三
ただし書の「第三十五条の三の六十第二項第四号の団体」。 -/
@[provision "35_3_60/2/4", term "次の団体"
    en "the following organizations"]
def «第二項第四号の団体» (w : «第三章の適用除外に係る事実») («団体» : Ref «民法».«人») : Prop :=
  w.«次の団体である» «団体» = true ∧
  («第二項第四号イ» (w.«団体の別» «団体») ∨ «第二項第四号ロ» (w.«団体の別» «団体») ∨ «第二項第四号ハ» (w.«団体の別» «団体»))

instance (w : «第三章の適用除外に係る事実») (p : Ref «民法».«人») :
    Decidable («第二項第四号の団体» w p) := by
  unfold «第二項第四号の団体»; infer_instance

-- PLACEHOLDER 129AC0000000089:86/1 «第三十五条の三の六十».«不動産»
/-- 第一項第六号・第二項第六号: 不動産（民法第八十六条第一項。土地及びその定着物）。民法の定義が符号化
されるまでは、取引の目的物である商品が不動産であるかの事実による。 -/
@[provision "35_3_60/1/6", term "不動産" en "real property" status "external"]
def «不動産» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  w.«目的物である商品が不動産である» t = true

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («不動産» w t) := by
  unfold «不動産»; infer_instance

/-! ## 第一項 包括信用購入あつせん -/

/-- 第一項第一号: 商品若しくは指定権利を販売する契約又は役務を提供する契約（連鎖販売個人契約及び業務
提供誘引販売個人契約に係るものを除く。）であつて、当該契約の申込みをした者が営業のために若しくは営業と
して締結するもの又は購入者若しくは役務の提供を受ける者が営業のために若しくは営業として締結するものに
係る。契約の相手方は取引の購入者等。 -/
@[provision "35_3_60/1/1", term "商品若しくは指定権利を販売する契約又は役務を提供する契約（連鎖販売個人契約及び業務提供誘引販売個人契約に係るものを除く。）であつて、当該契約の申込みをした者が営業のために若しくは営業として締結するもの又は購入者若しくは役務の提供を受ける者が営業のために若しくは営業として締結するものに係る包括信用購入あつせん及び包括信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "comprehensive credit purchase intermediation, and sales or provision by that method, relating to contracts concluded for or as business (excluding individual multilevel marketing and business opportunity contracts)"]
def «第一項第一号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  «商品若しくは指定権利又は役務» (w.«取引の目的物» t) ∧
  ¬ «連鎖販売個人契約» w.«to適用除外に係る事実» t ∧
  ¬ «業務提供誘引販売個人契約» w.«to適用除外に係る事実» t ∧
  (w.«申込みをした者が営業のために若しくは営業として締結する» t = true ∨
    w.«購入者等が営業のために若しくは営業として締結する» t = true)

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第一項第一号» w t) := by
  unfold «第一項第一号»; infer_instance

/-- 第一項第二号: 本邦外に在る者に対して行う（取引の購入者等が本邦外に在る。第八条第一項第二号と同じ。）。 -/
@[provision "35_3_60/1/2", term "本邦外に在る者に対して行う包括信用購入あつせん及び包括信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "comprehensive credit purchase intermediation, and sales or provision by that method, for persons outside Japan"]
def «第一項第二号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  «第八条第二号» w.«to適用除外に係る事実» t

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第一項第二号» w t) := by
  unfold «第一項第二号»; infer_instance

/-- 第一項第三号: 国又は地方公共団体が行う（販売業者等が国又は地方公共団体である（第八条第一項第三号）
か、あつせんをする者が国又は地方公共団体である。）。 -/
@[provision "35_3_60/1/3", term "国又は地方公共団体が行う包括信用購入あつせん及び包括信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "comprehensive credit purchase intermediation, and sales or provision by that method, conducted by the State or a local public entity"]
def «第一項第三号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  «第八条第三号» w.«to適用除外に係る事実» t ∨
  «国又は地方公共団体が行う» w.«to適用除外に係る事実» (w.«代金に相当する額の交付をする者» t)

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第一項第三号» w t) := by
  unfold «第一項第三号»; infer_instance

/-- 第一項第四号: 次の団体がその直接又は間接の構成員に対して行う（当該団体が構成員以外の者にその事業又は
施設を利用させることができる場合には、これらの者に対して行うものを含む。）。販売業者等がその団体で購入者等が
その構成員等である（第八条第一項第四号）か、あつせんをする者がその団体で購入者等がその構成員等である。 -/
@[provision "35_3_60/1/4", term "次の団体がその直接又は間接の構成員に対して行う包括信用購入あつせん及び包括信用購入あつせんに係る販売又は提供の方法による販売又は提供（当該団体が構成員以外の者にその事業又は施設を利用させることができる場合には、これらの者に対して行う包括信用購入あつせん及び包括信用購入あつせんに係る販売又は提供の方法による販売又は提供を含む。）"
    en "comprehensive credit purchase intermediation, and sales or provision by that method, conducted by the following organizations for their direct or indirect members (including others allowed to use their business or facilities)"]
def «第一項第四号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  «次の団体がその構成員等に対して行う» w.«to適用除外に係る事実» (w.«販売業者等» t) (w.«購入者等» t) ∨
  («第一項第四号の団体» w (w.«代金に相当する額の交付をする者» t) ∧
    (w.«直接又は間接の構成員である» (w.«購入者等» t) (w.«代金に相当する額の交付をする者» t) = true ∨
      w.«構成員以外の者にその事業又は施設を利用させることができる» (w.«代金に相当する額の交付をする者» t) = true))

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第一項第四号» w t) := by
  unfold «第一項第四号»; infer_instance

/-- 第一項第五号: 事業者がその従業者に対して行う（購入者等が販売業者等の従業者である（第八条第一項
第五号）か、あつせんをする者の従業者である。）。 -/
@[provision "35_3_60/1/5", term "事業者がその従業者に対して行う包括信用購入あつせん及び包括信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "comprehensive credit purchase intermediation, and sales or provision by that method, conducted by a business operator for its employees"]
def «第一項第五号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  «第八条第五号» w.«to適用除外に係る事実» t ∨
  w.«従業者である» (w.«購入者等» t) (w.«代金に相当する額の交付をする者» t) = true

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第一項第五号» w t) := by
  unfold «第一項第五号»; infer_instance

/-- 第一項第六号: 不動産を販売する契約に係る（取引の目的物が商品であつて、不動産である。）。 -/
@[provision "35_3_60/1/6", term "不動産を販売する契約に係る包括信用購入あつせん及び包括信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "comprehensive credit purchase intermediation, and sales or provision by that method, relating to contracts for the sale of real property"]
def «第一項第六号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  match w.«取引の目的物» t with
  | .«商品» _ => «不動産» w t
  | _ => False

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第一項第六号» w t) := by
  unfold «第一項第六号»; split <;> infer_instance

/-- 第一項: この章（第三章 信用購入あつせん）の規定は、次の包括信用購入あつせん及び包括信用購入あつせん
に係る販売又は提供の方法による販売又は提供（第一号から第六号までのいずれかに当たるもの）については、
適用しない。取引 `t` が包括信用購入あつせんであり、いずれかの号に当たる。 -/
@[provision "35_3_60/1", term "この章の規定は、次の包括信用購入あつせん及び包括信用購入あつせんに係る販売又は提供の方法による販売又は提供については、適用しない"
    en "this Chapter does not apply to the following comprehensive credit purchase intermediation and sales or provision by that method"]
def «第一項の適用除外» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  «包括信用購入あつせん» w.«to取引の事実» t ∧
  («第一項第一号» w t ∨ «第一項第二号» w t ∨ «第一項第三号» w t ∨ «第一項第四号» w t ∨
    «第一項第五号» w t ∨ «第一項第六号» w t)

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第一項の適用除外» w t) := by
  unfold «第一項の適用除外»; infer_instance

/-! ## 第一項 カード等の交付等に係るもの（第二号〜第五号） -/

/-- 第一項第二号: 本邦外に在る者（利用者。カード等の交付又は付与を受けた者）に対して行う包括信用購入
あつせん（のためのカード等の交付等）。 -/
@[provision "35_3_60/1/2", term "本邦外に在る者に対して行う包括信用購入あつせん"
    en "comprehensive credit purchase intermediation for persons outside Japan"]
def «カード等の交付等に係る第一項第二号» (w : «第三章の適用除外に係る事実»)
    («交付等» : Ref «カード等の交付又は付与») : Prop :=
  w.«本邦外に在る» (w.«交付又は付与を受けた者» «交付等») = true

instance (w : «第三章の適用除外に係る事実») (k : Ref «カード等の交付又は付与») :
    Decidable («カード等の交付等に係る第一項第二号» w k) := by
  unfold «カード等の交付等に係る第一項第二号»; infer_instance

/-- 第一項第三号: 国又は地方公共団体が行う包括信用購入あつせん（カード等を交付し又は付与した者が国又は
地方公共団体）。 -/
@[provision "35_3_60/1/3", term "国又は地方公共団体が行う包括信用購入あつせん"
    en "comprehensive credit purchase intermediation conducted by the State or a local public entity"]
def «カード等の交付等に係る第一項第三号» (w : «第三章の適用除外に係る事実»)
    («交付等» : Ref «カード等の交付又は付与») : Prop :=
  «国又は地方公共団体が行う» w.«to適用除外に係る事実» (w.«交付し又は付与した者» «交付等»)

instance (w : «第三章の適用除外に係る事実») (k : Ref «カード等の交付又は付与») :
    Decidable («カード等の交付等に係る第一項第三号» w k) := by
  unfold «カード等の交付等に係る第一項第三号»; infer_instance

/-- 第一項第四号: 次の団体がその直接又は間接の構成員に対して行う（構成員以外の者に事業又は施設を利用させる
ことができる場合のこれらの者に対するものを含む。）包括信用購入あつせん（カード等を交付し又は付与した者が
その団体で、利用者がその構成員等）。 -/
@[provision "35_3_60/1/4", term "次の団体がその直接又は間接の構成員に対して行う包括信用購入あつせん" "当該団体が構成員以外の者にその事業又は施設を利用させることができる場合には、これらの者に対して行う包括信用購入あつせん"
    en "comprehensive credit purchase intermediation conducted by the following organizations for their direct or indirect members, and, where the organization may let others use its business or facilities, for those others"]
def «カード等の交付等に係る第一項第四号» (w : «第三章の適用除外に係る事実»)
    («交付等» : Ref «カード等の交付又は付与») : Prop :=
  «第一項第四号の団体» w (w.«交付し又は付与した者» «交付等») ∧
  (w.«直接又は間接の構成員である» (w.«交付又は付与を受けた者» «交付等»)
      (w.«交付し又は付与した者» «交付等») = true ∨
    w.«構成員以外の者にその事業又は施設を利用させることができる»
      (w.«交付し又は付与した者» «交付等») = true)

instance (w : «第三章の適用除外に係る事実») (k : Ref «カード等の交付又は付与») :
    Decidable («カード等の交付等に係る第一項第四号» w k) := by
  unfold «カード等の交付等に係る第一項第四号»; infer_instance

/-- 第一項第五号: 事業者がその従業者に対して行う包括信用購入あつせん（利用者がカード等を交付し又は付与した
事業者の従業者）。 -/
@[provision "35_3_60/1/5", term "事業者がその従業者に対して行う包括信用購入あつせん"
    en "comprehensive credit purchase intermediation conducted by a business operator for its employees"]
def «カード等の交付等に係る第一項第五号» (w : «第三章の適用除外に係る事実»)
    («交付等» : Ref «カード等の交付又は付与») : Prop :=
  w.«従業者である» (w.«交付又は付与を受けた者» «交付等») (w.«交付し又は付与した者» «交付等») = true

instance (w : «第三章の適用除外に係る事実») (k : Ref «カード等の交付又は付与») :
    Decidable («カード等の交付等に係る第一項第五号» w k) := by
  unfold «カード等の交付等に係る第一項第五号»; infer_instance

/-- 第一項（第二号〜第五号）: 包括信用購入あつせんをするためのカード等の交付又は付与が、そのカード等による
包括信用購入あつせんのすべてについて同項の適用除外に当たる（この章の規定のうちカード等の交付等に係るもの
（第三十条第一項〜第三項、第三十条の二、第三十条の二の二、第三十条の五の五、第三十条の五の六、第三十五条の
二の四、第三十五条の二の五等）は、その交付等に適用しない。）。 -/
@[provision "35_3_60/1", term "この章の規定は、次の包括信用購入あつせん" "については、適用しない"
    en "this Chapter does not apply to the following comprehensive credit purchase intermediation"]
def «カード等の交付等に係る第一項の適用除外» (w : «第三章の適用除外に係る事実»)
    («交付等» : Ref «カード等の交付又は付与») : Prop :=
  «カード等の交付等に係る第一項第二号» w «交付等» ∨ «カード等の交付等に係る第一項第三号» w «交付等» ∨
    «カード等の交付等に係る第一項第四号» w «交付等» ∨ «カード等の交付等に係る第一項第五号» w «交付等»

instance (w : «第三章の適用除外に係る事実») (k : Ref «カード等の交付又は付与») :
    Decidable («カード等の交付等に係る第一項の適用除外» w k) := by
  unfold «カード等の交付等に係る第一項の適用除外»; infer_instance

/-! ## 第二項 個別信用購入あつせん -/

/-- 第二項第一号: 第一項第一号と同じ文言（個別信用購入あつせんに係るもの）。 -/
@[provision "35_3_60/2/1", term "商品若しくは指定権利を販売する契約又は役務を提供する契約（連鎖販売個人契約及び業務提供誘引販売個人契約に係るものを除く。）であつて、当該契約の申込みをした者が営業のために若しくは営業として締結するもの又は購入者若しくは役務の提供を受ける者が営業のために若しくは営業として締結するものに係る個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "individual credit purchase intermediation, and sales or provision by that method, relating to contracts concluded for or as business (excluding individual multilevel marketing and business opportunity contracts)"]
def «第二項第一号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop := «第一項第一号» w t

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第二項第一号» w t) := by
  unfold «第二項第一号»; infer_instance

/-- 第二項第二号: 本邦外に在る者に対して行う（第八条第一項第二号と同じ。）。 -/
@[provision "35_3_60/2/2", term "本邦外に在る者に対して行う個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "individual credit purchase intermediation, and sales or provision by that method, for persons outside Japan"]
def «第二項第二号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  «第八条第二号» w.«to適用除外に係る事実» t

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第二項第二号» w t) := by
  unfold «第二項第二号»; infer_instance

/-- 第二項第三号: 国又は地方公共団体が行う（第一項第三号と同じ文言。）。 -/
@[provision "35_3_60/2/3", term "国又は地方公共団体が行う個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "individual credit purchase intermediation, and sales or provision by that method, conducted by the State or a local public entity"]
def «第二項第三号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop := «第一項第三号» w t

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第二項第三号» w t) := by
  unfold «第二項第三号»; infer_instance

/-- 第二項第四号: 次の団体（第二項第四号イからハまで）がその直接又は間接の構成員に対して行う（構成員以外の
者に事業又は施設を利用させることができる場合のこれらの者に対するものを含む。）。販売業者等がその団体で購入者等
がその構成員等である（第八条第一項第四号）か、あつせんをする者がその団体で購入者等がその構成員等である。 -/
@[provision "35_3_60/2/4", term "次の団体がその直接又は間接の構成員に対して行う個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供（当該団体が構成員以外の者にその事業又は施設を利用させることができる場合には、これらの者に対して行う個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供を含む。）"
    en "individual credit purchase intermediation, and sales or provision by that method, conducted by the following organizations for their direct or indirect members (including others allowed to use their business or facilities)"]
def «第二項第四号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  «次の団体がその構成員等に対して行う» w.«to適用除外に係る事実» (w.«販売業者等» t) (w.«購入者等» t) ∨
  («第二項第四号の団体» w (w.«代金に相当する額の交付をする者» t) ∧
    (w.«直接又は間接の構成員である» (w.«購入者等» t) (w.«代金に相当する額の交付をする者» t) = true ∨
      w.«構成員以外の者にその事業又は施設を利用させることができる» (w.«代金に相当する額の交付をする者» t) = true))

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第二項第四号» w t) := by
  unfold «第二項第四号»; infer_instance

/-- 第二項第五号: 事業者がその従業者に対して行う（第一項第五号と同じ文言。）。 -/
@[provision "35_3_60/2/5", term "事業者がその従業者に対して行う個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "individual credit purchase intermediation, and sales or provision by that method, conducted by a business operator for its employees"]
def «第二項第五号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop := «第一項第五号» w t

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第二項第五号» w t) := by
  unfold «第二項第五号»; infer_instance

/-- 第二項第六号: 不動産を販売する契約に係る（第一項第六号と同じ文言。）。 -/
@[provision "35_3_60/2/6", term "不動産を販売する契約に係る個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "individual credit purchase intermediation, and sales or provision by that method, relating to contracts for the sale of real property"]
def «第二項第六号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop := «第一項第六号» w t

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第二項第六号» w t) := by
  unfold «第二項第六号»; infer_instance

/-- 第二項: この章の規定は、次の個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法に
よる販売又は提供（第一号から第六号までのいずれかに当たるもの）については、適用しない。取引 `t` が個別
信用購入あつせんであり、いずれかの号に当たる。 -/
@[provision "35_3_60/2", term "この章の規定は、次の個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供については、適用しない"
    en "this Chapter does not apply to the following individual credit purchase intermediation and sales or provision by that method"]
def «第二項の適用除外» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  «個別信用購入あつせん» w.«to取引の事実» t ∧
  («第二項第一号» w t ∨ «第二項第二号» w t ∨ «第二項第三号» w t ∨ «第二項第四号» w t ∨
    «第二項第五号» w t ∨ «第二項第六号» w t)

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Decidable («第二項の適用除外» w t) := by
  unfold «第二項の適用除外»; infer_instance

/-! ## 特定商取引に関する法律第二十六条（第三項・第四項が引く規定） -/

-- PLACEHOLDER 351AC0000000057:26/1/6 «第三十五条の三の六十».«特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供»
/-- 第三項第一号: 特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供（同法が
符号化されるまでは取引についての事実による。）。 -/
@[provision "35_3_60/3/1", term "特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供"
    en "sales or services under Art. 26(1)(vi)-(viii) of the Act on Specified Commercial Transactions"
    status "external"]
def «特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供»
    (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  w.«特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供に当たる» t = true

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供» w t) := by
  unfold «特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供»; infer_instance

-- PLACEHOLDER 351AC0000000057:26/6 «第三十五条の三の六十».«特定商取引に関する法律第二十六条第六項各号の訪問販売»
/-- 第三項第二号: 特定商取引に関する法律第二十六条第六項各号の訪問販売（同法が符号化されるまでは取引に
ついての事実による。）。 -/
@[provision "35_3_60/3/2", term "特定商取引に関する法律第二十六条第六項各号の訪問販売"
    en "door-to-door sales under Art. 26(6) of the Act on Specified Commercial Transactions"
    status "external"]
def «特定商取引に関する法律第二十六条第六項各号の訪問販売»
    (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  w.«特定商取引に関する法律第二十六条第六項各号の訪問販売に当たる» t = true

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («特定商取引に関する法律第二十六条第六項各号の訪問販売» w t) := by
  unfold «特定商取引に関する法律第二十六条第六項各号の訪問販売»; infer_instance

-- PLACEHOLDER 351AC0000000057:26/7 «第三十五条の三の六十».«特定商取引に関する法律第二十六条第七項各号の電話勧誘販売»
/-- 第三項第二号: 特定商取引に関する法律第二十六条第七項各号の電話勧誘販売（同法が符号化されるまでは取引に
ついての事実による。）。 -/
@[provision "35_3_60/3/2", term "同条第七項各号の電話勧誘販売"
    en "telemarketing sales under Art. 26(7) of the Act on Specified Commercial Transactions"
    status "external"]
def «特定商取引に関する法律第二十六条第七項各号の電話勧誘販売»
    (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  w.«特定商取引に関する法律第二十六条第七項各号の電話勧誘販売に当たる» t = true

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («特定商取引に関する法律第二十六条第七項各号の電話勧誘販売» w t) := by
  unfold «特定商取引に関する法律第二十六条第七項各号の電話勧誘販売»; infer_instance

-- PLACEHOLDER 351AC0000000057:26/3 «第三十五条の三の六十».«特定商取引に関する法律第二十六条第三項に規定する役務の提供»
/-- 第四項第一号: 特定商取引に関する法律第二十六条第三項に規定する役務の提供（同法が符号化されるまでは取引に
ついての事実による。）。 -/
@[provision "35_3_60/4/1", term "特定商取引に関する法律第二十六条第三項に規定する役務の提供"
    en "services under Art. 26(3) of the Act on Specified Commercial Transactions"
    status "external"]
def «特定商取引に関する法律第二十六条第三項に規定する役務の提供»
    (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  w.«特定商取引に関する法律第二十六条第三項に規定する役務の提供に当たる» t = true

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («特定商取引に関する法律第二十六条第三項に規定する役務の提供» w t) := by
  unfold «特定商取引に関する法律第二十六条第三項に規定する役務の提供»; infer_instance

-- PLACEHOLDER 351AC0000000057:26/3 «第三十五条の三の六十».«特定商取引に関する法律第二十六条第三項に規定する主務省令で定める場合»
/-- 第四項第一号: 特定商取引に関する法律第二十六条第三項に規定する主務省令で定める場合（同法が符号化
されるまでは取引についての事実による。）。 -/
@[provision "35_3_60/4/1", term "同項に規定する主務省令で定める場合"
    en "cases specified by ministerial ordinance under Art. 26(3) of the Act on Specified Commercial Transactions"
    status "external"]
def «特定商取引に関する法律第二十六条第三項に規定する主務省令で定める場合»
    (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  w.«特定商取引に関する法律第二十六条第三項に規定する主務省令で定める場合に該当する» t = true

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («特定商取引に関する法律第二十六条第三項に規定する主務省令で定める場合» w t) := by
  unfold «特定商取引に関する法律第二十六条第三項に規定する主務省令で定める場合»; infer_instance

-- PLACEHOLDER 351AC0000000057:26/4 «第三十五条の三の六十».«特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供»
/-- 第四項第二号: 特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供（同法が符号化
されるまでは取引についての事実による。）。 -/
@[provision "35_3_60/4/2", term "特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供"
    en "sales or services under Art. 26(4) of the Act on Specified Commercial Transactions"
    status "external"]
def «特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供»
    (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  w.«特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供に当たる» t = true

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供» w t) := by
  unfold «特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供»; infer_instance

-- PLACEHOLDER 351AC0000000057:26/5 «第三十五条の三の六十».«特定商取引に関する法律第二十六条第五項第一号又は第二号の場合»
/-- 第四項第三号: 特定商取引に関する法律第二十六条第五項第一号又は第二号の場合（同法が符号化されるまでは
取引についての事実による。）。 -/
@[provision "35_3_60/4/3", term "特定商取引に関する法律第二十六条第五項第一号又は第二号の場合"
    en "cases under Art. 26(5)(i) or (ii) of the Act on Specified Commercial Transactions"
    status "external"]
def «特定商取引に関する法律第二十六条第五項第一号又は第二号の場合»
    (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  w.«特定商取引に関する法律第二十六条第五項第一号又は第二号の場合に該当する» t = true

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («特定商取引に関する法律第二十六条第五項第一号又は第二号の場合» w t) := by
  unfold «特定商取引に関する法律第二十六条第五項第一号又は第二号の場合»; infer_instance

/-! ## 第三項 -/

/-- 第三項第一号: 特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供で訪問
販売又は電話勧誘販売に該当するものに係る。取引が訪問販売・電話勧誘販売に
係るかは本条の状況の事実 `«取引が訪問販売に係る»`・`«取引が電話勧誘販売に係る»` による。 -/
@[provision "35_3_60/3/1", term "特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供で訪問販売又は電話勧誘販売に該当するものに係る個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "individual credit purchase intermediation, and sales or provision by that method, relating to sales or services under Art. 26(1)(vi)-(viii) of the Act on Specified Commercial Transactions that are door-to-door or telemarketing sales"]
def «第三項第一号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  (w.«取引が訪問販売に係る» t = true ∨ w.«取引が電話勧誘販売に係る» t = true) ∧
  «特定商取引に関する法律第二十六条第一項第六号から第八号までの販売又は役務の提供» w t

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («第三項第一号» w t) := by
  unfold «第三項第一号»; infer_instance

/-- 第三項第二号: 特定商取引に関する法律第二十六条第六項各号の訪問販売及び同条第七項各号の電話勧誘販売に
係る。 -/
@[provision "35_3_60/3/2", term "特定商取引に関する法律第二十六条第六項各号の訪問販売及び同条第七項各号の電話勧誘販売に係る個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "individual credit purchase intermediation, and sales or provision by that method, relating to door-to-door sales under Art. 26(6) and telemarketing sales under Art. 26(7) of the Act on Specified Commercial Transactions"]
def «第三項第二号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  (w.«取引が訪問販売に係る» t = true ∧ «特定商取引に関する法律第二十六条第六項各号の訪問販売» w t) ∨
  (w.«取引が電話勧誘販売に係る» t = true ∧ «特定商取引に関する法律第二十六条第七項各号の電話勧誘販売» w t)

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («第三項第二号» w t) := by
  unfold «第三項第二号»; infer_instance

/-- 第三項: 第三十五条の三の五、第三十五条の三の七、第三十五条の三の九、第三十五条の三の十、第三十五条の
三の十二及び第三十五条の三の十三の規定は、次の個別信用購入あつせん及び個別信用購入あつせんに係る販売又は
提供の方法による販売又は提供（第一号又は第二号に当たるもの）については、適用しない。 -/
@[provision "35_3_60/3", term "第三十五条の三の五、第三十五条の三の七、第三十五条の三の九、第三十五条の三の十、第三十五条の三の十二及び第三十五条の三の十三の規定は、次の個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供については、適用しない"
    en "Articles 35-3-5, 35-3-7, 35-3-9, 35-3-10, 35-3-12 and 35-3-13 do not apply to the following individual credit purchase intermediation and sales or provision by that method"]
def «第三項の適用除外» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  «個別信用購入あつせん» w.«to取引の事実» t ∧
  («第三項第一号» w t ∨
    «第三項第二号» w t)

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («第三項の適用除外» w t) := by
  unfold «第三項の適用除外»; infer_instance

/-! ## 第四項 -/

/-- 第四項第一号: 特定商取引に関する法律第二十六条第三項に規定する役務の提供であつて訪問販売又は電話勧誘
販売に該当するものが同項に規定する主務省令で定める場合に該当する場合における当該役務の提供に係る（取引の
目的物が役務であるものに限る。）。 -/
@[provision "35_3_60/4/1", term "特定商取引に関する法律第二十六条第三項に規定する役務の提供であつて訪問販売又は電話勧誘販売に該当するものが同項に規定する主務省令で定める場合に該当する場合における当該役務の提供に係る個別信用購入あつせん及び個別信用購入あつせんに係る提供の方法による提供"
    en "individual credit purchase intermediation, and provision by that method, relating to services under Art. 26(3) of the Act on Specified Commercial Transactions that are door-to-door or telemarketing sales, in cases specified by ministerial ordinance under that paragraph"]
def «第四項第一号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  match w.«取引の目的物» t with
  | .«役務» _ =>
      «特定商取引に関する法律第二十六条第三項に規定する役務の提供» w t ∧
      (w.«取引が訪問販売に係る» t = true ∨ w.«取引が電話勧誘販売に係る» t = true) ∧
      «特定商取引に関する法律第二十六条第三項に規定する主務省令で定める場合» w t
  | _ => False

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («第四項第一号» w t) := by
  unfold «第四項第一号»; split <;> infer_instance

/-- 第四項第二号: 特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供で訪問販売又は
電話勧誘販売に該当するものに係る。 -/
@[provision "35_3_60/4/2", term "特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供で訪問販売又は電話勧誘販売に該当するものに係る個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "individual credit purchase intermediation, and sales or provision by that method, relating to sales or services under Art. 26(4) of the Act on Specified Commercial Transactions that are door-to-door or telemarketing sales"]
def «第四項第二号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  (w.«取引が訪問販売に係る» t = true ∨ w.«取引が電話勧誘販売に係る» t = true) ∧
  «特定商取引に関する法律第二十六条第四項各号に規定する販売又は役務の提供» w t

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («第四項第二号» w t) := by
  unfold «第四項第二号»; infer_instance

/-- 第四項第三号: 訪問販売又は電話勧誘販売に該当する販売又は役務の提供が特定商取引に関する法律第二十六条
第五項第一号又は第二号の場合に該当する場合における当該販売又は役務の提供に係る。 -/
@[provision "35_3_60/4/3", term "訪問販売又は電話勧誘販売に該当する販売又は役務の提供が特定商取引に関する法律第二十六条第五項第一号又は第二号の場合に該当する場合における当該販売又は役務の提供に係る個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供"
    en "individual credit purchase intermediation, and sales or provision by that method, relating to door-to-door or telemarketing sales or services in the cases under Art. 26(5)(i) or (ii) of the Act on Specified Commercial Transactions"]
def «第四項第三号» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  (w.«取引が訪問販売に係る» t = true ∨ w.«取引が電話勧誘販売に係る» t = true) ∧
  «特定商取引に関する法律第二十六条第五項第一号又は第二号の場合» w t

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («第四項第三号» w t) := by
  unfold «第四項第三号»; infer_instance

/-- 第四項: 第三十五条の三の十の規定は、次の個別信用購入あつせん及び個別信用購入あつせんに係る販売又は
提供の方法による販売又は提供（第一号から第三号までのいずれかに当たるもの）については、適用しない。 -/
@[provision "35_3_60/4", term "第三十五条の三の十の規定は、次の個別信用購入あつせん及び個別信用購入あつせんに係る販売又は提供の方法による販売又は提供については、適用しない"
    en "Article 35-3-10 does not apply to the following individual credit purchase intermediation and sales or provision by that method"]
def «第四項の適用除外» (w : «第三章の適用除外に係る事実») (t : Ref «取引») : Prop :=
  «個別信用購入あつせん» w.«to取引の事実» t ∧
  («第四項第一号» w t ∨
    «第四項第二号» w t ∨
    «第四項第三号» w t)

instance (w : «第三章の適用除外に係る事実») (t : Ref «取引») :
    Decidable («第四項の適用除外» w t) := by
  unfold «第四項の適用除外»; infer_instance

end «第三十五条の三の六十»

end «割賦販売法»
