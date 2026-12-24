import Horei
import Law.L129AC0000000089.Art141
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art4
import Law.L356AC0000000059.Art10
import Law.L356AC0000000059.Art13
import Law.L356AC0000000059.Art13_2
import Law.L356AC0000000059.Art13_3
import Law.L356AC0000000059.Art13_3_2
import Law.L356AC0000000059.Art14_2
import Law.L356AC0000000059.Art19
import Law.L356AC0000000059.Art21
import Law.L356AC0000000059.Art26
import Law.L356AC0000000059.Art34
import Law.L356AC0000000059.Art35
import Law.L356AC0000000059.Art36
import Law.L356AC0000000059.Art37
import Law.L356AC0000000059.Art45
import Law.L356AC0000000059.Art47
import Law.L356AC0000000059.Art49
import Law.L356AC0000000059.Art49_2
import Law.L356AC0000000059.Art51
import Law.L356AC0000000059.Art52_2
import Law.L357CO0000000040.Art5

/-! # 銀行法施行令 第九条（外国銀行支店に関する読替え）

第一項（法第四十七条第四項の規定による外国銀行支店に対する法の規定の適用についての技術的読替えの表）と
第二項（外国銀行支店に第五条第二項第二号を適用する場合の「本店」の読替え）を符号化する。

* 表は、読み替える法の規定ごと（同じ規定の続く行をまとめる。）に一の定義とし、表の行を `applies` の
  `reading` に列挙する。本体は読み替えた後の法の規定であり、読み替えられた規定が符号化されていればその
  定義を呼ぶ（読替えが入力の問いの文言だけを変えるとき）か、読替えが条件・計算を変えるときは読み替えた
  文言で規則を書き直す。
* 関係的な符号化: 各規則は状況 `w` と外国銀行 `«外国銀行»`（人）をとる。法第四十七条第二項により一の銀行と
  みなされる外国銀行支店は、外国銀行とは別の人 `«第四十七条第二項_一の銀行とみなされる外国銀行支店» w «外国銀行»`
  であり、読み替えた法の規定はこの人を「銀行」として呼ぶ。表が「当該外国銀行支店に係る外国銀行」と読み替える
  ところは外国銀行そのものについて問う（例えば第四条第二項第一号は申請した外国銀行とその外国銀行支店の双方に
  ついて問う。）。
* 外国銀行支店であることは法第四十七条の事実について同条第二項の
  `«第四十七条第二項_外国銀行支店を一の銀行とみなす»` で判断し、各定義をその場合に限る。免許の申請に係る
  第四条の行は、外国銀行が第四十七条第一項により免許を受けようとする場合
  （`«第四十七条第一項_外国銀行が日本において銀行業を営もうとする»`）に限る。
* 各節は、読み替えられる法の規定の状況と法第四十七条の状況を合わせた小さな状況を持ち、表が新たに問う事実
  （外国銀行の自己資本相当額、外国銀行支店の特殊関係者、外国銀行の親金融機関等・子金融機関等の政令で定める者、
  外国銀行支店の事業年度、決議すべき機関の決議、銀行業の廃止）だけをその状況に加える。
* 法第四十七条第二項ただし書により外国銀行支店に適用されない規定（第十三条第二項・第四項、第十九条第二項、
  第三十七条第一項第二号・第三号等）は、読み替えた規定から除く（第十三条第一項は第四項によるみなし額を
  含めずに書き直す。）。
* 本条を import する施行令の条の参照先（PLACEHOLDER）: 施行令第十一条（読み替えた法第四条第三項の特殊の関係の
  ある者。審査の内容は入力の判断に含まれる。）、施行令第十二条の二（読み替えた法第十三条の二の特殊関係者）、
  施行令第十二条の三（読み替えた法第十三条の三の二第二項・第三項の政令で定める者・金融業を行う者）。これらの条は
  本条を import してその委任に答える（`defines`）ので、本条から呼ぶと循環する。このため入力のまま残す。
* 法第五十一条第一項各号・第三項は同条の定義を呼ぶ。
* 法第十三条の三第三号は「特定関係者」を「特殊関係者」（施行令第十二条の二）と、法第五十七条の三は除かれる公告の
  範囲を読み替えるので、読替えが判断を変える。このため法の定義を呼ばず、読み替えた文言で規則を書く。附則第十九条・
  第二十条は未符号化のため、読み替えた文言で規則を書く。
* 「金融庁長官が定めるもの」（自己資本に相当するもの）は委任事項の入力とする。
* 参照の誤りの修正: 参照符号化は第十三条の二第一号で相手方が特殊関係者自身であることを番号の一致で問うていた。
  関係的な符号化では、取引の相手方が特殊関係者であるか、相手方が顧客である特殊関係者がこの状況の人にいるかを
  問う。
* 参照符号化の補助定義 `«第九条_外国銀行支店に係る外国銀行»`（主体）、`«第九条_外国銀行の金融機関等の事実»`、
  `«第九条_第十三条の三の二_親金融機関等である»`・`«…子金融機関等である»`、`«…所属銀行とする銀行代理業者»` は、
  人が `Ref` となり外国銀行・外国銀行支店を直接問えるので削除した。
* 参照の誤りの修正: 参照符号化は第五十二条の二第三項の「当該外国銀行支店に係る外国銀行を子会社とする銀行の子会社
  である外国銀行」を内閣府令で定める外国銀行に当たる十分条件としていた。移行された法第五十二条の二と同じく、
  「その他の」の前は例示であり、範囲は内閣府令に委任される（委任事項の入力で問う。）。
* 第四十五条第八項の承認は、法第五十一条第三項により会社法第四百九十二条が準用される場合に限る
  （`«第五十一条第三項_会社法の規定を準用する»`）。附則第二十条の清算手続等は実体（`«第九条_清算手続等»`）とし、
  その外国銀行支店と開始の日をその事実とする。
-/


open Horei

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

open «銀行法»

/-! ## 第一項 共通 -/

/-- 第一項: 法第四十七条第四項の規定による外国銀行支店に対する法の規定の適用についての技術的読替えは、次の表の
とおりとする（表の各行は、読み替えた法の規定を符号化する各定義の `applies` の `reading` に列挙する。）。 -/
@[provision "9/1", term "法第四十七条第四項の規定による外国銀行支店（同条第二項に規定する外国銀行支店をいう。以下同じ。）に対する法の規定の適用についての技術的読替えは、次の表のとおりとする。"
    en "The technical replacement of terms for the application of the provisions of the Act to a branch of a foreign bank under Article 47(4) of the Act (meaning a branch of a foreign bank as defined in paragraph (2) of that Article; the same applies hereinafter) is as set out in the following table.", entity]
structure «第九条第一項の技術的読替え» where
  deriving Repr, DecidableEq

/-- 第一項: 法第四十七条第四項の規定による外国銀行支店（同条第二項に規定する外国銀行支店）に対する法の規定の
適用の場合である（外国銀行の外国銀行支店を一の銀行とみなして法を適用する。）。 -/
@[provision "9/1",
  term "法第四十七条第四項の規定による外国銀行支店（同条第二項に規定する外国銀行支店をいう。以下同じ。）に対する法の規定の適用" en "application of the provisions of the Act to a branch of a foreign bank under Article 47(4) of the Act (a branch of a foreign bank as defined in paragraph (2) of that Article)"]
