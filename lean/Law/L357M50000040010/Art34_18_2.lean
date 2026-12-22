import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art52_23
import Law.L357M50000040010.Art13_2_5
import Law.L357M50000040010.Art17_3
import Law.L357M50000040010.Art17_4_3

/-! # 銀行法施行規則 第三十四条の十八の二（一定の銀行業高度化等会社）

法第五十二条の二十三第三項、第十二項及び第十五項に規定する「内閣府令で定める会社」（銀行持株会社の子会社対象会社の
うち同条第一項第十四号に掲げる会社（銀行業高度化等会社）で、基準議決権数によらず子会社とすることについて認可を
要するもの）を定める。第一号〜第九号に掲げる業務を専ら営む会社（外国の会社を除く。）又は障害者雇用促進法第四十四条
第一項、第四十五条第一項若しくは第四十五条の二第一項の認定に係る子会社、関係会社若しくは関係子会社である。

* 本条は法第五十二条の二十三の `«第五十二条の二十三_基準議決権数で判断する第十四号に掲げる会社»`（第三項・第十五項の
  「第一項第十四号に掲げる会社（内閣府令で定める会社を除く。）」）に答える（`defines`。第十七条の四の三が法第十六条の二の
  第十五号について答えるのと同じ方法。）。参照符号化は法第十六条の二の `«会社の事実»` の入力に答えていたが、その入力は
  移行後の法第十六条の二にない。第十二項の内閣府令で定める会社は、法第五十二条の二十三が法第十六条の二第十三項の定義を
  読んでおり、それには第十七条の四の三が答えている。

関係による符号化（`Horei.Relation`）:

* 本条は銀行についての第十七条の四の三と同じ九号を、「当該銀行」を「当該銀行持株会社の子会社である銀行」として定める。
  状況 `«第三十四条の十八の二の事実»` は第十七条の四の三の `«第十七条の四の三の事実»` を拡張し、同条の事実（会社が営む
  業務、成年後見に係る事務の主体、関し必要となる対象である業務、障害者雇用促進法の認定、成年後見人等）をそのまま
  用いる。規定は状況、当該銀行持株会社、当該会社と業務（`Ref «銀行法».«業務»`）を受け取る。参照符号化の
  `«第三十四条の十八の二_会社»`（関係者・主体・業務の一覧・認定の記録）と `«第三十四条の十八の二_業務»` はなくなつた。
* 第一号の「当該銀行持株会社の子会社である銀行」は、この状況の人のうち法第二条の `«銀行»` であつて当該銀行持株会社
  （`«銀行持株会社»`）の `«子会社»` であるものとし、業務がその銀行の銀行業の高度化等に資するかは業務と銀行の間の事実
  （判断）とする（参照符号化は記述の引数に銀行の番号を持たせていた。）。第三号の労働者派遣事業も、そのような銀行の
  いずれかについて第十三条の二の五第二号の定義を呼ぶ（派遣先がその銀行の利用者であるかは同条の人の間の事実）。
* 第二号・第四号は「当該銀行」が「当該銀行持株会社の子会社である銀行」「当該銀行持株会社若しくはその子会社」となるので、
  本条の業務の記述（`«第三十四条の十八の二_業務の記述»`）を業務の事実として置く。第七号は第十七条の四の三と同じ文言で
  あり、同条の成年後見に係る業務の内容と事務の主体を用いる（記述は本条の一覧に置く。）。
* 第五号・第六号は第十七条の四の三第一項第五号・第六号と同じ文言であり、同号の定義を同じ業務について呼ぶ（それぞれ
  第十三条の二の五第四号・第十七条の三第一項第七号の事実による。）。「他の事業者等」は第十七条の三の
  `«第十七条の三_他の事業者等のための業務»` による。
* 第八号・第九号は第十七条の四の三と同じく、関し必要となる業務（`«第十七条の四の三_関し必要となる対象である業務»`）・
  附帯する業務（第十七条の三の `«第十七条の三_附帯の対象となる業務»`）のうち同じ者の営むものが前各号に掲げる業務で
  あるかで判断する（参照符号化の一覧の位置はなくなつた。）。第八号の「子会社対象会社（…第十一号から第十四号までに
  掲げる会社を除く。）が営むことができるもの」は業務の種類についての判断であり、本条の業務の事実として問う。
* 障害者雇用促進法の認定に係る子会社等は、第十七条の四の三の定義（同法は未符号化で PLACEHOLDER）による。
* 第二号の「支障を来す著しいおそれがない」と第一号の「資する」は判断（`status "open"`）とする。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 業務の記述 -/

/-- 会社の営む一の業務が当てはまる各号の記述（各号の括弧書の除外は各号の定義が判断する。第一号・第三号は銀行との間の
事実、第五号・第六号は第十三条の二の五・第十七条の三の業務の事実、第八号・第九号は関し必要となり又は附帯する業務の
事実による。）。各号の記述のいずれにも当てはまらない業務には記述がない。 -/
@[provision "34_18_2/1"]
inductive «第三十四条の十八の二_業務の記述» where
  /-- 第二号: 特定の地域において生産され、若しくは提供される商品又は提供される役務の提供を行う業務（支障を来す著しい
  おそれがないかは業務の事実）。 -/
  | «地域の商品又は役務の提供»
  /-- 第四号: 電子計算機を使用することにより機能するシステムの設計、開発又は保守（グループが設計し又は開発したシステム等に
  係るものかは業務の事実）。 -/
  | «システムの設計開発又は保守»
  /-- 第四号: プログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）又は保守（グループが
  設計し又は作成したプログラム等に係るものかは業務の事実）。 -/
  | «プログラムの設計作成販売又は保守»
  /-- 第七号: 成年後見制度に係る業務（内容は第十七条の四の三と同じ。）。 -/
  | «成年後見に係る業務» («内容» : «第十七条の四の三_成年後見に係る業務の内容»)
  deriving Repr, DecidableEq
attribute [provision "34_18_2/1/2", term "特定の地域において生産され、若しくは提供される商品又は提供される役務の提供を行う業務" en "business of providing goods produced or provided, or services provided, in a specific region"] «銀行法施行規則».«第三十四条の十八の二_業務の記述».«地域の商品又は役務の提供»
attribute [provision "34_18_2/1/4", term "電子計算機を使用することにより機能するシステムの設計、開発若しくは保守（当該銀行持株会社若しくはその子会社が単独で若しくは他の事業者等と共同して設計し、若しくは開発したシステム又はこれに準ずるものに係るものに限る。）" en "design, development or maintenance of systems that function by use of computers (limited to systems designed or developed by the bank holding company or its subsidiary alone or jointly with other business operators, or equivalent)"] «銀行法施行規則».«第三十四条の十八の二_業務の記述».«システムの設計開発又は保守»
attribute [provision "34_18_2/1/4", term "プログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守（当該銀行持株会社若しくはその子会社が単独で若しくは他の事業者等と共同して設計し、若しくは作成したプログラム又はこれに準ずるものに係るものに限る。）" en "design, creation, sale (including necessary accessory equipment) or maintenance of programs (limited to programs designed or created by the bank holding company or its subsidiary alone or jointly with other business operators, or equivalent)"] «銀行法施行規則».«第三十四条の十八の二_業務の記述».«プログラムの設計作成販売又は保守»
attribute [provision "34_18_2/1/7", term "を行う業務" en "business of performing (those affairs)"] «銀行法施行規則».«第三十四条の十八の二_業務の記述».«成年後見に係る業務»

/-! ## 事実 -/

/-- 第三十四条の十八の二の判断に必要な、会社とその営む業務に関する事実。会社が営む業務・成年後見・関し必要となる業務・
障害者雇用促進法の認定は第十七条の四の三、業務の相手方・労働者派遣・広告等は第十三条の二の五、現金自動支払機等の
管理・附帯する業務は第十七条の三、銀行・子会社・銀行持株会社・会社・外国の会社は法第二条・第十六条の二の事実による。 -/
@[provision "34_18_2/1", situation]
structure «第三十四条の十八の二の事実» extends «第十七条の四の三の事実» where
  /-- 当該業務が当てはまる各号の記述（括弧書の除外は考慮しないで、当てはまるものをすべて挙げる。）。 -/
  «第三十四条の十八の二_業務が該当する記述» : Ref «銀行法».«業務» → List «第三十四条の十八の二_業務の記述»
  /-- 第二号: 当該業務（地域の商品又は役務の提供）が、当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営に
  支障を来す著しいおそれがないか（判断）。 -/
  «第三十四条の十八の二_子会社である銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがない» : Ref «銀行法».«業務» → Bool
  /-- 第四号括弧書: 当該業務（システムの設計、開発又は保守）が、当該銀行持株会社若しくはその子会社が単独で若しくは他の
  事業者等と共同して設計し、若しくは開発したシステム又はこれに準ずるものに係るものか。 -/
  «第三十四条の十八の二_設計し又は開発したシステム又はこれに準ずるものに係る» : Ref «銀行法».«業務» → Bool
  /-- 第四号括弧書: 当該業務（プログラムの設計、作成、販売又は保守）が、当該銀行持株会社若しくはその子会社が単独で若しくは
  他の事業者等と共同して設計し、若しくは作成したプログラム又はこれに準ずるものに係るものか。 -/
  «第三十四条の十八の二_設計し又は作成したプログラム又はこれに準ずるものに係る» : Ref «銀行法».«業務» → Bool
  /-- 第一号: 当該業務が、専ら情報通信技術を活用したその銀行の営む銀行業の高度化若しくはその銀行の利用者の利便の向上に
  資する業務又はこれに資すると見込まれる業務であるか（判断。その銀行が当該銀行持株会社の子会社である銀行である場合に
  限つて問う。）。 -/
  «第三十四条の十八の二_銀行業の高度化等に資する» :
    («業務» : Ref «銀行法».«業務») → («銀行» : Ref «民法».«人») → Bool
  /-- 第八号: 当該業務が、子会社対象会社（法第五十二条の二十三第一項に規定する子会社対象会社をいい、同項第十一号から
  第十四号までに掲げる会社を除く。）が営むことができるものであるか（関し必要となる業務である場合に限つて問う。）。 -/
  «第三十四条の十八の二_第十一号から第十四号までを除く子会社対象会社が営むことができる» : Ref «銀行法».«業務» → Bool