def «第九条_外国銀行支店に対する法の適用» (w : «第四十七条の外国銀行の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  «第四十七条第二項_外国銀行支店を一の銀行とみなす» w «外国銀行»

instance (w : «第四十七条の外国銀行の事実») (f : Ref «民法».«人») :
    Decidable («第九条_外国銀行支店に対する法の適用» w f) := by
  unfold «第九条_外国銀行支店に対する法の適用»; infer_instance

/-- 第一項: 当該外国銀行に係る外国銀行支店（一の銀行とみなされる者）。 -/
@[provision "9/1",
  term "外国銀行支店（同条第二項に規定する外国銀行支店をいう。以下同じ。）" en "branch of a foreign bank (a branch of a foreign bank as defined in paragraph (2) of that Article; the same applies hereinafter)"]
def «第九条_外国銀行支店» (w : «第四十七条の外国銀行の事実») («外国銀行» : Ref «民法».«人») : Ref «民法».«人» :=
  «第四十七条第二項_一の銀行とみなされる外国銀行支店» w «外国銀行»

/-! ## 第四条 -/

/-- 表（第四条）: 外国銀行支店に係る銀行業の免許の申請に関する事実（第四条の事実と第四十七条の事実）。 -/
@[provision "9/1", situation]
structure «第九条の第四条の事実» extends «第四十七条の外国銀行の事実», «銀行業の免許の事実»

/-- 表（第四条第二項第一号）: 外国銀行の免許の申請について、申請した者が当該外国銀行である（外国銀行が第四十七条
第一項により免許を受けようとする場合）。 -/
@[provision "9/1",
  term "第十条第二項第八号に規定する外国銀行により銀行業の免許の申請があつた" en "an application for a banking licence has been made by a foreign bank prescribed in Article 10(2)(viii)"]
def «第九条_外国銀行による免許の申請» (w : «第九条の第四条の事実») («外国銀行» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Prop :=
  «第四十七条第一項_外国銀行が日本において銀行業を営もうとする» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
    «申請» ∈ w.«銀行業の免許を申請した» «外国銀行»

instance (w : «第九条の第四条の事実») (f : Ref «民法».«人») (a : Ref «銀行業の免許の申請») :
    Decidable («第九条_外国銀行による免許の申請» w f a) := by
  unfold «第九条_外国銀行による免許の申請»; infer_instance

/-- 表（第四条第二項第一号）: 申請した者及びその申請に係る第四十七条第二項に規定する外国銀行支店が銀行の業務を
健全かつ効率的に遂行するに足りる財産的基礎を有し、かつ、その収支の見込みが良好であること（申請した外国銀行と
その外国銀行支店のそれぞれについて第四条第二項第一号の基準を問う。）。 -/
@[provision "9/1", applies "356AC0000000059:4/2/1"
    reading "申請した者" "申請した者及びその申請に係る第四十七条第二項に規定する外国銀行支店",
  term "銀行業の免許を申請した者及びその申請に係る第四十七条第二項に規定する外国銀行支店（以下この項において「申請者」という。）が銀行の業務を健全かつ効率的に遂行するに足りる財産的基礎を有し、かつ、申請者の当該業務に係る収支の見込みが良好であること" en "the person who applied for a banking licence and the branch of a foreign bank prescribed in Article 47(2) pertaining to the application (the applicant) have a financial basis sufficient to carry out banking business soundly and efficiently, and the applicant's income and expenditure prospects for that business are good"]
def «第九条_第四条第二項第一号の基準» (w : «第九条の第四条の事実») («外国銀行» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Prop :=
  «第九条_外国銀行による免許の申請» w «外国銀行» «申請» ∧
    «第四条第二項第一号の基準» w.«to銀行業の免許の事実» «外国銀行» ∧
    «第四条第二項第一号の基準» w.«to銀行業の免許の事実»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)

instance (w : «第九条の第四条の事実») (f : Ref «民法».«人») (a : Ref «銀行業の免許の申請») :
    Decidable («第九条_第四条第二項第一号の基準» w f a) := by
  unfold «第九条_第四条第二項第一号の基準»; infer_instance

/-- 表（第四条第三項）: 第十条第二項第八号に規定する外国銀行により銀行業の免許の申請があつたときは、内閣総理
大臣は、前項各号に掲げる基準のほか、当該外国銀行（当該外国銀行と政令で定める特殊の関係のある者（施行令
第十一条。同条は本条を import するので審査の判断に含める。）を含む。）の主たる営業所が所在する国において、銀行に
対し、この法律による取扱いと実質的に同等な取扱いが行われると認められるかどうかの審査をしなければならない。
ただし、政令で定める場合は、この限りでない。外国銀行等の議決権の保有の要件は問わない（第一項の免許の権限を行う
行政機関が、申請した外国銀行に対して負う。期限の定めはない。）。 -/
@[provision "9/1", applies "356AC0000000059:4/3"
    reading "外国の法令に準拠して外国において銀行業を営む者（その者と政令で定める特殊の関係のある者を含むものとし、銀行等を除く。以下この項において「外国銀行等」という。）をその株主の全部又は一部とする者が銀行業の免許を申請した場合において、当該外国銀行等が当該免許を申請した者の総株主の議決権に内閣府令で定める率を乗じて得た数を超える議決権を適法に保有しているときは"
      "第十条第二項第八号に規定する外国銀行により銀行業の免許の申請があつたときは"
    reading "外国銀行等の" "外国銀行（当該外国銀行と政令で定める特殊の関係のある者を含む。）の",
  term "第十条第二項第八号に規定する外国銀行により銀行業の免許の申請があつたときは、内閣総理大臣は、前項各号に掲げる基準のほか、当該外国銀行（当該外国銀行と政令で定める特殊の関係のある者を含む。）の主たる営業所が所在する国において、銀行に対し、この法律による取扱いと実質的に同等な取扱いが行われると認められるかどうかの審査をしなければならない" en "when an application for a banking licence has been made by a foreign bank prescribed in Article 10(2)(viii), the Prime Minister must examine, in addition to the standards in the items of the preceding paragraph, whether banks are accorded treatment substantially equivalent to that under this Act in the country where the principal office of the foreign bank (including persons in a special relationship with it specified by Cabinet Order) is located"]
def «第九条_第四条第三項の審査義務» (w : «第九条の第四条の事実») («外国銀行» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第九条_外国銀行による免許の申請» w «外国銀行» «申請» ∧
      ¬ «第四条第三項ただし書の場合» w.«to銀行業の免許の事実» (w.«to銀行業の免許の事実».«第三項の審査» «申請» «外国銀行») then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第四条第一項の免許の権限» «外国銀行»)
           owedTo := .person «外国銀行», deadline := .continuing }
  else none

/-- 表（第四条第三項）: 審査義務が果たされた（前項各号の基準の審査に加えて行う。）。 -/
@[provision "9/1", applies "356AC0000000059:4/3"
    reading "外国の法令に準拠して外国において銀行業を営む者（その者と政令で定める特殊の関係のある者を含むものとし、銀行等を除く。以下この項において「外国銀行等」という。）をその株主の全部又は一部とする者が銀行業の免許を申請した場合において、当該外国銀行等が当該免許を申請した者の総株主の議決権に内閣府令で定める率を乗じて得た数を超える議決権を適法に保有しているときは"
      "第十条第二項第八号に規定する外国銀行により銀行業の免許の申請があつたときは"
    reading "外国銀行等の" "外国銀行（当該外国銀行と政令で定める特殊の関係のある者を含む。）の"]
def «第九条_第四条第三項の審査義務を満たす» (w : «第九条の第四条の事実») («外国銀行» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Prop :=
  ∀ _d ∈ («第九条_第四条第三項の審査義務» w «外国銀行» «申請»).toList,
    w.«同等な取扱いが行われると認められるかどうかの審査をした» (w.«第三項の審査» «申請» «外国銀行») = true ∧
      «第四条第二項の審査義務を満たす» w.«to銀行業の免許の事実» «外国銀行» «申請»

instance (w : «第九条の第四条の事実») (f : Ref «民法».«人») (a : Ref «銀行業の免許の申請») :
    Decidable («第九条_第四条第三項の審査義務を満たす» w f a) := by
  unfold «第九条_第四条第三項の審査義務を満たす»; infer_instance

/-! ## 第十条 -/

/-- 表（第十条）: 外国銀行支店の業務に関する事実（第十条の事実と第四十七条の事実）。 -/
@[provision "9/1", situation]
structure «第九条の第十条の事実» extends «第四十七条の外国銀行の事実», «第十条の事実»

/-- 表（第十条第二項第八号の二）: 外国銀行支店が営む外国銀行の業務の代理又は媒介（内閣府令で定めるものに
限る。）。内閣府令で定めるものの例示は「外国銀行支店に係る外国銀行の外国銀行外国営業所（第四十七条第三項に
規定する外国銀行外国営業所をいう。）の業務の代理又は媒介を当該外国銀行支店が行う場合における当該代理又は
媒介」と読み替える（委任事項の入力はこの文言により問う。）。 -/
@[provision "9/1", applies "356AC0000000059:10/2"
    reading "銀行の子会社である外国銀行"
      "外国銀行支店に係る外国銀行の外国銀行外国営業所（第四十七条第三項に規定する外国銀行外国営業所をいう。）",
  term "外国銀行の業務の代理又は媒介（外国銀行支店に係る外国銀行の外国銀行外国営業所（第四十七条第三項に規定する外国銀行外国営業所をいう。）の業務の代理又は媒介を当該銀行が行う場合における当該代理又は媒介その他の内閣府令で定めるものに限る。）" en "agency or intermediation for the business of a foreign bank (limited to agency or intermediation by the bank for the business of the foreign-bank foreign office (as defined in Article 47(3)) of the foreign bank pertaining to the branch, and others specified by Cabinet Office Ordinance)"]
def «第九条_第十条第二項第八号の二の業務» (w : «第九条の第十条の事実») («外国銀行» : Ref «民法».«人»)
    (u : Ref «銀行法».«業務») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
    «第二項第八号の二の業務» w.«to第十条の事実» u

instance (w : «第九条の第十条の事実») (f : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第九条_第十条第二項第八号の二の業務» w f u) := by
  unfold «第九条_第十条第二項第八号の二の業務»; infer_instance

/-! ## 第十三条 -/

/-- 表（第十三条第一項・第六項）: 外国銀行支店の同一人に対する信用の供与等と、外国銀行支店に係る外国銀行の
自己資本又はこれに相当するものの額に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の第十三条の事実» extends «第四十七条の外国銀行の事実», «第十三条の事実» where
  /-- 内閣府令で定める方法により計算した、その外国銀行（外国銀行支店に係る外国銀行）の自己資本又はこれに相当
  するものとして金融庁長官が定めるものの額（円）。 -/
  «第九条_外国銀行の自己資本又はこれに相当するものの額» : («外国銀行» : Ref «民法».«人») → Nat
attribute [provision "9/1", term "自己資本又はこれに相当するものとして金融庁長官が定めるもの" context "第十三条第一項 ｜ 自己資本 ｜ 自己資本又はこれに相当するものとして金融庁長官が定めるもの" en "equity capital or what the Commissioner of the Financial Services Agency specifies as equivalent to it"] «銀行法施行令».«第九条の第十三条の事実».«第九条_外国銀行の自己資本又はこれに相当するものの額»

/-- 表（第十三条第六項）: 第一項に規定する信用の供与等の額、自己資本又はこれに相当するものとして金融庁長官が
定めるものの額その他同項の規定の適用に関し必要な事項は、内閣府令で定める（委任事項）。第二項（合算信用供与等
限度額）に係る計算方法は除かれる。 -/
@[provision "9/1", applies "356AC0000000059:13/6"
    reading "自己資本" "自己資本又はこれに相当するものとして金融庁長官が定めるもの"
    reading "、第二項に規定する自己資本の純合計額及び合算信用供与等限度額の計算方法その他第一項及び第二項" "その他同項",
  term "第一項に規定する自己資本又はこれに相当するものとして金融庁長官が定めるものの額" en "amount of equity capital or what the Commissioner of the Financial Services Agency specifies as equivalent to it, prescribed in paragraph (1)" status "delegated"]
def «第九条_第十三条_外国銀行の自己資本相当額» (w : «第九条の第十三条の事実») («外国銀行» : Ref «民法».«人») :
    Nat :=
  w.«第九条_外国銀行の自己資本又はこれに相当するものの額» «外国銀行»

/-- 表（第十三条第一項）: 外国銀行支店の同一人に対する信用の供与等の額は、政令で定める区分ごとに、当該外国銀行
支店に係る外国銀行の自己資本又はこれに相当するものとして金融庁長官が定めるものの額に政令で定める率を乗じて得た
額を超えてはならない（ただし書の場合を除く。第四項のみなし額は、同項が外国銀行支店に適用されないので含めない。）。
その違反。 -/
@[provision "9/1", applies "356AC0000000059:13/1"
    reading "当該銀行" "当該外国銀行支店に係る外国銀行"
    reading "自己資本" "自己資本又はこれに相当するものとして金融庁長官が定めるもの",
  term "銀行の同一人（当該同一人と政令で定める特殊の関係のある者を含む。以下この条において同じ。）に対する信用の供与等（信用の供与又は出資（信用の供与又は出資に相当するものを含む。）として政令で定めるものをいう。以下この条において同じ。）の額は、政令で定める区分ごとに、当該外国銀行支店に係る外国銀行の自己資本又はこれに相当するものとして金融庁長官が定めるものの額に政令で定める率を乗じて得た額（以下この条において「信用供与等限度額」という。）を超えてはならない。ただし、信用の供与等を受けている者が合併をし、共同新設分割（二以上の株式会社又は合同会社が共同してする新設分割をいう。第十六条の四第四項第四号及び第五十二条の二十二第一項において同じ。）若しくは吸収分割をし、又は事業を譲り受けたことにより銀行の同一人に対する信用の供与等の額が信用供与等限度額を超えることとなる場合その他政令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けたときは、この限りでない" en "the amount of credit extended etc. by the bank to the same person must not exceed, for each category specified by Cabinet Order, the amount obtained by multiplying the amount of equity capital or its equivalent specified by the FSA Commissioner of the foreign bank pertaining to the branch by the rate specified by Cabinet Order (the credit limit); except where the Prime Minister's approval has been obtained in the case of a merger, split or business transfer or other unavoidable reason specified by Cabinet Order"]
def «第九条_第十三条第一項に違反する» (w : «第九条の第十三条の事実») (k : «第十三条の区分»)
    («外国銀行» «同一人» : Ref «民法».«人») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  unless' ((«銀行の同一人に対する信用の供与等の額» w.«to第十三条の事実» k
        («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «同一人» : Rat) >
      («第九条_第十三条_外国銀行の自己資本相当額» w «外国銀行» : Rat) * k.«第一項の政令で定める率»)
    («第十三条第一項ただし書» w.«to第十三条の事実»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «同一人»)

instance (w : «第九条の第十三条の事実») (k : «第十三条の区分») (f s : Ref «民法».«人») :
    Decidable («第九条_第十三条第一項に違反する» w k f s) := by
  unfold «第九条_第十三条第一項に違反する»; infer_instance

/-! ## 第十三条の二・第十三条の三 -/

/-- 表（第十三条の二・第十三条の三第三号）: 外国銀行支店と政令で定める特殊の関係のある者（施行令第十二条の二）
に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の特殊関係者の事実» extends «第四十七条の外国銀行の事実» where
  /-- その者が当該外国銀行支店と政令で定める特殊の関係のある者（施行令第十二条の二各号に掲げる者）であるか
  （同条は本条を import するので入力とする。）。 -/
  «第九条_外国銀行支店と政令で定める特殊の関係のある者である» :
    («外国銀行支店» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
attribute [provision "9/1", term "外国銀行支店と政令で定める特殊の関係のある者" en "person having a special relationship with the branch of the foreign bank specified by Cabinet Order"] «銀行法施行令».«第九条の特殊関係者の事実».«第九条_外国銀行支店と政令で定める特殊の関係のある者である»

-- PLACEHOLDER 357CO0000000040:12_2 «第九条_外国銀行支店と政令で定める特殊の関係のある者»
-- Kept: 施行令 Art12_2 imports this module (it defines this input), so calling it here is an import cycle.
/-- 表（第十三条の二）: 当該外国銀行支店と政令で定める特殊の関係のある者（施行令第十二条の二。同条は本条を import するので入力とする。）。 -/
@[provision "9/1", term "外国銀行支店と政令で定める特殊の関係のある者"
    en "person in a special relationship with a branch of a foreign bank specified by Cabinet Order"
    status "delegated"]
def «第九条_外国銀行支店と政令で定める特殊の関係のある者» (w : «第九条の特殊関係者の事実»)
    («外国銀行支店» «者» : Ref «民法».«人») : Prop :=
  w.«第九条_外国銀行支店と政令で定める特殊の関係のある者である» «外国銀行支店» «者» = true

instance (w : «第九条の特殊関係者の事実») (j p : Ref «民法».«人») :
    Decidable («第九条_外国銀行支店と政令で定める特殊の関係のある者» w j p) := by
  unfold «第九条_外国銀行支店と政令で定める特殊の関係のある者»; infer_instance

/-- 表（第十三条の二の見出し）: 見出しの「特定関係者」は「特殊関係者」とする。者が当該外国銀行の外国銀行支店の
特殊関係者（当該外国銀行支店と政令で定める特殊の関係のある者）である。 -/
@[provision "9/1", applies "356AC0000000059:13_2" reading "特定関係者" "特殊関係者",
  term "当該外国銀行支店と政令で定める特殊の関係のある者（以下この条及び次条において「特殊関係者」という" en "person having a special relationship with the branch of the foreign bank specified by Cabinet Order (referred to in this Article and the following Article as a related party)"]
def «第九条_特殊関係者» (w : «第九条の特殊関係者の事実») («外国銀行» «者» : Ref «民法».«人») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
    «第九条_外国銀行支店と政令で定める特殊の関係のある者» w
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «者»

instance (w : «第九条の特殊関係者の事実») (f p : Ref «民法».«人») : Decidable («第九条_特殊関係者» w f p) := by
  unfold «第九条_特殊関係者»; infer_instance

/-- 表（第十三条の二）: 外国銀行支店の特殊関係者との間の取引又は行為に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の第十三条の二の事実» extends «第九条の特殊関係者の事実», «第十三条の二の取引又は行為の事実»

/-- 表（第十三条の二第一号）: 当該特殊関係者との間で行う取引で、その条件が当該外国銀行支店の取引の通常の条件に
照らして当該外国銀行支店に不利益を与えるものとして内閣府令で定める取引。 -/
@[provision "9/1", applies "356AC0000000059:13_2/1/1" reading "当該特定関係者" "当該特殊関係者",
  term "当該特殊関係者との間で行う取引で、その条件が当該銀行の取引の通常の条件に照らして当該銀行に不利益を与えるものとして内閣府令で定める取引" en "a transaction with the related party whose terms are specified by Cabinet Office Ordinance as disadvantageous to the bank in light of its ordinary terms of transactions"]
def «第九条_第十三条の二第一号» (w : «第九条の第十三条の二の事実») («外国銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第九条_特殊関係者» w.«to第九条の特殊関係者の事実» «外国銀行» (w.«第十三条の二_取引又は行為の相手方» t) ∧
    «第十三条の二第一号の内閣府令で定める取引» w.«to第十三条の二の取引又は行為の事実» t

instance (w : «第九条の第十三条の二の事実») (f : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第九条_第十三条の二第一号» w f t) := by
  unfold «第九条_第十三条の二第一号»; infer_instance

/-- 表（第十三条の二第二号）: 当該特殊関係者との間又は当該特殊関係者の顧客との間で行う取引又は行為のうち前号に
準ずる取引又は行為で、内閣府令で定めるもの（特殊関係者はこの状況の人から探す。）。 -/
@[provision "9/1", applies "356AC0000000059:13_2/1/2" reading "当該特定関係者" "当該特殊関係者",
  term "当該特殊関係者との間又は当該特殊関係者の顧客との間で行う取引又は行為のうち前号に掲げるものに準ずる取引又は行為で、当該銀行の業務の健全かつ適切な遂行に支障を及ぼすおそれのあるものとして内閣府令で定める取引又は行為" en "a transaction or act with the related party or its customer, equivalent to those in the preceding item, specified by Cabinet Office Ordinance as likely to hinder the sound and appropriate performance of the bank's business"]
def «第九条_第十三条の二第二号» (w : «第九条の第十三条の二の事実») («外国銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  («第九条_特殊関係者» w.«to第九条の特殊関係者の事実» «外国銀行» (w.«第十三条の二_取引又は行為の相手方» t) ∨
    ∃ q ∈ w.«この状況の人», «第九条_特殊関係者» w.«to第九条の特殊関係者の事実» «外国銀行» q ∧
      w.«第十三条の二_顧客である» (w.«第十三条の二_取引又は行為の相手方» t) q = true) ∧
  «第十三条の二第二号の内閣府令で定める取引又は行為» w.«to第十三条の二の取引又は行為の事実» t

instance (w : «第九条の第十三条の二の事実») (f : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第九条_第十三条の二第二号» w f t) := by
  unfold «第九条_第十三条の二第二号»; infer_instance

/-- 表（第十三条の二）: 外国銀行支店は、当該外国銀行支店と政令で定める特殊の関係のある者（特殊関係者）又は当該
特殊関係者の顧客との間で、次に掲げる取引又は行為をしてはならない。ただし、当該取引又は行為をすることにつき
内閣府令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けたときは、この限りでない
（銀行持株会社の子会社である銀行との取引の承認の例外は除かれる。）。外国銀行支店が取引又は行為 t をすることが
この禁止に違反する。 -/
@[provision "9/1", applies "356AC0000000059:13_2"
    reading "その特定関係者（当該銀行の子会社、当該銀行の銀行主要株主、当該銀行を子会社とする銀行持株会社、当該銀行持株会社の子会社（当該銀行を除く。）、当該銀行を所属銀行とする銀行代理業者その他の当該銀行と政令で定める特殊の関係のある者をいう。以下この条及び次条において同じ。）又はその特定関係者の顧客"
      "当該外国銀行支店と政令で定める特殊の関係のある者（以下この条及び次条において「特殊関係者」という。）又は当該特殊関係者の顧客"
    reading "若しくは" "又は"
    reading "とき、又は当該銀行を子会社とする銀行持株会社（他の銀行又は銀行持株会社の子会社でないものに限る。）の子会社（当該銀行以外の銀行に限る。）との間で当該取引若しくは行為を行う場合において、当該銀行の経営の健全性を損なうおそれがないことその他の内閣府令で定める要件を満たすものとして内閣総理大臣の承認を受けたとき"
      "とき",
  term "銀行は、当該外国銀行支店と政令で定める特殊の関係のある者（以下この条及び次条において「特殊関係者」という。）又は当該特殊関係者の顧客との間で、次に掲げる取引又は行為をしてはならない。ただし、当該取引又は行為をすることにつき内閣府令で定めるやむを得ない理由がある場合において、内閣総理大臣の承認を受けたときは、この限りでない" en "the bank must not engage in the following transactions or acts with a person having a special relationship with the branch specified by Cabinet Order (a related party) or a customer of the related party; except where there is an unavoidable reason specified by Cabinet Office Ordinance and the Prime Minister's approval has been obtained"]
def «第九条_第十三条の二に違反する» (w : «第九条の第十三条の二の事実») («外国銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  w.«第十三条の二_取引又は行為をする者» t = «第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  unless' («第九条_第十三条の二第一号» w «外国銀行» t ∨ «第九条_第十三条の二第二号» w «外国銀行» t)
    («第十三条の二ただし書_やむを得ない理由による承認» w.«to第十三条の二の取引又は行為の事実» t)

instance (w : «第九条の第十三条の二の事実») (f : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第九条_第十三条の二に違反する» w f t) := by
  unfold «第九条_第十三条の二に違反する»; infer_instance

/-- 表（第十三条の三第三号）: 外国銀行支店がその業務に関しする行為に関する事実（第十三条の三の行為の事実と
特殊関係者の事実）。 -/
@[provision "9/1", situation]
structure «第九条の第十三条の三の事実» extends «第九条の特殊関係者の事実», «第十三条の三の行為の事実»

/-- 表（第十三条の三第三号）: 当該外国銀行支店と内閣府令で定める密接な関係を有する者（委任事項。第十三条の三の
事実の問いを外国銀行支店について問う。）。 -/
@[provision "9/1", applies "356AC0000000059:13_3/1/3" reading "特定関係者" "特殊関係者",
  term "当該銀行と内閣府令で定める密接な関係を有する者" en "person having a close relationship with the bank specified by Cabinet Office Ordinance" status "delegated"]
def «第九条_第十三条の三第三号_内閣府令で定める密接な関係を有する者» (w : «第九条の第十三条の三の事実»)
    («外国銀行支店» «者» : Ref «民法».«人») : Prop :=
  «第十三条の三第三号_内閣府令で定める密接な関係を有する者» w.«to第十三条の三の行為の事実» «外国銀行支店» «者»

instance (w : «第九条の第十三条の三の事実») (j p : Ref «民法».«人») :
    Decidable («第九条_第十三条の三第三号_内閣府令で定める密接な関係を有する者» w j p) := by
  unfold «第九条_第十三条の三第三号_内閣府令で定める密接な関係を有する者»; infer_instance

/-- 表（第十三条の三第三号）: 顧客の保護に欠けるおそれがないものとして内閣府令で定めるもの（委任事項）。 -/
@[provision "9/1", applies "356AC0000000059:13_3/1/3" reading "特定関係者" "特殊関係者",
  term "顧客の保護に欠けるおそれがないものとして内閣府令で定めるもの" en "acts specified by Cabinet Office Ordinance as posing no risk of lacking customer protection" status "delegated"]
def «第九条_第十三条の三第三号_内閣府令で定める除外» (w : «第九条の第十三条の三の事実»)
    (x : Ref «第十三条の三の行為») : Prop :=
  «第十三条の三第三号の除外» w.«to第十三条の三の行為の事実» x

instance (w : «第九条の第十三条の三の事実») (x : Ref «第十三条の三の行為») :
    Decidable («第九条_第十三条の三第三号_内閣府令で定める除外» w x) := by
  unfold «第九条_第十三条の三第三号_内閣府令で定める除外»; infer_instance

/-- 表（第十三条の三第三号）: 外国銀行支店は、その業務に関し、顧客に対し、当該外国銀行支店又は当該外国銀行支店の
特殊関係者その他当該外国銀行支店と内閣府令で定める密接な関係を有する者の営む業務に係る取引を行うことを条件として、
信用を供与し、又は信用の供与を約する行為（顧客の保護に欠けるおそれがないものとして内閣府令で定めるものを除く。）
をしてはならない。外国銀行支店がした行為 x がこれに違反する。 -/
@[provision "9/1", applies "356AC0000000059:13_3/1/3" reading "特定関係者" "特殊関係者",
  term "顧客に対し、当該銀行又は当該銀行の特殊関係者その他当該銀行と内閣府令で定める密接な関係を有する者の営む業務に係る取引を行うことを条件として、信用を供与し、又は信用の供与を約する行為（顧客の保護に欠けるおそれがないものとして内閣府令で定めるものを除く。）" en "the act of extending or promising credit to a customer on condition that the customer transacts business conducted by the bank, its related party or another person closely related to the bank specified by Cabinet Office Ordinance (excluding acts specified by Cabinet Office Ordinance as posing no risk of lacking customer protection)"]
def «第九条_第十三条の三第三号に違反する» (w : «第九条の第十三条の三の事実») («外国銀行» : Ref «民法».«人»)
    (x : Ref «第十三条の三の行為») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  w.«第十三条の三_行為をした者» x = «第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  «第十三条の三_業務に関する行為» w.«to第十三条の三の行為の事実» x ∧
  unless'
    (w.«第十三条の三_顧客に対し信用を供与し又は信用の供与を約した» x = true ∧
      ∃ q ∈ w.«第十三条の三_信用の供与の条件とした取引に係る業務を営む者» x,
        q = «第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ∨
        «第九条_特殊関係者» w.«to第九条の特殊関係者の事実» «外国銀行» q ∨
        «第九条_第十三条の三第三号_内閣府令で定める密接な関係を有する者» w
          («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») q)
    («第九条_第十三条の三第三号_内閣府令で定める除外» w x)

instance (w : «第九条の第十三条の三の事実») (f : Ref «民法».«人») (x : Ref «第十三条の三の行為») :
    Decidable («第九条_第十三条の三第三号に違反する» w f x) := by
  unfold «第九条_第十三条の三第三号に違反する»; infer_instance

/-! ## 第十三条の三の二 -/

/-- 表（第十三条の三の二）: 外国銀行支店の顧客の利益の保護のための体制整備に関する事実（第十三条の三の二の事実、
第四十七条の事実と、外国銀行の親金融機関等・子金融機関等の政令で定める者に関する事実）。 -/
@[provision "9/1", situation]
structure «第九条の第十三条の三の二の事実» extends «第四十七条の外国銀行の事実», «第十三条の三の二の事実» where
  /-- 施行令第十二条の三第一項: その者が当該外国銀行と密接な関係を有する者として政令で定める者（親金融機関等）に
  該当するか（同条は本条を import するので入力とする。）。 -/
  «第九条_親金融機関等の政令で定める者に該当する» :
    («外国銀行» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 施行令第十二条の三第二項: その者が政令で定める金融業を行う者（親金融機関等）に該当するか。 -/
  «第九条_親金融機関等の政令で定める金融業を行う者に該当する» : Ref «民法».«人» → Bool
  /-- 施行令第十二条の三第三項: その者が当該外国銀行と密接な関係を有する者として政令で定める者（子金融機関等）に
  該当するか。 -/
  «第九条_子金融機関等の政令で定める者に該当する» :
    («外国銀行» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 施行令第十二条の三第四項: その者が政令で定める金融業を行う者（子金融機関等）に該当するか。 -/
  «第九条_子金融機関等の政令で定める金融業を行う者に該当する» : Ref «民法».«人» → Bool
attribute [provision "9/1", applies "356AC0000000059:13_3_2/2"
    reading "銀行の総株主" "外国銀行支店に係る外国銀行の総株主等"
    reading "当該銀行" "当該外国銀行支店に係る外国銀行",
  term "当該外国銀行支店に係る外国銀行と密接な関係を有する者として政令で定める者" en "person specified by Cabinet Order as closely related to the foreign bank pertaining to the branch"] «銀行法施行令».«第九条の第十三条の三の二の事実».«第九条_親金融機関等の政令で定める者に該当する»
attribute [provision "9/1", applies "356AC0000000059:13_3_2/2"
    reading "銀行の総株主" "外国銀行支店に係る外国銀行の総株主等"
    reading "当該銀行" "当該外国銀行支店に係る外国銀行",
  term "政令で定める金融業を行う者" en "person engaged in a financial business specified by Cabinet Order"] «銀行法施行令».«第九条の第十三条の三の二の事実».«第九条_親金融機関等の政令で定める金融業を行う者に該当する»
attribute [provision "9/1", applies "356AC0000000059:13_3_2/3"
    reading "銀行が" "外国銀行支店に係る外国銀行が"
    reading "当該銀行" "当該外国銀行支店に係る外国銀行",
  term "当該外国銀行支店に係る外国銀行と密接な関係を有する者として政令で定める者" en "person specified by Cabinet Order as closely related to the foreign bank pertaining to the branch"] «銀行法施行令».«第九条の第十三条の三の二の事実».«第九条_子金融機関等の政令で定める者に該当する»
attribute [provision "9/1", applies "356AC0000000059:13_3_2/3"
    reading "銀行が" "外国銀行支店に係る外国銀行が"
    reading "当該銀行" "当該外国銀行支店に係る外国銀行",
  term "政令で定める金融業を行う者" en "person engaged in a financial business specified by Cabinet Order"] «銀行法施行令».«第九条の第十三条の三の二の事実».«第九条_子金融機関等の政令で定める金融業を行う者に該当する»

-- PLACEHOLDER 357CO0000000040:12_3/1 «第九条_親金融機関等の政令で定める者»
-- Kept: 施行令 Art12_3 imports this module (it defines this input), so calling it here is an import cycle.
/-- 表（第十三条の三の二第二項）: 当該外国銀行支店に係る外国銀行と密接な関係を有する者として政令で定める者
（施行令第十二条の三第一項。同条は本条を import するので入力とする。）。 -/
@[provision "9/1",
    applies "356AC0000000059:13_3_2/2"
    reading "銀行の総株主" "外国銀行支店に係る外国銀行の総株主等"
    reading "当該銀行" "当該外国銀行支店に係る外国銀行",
  term "当該外国銀行支店に係る外国銀行と密接な関係を有する者として政令で定める者" en "person specified by Cabinet Order as closely related to the foreign bank pertaining to the branch" status "delegated"]
def «第九条_親金融機関等の政令で定める者» (w : «第九条の第十三条の三の二の事実») («外国銀行» «者» : Ref «民法».«人») :
    Prop :=
  w.«第九条_親金融機関等の政令で定める者に該当する» «外国銀行» «者» = true

instance (w : «第九条の第十三条の三の二の事実») (f p : Ref «民法».«人») :
    Decidable («第九条_親金融機関等の政令で定める者» w f p) := by
  unfold «第九条_親金融機関等の政令で定める者»; infer_instance

-- PLACEHOLDER 357CO0000000040:12_3/2 «第九条_親金融機関等の政令で定める金融業を行う者»
-- Kept: 施行令 Art12_3 imports this module (it defines this input), so calling it here is an import cycle.
/-- 表（第十三条の三の二第二項）: 政令で定める金融業を行う者（施行令第十二条の三第二項。同条は本条を import するので入力とする。）。 -/
@[provision "9/1",
    applies "356AC0000000059:13_3_2/2"
    reading "銀行の総株主" "外国銀行支店に係る外国銀行の総株主等"
    reading "当該銀行" "当該外国銀行支店に係る外国銀行",
  term "政令で定める金融業を行う者" en "person engaged in a financial business specified by Cabinet Order" status "delegated"]
def «第九条_親金融機関等の政令で定める金融業を行う者» (w : «第九条の第十三条の三の二の事実») («者» : Ref «民法».«人») :
    Prop :=
  w.«第九条_親金融機関等の政令で定める金融業を行う者に該当する» «者» = true

instance (w : «第九条の第十三条の三の二の事実») (p : Ref «民法».«人») :
    Decidable («第九条_親金融機関等の政令で定める金融業を行う者» w p) := by
  unfold «第九条_親金融機関等の政令で定める金融業を行う者»; infer_instance

-- PLACEHOLDER 357CO0000000040:12_3/3 «第九条_子金融機関等の政令で定める者»
-- Kept: 施行令 Art12_3 imports this module (it defines this input), so calling it here is an import cycle.
/-- 表（第十三条の三の二第三項）: 当該外国銀行支店に係る外国銀行と密接な関係を有する者として政令で定める者
（施行令第十二条の三第三項。同条は本条を import するので入力とする。）。 -/
@[provision "9/1",
    applies "356AC0000000059:13_3_2/3"
    reading "銀行が" "外国銀行支店に係る外国銀行が"
    reading "当該銀行" "当該外国銀行支店に係る外国銀行",
  term "当該外国銀行支店に係る外国銀行と密接な関係を有する者として政令で定める者" en "person specified by Cabinet Order as closely related to the foreign bank pertaining to the branch" status "delegated"]
def «第九条_子金融機関等の政令で定める者» (w : «第九条の第十三条の三の二の事実») («外国銀行» «者» : Ref «民法».«人») :
    Prop :=
  w.«第九条_子金融機関等の政令で定める者に該当する» «外国銀行» «者» = true

instance (w : «第九条の第十三条の三の二の事実») (f p : Ref «民法».«人») :
    Decidable («第九条_子金融機関等の政令で定める者» w f p) := by
  unfold «第九条_子金融機関等の政令で定める者»; infer_instance

-- PLACEHOLDER 357CO0000000040:12_3/4 «第九条_子金融機関等の政令で定める金融業を行う者»
-- Kept: 施行令 Art12_3 imports this module (it defines this input), so calling it here is an import cycle.
/-- 表（第十三条の三の二第三項）: 政令で定める金融業を行う者（施行令第十二条の三第四項。同条は本条を import するので入力とする。）。 -/
@[provision "9/1",
    applies "356AC0000000059:13_3_2/3"
    reading "銀行が" "外国銀行支店に係る外国銀行が"
    reading "当該銀行" "当該外国銀行支店に係る外国銀行",
  term "政令で定める金融業を行う者" en "person engaged in a financial business specified by Cabinet Order" status "delegated"]
def «第九条_子金融機関等の政令で定める金融業を行う者» (w : «第九条の第十三条の三の二の事実») («者» : Ref «民法».«人») :
    Prop :=
  w.«第九条_子金融機関等の政令で定める金融業を行う者に該当する» «者» = true

instance (w : «第九条の第十三条の三の二の事実») (p : Ref «民法».«人») :
    Decidable («第九条_子金融機関等の政令で定める金融業を行う者» w p) := by
  unfold «第九条_子金融機関等の政令で定める金融業を行う者»; infer_instance

/-- 表（第十三条の三の二第二項）: 「親金融機関等」とは、外国銀行支店に係る外国銀行の総株主等の議決権の過半数を
保有している者その他の当該外国銀行支店に係る外国銀行と密接な関係を有する者として政令で定める者のうち、銀行、
金融商品取引業者、保険会社その他政令で定める金融業を行う者をいう。 -/
@[provision "9/1", applies "356AC0000000059:13_3_2/2"
    reading "銀行の総株主" "外国銀行支店に係る外国銀行の総株主等"
    reading "当該銀行" "当該外国銀行支店に係る外国銀行",
  term "前項の「親金融機関等」とは、外国銀行支店に係る外国銀行の総株主等の議決権の過半数を保有している者その他の当該外国銀行支店に係る外国銀行と密接な関係を有する者として政令で定める者のうち、銀行、金融商品取引業者（金融商品取引法第二条第九項（定義）に規定する金融商品取引業者をいう。以下同じ。）、保険会社（保険業法第二条第二項（定義）に規定する保険会社をいう。以下同じ。）その他政令で定める金融業を行う者をいう" en "parent financial institutions etc. means, among persons holding a majority of the voting rights of all shareholders etc. of the foreign bank pertaining to the branch and other persons specified by Cabinet Order as closely related to it, banks, financial instruments business operators, insurance companies and other persons engaged in a financial business specified by Cabinet Order"]
def «第九条_外国銀行の親金融機関等» (w : «第九条の第十三条の三の二の事実») («外国銀行» «者» : Ref «民法».«人») :
    Prop :=
  «者» ≠ «外国銀行» ∧
  («過半数の議決権を保有する» w.«to子会社の事実» [«者»] «外国銀行» ∨
    «第九条_親金融機関等の政令で定める者» w «外国銀行» «者») ∧
  («銀行法».«銀行» w.«to銀行の事実» «者» ∨ «金融商品取引業者» w.«to第十六条の二の事実» «者» ∨
    «保険会社» w.«to第十六条の二の事実» «者» ∨ «第九条_親金融機関等の政令で定める金融業を行う者» w «者»)

instance (w : «第九条の第十三条の三の二の事実») (f p : Ref «民法».«人») :
    Decidable («第九条_外国銀行の親金融機関等» w f p) := by
  unfold «第九条_外国銀行の親金融機関等»; infer_instance

/-- 表（第十三条の三の二第三項）: 「子金融機関等」とは、外国銀行支店に係る外国銀行が総株主等の議決権の過半数を
保有している者その他の当該外国銀行支店に係る外国銀行と密接な関係を有する者として政令で定める者のうち、銀行、
金融商品取引業者、保険会社その他政令で定める金融業を行う者をいう。 -/
@[provision "9/1", applies "356AC0000000059:13_3_2/3"
    reading "銀行が" "外国銀行支店に係る外国銀行が"
    reading "当該銀行" "当該外国銀行支店に係る外国銀行",
  term "第一項の「子金融機関等」とは、外国銀行支店に係る外国銀行が総株主等の議決権の過半数を保有している者その他の当該外国銀行支店に係る外国銀行と密接な関係を有する者として政令で定める者のうち、銀行、金融商品取引業者、保険会社その他政令で定める金融業を行う者をいう" en "subsidiary financial institutions etc. means, among persons in which the foreign bank pertaining to the branch holds a majority of the voting rights of all shareholders etc. and other persons specified by Cabinet Order as closely related to it, banks, financial instruments business operators, insurance companies and other persons engaged in a financial business specified by Cabinet Order"]
def «第九条_外国銀行の子金融機関等» (w : «第九条の第十三条の三の二の事実») («外国銀行» «者» : Ref «民法».«人») :
    Prop :=
  «者» ≠ «外国銀行» ∧
  («過半数の議決権を保有する» w.«to子会社の事実» [«外国銀行»] «者» ∨
    «第九条_子金融機関等の政令で定める者» w «外国銀行» «者») ∧
  («銀行法».«銀行» w.«to銀行の事実» «者» ∨ «金融商品取引業者» w.«to第十六条の二の事実» «者» ∨
    «保険会社» w.«to第十六条の二の事実» «者» ∨ «第九条_子金融機関等の政令で定める金融業を行う者» w «者»)

instance (w : «第九条の第十三条の三の二の事実») (f p : Ref «民法».«人») :
    Decidable («第九条_外国銀行の子金融機関等» w f p) := by
  unfold «第九条_外国銀行の子金融機関等»; infer_instance

/-- 表（第十三条の三の二第一項）: 取引 t が措置の対象となる取引である（当該外国銀行支店、当該外国銀行支店に係る
外国銀行、当該外国銀行支店を所属銀行とする銀行代理業者又は外国銀行支店に係る外国銀行の親金融機関等若しくは子金融
機関等が行う取引に伴い、当該外国銀行支店、当該外国銀行支店に係る外国銀行、銀行代理業者又は外国銀行の子金融機関等
が行う内閣府令で定める業務に係る顧客の利益が害されるおそれがある。）。 -/
@[provision "9/1", applies "356AC0000000059:13_3_2/1"
    reading "当該銀行、" "当該外国銀行支店、当該外国銀行支店に係る外国銀行、"
    reading "銀行の子金融機関等" "外国銀行支店に係る外国銀行の子金融機関等",
  term "当該外国銀行支店、当該外国銀行支店に係る外国銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは子金融機関等が行う取引に伴い、当該外国銀行支店、当該外国銀行支店に係る外国銀行、当該銀行を所属銀行とする銀行代理業者又は当該外国銀行支店に係る外国銀行の子金融機関等が行う業務（銀行業、銀行代理業その他の内閣府令で定める業務に限る。）" en "business (limited to banking, bank agency and other business specified by Cabinet Office Ordinance) conducted by the branch, the foreign bank pertaining to the branch, a bank agent whose principal bank is the bank, or a subsidiary financial institution etc. of the foreign bank, in connection with transactions conducted by the branch, the foreign bank, such a bank agent, or a parent or subsidiary financial institution etc. of the bank"]
def «第九条_第十三条の三の二第一項の対象となる取引» (w : «第九条の第十三条の三の二の事実»)
    («外国銀行» : Ref «民法».«人») (t : Ref «第十三条の三の二の取引») : Prop :=
  «第十三条の三の二第一項の業務に当たる» w.«to第十三条の三の二の事実» «外国銀行»
    (w.«顧客の利益が害されるおそれのある業務» t) ∧
  (w.«第十三条の三の二の取引を行う者» t = «第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ∨
    w.«第十三条の三の二の取引を行う者» t = «外国銀行» ∨
    «第十三条の三の二の当該銀行を所属銀行とする銀行代理業者» w.«to第十三条の三の二の事実»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») (w.«第十三条の三の二の取引を行う者» t) ∨
    «第九条_外国銀行の親金融機関等» w «外国銀行» (w.«第十三条の三の二の取引を行う者» t) ∨
    «第九条_外国銀行の子金融機関等» w «外国銀行» (w.«第十三条の三の二の取引を行う者» t)) ∧
  (w.«顧客の利益が害されるおそれのある業務を行う者» t =
      «第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ∨
    w.«顧客の利益が害されるおそれのある業務を行う者» t = «外国銀行» ∨
    «第十三条の三の二の当該銀行を所属銀行とする銀行代理業者» w.«to第十三条の三の二の事実»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
      (w.«顧客の利益が害されるおそれのある業務を行う者» t) ∨
    «第九条_外国銀行の子金融機関等» w «外国銀行» (w.«顧客の利益が害されるおそれのある業務を行う者» t))

instance (w : «第九条の第十三条の三の二の事実») (f : Ref «民法».«人») (t : Ref «第十三条の三の二の取引») :
    Decidable («第九条_第十三条の三の二第一項の対象となる取引» w f t) := by
  unfold «第九条_第十三条の三の二第一項の対象となる取引»; infer_instance

/-- 表（第十三条の三の二第一項）: 外国銀行支店は、顧客の利益が不当に害されることのないよう、体制の整備その他必要な
措置を講じなければならない（外国銀行支店が負い、特定の者に対して負うものではない、期限の定めのない継続的な
義務）。 -/
@[provision "9/1", applies "356AC0000000059:13_3_2/1"
    reading "当該銀行、" "当該外国銀行支店、当該外国銀行支店に係る外国銀行、"
    reading "銀行の子金融機関等" "外国銀行支店に係る外国銀行の子金融機関等",
  term "銀行は、当該外国銀行支店、当該外国銀行支店に係る外国銀行、当該銀行を所属銀行とする銀行代理業者又は当該銀行の親金融機関等若しくは子金融機関等が行う取引に伴い、当該外国銀行支店、当該外国銀行支店に係る外国銀行、当該銀行を所属銀行とする銀行代理業者又は当該外国銀行支店に係る外国銀行の子金融機関等が行う業務（銀行業、銀行代理業その他の内閣府令で定める業務に限る。）に係る顧客の利益が不当に害されることのないよう、内閣府令で定めるところにより、当該業務に関する情報を適正に管理し、かつ、当該業務の実施状況を適切に監視するための体制の整備その他必要な措置を講じなければならない" en "the bank must, as provided by Cabinet Office Ordinance, establish systems for properly managing information on and appropriately monitoring the business, and take other necessary measures, so that customers' interests relating to that business are not unjustly harmed"]
def «第九条_第十三条の三の二第一項の措置義務» (w : «第九条の第十三条の三の二の事実») («外国銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» then
    some { obligor := .person («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
           owedTo := .none, deadline := .continuing }
  else none

/-- 表（第十三条の三の二第一項）: 義務が生じていれば、外国銀行支店が措置を講じており、外国銀行支店に係る取引の
うち対象となるもののそれぞれがその措置の対象とされている。 -/
@[provision "9/1", applies "356AC0000000059:13_3_2/1"
    reading "当該銀行、" "当該外国銀行支店、当該外国銀行支店に係る外国銀行、"
    reading "銀行の子金融機関等" "外国銀行支店に係る外国銀行の子金融機関等"]
def «第九条_第十三条の三の二第一項の措置義務を満たす» (w : «第九条の第十三条の三の二の事実»)
    («外国銀行» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第九条_第十三条の三の二第一項の措置義務» w «外国銀行»).toList,
    «第十三条の三の二の体制の整備その他必要な措置を講じている» w.«to第十三条の三の二の事実»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») ∧
    ∀ t ∈ w.«第十三条の三の二の当該銀行に係る取引» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»),
      «第九条_第十三条の三の二第一項の対象となる取引» w «外国銀行» t →
        w.«当該取引が顧客の利益の保護のための措置の対象とされている» t = true

instance (w : «第九条の第十三条の三の二の事実») (f : Ref «民法».«人») :
    Decidable («第九条_第十三条の三の二第一項の措置義務を満たす» w f) := by
  unfold «第九条_第十三条の三の二第一項の措置義務を満たす»; infer_instance

/-! ## 第十四条の二 -/

/-- 表（第十四条の二）: 外国銀行支店と外国銀行の自己資本の充実の状況に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の第十四条の二の事実» extends «第四十七条の外国銀行の事実», «第十四条の二の銀行の事実»

/-- 表（第十四条の二第一号）: 外国銀行支店の保有する資産等に照らし当該外国銀行支店の自己資本として金融庁長官が
定めるものの充実の状況が適当であるかどうかの基準に照らし、適当である（基準と自己資本として定めるものの内容は
入力の判断に含まれる。）。 -/
@[provision "9/1", applies "356AC0000000059:14_2/1/1"
    reading "自己資本" "自己資本として金融庁長官が定めるもの",
  term "銀行の保有する資産等に照らし当該銀行の自己資本として金融庁長官が定めるものの充実の状況が適当であるかどうかの基準" en "standard of whether the adequacy of what the FSA Commissioner specifies as the bank's equity capital is appropriate in light of the assets etc. held by the bank"]
def «第九条_第十四条の二第一号の基準に適合する» (w : «第九条の第十四条の二の事実») («外国銀行» : Ref «民法».«人») :
    Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
    «第十四条の二第一号の基準に適合する» w.«to第十四条の二の銀行の事実»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)

instance (w : «第九条の第十四条の二の事実») (f : Ref «民法».«人») :
    Decidable («第九条_第十四条の二第一号の基準に適合する» w f) := by
  unfold «第九条_第十四条の二第一号の基準に適合する»; infer_instance

/-- 表（第十四条の二第二号）: 当該外国銀行支店に係る外国銀行の保有する資産等に照らし当該外国銀行の自己資本又は
これに相当するものとして金融庁長官が定めるものの充実の状況が適当であるかどうかの基準に照らし、適当である（子会社
等は問わない。外国銀行について、この文言により問う。）。 -/
@[provision "9/1", applies "356AC0000000059:14_2/1/2"
    reading "銀行及びその子会社" "当該外国銀行支店に係る外国銀行"
    reading "当該銀行" "当該外国銀行"
    reading "自己資本" "自己資本又はこれに相当するものとして金融庁長官が定めるもの",
  term "自己資本又はこれに相当するものとして金融庁長官が定めるものの充実の状況が適当であるかどうかの基準" en "standard of whether the adequacy of equity capital or what the FSA Commissioner specifies as equivalent to it is appropriate"]
def «第九条_第十四条の二第二号の基準に適合する» (w : «第九条の第十四条の二の事実») («外国銀行» : Ref «民法».«人») :
    Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
    «第十四条の二第二号の基準に適合する» w.«to第十四条の二の銀行の事実» «外国銀行»

instance (w : «第九条の第十四条の二の事実») (f : Ref «民法».«人») :
    Decidable («第九条_第十四条の二第二号の基準に適合する» w f) := by
  unfold «第九条_第十四条の二第二号の基準に適合する»; infer_instance

/-! ## 第十九条 -/

/-- 表（第十九条第一項）: 外国銀行支店の業務報告書等と、その報告書に係る事業年度に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の第十九条の事実» extends «第四十七条の外国銀行の事実», «第十九条の業務報告書等の事実» where
  /-- その報告書に係る外国銀行支店の事業年度の開始の日。 -/
  «第九条_外国銀行支店の事業年度の開始の日» : Ref «第十九条の報告書» → Date
  /-- その報告書に係る外国銀行支店の事業年度の末日。 -/
  «第九条_外国銀行支店の事業年度の末日» : Ref «第十九条の報告書» → Date
attribute [provision "9/1", term "開始の日" en "commencement date (of the business year)"] «銀行法施行令».«第九条の第十九条の事実».«第九条_外国銀行支店の事業年度の開始の日»
attribute [provision "9/1", term "当該事業年度" en "the business year (its last day)"] «銀行法施行令».«第九条の第十九条の事実».«第九条_外国銀行支店の事業年度の末日»

/-- 表（第十九条第一項）: 中間事業年度の末日（その報告書に係る事業年度の開始の日から同日以後六月を経過した日の
前日）。 -/
@[provision "9/1",
  term "同日以後六月を経過した日の前日" en "the day before the day on which six months have elapsed from that day"]
def «第九条_第十九条_中間事業年度の末日» (w : «第九条の第十九条の事実») («報告書» : Ref «第十九条の報告書») : Date :=
  «民法».«期間の末日» { «期間» := .months 6, «期間の初日» := w.«第九条_外国銀行支店の事業年度の開始の日» «報告書»,
                        «午前零時から始まる» := true }

/-- 表（第十九条第一項）: 当該事業年度が六月を超える（事業年度の末日が中間事業年度の末日より後である。）。 -/
@[provision "9/1",
  term "当該事業年度が六月を超える" en "the business year exceeds six months"]
def «第九条_第十九条_事業年度が六月を超える» (w : «第九条の第十九条の事実») («報告書» : Ref «第十九条の報告書») :
    Prop :=
  «第九条_第十九条_中間事業年度の末日» w «報告書» < w.«第九条_外国銀行支店の事業年度の末日» «報告書»

instance (w : «第九条の第十九条の事実») (r : Ref «第十九条の報告書») :
    Decidable («第九条_第十九条_事業年度が六月を超える» w r) := by
  unfold «第九条_第十九条_事業年度が六月を超える»; infer_instance

/-- 表（第十九条第一項）: 中間事業年度とは、当該事業年度が六月を超える場合における当該事業年度開始の日から同日
以後六月を経過した日の前日までの期間をいう。日 d がこれに属する。 -/
@[provision "9/1", applies "356AC0000000059:19/1"
    reading "中間事業年度（" "中間事業年度（当該事業年度が六月を超える場合における"
    reading "の四月一日から九月三十日" "開始の日から同日以後六月を経過した日の前日",
  term "中間事業年度（当該事業年度が六月を超える場合における当該事業年度開始の日から同日以後六月を経過した日の前日までの期間をいう" en "interim business year (the period from the commencement date of the business year, where the business year exceeds six months, to the day before the day on which six months have elapsed from that date)"]
def «第九条_第十九条_中間事業年度に属する» (w : «第九条の第十九条の事実») («報告書» : Ref «第十九条の報告書»)
    (d : Date) : Prop :=
  «第九条_第十九条_事業年度が六月を超える» w «報告書» ∧
    w.«第九条_外国銀行支店の事業年度の開始の日» «報告書» ≤ d ∧ d ≤ «第九条_第十九条_中間事業年度の末日» w «報告書»

instance (w : «第九条の第十九条の事実») (r : Ref «第十九条の報告書») (d : Date) :
    Decidable («第九条_第十九条_中間事業年度に属する» w r d) := by
  unfold «第九条_第十九条_中間事業年度に属する»; infer_instance

/-- 表（第十九条第一項）: 外国銀行支店は、事業年度（六月を超えるもの）ごとに、中間事業年度に係る中間業務報告書を
作成し、内閣府令で定める提出期日までに内閣総理大臣に提出しなければならない（提出を受ける権限を行う行政機関に
対して負う。）。 -/
@[provision "9/1", applies "356AC0000000059:19/1"
    reading "中間事業年度（" "中間事業年度（当該事業年度が六月を超える場合における"
    reading "の四月一日から九月三十日" "開始の日から同日以後六月を経過した日の前日",
  term "銀行は、事業年度ごとに、業務及び財産の状況を記載した当該事業年度の中間事業年度（当該事業年度が六月を超える場合における当該事業年度開始の日から同日以後六月を経過した日の前日までの期間をいう。以下同じ。）に係る中間業務報告書" "を作成し、内閣総理大臣に提出しなければならない" en "the bank must, for each business year, prepare an interim business report on the interim business year stating the state of its business and property and submit it to the Prime Minister"]
def «第九条_第十九条_中間業務報告書の提出義務» (w : «第九条の第十九条の事実») («外国銀行» : Ref «民法».«人»)
    («報告書» : Ref «第十九条の報告書») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
      w.«業務報告書を作成する者» «報告書» = «第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
      w.«第十九条_報告書の種類» «報告書» = .«中間業務報告書» ∧
      «第九条_第十九条_事業年度が六月を超える» w «報告書» then
    some («第十九条の報告書の提出義務» w.«to第十九条の業務報告書等の事実»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «報告書»)
  else none

/-- 表（第十九条第一項）: 外国銀行支店は、事業年度ごとに、業務報告書を作成し、内閣府令で定める提出期日までに
内閣総理大臣に提出しなければならない。 -/
@[provision "9/1", applies "356AC0000000059:19/1"
    reading "中間事業年度（" "中間事業年度（当該事業年度が六月を超える場合における"
    reading "の四月一日から九月三十日" "開始の日から同日以後六月を経過した日の前日",
  term "銀行は、事業年度ごとに、業務及び財産の状況を記載した" "当該事業年度に係る業務報告書を作成し、内閣総理大臣に提出しなければならない" en "the bank must, for each business year, prepare a business report on that business year stating the state of its business and property and submit it to the Prime Minister"]
def «第九条_第十九条_業務報告書の提出義務» (w : «第九条の第十九条の事実») («外国銀行» : Ref «民法».«人»)
    («報告書» : Ref «第十九条の報告書») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
      w.«業務報告書を作成する者» «報告書» = «第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
      w.«第十九条_報告書の種類» «報告書» = .«業務報告書» then
    some («第十九条の報告書の提出義務» w.«to第十九条の業務報告書等の事実»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «報告書»)
  else none

/-- 表（第十九条第一項）: 中間業務報告書及び業務報告書の提出義務が履行された。 -/
@[provision "9/1", applies "356AC0000000059:19/1"
    reading "中間事業年度（" "中間事業年度（当該事業年度が六月を超える場合における"
    reading "の四月一日から九月三十日" "開始の日から同日以後六月を経過した日の前日",
  term "内閣総理大臣に提出し" en "has submitted to the Prime Minister"]
def «第九条_第十九条の義務を履行した» (w : «第九条の第十九条の事実») («外国銀行» : Ref «民法».«人»)
    («中間業務報告書» «業務報告書» : Ref «第十九条の報告書») : Prop :=
  «第十九条の報告書を期日までに提出した» w.«to第十九条の業務報告書等の事実»
      («第九条_第十九条_中間業務報告書の提出義務» w «外国銀行» «中間業務報告書») «中間業務報告書» ∧
    «第十九条の報告書を期日までに提出した» w.«to第十九条の業務報告書等の事実»
      («第九条_第十九条_業務報告書の提出義務» w «外国銀行» «業務報告書») «業務報告書»

instance (w : «第九条の第十九条の事実») (f : Ref «民法».«人») (r₁ r₂ : Ref «第十九条の報告書») :
    Decidable («第九条_第十九条の義務を履行した» w f r₁ r₂) := by
  unfold «第九条_第十九条の義務を履行した»; infer_instance

/-! ## 第二十一条 -/

/-- 表（第二十一条第七項）: 外国銀行支店の開示に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の第二十一条の事実» extends «第四十七条の外国銀行の事実», «第二十一条の事実»

/-- 表（第二十一条第七項）: 外国銀行支店は、預金者その他の顧客が当該外国銀行支店に係る外国銀行及びその子会社等の
業務及び財産の状況を知るために参考となるべき事項の開示に努めなければならない（努力義務。外国銀行支店が負い、
特定の者に対して負うものではない、期限の定めのない継続的な義務）。 -/
@[provision "9/1", applies "356AC0000000059:21/7"
    reading "当該銀行及びその子会社等" "当該外国銀行支店に係る外国銀行及びその子会社等",
  term "銀行は、前各項に規定する事項のほか、預金者その他の顧客が当該外国銀行支店に係る外国銀行及びその子会社等の業務及び財産の状況を知るために参考となるべき事項の開示に努めなければならない" en "the bank must endeavor to disclose, in addition to the matters in the preceding paragraphs, matters useful for depositors and other customers to know the state of the business and property of the foreign bank pertaining to the branch and its subsidiaries etc."]
def «第九条_第二十一条第七項_開示の努力義務» (w : «第九条の第二十一条の事実») («外国銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» then
    some { obligor := .person («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
           owedTo := .none, deadline := .continuing }
  else none

/-- 表（第二十一条第七項）: 開示の努力義務を満たす（外国銀行支店が、外国銀行及びその子会社等について参考となる
べき事項の開示に努めている。）。 -/
@[provision "9/1", applies "356AC0000000059:21/7"
    reading "当該銀行及びその子会社等" "当該外国銀行支店に係る外国銀行及びその子会社等"]
def «第九条_第二十一条第七項_開示の努力義務を満たす» (w : «第九条の第二十一条の事実») («外国銀行» : Ref «民法».«人») :
    Prop :=
  ∀ _d ∈ («第九条_第二十一条第七項_開示の努力義務» w «外国銀行»).toList,
    w.«第二十一条_参考となるべき事項の開示に努めている»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») = true

instance (w : «第九条の第二十一条の事実») (f : Ref «民法».«人») :
    Decidable («第九条_第二十一条第七項_開示の努力義務を満たす» w f) := by
  unfold «第九条_第二十一条第七項_開示の努力義務を満たす»; infer_instance

/-! ## 第二十六条 -/

/-- 表（第二十六条）: 外国銀行支店に対する命令に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の第二十六条の事実» extends «第四十七条の外国銀行の事実», «第二十六条の命令の事実»

/-- 表（第二十六条第一項）: 内閣総理大臣は、外国銀行支店の業務又は財産の状況に照らして、当該外国銀行支店の業務の
健全かつ適切な運営を確保するため必要があると認めるときは、命令をすることができる（銀行及びその子会社等の財産の
状況に照らすことはない。）。 -/
@[provision "9/1", applies "356AC0000000059:26/1"
    reading "若しくは財産又は銀行及びその子会社等の財産" "又は財産",
  term "内閣総理大臣は、銀行の業務又は財産の状況に照らして、当該銀行の業務の健全かつ適切な運営を確保するため必要があると認めるときは、当該銀行に対し、措置を講ずべき事項及び期限を示して、当該銀行の経営の健全性を確保するための改善計画の提出を求め、若しくは提出された改善計画の変更を命じ、又はその必要の限度において、期限を付して当該銀行の業務の全部若しくは一部の停止を命じ、若しくは当該銀行の財産の供託その他監督上必要な措置を命ずることができる" en "when the Prime Minister finds it necessary, in light of the state of the bank's business or property, to secure the sound and appropriate management of its business, the Prime Minister may require an improvement plan, order its modification, order suspension of all or part of its business, or order deposit of its property or other supervisory measures"]
def «第九条_第二十六条第一項の命令をすることができる» (w : «第九条の第二十六条の事実») («外国銀行» : Ref «民法».«人»)
    («命令» : Ref «第二十六条の命令») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  w.«第二十六条の判断の基礎とした状況» «命令» = .«銀行の業務又は財産の状況» ∧
  «第二十六条第一項の命令をすることができる» w.«to第二十六条の命令の事実»
    («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «命令»

instance (w : «第九条の第二十六条の事実») (f : Ref «民法».«人») (o : Ref «第二十六条の命令») :
    Decidable («第九条_第二十六条第一項の命令をすることができる» w f o) := by
  unfold «第九条_第二十六条第一項の命令をすることができる»; infer_instance

/-- 表（第二十六条第二項）: 前項の規定による命令であつて、外国銀行支店の自己資本又はこれに相当するものとして金融庁
長官が定めるものの充実の状況によつて必要があると認めるときにするものは、内閣府令・財務省令で定める区分に応じ、
それぞれ同令で定めるものでなければならない（銀行及びその子会社等の自己資本の充実の状況によることはない。）。 -/
@[provision "9/1", applies "356AC0000000059:26/2"
    reading "又は銀行及びその子会社等の自己資本" "の自己資本又はこれに相当するものとして金融庁長官が定めるもの",
  term "前項の規定による命令（改善計画の提出を求めることを含む。）であつて、銀行の自己資本又はこれに相当するものとして金融庁長官が定めるものの充実の状況によつて必要があると認めるときにするものは、内閣府令・財務省令で定める銀行の自己資本又はこれに相当するものとして金融庁長官が定めるものの充実の状況に係る区分に応じ、それぞれ内閣府令・財務省令で定めるものでなければならない" en "an order under the preceding paragraph issued when found necessary by reason of the adequacy of the bank's equity capital or its equivalent specified by the FSA Commissioner must be the one specified by Cabinet Office Ordinance and Ministry of Finance Ordinance for each category of that adequacy"]
def «第九条_第二十六条第二項に適合する» (w : «第九条の第二十六条の事実») («外国銀行» : Ref «民法».«人»)
    («命令» : Ref «第二十六条の命令») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  ∀ s ∈ (w.«第二十六条第二項の命令の根拠とした状況» «命令»).toList,
    s = .«銀行の自己資本の充実の状況» ∧ «第二十六条第二項の区分に応じ定める命令» w.«to第二十六条の命令の事実» «命令»

instance (w : «第九条の第二十六条の事実») (f : Ref «民法».«人») (o : Ref «第二十六条の命令») :
    Decidable («第九条_第二十六条第二項に適合する» w f o) := by
  unfold «第九条_第二十六条第二項に適合する»; infer_instance

/-! ## 第三十四条・第三十五条 -/

/-- 表（第三十四条第一項・第三十五条第一項）: 外国銀行支店を当事者とする事業の譲渡又は譲受けと、外国銀行支店の
公告方法に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の第三十四条の事実» extends «第四十九条の二の事実», «第三十四条の事実» where
  /-- その事業の譲渡又は譲受けについて、その外国銀行支店で当該事項を決議すべき機関の決議がされたか。 -/
  «第九条_当該事項を決議すべき機関の決議がされた» :
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») → («外国銀行支店» : Ref «民法».«人») → Bool
attribute [provision "9/1", term "当該事項を決議すべき機関の決議" context "執行役の決定） ｜ 当該事項を決議すべき機関の決議" en "resolution of the body that is to resolve the matter"] «銀行法施行令».«第九条の第三十四条の事実».«第九条_当該事項を決議すべき機関の決議がされた»

/-- 表（第三十四条第一項）: 外国銀行支店を当事者とする事業の全部の譲渡又は譲受けについて当該事項を決議すべき機関
の決議がされたとき。 -/
@[provision "9/1", applies "356AC0000000059:34/1"
    reading "株主総会の決議（会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う場合には、取締役会の決議又は執行役の決定）"
      "当該事項を決議すべき機関の決議"
    reading "決議又は決定" "決議",
  term "銀行を当事者とする事業の全部の譲渡又は譲受けについて当該事項を決議すべき機関の決議がされたときは" en "when a resolution of the body that is to resolve the matter has been adopted on a transfer or acquisition of the entire business to which the bank is a party"]
def «第九条_第三十四条第一項の決議がされたとき» (w : «第九条の第三十四条の事実») («外国銀行» : Ref «民法».«人»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  «第三十四条_銀行を当事者とする事業の全部の譲渡又は譲受け» w.«to第三十四条の事実»
    («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «事業の譲渡又は譲受け» ∧
  w.«第九条_当該事項を決議すべき機関の決議がされた» «事業の譲渡又は譲受け»
    («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») = true

instance (w : «第九条の第三十四条の事実») (f : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第九条_第三十四条第一項の決議がされたとき» w f x) := by
  unfold «第九条_第三十四条第一項の決議がされたとき»; infer_instance

/-- 表（第三十四条第一項）: 外国銀行支店は、当該決議の日から二週間以内に、当該決議の要旨及び異議を述べるべき旨を
官報に公告しなければならない（外国銀行支店が負い、特定の者に対して負うものではない。）。 -/
@[provision "9/1", applies "356AC0000000059:34/1"
    reading "株主総会の決議（会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う場合には、取締役会の決議又は執行役の決定）"
      "当該事項を決議すべき機関の決議"
    reading "決議又は決定" "決議",
  term "銀行を当事者とする事業の全部の譲渡又は譲受けについて当該事項を決議すべき機関の決議がされたときは、当該銀行は、当該決議の日から二週間以内に、当該決議の要旨及び当該事業の全部の譲渡又は譲受けに異議のある債権者は一定の期間内に異議を述べるべき旨を官報に公告し" "なければならない" en "the bank must, within two weeks from the date of the resolution, give public notice in the Official Gazette of the gist of the resolution and that creditors objecting to the transfer or acquisition may state objections within a certain period"]
def «第九条_第三十四条第一項_官報公告義務» (w : «第九条の第三十四条の事実») («外国銀行» : Ref «民法».«人»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第九条_第三十四条第一項の決議がされたとき» w «外国銀行» «事業の譲渡又は譲受け» then
    some { obligor := .person («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
           owedTo := .none
           deadline := .between
             (w.«第三十四条_決議又は決定の日» «事業の譲渡又は譲受け»
               («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»))
             («民法».«期間の末日»
              { «期間» := «第三十四条第一項の公告及び催告の期間»,
                 «期間の初日» := w.«第三十四条_決議又は決定の日» «事業の譲渡又は譲受け»
                   («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»),
                 «午前零時から始まる» := false }) }
  else none

/-- 表（第三十四条第一項）: 官報公告の義務を果たした。 -/
@[provision "9/1", applies "356AC0000000059:34/1"
    reading "株主総会の決議（会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う場合には、取締役会の決議又は執行役の決定）"
      "当該事項を決議すべき機関の決議"
    reading "決議又は決定" "決議",
  term "当該決議の要旨及び当該事業の全部の譲渡又は譲受けに異議のある債権者は一定の期間内に異議を述べるべき旨を官報に公告し" en "has given public notice in the Official Gazette of the gist of the resolution and that objecting creditors may state objections within a certain period"]
def «第九条_第三十四条第一項_官報公告義務を履行した» (w : «第九条の第三十四条の事実») («外国銀行» : Ref «民法».«人»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  ∀ d ∈ («第九条_第三十四条第一項_官報公告義務» w «外国銀行» «事業の譲渡又は譲受け»).toList,
    (∃ f ∈ (w.«第三十四条_官報に公告した日» «事業の譲渡又は譲受け»
        («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)).toList,
      d.deadline.metBy f false = true) ∧
    w.«第三十四条_公告に決議又は決定の要旨及び異議を述べるべき旨を掲げた» «事業の譲渡又は譲受け»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») = true

instance (w : «第九条の第三十四条の事実») (f : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第九条_第三十四条第一項_官報公告義務を履行した» w f x) := by
  unfold «第九条_第三十四条第一項_官報公告義務を履行した»; infer_instance

/-- 表（第三十四条第三項）: 外国銀行支店が、公告を、官報のほか、第四十九条の二第一項の規定により定めた同項各号に
掲げる公告方法によりするときは、各別の催告は、することを要しない。 -/
@[provision "9/1", applies "356AC0000000059:34/3" reading "第五十七条" "第四十九条の二第一項",
  term "第一項の規定にかかわらず、銀行が、同項の規定による公告を、官報のほか、第四十九条の二第一項の規定による定款の定めに従い、同条各号に掲げる公告方法によりするときは、同項の各別の催告は、することを要しない" en "notwithstanding paragraph (1), when the bank gives the notice under that paragraph, in addition to the Official Gazette, by a method of public notice listed in the items of Article 49-2(1) in accordance with the provisions of its articles under that paragraph, individual notice under that paragraph is not required"]
def «第九条_第三十四条第三項_各別の催告を要しない» (w : «第九条の第三十四条の事実») («外国銀行» : Ref «民法».«人»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  (w.«第三十四条_官報に公告した日» «事業の譲渡又は譲受け»
    («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)).isSome ∧
  ∃ m ∈ w.«第三十四条_官報のほかに公告をした方法» «事業の譲渡又は譲受け»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»),
    m ∈ w.«第四十九条の二_定めた公告方法» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») ∧
      «第四十九条の二第一項各号に掲げる方法» m

instance (w : «第九条の第三十四条の事実») (f : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第九条_第三十四条第三項_各別の催告を要しない» w f x) := by
  unfold «第九条_第三十四条第三項_各別の催告を要しない»; infer_instance

/-- 表（第三十四条第一項・第三項）: 外国銀行支店は、当該決議の日から二週間以内に、預金者等その他政令で定める債権者
以外の知れている債権者には、各別に催告しなければならない（当該債権者に対して負う。読み替えた第三項の場合は
要しない。）。 -/
@[provision "9/1", applies "356AC0000000059:34/1"
    reading "株主総会の決議（会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う場合には、取締役会の決議又は執行役の決定）"
      "当該事項を決議すべき機関の決議"
    reading "決議又は決定" "決議",
  term "銀行を当事者とする事業の全部の譲渡又は譲受けについて当該事項を決議すべき機関の決議がされたときは、当該銀行は、当該決議の日から二週間以内に、" "預金者等その他政令で定める債権者以外の知れている債権者には、各別にこれを催告しなければならない" en "the bank must, within two weeks from the date of the resolution, give individual notice to known creditors other than depositors etc. and other creditors specified by Cabinet Order"]
def «第九条_第三十四条第一項_各別の催告義務» (w : «第九条の第三十四条の事実») («外国銀行» : Ref «民法».«人»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») («債権者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第九条_第三十四条第一項の決議がされたとき» w «外国銀行» «事業の譲渡又は譲受け» ∧
      «第三十四条第一項_各別に催告すべき債権者» w.«to第三十四条の事実»
        («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «債権者» ∧
      ¬ «第九条_第三十四条第三項_各別の催告を要しない» w «外国銀行» «事業の譲渡又は譲受け» then
    some { obligor := .person («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
           owedTo := .person «債権者»
           deadline := .between
             (w.«第三十四条_決議又は決定の日» «事業の譲渡又は譲受け»
               («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»))
             («民法».«期間の末日»
              { «期間» := «第三十四条第一項の公告及び催告の期間»,
                 «期間の初日» := w.«第三十四条_決議又は決定の日» «事業の譲渡又は譲受け»
                   («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»),
                 «午前零時から始まる» := false }) }
  else none

/-- 表（第三十四条第一項）: 外国銀行支店のすべての債権者について各別の催告義務を果たした。 -/
@[provision "9/1", applies "356AC0000000059:34/1"
    reading "株主総会の決議（会社法第四百六十八条（事業譲渡等の承認を要しない場合）の規定により同法第四百六十七条第一項（事業譲渡等の承認等）の決議によらずに事業の全部の譲受けを行う場合には、取締役会の決議又は執行役の決定）"
      "当該事項を決議すべき機関の決議"
    reading "決議又は決定" "決議"]
def «第九条_第三十四条第一項_各別の催告義務を満たす» (w : «第九条の第三十四条の事実») («外国銀行» : Ref «民法».«人»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  ∀ c ∈ w.«第三十四条_債権者» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»),
    ∀ d ∈ («第九条_第三十四条第一項_各別の催告義務» w «外国銀行» «事業の譲渡又は譲受け» c).toList,
      ∃ f ∈ (w.«第三十四条_各別に催告した日» «事業の譲渡又は譲受け»
          («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») c).toList,
        d.deadline.metBy f false = true

instance (w : «第九条の第三十四条の事実») (f : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第九条_第三十四条第一項_各別の催告義務を満たす» w f x) := by
  unfold «第九条_第三十四条第一項_各別の催告義務を満たす»; infer_instance

/-- 表（第三十五条第一項）: 外国銀行支店を当事者とする事業の一部の譲渡又は譲受けについて当該事項を決議すべき機関
の決議がされたとき。 -/
@[provision "9/1", applies "356AC0000000059:35/1"
    reading "株主総会若しくは取締役会の決議又は執行役の決定" "当該事項を決議すべき機関の決議"
    reading "決議又は決定" "決議",
  term "銀行を当事者とする事業の一部の譲渡又は譲受けについて当該事項を決議すべき機関の決議がされたときは" en "when a resolution of the body that is to resolve the matter has been adopted on a transfer or acquisition of part of the business to which the bank is a party"]
def «第九条_第三十五条第一項の決議がされたとき» (w : «第九条の第三十四条の事実») («外国銀行» : Ref «民法».«人»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  «第三十五条_銀行を当事者とする事業の一部の譲渡又は譲受け» w.«to第三十四条の事実»
    («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «事業の譲渡又は譲受け» ∧
  w.«第九条_当該事項を決議すべき機関の決議がされた» «事業の譲渡又は譲受け»
    («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») = true

instance (w : «第九条の第三十四条の事実») (f : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第九条_第三十五条第一項の決議がされたとき» w f x) := by
  unfold «第九条_第三十五条第一項の決議がされたとき»; infer_instance

/-- 表（第三十五条第一項）: 外国銀行支店が官報に公告するときは、当該決議の日から二週間以内に、預金者等その他政令で
定める債権者以外の知れている債権者には、各別に催告しなければならない（読み替えた第三十四条第三項の場合は要しない。）。 -/
@[provision "9/1", applies "356AC0000000059:35/1"
    reading "株主総会若しくは取締役会の決議又は執行役の決定" "当該事項を決議すべき機関の決議"
    reading "決議又は決定" "決議",
  term "ただし、預金者等その他政令で定める債権者以外の知れている債権者には、各別にこれを催告しなければならない" en "provided, however, that individual notice must be given to known creditors other than depositors etc. and other creditors specified by Cabinet Order"]
def «第九条_第三十五条第一項_各別の催告義務» (w : «第九条の第三十四条の事実») («外国銀行» : Ref «民法».«人»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») («債権者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第九条_第三十五条第一項の決議がされたとき» w «外国銀行» «事業の譲渡又は譲受け» ∧
      (w.«第三十四条_官報に公告した日» «事業の譲渡又は譲受け»
        («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)).isSome ∧
      «第三十四条第一項_各別に催告すべき債権者» w.«to第三十四条の事実»
        («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «債権者» ∧
      ¬ «第九条_第三十四条第三項_各別の催告を要しない» w «外国銀行» «事業の譲渡又は譲受け» then
    some { obligor := .person («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
           owedTo := .person «債権者»
           deadline := .between
             (w.«第三十四条_決議又は決定の日» «事業の譲渡又は譲受け»
               («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»))
             («民法».«期間の末日»
              { «期間» := «第三十五条第一項の公告の期間»,
                 «期間の初日» := w.«第三十四条_決議又は決定の日» «事業の譲渡又は譲受け»
                   («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»),
                 «午前零時から始まる» := false }) }
  else none

/-- 表（第三十五条第一項）: 外国銀行支店のすべての債権者について各別の催告義務を果たした。 -/
@[provision "9/1", applies "356AC0000000059:35/1"
    reading "株主総会若しくは取締役会の決議又は執行役の決定" "当該事項を決議すべき機関の決議"
    reading "決議又は決定" "決議"]
def «第九条_第三十五条第一項_各別の催告義務を満たす» (w : «第九条の第三十四条の事実») («外国銀行» : Ref «民法».«人»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  ∀ c ∈ w.«第三十四条_債権者» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»),
    ∀ d ∈ («第九条_第三十五条第一項_各別の催告義務» w «外国銀行» «事業の譲渡又は譲受け» c).toList,
      ∃ f ∈ (w.«第三十四条_各別に催告した日» «事業の譲渡又は譲受け»
          («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») c).toList,
        d.deadline.metBy f false = true

instance (w : «第九条の第三十四条の事実») (f : Ref «民法».«人») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第九条_第三十五条第一項_各別の催告義務を満たす» w f x) := by
  unfold «第九条_第三十五条第一項_各別の催告義務を満たす»; infer_instance

/-! ## 第三十六条 -/

/-- 表（第三十六条第二項）: 外国銀行支店の会社分割又は事業の譲渡と公告方法に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の第三十六条の事実» extends «第四十九条の二の事実», «第三十六条の事実»

/-- 表（第三十六条第二項）: その公告方法が第四十九条の二第一項第一号に掲げる方法（時事に関する事項を掲載する日刊
新聞紙に掲載する方法）である外国銀行支店。 -/
@[provision "9/1", applies "356AC0000000059:36/2" reading "第五十七条第一号" "第四十九条の二第一項第一号",
  term "その公告方法が第四十九条の二第一項第一号に掲げる方法である銀行" en "a bank whose method of public notice is the method listed in Article 49-2(1)(i)"]
def «第九条_第三十六条第二項に規定する外国銀行支店» (w : «第九条の第三十六条の事実») («外国銀行» : Ref «民法».«人») :
    Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  ∃ m ∈ w.«第四十九条の二_定めた公告方法» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»),
    «第四十九条の二第一項第一号_日刊新聞紙に掲載する方法» m

instance (w : «第九条の第三十六条の事実») (f : Ref «民法».«人») :
    Decidable («第九条_第三十六条第二項に規定する外国銀行支店» w f) := by
  unfold «第九条_第三十六条第二項に規定する外国銀行支店»; infer_instance

/-- 表（第三十六条第二項）: その公告方法が第四十九条の二第一項第一号に掲げる方法である外国銀行支店が前項の規定に
よる公告をしたときは、当該公告をした外国銀行支店の債務者に対して民法第四百六十七条の規定による確定日付のある証書
による通知があつたものとみなす。 -/
@[provision "9/1", applies "356AC0000000059:36/2" reading "第五十七条第一号" "第四十九条の二第一項第一号",
  term "その公告方法が第四十九条の二第一項第一号に掲げる方法である銀行が前項の規定による公告をしたときは、当該公告をした銀行の債務者に対して民法第四百六十七条（債権の譲渡の対抗要件）の規定による確定日付のある証書による通知があつたものとみなす" en "when a bank whose method of public notice is the method listed in Article 49-2(1)(i) has given the notice under the preceding paragraph, notice by an instrument bearing a certified date under Article 467 of the Civil Code is deemed to have been given to the debtors of that bank"]
def «第九条_第三十六条第二項_通知があつたものとみなす» (w : «第九条の第三十六条の事実») («外国銀行» : Ref «民法».«人»)
    (e : Ref «第三十六条の会社分割又は事業の譲渡») («債務者» : Ref «民法».«人») : Prop :=
  «第九条_第三十六条第二項に規定する外国銀行支店» w «外国銀行» ∧
    («第三十六条第一項_公告義務» w.«to第三十六条の事実»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») e).isSome ∧
    (w.«第三十六条_その旨を公告した日» e).isSome ∧
    w.«銀行の債務者である» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «債務者» = true

instance (w : «第九条の第三十六条の事実») (f : Ref «民法».«人») (e : Ref «第三十六条の会社分割又は事業の譲渡»)
    (d : Ref «民法».«人») : Decidable («第九条_第三十六条第二項_通知があつたものとみなす» w f e d) := by
  unfold «第九条_第三十六条第二項_通知があつたものとみなす»; infer_instance

/-- 表（第三十六条第二項後段）: この場合においては、当該公告の日付をもつて確定日付とする（みなしが生じないときは
none）。 -/
@[provision "9/1", applies "356AC0000000059:36/2"
    reading "第五十七条第一号" "第四十九条の二第一項第一号",
  term "この場合においては、当該公告の日付をもつて確定日付とする" en "in this case, the date of the public notice is the certified date"]
def «第九条_第三十六条第二項_確定日付» (w : «第九条の第三十六条の事実») («外国銀行» : Ref «民法».«人»)
    (e : Ref «第三十六条の会社分割又は事業の譲渡») («債務者» : Ref «民法».«人») : Option Date :=
  if «第九条_第三十六条第二項_通知があつたものとみなす» w «外国銀行» e «債務者» then
    w.«第三十六条_その旨を公告した日» e
  else none

/-! ## 第三十七条 -/

/-- 表（第三十七条第一項第一号）: 外国銀行支店に係る銀行業の廃止に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の第三十七条の事実» extends «第四十九条の事実», «第三十七条の事実» where
  /-- その事項が、その外国銀行の第四十七条第二項に規定する外国銀行支店に係る銀行業の廃止であるか。 -/
  «第九条_外国銀行支店に係る銀行業の廃止である» :
    («事項» : Ref «第三十七条の事項») → («外国銀行» : Ref «民法».«人») → Bool
attribute [provision "9/1", term "第四十七条第二項に規定する外国銀行支店に係る銀行業の廃止" en "abolition of the banking business pertaining to a branch of a foreign bank prescribed in Article 47(2)"] «銀行法施行令».«第九条の第三十七条の事実».«第九条_外国銀行支店に係る銀行業の廃止である»

/-- 表（第三十七条第一項第一号）: 第四十七条第二項に規定する外国銀行支店に係る銀行業の廃止（第四十九条第一項第四号
に該当する場合を除く。）。 -/
@[provision "9/1", applies "356AC0000000059:37/1/1"
    reading "銀行業の廃止に係る定款の変更についての株主総会の決議"
      "第四十七条第二項に規定する外国銀行支店に係る銀行業の廃止（第四十九条第一項第四号に該当する場合を除く。）",
  term "第四十七条第二項に規定する外国銀行支店に係る銀行業の廃止（第四十九条第一項第四号に該当する場合を除く。）"
    context "株主総会の決議 ｜ 第四十七条第二項に規定する外国銀行支店に係る銀行業の廃止（第四十九条第一項第四号に該当する場合を除く。）" en "abolition of the banking business pertaining to a branch of a foreign bank prescribed in Article 47(2) (excluding cases falling under Article 49(1)(iv))"]
def «第九条_第三十七条第一項第一号_外国銀行支店に係る銀行業の廃止» (w : «第九条の第三十七条の事実»)
    («外国銀行» : Ref «民法».«人») («事項» : Ref «第三十七条の事項») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  w.«第九条_外国銀行支店に係る銀行業の廃止である» «事項» «外国銀行» = true ∧
  ¬ (∃ e ∈ w.«外国銀行に生じた事由» «外国銀行», «第四十九条第一項第四号該当» w.«to第四十九条の事実» e)

instance (w : «第九条の第三十七条の事実») (f : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第九条_第三十七条第一項第一号_外国銀行支店に係る銀行業の廃止» w f x) := by
  unfold «第九条_第三十七条第一項第一号_外国銀行支店に係る銀行業の廃止»; infer_instance

/-- 表（第三十七条第一項）: 外国銀行支店に係る銀行業の廃止は、内閣総理大臣の認可を受けなければ、その効力を生じない
（同項第二号・第三号は外国銀行支店に適用されない。）。認可を受けていないので効力を生じない。 -/
@[provision "9/1", applies "356AC0000000059:37/1"
    reading "銀行業の廃止に係る定款の変更についての株主総会の決議"
      "第四十七条第二項に規定する外国銀行支店に係る銀行業の廃止（第四十九条第一項第四号に該当する場合を除く。）",
  term "次に掲げる事項は、内閣総理大臣の認可を受けなければ、その効力を生じない" en "the following matters do not take effect unless the authorization of the Prime Minister is obtained"]
def «第九条_第三十七条第一項_効力を生じない» (w : «第九条の第三十七条の事実») («外国銀行» : Ref «民法».«人»)
    («事項» : Ref «第三十七条の事項») : Prop :=
  «第九条_第三十七条第一項第一号_外国銀行支店に係る銀行業の廃止» w «外国銀行» «事項» ∧
    w.«第三十七条_内閣総理大臣の認可を受けた» «事項» = false

instance (w : «第九条の第三十七条の事実») (f : Ref «民法».«人») (x : Ref «第三十七条の事項») :
    Decidable («第九条_第三十七条第一項_効力を生じない» w f x) := by
  unfold «第九条_第三十七条第一項_効力を生じない»; infer_instance

/-! ## 第四十五条 -/

/-- 表（第四十五条）: 外国銀行支店の清算に関する事実（清算の事実は清算をする外国銀行支店について問う。）。 -/
@[provision "9/1", situation]
structure «第九条の第四十五条の事実» extends «第四十七条の外国銀行の事実», «第四十五条の事実»

/-- 表（第四十五条第三項）: 「清算外国銀行支店」とは、清算する外国銀行支店をいう（当該外国銀行の外国銀行支店が
清算をしている。）。 -/
@[provision "9/1", applies "356AC0000000059:45/3"
    reading "清算銀行の" "清算する外国銀行支店（以下この項、第五項、第七項及び第八項において「清算外国銀行支店」という。）の"
    reading "清算銀行に" "清算外国銀行支店に",
  term "清算する外国銀行支店（以下この項、第五項、第七項及び第八項において「清算外国銀行支店」という"
    context "裁判所は、清算する外国銀行支店（以下この項、第五項、第七項及び第八項において「清算外国銀行支店」という。）の清算事務" en "branch of a foreign bank in liquidation (referred to in this paragraph and paragraphs (5), (7) and (8) as a liquidating branch)"]
def «第九条_清算外国銀行支店» (w : «第九条の第四十五条の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  w.«清算をしている» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») = true

instance (w : «第九条の第四十五条の事実») (f : Ref «民法».«人») : Decidable («第九条_清算外国銀行支店» w f) := by
  unfold «第九条_清算外国銀行支店»; infer_instance

/-- 表（第四十五条第二項）: 外国銀行支店の清算の監督は、第四十七条第一項に規定する主たる外国銀行支店の所在地を管轄
する地方裁判所の管轄に属する（裁判所の管轄の問いは、主たる外国銀行支店の所在地について問う。）。 -/
@[provision "9/1", applies "356AC0000000059:45/2"
    reading "銀行の本店" "第四十七条第一項に規定する主たる外国銀行支店",
  term "銀行の清算の監督は、第四十七条第一項に規定する主たる外国銀行支店の所在地を管轄する地方裁判所の管轄に属する" en "supervision of the liquidation of the bank is under the jurisdiction of the district court having jurisdiction over the location of the principal branch of a foreign bank prescribed in Article 47(1)"]
def «第九条_第四十五条第二項_管轄裁判所である» (w : «第九条の第四十五条の事実») («外国銀行» : Ref «民法».«人») :
    Prop :=
  «第九条_清算外国銀行支店» w «外国銀行» ∧
  («第四十七条_主たる外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»).isSome ∧
  w.«地方裁判所である» (w.«清算の監督をする裁判所» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)) =
    true ∧
  w.«銀行の本店の所在地を管轄する»
    (w.«清算の監督をする裁判所» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»))
    («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») = true

instance (w : «第九条の第四十五条の事実») (f : Ref «民法».«人») :
    Decidable («第九条_第四十五条第二項_管轄裁判所である» w f) := by
  unfold «第九条_第四十五条第二項_管轄裁判所である»; infer_instance

/-- 表（第四十五条第三項）: 裁判所は、清算外国銀行支店の清算事務及び財産の状況を検査するとともに、当該清算外国銀行
支店に対し、財産の供託を命じ、その他清算の監督に必要な命令をすることができ、特別検査人を選任することができる。 -/
@[provision "9/1", applies "356AC0000000059:45/3"
    reading "清算銀行の" "清算する外国銀行支店（以下この項、第五項、第七項及び第八項において「清算外国銀行支店」という。）の"
    reading "清算銀行に" "清算外国銀行支店に",
  term "裁判所は、清算する外国銀行支店（以下この項、第五項、第七項及び第八項において「清算外国銀行支店」という。）の清算事務及び財産の状況を検査するとともに、当該清算外国銀行支店に対し、財産の供託を命じ、その他清算の監督に必要な命令をすることができる。この場合においては、当該検査をさせるため、特別検査人を選任することができる" en "the court may inspect the liquidation affairs and state of property of the liquidating branch, order it to deposit property or issue other orders necessary for supervising the liquidation, and may appoint a special inspector to conduct the inspection"]
def «第九条_第四十五条第三項_裁判所がすることができる» (w : «第九条の第四十五条の事実») («外国銀行» : Ref «民法».«人»)
    (j : Ref «清算の監督に係る裁判») : Prop :=
  «第九条_第四十五条第二項_管轄裁判所である» w «外国銀行» ∧
  (w.«裁判の種類» j = .«清算事務及び財産の状況の検査» ∨ «第三項前段の命令» w.«to第四十五条の事実» j ∨
    «第三項後段の特別検査人の選任» w.«to第四十五条の事実» j)

instance (w : «第九条の第四十五条の事実») (f : Ref «民法».«人») (j : Ref «清算の監督に係る裁判») :
    Decidable («第九条_第四十五条第三項_裁判所がすることができる» w f j) := by
  unfold «第九条_第四十五条第三項_裁判所がすることができる»; infer_instance

/-- 表（第四十五条第五項）: 裁判所は、特別検査人を選任した場合には、清算外国銀行支店が当該特別検査人に対して支払う
報酬の額を定めることができる。 -/
@[provision "9/1", applies "356AC0000000059:45/5" reading "清算銀行" "清算外国銀行支店",
  term "裁判所は、第三項後段の規定により特別検査人を選任した場合には、清算外国銀行支店が当該特別検査人に対して支払う報酬の額を定めることができる" en "when the court has appointed a special inspector under the second sentence of paragraph (3), it may fix the amount of remuneration the liquidating branch pays to the special inspector"]
def «第九条_第四十五条第五項_報酬の額を定めることができる» (w : «第九条の第四十五条の事実»)
    («外国銀行» «特別検査人» : Ref «民法».«人») : Prop :=
  «第九条_第四十五条第二項_管轄裁判所である» w «外国銀行» ∧
  «特別検査人を選任した» w.«to第四十五条の事実» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
    «特別検査人»

instance (w : «第九条の第四十五条の事実») (f s : Ref «民法».«人») :
    Decidable («第九条_第四十五条第五項_報酬の額を定めることができる» w f s) := by
  unfold «第九条_第四十五条第五項_報酬の額を定めることができる»; infer_instance

/-- 表（第四十五条第七項第一号）: 解散の事由及びその年月日（会社法第四百七十五条第二号又は第三号の場合の別はない。）。
清算外国銀行支店の清算人がこれを届け出た。 -/
@[provision "9/1", applies "356AC0000000059:45/7/1"
    reading "解散の事由（会社法第四百七十五条第二号又は第三号（清算の開始原因）に掲げる場合に該当することとなつた清算銀行にあつては、その旨）"
      "解散の事由",
  term "解散の事由及びその年月日" en "the cause of dissolution and its date"]
def «第九条_第四十五条第七項第一号の事項を届け出た» (w : «第九条の第四十五条の事実») («外国銀行» «清算人» : Ref «民法».«人») :
    Prop :=
  w.«解散の事由を届け出た» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «清算人» = true ∧
  w.«解散の年月日を届け出た» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «清算人» = true

instance (w : «第九条の第四十五条の事実») (f r : Ref «民法».«人») :
    Decidable («第九条_第四十五条第七項第一号の事項を届け出た» w f r) := by
  unfold «第九条_第四十五条第七項第一号の事項を届け出た»; infer_instance

/-- 表（第四十五条第七項）: 清算外国銀行支店の清算人は、その就任の日から二週間以内に、次に掲げる事項を裁判所に
届け出なければならない（清算人の各人が、清算の監督をする裁判所に対して負う。）。 -/
@[provision "9/1", applies "356AC0000000059:45/7" reading "清算銀行の" "清算外国銀行支店の",
  term "清算外国銀行支店の清算人は、その就任の日から二週間以内に、次に掲げる事項を裁判所に届け出なければならない" en "the liquidator of the liquidating branch must notify the court of the following matters within two weeks from the date of assuming office"]
def «第九条_第四十五条第七項_清算人の就任の届出義務» (w : «第九条の第四十五条の事実»)
    («外国銀行» «清算人» : Ref «民法».«人») : Option (Duty «民法».«人» «銀行法».«裁判所») :=
  if «第九条_清算外国銀行支店» w «外国銀行» ∧
      «清算人» ∈ w.«清算人» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») then
    some { obligor := .person «清算人»
           owedTo := .organ (w.«清算の監督をする裁判所» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»))
           deadline := .between
             (w.«就任の日» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «清算人»)
             («民法».«期間の末日»
              { «期間» := .weeks 2,
                 «期間の初日» := w.«就任の日» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «清算人»,
                 «午前零時から始まる» := false }) }
  else none

/-- 表（第四十五条第七項）: 届出義務を満たす（清算人の各人が、二週間以内に、第一号（読替え後）及び第二号の事項を
届け出た。）。 -/
@[provision "9/1", applies "356AC0000000059:45/7"
    reading "清算銀行の" "清算外国銀行支店の"]
def «第九条_第四十五条第七項_清算人の就任の届出義務を満たす» (w : «第九条の第四十五条の事実»)
    («外国銀行» : Ref «民法».«人») : Prop :=
  ∀ r ∈ w.«清算人» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»),
    ∀ d ∈ («第九条_第四十五条第七項_清算人の就任の届出義務» w «外国銀行» r).toList,
      (∃ f ∈ (w.«裁判所に届け出た日» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») r).toList,
        d.deadline.metBy f false = true) ∧
      «第九条_第四十五条第七項第一号の事項を届け出た» w «外国銀行» r ∧
      «第四十五条第七項第二号の事項を届け出た» w.«to第四十五条の事実»
        («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») r

instance (w : «第九条の第四十五条の事実») (f : Ref «民法».«人») :
    Decidable («第九条_第四十五条第七項_清算人の就任の届出義務を満たす» w f) := by
  unfold «第九条_第四十五条第七項_清算人の就任の届出義務を満たす»; infer_instance


/-- 表（第四十五条第八項）: 第八項の判断に必要な事実（清算の事実と、第五十一条第三項による会社法の準用の事実）。 -/
@[provision "9/1", situation]
structure «第九条の第四十五条第八項の事実» extends «第九条の第四十五条の事実», «第五十一条の事実»

/-- 表（第四十五条第八項）: 第五十一条第三項において準用する会社法第四百九十二条第三項の規定により財産目録等に
ついて承認を受けた日。法第五十一条第三項により同条（第四百九十二条）が外国銀行支店の清算について準用される
場合に限り、財産目録等の承認を受けた日（会社法は未符号化。この文言により問う。）とする。 -/
@[provision "9/1", applies "356AC0000000059:45/8"
    reading "清算銀行" "清算外国銀行支店"
    reading "会社法第四百九十二条第三項" "第五十一条第三項において準用する会社法第四百九十二条第三項",
  term "第五十一条第三項において準用する会社法第四百九十二条第三項（財産目録等の作成等）の規定により同項に規定する財産目録等について株主総会の承認を受け" en "has obtained the approval of the shareholders meeting for the inventory of property etc. under Article 492(3) of the Companies Act as applied mutatis mutandis by Article 51(3)"]
def «第九条_第五十一条第三項において準用する会社法第四百九十二条第三項の承認» («判断の日» : Date)
    (w : «第九条の第四十五条第八項の事実») («外国銀行» : Ref «民法».«人») (s : Ref «財産目録等») : Option Date :=
  if «第五十一条第三項_会社法の規定を準用する» «判断の日» w.«to第五十一条の事実» «外国銀行» .«第四百九十二条» then
    w.«会社法第四百九十二条第三項の株主総会の承認を受けた日» s
  else none

/-- 表（第四十五条第八項）: 清算外国銀行支店の清算人は、第五十一条第三項において準用する会社法第四百九十二条第三項
の規定により財産目録等について承認を受けた場合には、遅滞なく、当該財産目録等を裁判所に提出しなければならない
（清算人の各人が、清算の監督をする裁判所に対して負う。）。 -/
@[provision "9/1", applies "356AC0000000059:45/8"
    reading "清算銀行" "清算外国銀行支店"
    reading "会社法第四百九十二条第三項" "第五十一条第三項において準用する会社法第四百九十二条第三項",
  term "清算外国銀行支店の清算人は、第五十一条第三項において準用する会社法第四百九十二条第三項（財産目録等の作成等）の規定により同項に規定する財産目録等について株主総会の承認を受けた場合には、遅滞なく、当該財産目録等（当該財産目録等が電磁的記録をもつて作成されている場合にあつては、当該電磁的記録に記録された事項を記載した書面）を裁判所に提出しなければならない" en "when the liquidator of the liquidating branch has obtained approval of the inventory of property etc., it must submit it (or a document stating the matters recorded in it, if electronic) to the court without delay"]
def «第九条_第四十五条第八項_財産目録等の提出義務» («判断の日» : Date) (w : «第九条の第四十五条第八項の事実»)
    («外国銀行» «清算人» : Ref «民法».«人») (s : Ref «財産目録等») : Option (Duty «民法».«人» «銀行法».«裁判所») :=
  if «第九条_清算外国銀行支店» w.«to第九条の第四十五条の事実» «外国銀行» ∧
      «清算人» ∈ w.«清算人» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») ∧
      s ∈ w.«清算銀行の財産目録等» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») then
    («第九条_第五十一条第三項において準用する会社法第四百九十二条第三項の承認» «判断の日» w «外国銀行» s).map fun _ =>
      { obligor := .person «清算人»
        owedTo := .organ (w.«清算の監督をする裁判所» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»))
        deadline := .withoutDelay }
  else none

/-- 表（第四十五条第八項）: 提出義務を満たす（承認を受けた財産目録等のすべてについて、遅滞なく、所定の財産目録等
又は書面を提出した。）。 -/
@[provision "9/1", applies "356AC0000000059:45/8"
    reading "清算銀行" "清算外国銀行支店"
    reading "会社法第四百九十二条第三項" "第五十一条第三項において準用する会社法第四百九十二条第三項"]
def «第九条_第四十五条第八項_財産目録等の提出義務を満たす» («判断の日» : Date) (w : «第九条の第四十五条第八項の事実»)
    («外国銀行» : Ref «民法».«人») : Prop :=
  ∀ r ∈ w.«清算人» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»),
    ∀ s ∈ w.«清算銀行の財産目録等» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»),
      ∀ d ∈ («第九条_第四十五条第八項_財産目録等の提出義務» «判断の日» w «外国銀行» r s).toList,
        (∃ f ∈ (w.«提出の日» s).toList, d.deadline.metBy f (w.«遅滞なく提出した» s) = true) ∧
        w.«所定の財産目録等又は書面を提出した» s = true

instance («判断の日» : Date) (w : «第九条の第四十五条第八項の事実») (f : Ref «民法».«人») :
    Decidable («第九条_第四十五条第八項_財産目録等の提出義務を満たす» «判断の日» w f) := by
  unfold «第九条_第四十五条第八項_財産目録等の提出義務を満たす»; infer_instance

/-! ## 第五十二条の二 -/

/-- 表（第五十二条の二第三項）: 外国銀行支店による外国銀行代理業務に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の第五十二条の二の事実» extends «第四十七条の外国銀行の事実», «第五十二条の二の外国銀行代理業務の事実»

/-- 表（第五十二条の二第三項）: 当該外国銀行支店に係る外国銀行を子会社とする銀行の子会社である外国銀行その他の
内閣府令で定める外国銀行。法第五十二条の二第三項と同じく、子会社である外国銀行は例示であり、範囲は内閣府令に
委任されている（委任事項。外国銀行支店について内閣府令で定める外国銀行に該当するかを問う。）。 -/
@[provision "9/1", applies "356AC0000000059:52_2/3"
    reading "当該銀行の" "当該外国銀行支店に係る外国銀行を子会社とする銀行の",
  term "当該外国銀行支店に係る外国銀行を子会社とする銀行の子会社である外国銀行その他の内閣府令で定める外国銀行" en "a foreign bank that is a subsidiary of a bank having the foreign bank pertaining to the branch as its subsidiary, and other foreign banks specified by Cabinet Office Ordinance" status "delegated"]
def «第九条_第五十二条の二第三項の内閣府令で定める外国銀行» (w : «第九条の第五十二条の二の事実»)
    («外国銀行» «所属外国銀行» : Ref «民法».«人») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  «第五十二条の二第三項の内閣府令で定める外国銀行» w.«to第五十二条の二の外国銀行代理業務の事実»
    («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») «所属外国銀行»

instance (w : «第九条の第五十二条の二の事実») (f c : Ref «民法».«人») :
    Decidable («第九条_第五十二条の二第三項の内閣府令で定める外国銀行» w f c) := by
  unfold «第九条_第五十二条の二第三項の内閣府令で定める外国銀行»; infer_instance

/-- 表（第五十二条の二第三項）: 外国銀行支店が、当該外国銀行支店に係る外国銀行を子会社とする銀行の子会社である外国銀行
その他の内閣府令で定める外国銀行を所属外国銀行として外国銀行代理業務を営もうとするときは、所属外国銀行ごとに、
あらかじめ、内閣総理大臣に届け出なければならない（外国銀行支店が、届出の受理の権限を行う行政機関に対して負う。）。 -/
@[provision "9/1", applies "356AC0000000059:52_2/3"
    reading "当該銀行の" "当該外国銀行支店に係る外国銀行を子会社とする銀行の",
  term "この場合において、当該銀行は、当該外国銀行代理業務に係る所属外国銀行ごとに、内閣府令で定めるところにより、あらかじめ、内閣総理大臣に届け出なければならない" en "in this case, the bank must notify the Prime Minister in advance, for each principal foreign bank of the foreign bank agency services, as provided by Cabinet Office Ordinance"]
def «第九条_第五十二条の二第三項の届出義務» (w : «第九条の第五十二条の二の事実») («外国銀行» : Ref «民法».«人»)
    (u : Ref «銀行法».«業務») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
      «第五十二条の二_銀行が外国銀行代理業務を営もうとする» w.«to第五十二条の二の外国銀行代理業務の事実»
        («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») u ∧
      «第五十二条の二の所属外国銀行» w.«to第十条の事実» u (w.«代理又は媒介に係る業務を営む者» u) ∧
      «第九条_第五十二条の二第三項の内閣府令で定める外国銀行» w «外国銀行» (w.«代理又は媒介に係る業務を営む者» u) then
    some { obligor := .person («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の二第三項の届出の受理の権限»
             («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»))
           deadline := .inAdvanceOf (w.«外国銀行代理業務を営もうとする日» u) }
  else none

/-- 表（第五十二条の二第三項）: 届出義務が果たされた（内閣府令で定めるところにより、あらかじめ届け出た。）。 -/
@[provision "9/1", applies "356AC0000000059:52_2/3"
    reading "当該銀行の" "当該外国銀行支店に係る外国銀行を子会社とする銀行の",
  term "内閣府令で定めるところにより、あらかじめ、内閣総理大臣に届け出" en "has notified the Prime Minister in advance as provided by Cabinet Office Ordinance"]
def «第九条_第五十二条の二第三項の届出義務を履行した» (w : «第九条の第五十二条の二の事実»)
    («外国銀行» : Ref «民法».«人») (u : Ref «銀行法».«業務») : Prop :=
  ∀ d ∈ («第九条_第五十二条の二第三項の届出義務» w «外国銀行» u).toList,
    «第五十二条の二第三項の内閣府令で定めるところによる届出» w.«to第五十二条の二の外国銀行代理業務の事実»
      («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») (w.«代理又は媒介に係る業務を営む者» u) ∧
    ∃ f ∈ (w.«第五十二条の二第三項の届出をした日» («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)
        (w.«代理又は媒介に係る業務を営む者» u)).toList,
      d.deadline.metBy f false = true

instance (w : «第九条の第五十二条の二の事実») (f : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第九条_第五十二条の二第三項の届出義務を履行した» w f u) := by
  unfold «第九条_第五十二条の二第三項の届出義務を履行した»; infer_instance

/-! ## 第五十七条の三 -/

/-- 表（第五十七条の三）: 公告が銀行法第十六条第一項又は第二十条第四項の規定によるものである。 -/
@[provision "9/1",
  term "銀行法第十六条第一項及び第二十条第四項の規定" en "the provisions of Article 16(1) and Article 20(4) of the Banking Act"]
def «第九条_第十六条第一項又は第二十条第四項の規定による公告» (k : «第五十七条の二の公告の根拠の別») : Prop :=
  match k with
  | .«第十六条第一項の規定による公告» _ _ => True
  | .«第二十条第四項の規定による公告» _ => True
  | _ => False

instance (k : «第五十七条の二の公告の根拠の別») :
    Decidable («第九条_第十六条第一項又は第二十条第四項の規定による公告» k) := by
  unfold «第九条_第十六条第一項又は第二十条第四項の規定による公告»; split <;> infer_instance

/-- 表（第五十七条の三）: 外国銀行支店に対する第四十九条の二第二項において準用する会社法第九百四十一条（電子公告
調査）の規定の適用については、同条中「第四百四十条第一項の規定」とあるのは「第四百四十条第一項の規定並びに銀行法
第十六条第一項及び第二十条第四項の規定」とする（読替えにより除かれる公告の範囲が変わるので、法第五十七条の三の
定義によらず、読み替えた文言で書く。）。外国銀行支店は、電子公告により公告（これらの規定によるものを除く。）を
しようとするときは、公告期間中、調査機関に対し、電子公告調査を求めなければならない（求める調査機関は定まつて
いないので、特定の者に対して負う義務ではない。）。 -/
@[provision "9/1", applies "356AC0000000059:57_3"
    reading "会社法第九百四十一条" "第四十九条の二第二項において準用する会社法第九百四十一条"
    reading "第四百四十条第一項の規定並びに銀行法第十六条第一項、第二十条第四項及び第五十二条の二十八第三項の規定"
      "銀行法第十六条第一項及び第二十条第四項の規定",
  term "銀行又は銀行持株会社に対する第四十九条の二第二項において準用する会社法第九百四十一条（電子公告調査）の規定の適用については、同条中「第四百四十条第一項の規定」とあるのは、「銀行法第十六条第一項及び第二十条第四項の規定」とする" en "in applying Article 941 (investigation of electronic public notice) of the Companies Act as applied by Article 49-2(2) to a bank or bank holding company, the provisions of Article 440(1) in that Article are read as the provisions of Article 16(1) and Article 20(4) of the Banking Act"]
def «第九条_第五十七条の三_電子公告調査を求める義務» (w : «第四十九条の二の事実») («外国銀行» : Ref «民法».«人»)
    («公告» : Ref «第五十七条の二の公告») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第四十九条の二_外国銀行支店が電子公告により公告をする場合» w «外国銀行» «公告» ∧
      ¬ «第九条_第十六条第一項又は第二十条第四項の規定による公告» (w.«第五十七条の二_公告の根拠» «公告») then
    some { obligor := .person («第四十七条第二項_一の銀行とみなされる外国銀行支店»
              w.«to第四十七条の外国銀行の事実» «外国銀行»),
           owedTo := .none, deadline := .continuing }
  else none

/-- 表（第五十七条の三）: 義務が生ずるときは、いずれかの調査機関に電子公告調査を求めている。 -/
@[provision "9/1", applies "356AC0000000059:57_3"
    reading "会社法第九百四十一条" "第四十九条の二第二項において準用する会社法第九百四十一条"
    reading "第四百四十条第一項の規定並びに銀行法第十六条第一項、第二十条第四項及び第五十二条の二十八第三項の規定"
      "銀行法第十六条第一項及び第二十条第四項の規定",
  term "第四十九条の二第二項において準用する会社法第九百四十一条（電子公告調査）の規定" en "the provisions of Article 941 (investigation of electronic public notice) of the Companies Act as applied by Article 49-2(2) (complied with)"]
def «第九条_第五十七条の三_電子公告調査を求める義務を履行している» (w : «第四十九条の二の事実»)
    («外国銀行» : Ref «民法».«人») («公告» : Ref «第五十七条の二の公告») : Prop :=
  ∀ _d ∈ («第九条_第五十七条の三_電子公告調査を求める義務» w «外国銀行» «公告»).toList,
    (w.«第四十九条の二_電子公告調査を求めた調査機関» «公告»).isEmpty = false

instance (w : «第四十九条の二の事実») (f : Ref «民法».«人») (a : Ref «第五十七条の二の公告») :
    Decidable («第九条_第五十七条の三_電子公告調査を求める義務を履行している» w f a) := by
  unfold «第九条_第五十七条の三_電子公告調査を求める義務を履行している»; infer_instance

/-! ## 附則第十九条・第二十条 -/

/-- 表（附則第二十条）: 外国銀行支店の清算手続、破産手続、和議手続、整理手続又は更生手続（以下「清算手続等」）の
一。 -/
@[provision "9/1", term "附則第二十条" en "Supplementary Provisions Article 20 (the liquidation or other proceedings it concerns)", entity]
structure «第九条_清算手続等» where
  deriving Repr, DecidableEq

/-- 表（附則第十九条・第二十条）: 外国銀行支店が法第五十一条第一項各号のいずれかに該当することとなつた日と、
清算手続等の開始に関する事実。 -/
@[provision "9/1", situation]
structure «第九条の附則の事実» extends «第五十一条の事実» where
  /-- その外国銀行支店が法第五十一条第一項各号のいずれかに該当することとなつた日（該当する場合に限つて問う。）。 -/
  «第九条_第五十一条第一項各号のいずれかに該当することとなつた日» : («外国銀行支店» : Ref «民法».«人») → Date
  /-- その清算手続等をする外国銀行支店（外国銀行支店であつたものを含む。）。 -/
  «第九条_清算手続等をする外国銀行支店» : Ref «第九条_清算手続等» → Ref «民法».«人»
  /-- 清算手続、破産手続、和議手続、整理手続又は更生手続が開始された日。 -/
  «第九条_清算手続等が開始された日» : Ref «第九条_清算手続等» → Date
attribute [provision "9/1", term "同条第一項各号のいずれかに該当する" en "falls under any of the items of paragraph (1) of that Article (the date it did)"] «銀行法施行令».«第九条の附則の事実».«第九条_第五十一条第一項各号のいずれかに該当することとなつた日»
attribute [provision "9/1", term "附則第二十条 ｜ 解散した ｜ 第五十一条第一項各号のいずれかに該当する" en "Supplementary Provisions Article 20 as read (the branch of a foreign bank whose proceedings these are)"] «銀行法施行令».«第九条の附則の事実».«第九条_清算手続等をする外国銀行支店»
attribute [provision "9/1", term "附則第二十条" en "Supplementary Provisions Article 20 (the date the proceedings commenced)"] «銀行法施行令».«第九条の附則の事実».«第九条_清算手続等が開始された日»

/-- 表（附則第十九条・第二十条）: 外国銀行支店が法第五十一条第一項各号のいずれかに該当する
（`«第五十一条第一項_清算をする場合»`）。 -/
@[provision "9/1",
  term "第五十一条第一項各号のいずれかに該当する" en "falls under any of the items of Article 51(1)"]
def «第九条_第五十一条第一項各号のいずれかに該当する» («判断の日» : Date) (w : «第九条の附則の事実»)
    («外国銀行» : Ref «民法».«人») : Prop :=
  «第五十一条第一項_清算をする場合» «判断の日» w.«to第五十一条の事実» «外国銀行»

instance («判断の日» : Date) (w : «第九条の附則の事実») (f : Ref «民法».«人») :
    Decidable («第九条_第五十一条第一項各号のいずれかに該当する» «判断の日» w f) := by
  unfold «第九条_第五十一条第一項各号のいずれかに該当する»; infer_instance

/-- 表（附則第十九条）: 新法第四十五条及び第五十一条第二項の規定は、施行日以後に外国銀行支店が同条第一項各号の
いずれかに該当する場合について適用する（施行日前に開始された清算に係る監督等は、なお従前の例による。）。 -/
@[provision "9/1", applies "356AC0000000059:附則19"
    reading "第四十四条及び第四十五条" "第四十五条及び第五十一条第二項"
    reading "解散した" "同条第一項各号のいずれかに該当する",
  term "附則第十九条" en "Supplementary Provisions Article 19 (as read)"]
def «第九条_附則第十九条_新法の規定を適用する» («判断の日» : Date) (w : «第九条の附則の事実»)
    («外国銀行» : Ref «民法».«人») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  «第九条_第五十一条第一項各号のいずれかに該当する» «判断の日» w «外国銀行» ∧
  (⟨1982, 4, 1⟩ : Date) ≤ w.«第九条_第五十一条第一項各号のいずれかに該当することとなつた日»
    («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)

instance («判断の日» : Date) (w : «第九条の附則の事実») (f : Ref «民法».«人») :
    Decidable («第九条_附則第十九条_新法の規定を適用する» «判断の日» w f) := by
  unfold «第九条_附則第十九条_新法の規定を適用する»; infer_instance

/-- 表（附則第二十条）: 新法第四十六条の規定は、施行日以後に開始される外国銀行支店（第五十一条第一項各号のいずれか
に該当する場合における当該外国銀行支店であつたものを含む。）の清算手続等について適用する。 -/
@[provision "9/1", applies "356AC0000000059:附則20" reading "解散した" "第五十一条第一項各号のいずれかに該当する",
  term "附則第二十条 ｜ 解散した ｜ 第五十一条第一項各号のいずれかに該当する" en "Supplementary Provisions Article 20: \"dissolved\" is read as \"falls under any of the items of Article 51(1)\""]
def «第九条_附則第二十条_新法第四十六条を適用する» («判断の日» : Date) (w : «第九条の附則の事実»)
    («外国銀行» : Ref «民法».«人») (h : Ref «第九条_清算手続等») : Prop :=
  («第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∨
    «第九条_第五十一条第一項各号のいずれかに該当する» «判断の日» w «外国銀行») ∧
  w.«第九条_清算手続等をする外国銀行支店» h = «第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  (⟨1982, 4, 1⟩ : Date) ≤ w.«第九条_清算手続等が開始された日» h

instance («判断の日» : Date) (w : «第九条の附則の事実») (f : Ref «民法».«人») (h : Ref «第九条_清算手続等») :
    Decidable («第九条_附則第二十条_新法第四十六条を適用する» «判断の日» w f h) := by
  unfold «第九条_附則第二十条_新法第四十六条を適用する»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 外国銀行支店に第五条第二項第二号の規定を適用する場合においては、同号中「本店」とあるのは、「法第四十七条
第一項に規定する主たる外国銀行支店」とする（読み替えた規定は、この読替えを `applies` の `reading` とする定義で
符号化する。）。 -/
@[provision "9/2", term "外国銀行支店に第五条第二項第二号の規定を適用する場合においては、同号中「本店」とあるのは、「法第四十七条第一項に規定する主たる外国銀行支店」とする。"
    en "In applying Article 5(2)(ii) to a branch of a foreign bank, the head office in that item is read as the principal branch of a foreign bank prescribed in Article 47(1) of the Act.", entity]
structure «第九条第二項の読替え» where
  deriving Repr, DecidableEq

/-- 第二項: 外国銀行支店の営業所の休日に関する事実（第五条の事実と第四十七条の事実）。 -/
@[provision "9/2", situation]
structure «第九条第二項の事実» extends «第四十七条の外国銀行の事実», «第五条の営業所の休日の事実»

/-- 第二項: 外国銀行支店に第五条第二項第二号の規定を適用する場合においては、同号中「本店」とあるのは「法第四十七条
第一項に規定する主たる外国銀行支店」とする。営業所が、主たる外国銀行支店その他の内閣府令で定める営業所である。 -/
@[provision "9/2", applies "5/2/2" reading "本店" "法第四十七条第一項に規定する主たる外国銀行支店",
  term "法第四十七条第一項に規定する主たる外国銀行支店その他の内閣府令で定める営業所" en "the principal branch of a foreign bank prescribed in Article 47(1) of the Act and other business offices specified by Cabinet Office Ordinance"]
def «第九条第二項_主たる外国銀行支店その他の内閣府令で定める営業所» (w : «第九条第二項の事実»)
    («外国銀行» : Ref «民法».«人») («営業所» : Ref «商法».«営業所») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  («第四十七条_主たる外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行» = some «営業所» ∨
    «第五条第二項第二号_内閣府令で定める営業所» w.«to第五条の営業所の休日の事実» «営業所»)

instance (w : «第九条第二項の事実») (f : Ref «民法».«人») (o : Ref «商法».«営業所») :
    Decidable («第九条第二項_主たる外国銀行支店その他の内閣府令で定める営業所» w f o) := by
  unfold «第九条第二項_主たる外国銀行支店その他の内閣府令で定める営業所»; infer_instance

/-- 第二項: 外国銀行支店の主たる外国銀行支店その他の内閣府令で定める営業所につき、当該営業所の休日としても業務の
健全かつ適切な運営を妨げるおそれがないものとして金融庁長官が承認した日。 -/
@[provision "9/2", applies "5/2/2" reading "本店" "法第四十七条第一項に規定する主たる外国銀行支店",
  term "銀行の法第四十七条第一項に規定する主たる外国銀行支店その他の内閣府令で定める営業所につき、当該営業所の休日としても当該銀行の業務の健全かつ適切な運営を妨げるおそれがないものとして金融庁長官が承認した日" en "a day approved by the FSA Commissioner, for the bank's principal branch of a foreign bank prescribed in Article 47(1) of the Act or other office specified by Cabinet Office Ordinance, as not likely to hinder the sound and appropriate management of the bank's business even if made a holiday of that office"]
def «第九条第二項_承認した日» (w : «第九条第二項の事実») («外国銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») (d : Date) : Prop :=
  «第九条第二項_主たる外国銀行支店その他の内閣府令で定める営業所» w «外国銀行» «営業所» ∧
    d ∈ w.«第五条_金融庁長官が営業所の休日として承認した日» «営業所»

instance (w : «第九条第二項の事実») (f : Ref «民法».«人») (o : Ref «商法».«営業所») (d : Date) :
    Decidable («第九条第二項_承認した日» w f o d) := by
  unfold «第九条第二項_承認した日»; infer_instance

/-- 第二項（第五条第二項第三号の「前号に規定する営業所」）: 外国銀行支店がその営業所（主たる外国銀行支店その他の
内閣府令で定める営業所を除く。）の休日として金融庁長官に届出をした日。 -/
@[provision "9/2", applies "5/2/3",
  term "銀行がその営業所（前号に規定する営業所を除く。）の休日として金融庁長官に届出をした日" en "a day the bank has notified to the FSA Commissioner as a holiday of its business office (excluding the offices prescribed in the preceding item)"]
def «第九条第二項_届出をした日» (w : «第九条第二項の事実») («外国銀行» : Ref «民法».«人»)
    («営業所» : Ref «商法».«営業所») (d : Date) : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  ¬ «第九条第二項_主たる外国銀行支店その他の内閣府令で定める営業所» w «外国銀行» «営業所» ∧
    d ∈ w.«第五条_営業所の休日として金融庁長官に届出をした日» «営業所»

instance (w : «第九条第二項の事実») (f : Ref «民法».«人») (o : Ref «商法».«営業所») (d : Date) :
    Decidable («第九条第二項_届出をした日» w f o d) := by
  unfold «第九条第二項_届出をした日»; infer_instance

end «銀行法施行令»