attribute [provision "34_18_2/1/2", term "当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがない" en "no serious risk of hindering the sound and appropriate operation of the business of a bank that is a subsidiary of the bank holding company" status "open"] «銀行法施行規則».«第三十四条の十八の二の事実».«第三十四条の十八の二_子会社である銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがない»
attribute [provision "34_18_2/1/4", term "当該銀行持株会社若しくはその子会社が単独で若しくは他の事業者等と共同して設計し、若しくは開発したシステム又はこれに準ずるものに係る" en "pertaining to a system designed or developed by the bank holding company or its subsidiary, alone or jointly with other business operators, or an equivalent"] «銀行法施行規則».«第三十四条の十八の二の事実».«第三十四条の十八の二_設計し又は開発したシステム又はこれに準ずるものに係る»
attribute [provision "34_18_2/1/4", term "当該銀行持株会社若しくはその子会社が単独で若しくは他の事業者等と共同して設計し、若しくは作成したプログラム又はこれに準ずるものに係る" en "pertaining to a program designed or created by the bank holding company or its subsidiary, alone or jointly with other business operators, or an equivalent"] «銀行法施行規則».«第三十四条の十八の二の事実».«第三十四条の十八の二_設計し又は作成したプログラム又はこれに準ずるものに係る»
attribute [provision "34_18_2/1/1", term "専ら情報通信技術を活用した当該銀行持株会社の子会社である銀行の営む銀行業の高度化若しくは当該銀行の利用者の利便の向上に資する業務又はこれに資すると見込まれる業務" en "whether the business, exclusively using ICT, contributes or is expected to contribute to the advancement of the banking business of the bank or the convenience of its users"] «銀行法施行規則».«第三十四条の十八の二の事実».«第三十四条の十八の二_銀行業の高度化等に資する»
attribute [provision "34_18_2/1/8", term "子会社対象会社（法第五十二条の二十三第一項に規定する子会社対象会社をいい、同項第十一号から第十四号までに掲げる会社を除く。）が営むことができるもの" en "business that a company eligible to be a subsidiary (excluding items xi to xiv) may conduct"] «銀行法施行規則».«第三十四条の十八の二の事実».«第三十四条の十八の二_第十一号から第十四号までを除く子会社対象会社が営むことができる»

/-! ## 第一号・第二号 -/

/-- 第一号: 当該銀行持株会社の子会社である銀行（銀行持株会社の子会社である銀行）。 -/
@[provision "34_18_2/1/1", term "当該銀行持株会社の子会社である銀行" en "a bank that is a subsidiary of the bank holding company"]
def «第三十四条の十八の二_当該銀行持株会社の子会社である銀行» (w : «第三十四条の十八の二の事実»)
    («当該銀行持株会社» «当該銀行» : Ref «民法».«人») : Prop :=
  «銀行持株会社» w.«to持株会社の事実» «当該銀行持株会社» ∧
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  «子会社» w.«to子会社の事実» «当該銀行持株会社» «当該銀行»

instance (w : «第三十四条の十八の二の事実») (h b : Ref «民法».«人») :
    Decidable («第三十四条の十八の二_当該銀行持株会社の子会社である銀行» w h b) := by
  unfold «第三十四条の十八の二_当該銀行持株会社の子会社である銀行»; infer_instance

/-- 第一号: 業務 u が、専ら情報通信技術を活用した当該銀行の営む銀行業の高度化若しくは当該銀行の利用者の利便の向上に
資する業務又はこれに資すると見込まれる業務である（判断）。 -/
@[provision "34_18_2/1/1", term "専ら情報通信技術を活用した当該銀行持株会社の子会社である銀行の営む銀行業の高度化若しくは当該銀行の利用者の利便の向上に資する業務又はこれに資すると見込まれる業務" en "business exclusively using ICT that contributes, or is expected to contribute, to the advancement of the banking business of a bank that is a subsidiary of the bank holding company or the convenience of its users" status "open"]
def «第三十四条の十八の二第一号_銀行業の高度化等に資する» (w : «第三十四条の十八の二の事実») («当該銀行» : Ref «民法».«人»)
    (u : Ref «銀行法».«業務») : Prop :=
  w.«第三十四条の十八の二_銀行業の高度化等に資する» u «当該銀行» = true

instance (w : «第三十四条の十八の二の事実») (b : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第一号_銀行業の高度化等に資する» w b u) := by
  unfold «第三十四条の十八の二第一号_銀行業の高度化等に資する»; infer_instance

/-- 第二号: 当該業務が、当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがない
（判断）。 -/
@[provision "34_18_2/1/2", term "当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがない"
    en "no serious risk of hindering the sound and appropriate operation of the business of a bank that is a subsidiary of the bank holding company" status "open"]
def «第三十四条の十八の二第二号_支障を来す著しいおそれがない» (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») : Prop :=
  w.«第三十四条の十八の二_子会社である銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがない» u = true

instance (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第二号_支障を来す著しいおそれがない» w u) := by
  unfold «第三十四条の十八の二第二号_支障を来す著しいおそれがない»; infer_instance

/-- 第二号: 特定の地域において生産され、若しくは提供される商品又は提供される役務の提供を行う業務であつて、当該銀行
持株会社の子会社である銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがないもの。 -/
@[provision "34_18_2/1/2", term "特定の地域において生産され、若しくは提供される商品又は提供される役務の提供を行う業務であつて、当該銀行持株会社の子会社である銀行の業務の健全かつ適切な運営に支障を来す著しいおそれがないもの"
    en "business of providing goods produced or provided, or services provided, in a specific region, with no serious risk of hindering the sound and appropriate operation of the business of a bank that is a subsidiary of the bank holding company"]
def «第三十四条の十八の二第二号の業務» (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») : Prop :=
  .«地域の商品又は役務の提供» ∈ w.«第三十四条の十八の二_業務が該当する記述» u ∧
    «第三十四条の十八の二第二号_支障を来す著しいおそれがない» w u

instance (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第二号の業務» w u) := by
  unfold «第三十四条の十八の二第二号の業務»; infer_instance

/-- 第一号: 専ら情報通信技術を活用した当該銀行持株会社の子会社である銀行の営む銀行業の高度化若しくは当該銀行の利用者
の利便の向上に資する業務又はこれに資すると見込まれる業務（次号に掲げる業務に該当するものを除く。）。当該銀行持株会社の
子会社である銀行は、この状況の人から探す。 -/
@[provision "34_18_2/1/1", term "専ら情報通信技術を活用した当該銀行持株会社の子会社である銀行の営む銀行業の高度化若しくは当該銀行の利用者の利便の向上に資する業務又はこれに資すると見込まれる業務（次号に掲げる業務に該当するものを除く。）"
    en "business exclusively using ICT that contributes, or is expected to contribute, to the advancement of banking or user convenience of a bank that is a subsidiary of the bank holding company (excluding business falling under the next item)"]
def «第三十四条の十八の二第一号の業務» (w : «第三十四条の十八の二の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (u : Ref «銀行法».«業務») : Prop :=
  unless' (∃ b ∈ w.«この状況の人»,
      «第三十四条の十八の二_当該銀行持株会社の子会社である銀行» w «当該銀行持株会社» b ∧
      «第三十四条の十八の二第一号_銀行業の高度化等に資する» w b u)
    («第三十四条の十八の二第二号の業務» w u)

instance (w : «第三十四条の十八の二の事実») (h : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第一号の業務» w h u) := by
  unfold «第三十四条の十八の二第一号の業務»; infer_instance

/-! ## 第三号〜第七号 -/

/-- 第三号: 高度の専門的な能力を有する人材その他の当該銀行持株会社の子会社である銀行の利用者である事業者等の経営の
改善に寄与する人材に係る労働者派遣事業（経営相談等業務その他の当該銀行の営む業務に関連して行うものであつて、その
事業の派遣労働者が常時雇用される労働者でないものに限る。）。第十三条の二の五第二号と同じ文言（「当該銀行」が「当該
銀行持株会社の子会社である銀行」となる。）であり、そのような銀行のいずれかについて同号の定義による。 -/
@[provision "34_18_2/1/3", term "高度の専門的な能力を有する人材その他の当該銀行持株会社の子会社である銀行の利用者である事業者等の経営の改善に寄与する人材に係る労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律第二条第三号に規定する労働者派遣事業（経営相談等業務その他の当該銀行の営む業務に関連して行うものであつて、その事業の派遣労働者が常時雇用される労働者でないものに限る。）"
    en "worker dispatching business for highly skilled personnel or other personnel contributing to the improvement of the management of business operators who are users of a bank that is a subsidiary of the bank holding company (limited to business carried on in connection with business of the bank and whose dispatched workers are not regularly employed workers)"]
def «第三十四条の十八の二第三号の業務» (w : «第三十四条の十八の二の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (u : Ref «銀行法».«業務») : Prop :=
  ∃ b ∈ w.«この状況の人»,
    «第三十四条の十八の二_当該銀行持株会社の子会社である銀行» w «当該銀行持株会社» b ∧
    «第十三条の二の五第二号の業務» w.«to第十三条の二の五の事実» b u

instance (w : «第三十四条の十八の二の事実») (h : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第三号の業務» w h u) := by
  unfold «第三十四条の十八の二第三号の業務»; infer_instance

/-- 第四号: 当該業務が、システムの設計、開発若しくは保守（当該銀行持株会社若しくはその子会社が単独で若しくは他の事業者等と
共同して設計し、若しくは開発したシステム又はこれに準ずるものに係るものに限る。）又はプログラムの設計、作成、販売（附属
機器の販売を含む。）若しくは保守（当該銀行持株会社若しくはその子会社が単独で若しくは他の事業者等と共同して設計し、若しく
は作成したプログラム又はこれに準ずるものに係るものに限る。）に当たる。 -/
@[provision "34_18_2/1/4", term "電子計算機を使用することにより機能するシステムの設計、開発若しくは保守（当該銀行持株会社若しくはその子会社が単独で若しくは他の事業者等と共同して設計し、若しくは開発したシステム又はこれに準ずるものに係るものに限る。）又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守（当該銀行持株会社若しくはその子会社が単独で若しくは他の事業者等と共同して設計し、若しくは作成したプログラム又はこれに準ずるものに係るものに限る。）"
    en "design, development or maintenance of systems, or design, creation, sale or maintenance of programs (each limited to those designed, developed or created by the bank holding company or its subsidiary, or equivalent)"]
def «第三十四条の十八の二第四号_システム等の業務» (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») : Prop :=
  (.«システムの設計開発又は保守» ∈ w.«第三十四条の十八の二_業務が該当する記述» u ∧
      w.«第三十四条の十八の二_設計し又は開発したシステム又はこれに準ずるものに係る» u = true) ∨
    (.«プログラムの設計作成販売又は保守» ∈ w.«第三十四条の十八の二_業務が該当する記述» u ∧
      w.«第三十四条の十八の二_設計し又は作成したプログラム又はこれに準ずるものに係る» u = true)

instance (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第四号_システム等の業務» w u) := by
  unfold «第三十四条の十八の二第四号_システム等の業務»; infer_instance

/-- 第四号: 他の事業者等のために電子計算機を使用することにより機能するシステムの設計、開発若しくは保守又はプログラムの
設計、作成、販売若しくは保守（それぞれ当該銀行持株会社若しくはその子会社が設計等したものに係るものに限る。）を行う業務
（第一号に掲げる業務に該当するものを除く。）。 -/
@[provision "34_18_2/1/4", term "他の事業者等のために電子計算機を使用することにより機能するシステムの設計、開発若しくは保守（当該銀行持株会社若しくはその子会社が単独で若しくは他の事業者等と共同して設計し、若しくは開発したシステム又はこれに準ずるものに係るものに限る。）又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守（当該銀行持株会社若しくはその子会社が単独で若しくは他の事業者等と共同して設計し、若しくは作成したプログラム又はこれに準ずるものに係るものに限る。）を行う業務（第一号に掲げる業務に該当するものを除く。）"
    en "business of designing, developing or maintaining systems, or designing, creating, selling or maintaining programs, for other business operators (each limited as stated; excluding business falling under item i)"]
def «第三十四条の十八の二第四号の業務» (w : «第三十四条の十八の二の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (u : Ref «銀行法».«業務») : Prop :=
  unless' («第十七条の三_他の事業者等のための業務» w.«to第十七条の三の事実» u ∧
      «第三十四条の十八の二第四号_システム等の業務» w u)
    («第三十四条の十八の二第一号の業務» w «当該銀行持株会社» u)

instance (w : «第三十四条の十八の二の事実») (h : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第四号の業務» w h u) := by
  unfold «第三十四条の十八の二第四号の業務»; infer_instance

/-- 第五号: 他の事業者等の業務に関する広告、宣伝、調査、情報の分析又は情報の提供を行う業務。第十七条の四の三第一項
第五号と同じ文言であり、同号の定義による。 -/
@[provision "34_18_2/1/5", term "他の事業者等の業務に関する広告、宣伝、調査、情報の分析又は情報の提供を行う業務"
    en "business of advertising, publicity, research, information analysis or information provision concerning the business of other business operators"]
def «第三十四条の十八の二第五号の業務» (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の四の三第一項第五号の業務» w.«to第十七条の四の三の事実» u

instance (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第五号の業務» w u) := by
  unfold «第三十四条の十八の二第五号の業務»; infer_instance

/-- 第六号: 他の事業者等の現金自動支払機等の保守、点検その他の管理を行う業務。第十七条の四の三第一項第六号と同じ文言
（「現金自動支払機等」は第十七条の三第一項第七号の定義）であり、同号の定義による。 -/
@[provision "34_18_2/1/6", term "他の事業者等の現金自動支払機等の保守、点検その他の管理を行う業務"
    en "business of maintaining, inspecting or otherwise managing automated teller machines, etc. of other business operators"]
def «第三十四条の十八の二第六号の業務» (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») : Prop :=
  «第十七条の四の三第一項第六号の業務» w.«to第十七条の四の三の事実» u

instance (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第六号の業務» w u) := by
  unfold «第三十四条の十八の二第六号の業務»; infer_instance

/-- 第七号: 記述 d が、業務 u として、成年後見制度に係る相談の実施、成年後見人等の事務の支援その他成年後見人等の事務を
行う業務に当たる（事務の主体が成年後見人等であるかはその人の事実）。 -/
@[provision "34_18_2/1/7", term "成年後見制度に係る相談の実施、成年後見人等の事務の支援その他成年後見人等の事務"
    en "consultation on the adult guardianship system, support for the affairs of adult guardians, etc. and other affairs of adult guardians, etc."]
def «第三十四条の十八の二第七号_成年後見に係る業務» (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務»)
    (d : «第三十四条の十八の二_業務の記述») : Prop :=
  match d with
  | .«成年後見に係る業務» .«成年後見制度に係る相談の実施» => True
  | .«成年後見に係る業務» .«事務の支援» =>
    «成年後見人等» w.«to第十七条の四の三の事実» (w.«第十七条の四の三_事務の主体» u)
  | .«成年後見に係る業務» .«事務を行う» =>
    «成年後見人等» w.«to第十七条の四の三の事実» (w.«第十七条の四の三_事務の主体» u)
  | _ => False

instance (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») (d : «第三十四条の十八の二_業務の記述») :
    Decidable («第三十四条の十八の二第七号_成年後見に係る業務» w u d) := by
  unfold «第三十四条の十八の二第七号_成年後見に係る業務»; split <;> infer_instance

/-- 第七号: 成年後見制度に係る相談の実施、成年後見人等の事務の支援その他成年後見人等の事務を行う業務。 -/
@[provision "34_18_2/1/7", term "成年後見制度に係る相談の実施、成年後見人等の事務の支援その他成年後見人等の事務を行う業務"
    en "business of consultation on the adult guardianship system, support for the affairs of adult guardians, etc. and other performance of the affairs of adult guardians, etc."]
def «第三十四条の十八の二第七号の業務» (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») : Prop :=
  ∃ d ∈ w.«第三十四条の十八の二_業務が該当する記述» u, «第三十四条の十八の二第七号_成年後見に係る業務» w u d

instance (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第七号の業務» w u) := by
  unfold «第三十四条の十八の二第七号の業務»; infer_instance

/-- 第一号から第七号まで: 業務 u がそのいずれかに掲げる業務である。 -/
@[provision "34_18_2/1/8", term "前各号に掲げる業務" en "business listed in the preceding items (i to vii)"]
def «第三十四条の十八の二第一号から第七号までの業務» (w : «第三十四条の十八の二の事実»)
    («当該銀行持株会社» : Ref «民法».«人») (u : Ref «銀行法».«業務») : Prop :=
  «第三十四条の十八の二第一号の業務» w «当該銀行持株会社» u ∨
  «第三十四条の十八の二第二号の業務» w u ∨
  «第三十四条の十八の二第三号の業務» w «当該銀行持株会社» u ∨
  «第三十四条の十八の二第四号の業務» w «当該銀行持株会社» u ∨
  «第三十四条の十八の二第五号の業務» w u ∨
  «第三十四条の十八の二第六号の業務» w u ∨
  «第三十四条の十八の二第七号の業務» w u

instance (w : «第三十四条の十八の二の事実») (h : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第一号から第七号までの業務» w h u) := by
  unfold «第三十四条の十八の二第一号から第七号までの業務»; infer_instance

/-! ## 第八号・第九号 -/

/-- 第八号: 業務 u が、子会社対象会社（法第五十二条の二十三第一項に規定する子会社対象会社をいい、同項第十一号から
第十四号までに掲げる会社を除く。）が営むことができるものである（業務の種類についての判断であり、入力とする。）。 -/
@[provision "34_18_2/1/8", term "子会社対象会社（法第五十二条の二十三第一項に規定する子会社対象会社をいい、同項第十一号から第十四号までに掲げる会社を除く。）が営むことができるもの" en "business that a company eligible to be a subsidiary (excluding items xi to xiv) may conduct"]
def «第三十四条の十八の二第八号_子会社対象会社が営むことができる» (w : «第三十四条の十八の二の事実»)
    (u : Ref «銀行法».«業務») : Prop :=
  w.«第三十四条の十八の二_第十一号から第十四号までを除く子会社対象会社が営むことができる» u = true

instance (w : «第三十四条の十八の二の事実») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第八号_子会社対象会社が営むことができる» w u) := by
  unfold «第三十四条の十八の二第八号_子会社対象会社が営むことができる»; infer_instance

/-- 第八号: 前各号に掲げる業務に関し必要となる業務であつて、子会社対象会社（法第五十二条の二十三第一項に規定する
子会社対象会社をいい、同項第十一号から第十四号までに掲げる会社を除く。）が営むことができるもの。関し必要となる対象の
業務のうち同じ者の営むもの（第十七条の四の三）が前各号に掲げる業務である。 -/
@[provision "34_18_2/1/8", term "前各号に掲げる業務に関し必要となる業務であつて、子会社対象会社（法第五十二条の二十三第一項に規定する子会社対象会社をいい、同項第十一号から第十四号までに掲げる会社を除く。）が営むことができるもの"
    en "business required in connection with the business listed in the preceding items that a company eligible to be a subsidiary (excluding items xi to xiv) may conduct"]
def «第三十四条の十八の二第八号の業務» (w : «第三十四条の十八の二の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (u : Ref «銀行法».«業務») : Prop :=
  (∃ m ∈ (w.«第十七条の四の三_関し必要となる対象である業務» u).filter
      (fun m => w.«業務を営む者» m == w.«業務を営む者» u),
    «第三十四条の十八の二第一号から第七号までの業務» w «当該銀行持株会社» m) ∧
  «第三十四条の十八の二第八号_子会社対象会社が営むことができる» w u

instance (w : «第三十四条の十八の二の事実») (h : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第八号の業務» w h u) := by
  unfold «第三十四条の十八の二第八号の業務»; infer_instance

/-- 第一号から第八号まで: 業務 u がそのいずれかに掲げる業務である。 -/
@[provision "34_18_2/1/9", term "前各号に掲げる業務" en "business listed in the preceding items (i to viii)"]
def «第三十四条の十八の二第一号から第八号までの業務» (w : «第三十四条の十八の二の事実»)
    («当該銀行持株会社» : Ref «民法».«人») (u : Ref «銀行法».«業務») : Prop :=
  «第三十四条の十八の二第一号から第七号までの業務» w «当該銀行持株会社» u ∨
  «第三十四条の十八の二第八号の業務» w «当該銀行持株会社» u

instance (w : «第三十四条の十八の二の事実») (h : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第一号から第八号までの業務» w h u) := by
  unfold «第三十四条の十八の二第一号から第八号までの業務»; infer_instance

/-- 第九号: 前各号に掲げる業務に附帯する業務（附帯する業務のうち同じ者の営むもの（第十七条の三）が前各号に掲げる業務
である。）。 -/
@[provision "34_18_2/1/9", term "前各号に掲げる業務に附帯する業務" en "business incidental to the business listed in the preceding items"]
def «第三十四条の十八の二第九号の業務» (w : «第三十四条の十八の二の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (u : Ref «銀行法».«業務») : Prop :=
  ∃ m ∈ «第十七条の三_附帯の対象となる業務» w.«to第十七条の三の事実» u,
    «第三十四条の十八の二第一号から第八号までの業務» w «当該銀行持株会社» m

instance (w : «第三十四条の十八の二の事実») (h : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二第九号の業務» w h u) := by
  unfold «第三十四条の十八の二第九号の業務»; infer_instance

/-- 第一項各号: 業務 u が第一号から第九号までのいずれかに掲げる業務である。 -/
@[provision "34_18_2/1", term "次に掲げる業務" en "the following business"]
def «第三十四条の十八の二各号の業務» (w : «第三十四条の十八の二の事実») («当該銀行持株会社» : Ref «民法».«人»)
    (u : Ref «銀行法».«業務») : Prop :=
  «第三十四条の十八の二第一号から第八号までの業務» w «当該銀行持株会社» u ∨
  «第三十四条の十八の二第九号の業務» w «当該銀行持株会社» u

instance (w : «第三十四条の十八の二の事実») (h : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第三十四条の十八の二各号の業務» w h u) := by
  unfold «第三十四条の十八の二各号の業務»; infer_instance

/-! ## 柱書 -/

/-- 柱書: 次に掲げる業務を専ら営む会社（外国の会社を除く。）。営む業務があり、そのすべてが各号に掲げる業務である
会社で、外国の会社（法第十六条の二の «外国の会社»）でないもの。 -/
@[provision "34_18_2/1", term "次に掲げる業務を専ら営む会社（外国の会社を除く。）" en "company exclusively conducting the following business (excluding foreign companies)"]
def «第三十四条の十八の二_各号の業務を専ら営む会社» (w : «第三十四条の十八の二の事実»)
    («当該銀行持株会社» «当該会社» : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» «当該会社» ∧ ¬ «外国の会社» w.«to人及び法人の事実» «当該会社» ∧
  w.«第十七条の四の三_会社が営む業務» «当該会社» ≠ [] ∧
  ∀ u ∈ w.«第十七条の四の三_会社が営む業務» «当該会社», «第三十四条の十八の二各号の業務» w «当該銀行持株会社» u

instance (w : «第三十四条の十八の二の事実») (h c : Ref «民法».«人») :
    Decidable («第三十四条の十八の二_各号の業務を専ら営む会社» w h c) := by
  unfold «第三十四条の十八の二_各号の業務を専ら営む会社»; infer_instance

/-- 柱書: 障害者雇用促進法第四十四条第一項（子会社）、第四十五条第一項（関係会社）若しくは第四十五条の二第一項（関係
子会社）の厚生労働大臣の認定に係る子会社、関係会社若しくは関係子会社である。第十七条の四の三と同じ文言であり、同条の
定義（同法が符号化されるまでは PLACEHOLDER）による。 -/
@[provision "34_18_2/1", term "障害者雇用促進法第四十四条第一項、第四十五条第一項若しくは第四十五条の二第一項の認定に係る子会社、関係会社若しくは関係子会社"
    en "subsidiary, affiliated company or affiliated subsidiary covered by a certification under Article 44(1), 45(1) or 45-2(1) of the Act on Employment Promotion of Persons with Disabilities"]
def «第三十四条の十八の二_障害者雇用促進法の認定に係る会社» (w : «第三十四条の十八の二の事実»)
    («当該会社» : Ref «民法».«人») : Prop :=
  «第十七条の四の三_障害者雇用促進法の認定に係る子会社等» w.«to第十七条の四の三の事実» «当該会社»

instance (w : «第三十四条の十八の二の事実») (c : Ref «民法».«人») :
    Decidable («第三十四条の十八の二_障害者雇用促進法の認定に係る会社» w c) := by
  unfold «第三十四条の十八の二_障害者雇用促進法の認定に係る会社»; infer_instance

/-- 柱書: 法第五十二条の二十三第三項、第十二項及び第十五項に規定する内閣府令で定める会社は、次に掲げる業務を専ら営む
会社（外国の会社を除く。）又は障害者雇用促進法第四十四条第一項、第四十五条第一項若しくは第四十五条の二第一項の認定に
係る子会社、関係会社若しくは関係子会社とする。 -/
@[provision "34_18_2/1", term "法第五十二条の二十三第三項、第十二項及び第十五項に規定する内閣府令で定める会社は、次に掲げる業務を専ら営む会社（外国の会社を除く。）又は障害者雇用促進法第四十四条第一項、第四十五条第一項若しくは第四十五条の二第一項の認定に係る子会社、関係会社若しくは関係子会社とする" en "the companies specified by Cabinet Office Order under Article 52-23(3), (12) and (15) of the Act are companies exclusively conducting the following business (excluding foreign companies) or subsidiaries, affiliated companies or affiliated subsidiaries covered by a certification under Article 44(1), 45(1) or 45-2(1) of the Act on Employment Promotion of Persons with Disabilities", defines «銀行法».«第五十二条の二十三_基準議決権数で判断する第十四号に掲げる会社»]
def «第三十四条の十八の二の内閣府令で定める会社» (w : «第三十四条の十八の二の事実»)
    («当該銀行持株会社» «当該会社» : Ref «民法».«人») : Prop :=
  «第三十四条の十八の二_各号の業務を専ら営む会社» w «当該銀行持株会社» «当該会社» ∨
  «第三十四条の十八の二_障害者雇用促進法の認定に係る会社» w «当該会社»

instance (w : «第三十四条の十八の二の事実») (h c : Ref «民法».«人») :
    Decidable («第三十四条の十八の二の内閣府令で定める会社» w h c) := by
  unfold «第三十四条の十八の二の内閣府令で定める会社»; infer_instance

end «銀行法施行規則»
