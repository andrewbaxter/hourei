import Horei
import Law.L129AC0000000089.Art141
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_28
import Law.L357CO0000000040.Art16_4

/-! # 銀行法施行令 第十六条の六（外国所在銀行持株会社に係る貸借対照表等の公告に関する特例）

「外国所在銀行持株会社」（銀行を子会社とする外国の持株会社であつて、法第五十二条の十七第一項の認可を受けて
設立され、又は同項若しくは同条第三項ただし書の認可を受けているもの）を定義し、これに係る法第五十二条の二十八
第三項及び第五項の「三月以内」を「六月以内」とする特例を、関係による符号化（`Horei.Relation`）で符号化する。

読み方:

* 外国所在銀行持株会社は人（`Ref «民法».«人»`）であり、状況 w（法第二条の `«持株会社の事実»`）においてその人が
  施行令第十六条の四の `«第十六条の四_銀行を子会社とする外国の持株会社»` に当たり、法第二条の
  `«第五十二条の十七の認可を受けている»` かで判断する（後続の府令（第三十四条の十四・第三十四条の二十四・第三十四条の
  二十六・第三十五条）はこの形で呼ぶ。）。
* 書類は法第五十二条の二十八の実体 `«第五十二条の二十八の書類»` であり、規定は銀行持株会社と書類を受け取る（旧符号化は
  一の事業年度の事実の記録とその中の書類の記録を受け取り、関係者と主体を記録から取り出していた。）。期間の末日は
  同条の `«第五十二条の二十八_書類の末日»`（中間事業年度又は事業年度の末日）による。
* 法第五十二条の二十八は期間（三月）を `«第五十二条の二十八第三項_経過後三月以内»` に固定しているので、
  呼ぶことができない。読み替えた文言（六月以内）で第三項（ただし書の延期を含む。）と第五項の規定を書き直し、
  `applies` で示す。それ以外の要件（適用される銀行持株会社、第四項の銀行持株会社、書類の種類、延期の承認、内閣府令で
  定めるところによる公告・措置、書類の公告の判定）は同条の定義を呼ぶ。
* 公告の義務は法第五十二条の二十八と同じく `Duty`（義務者は当該銀行持株会社、特定の者に対して負うものではない
  （`.none`）。）で返す（旧符号化は期限だけを返していた。）。
* 第四項（要旨の公告）は「前項の規定にかかわらず」公告の内容を要旨で足りるとするもので、その期限は第三項に
  よる。外国所在銀行持株会社については読み替えた第三項の期限（六月以内）による。
-/

open Horei «銀行法»

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 外国所在銀行持株会社 -/

/-- 第一項: 外国所在銀行持株会社に係る法第五十二条の二十八第三項及び第五項の規定の適用については、これらの規定中
「三月以内」とあるのは「六月以内」とする（読み替えた規定は下の `applies` の定義。）。 -/
@[provision "16_6/1", term "外国所在銀行持株会社（銀行を子会社とする外国の持株会社であつて、法第五十二条の十七第一項の認可を受けて設立され、又は同項若しくは同条第三項ただし書の認可を受けているものをいう。）に係る法第五十二条の二十八第三項及び第五項の規定の適用については、これらの規定中「三月以内」とあるのは、「六月以内」とする" en "as regards the application of Article 52-28(3) and (5) of the Act to a foreign-located bank holding company (a foreign holding company having a bank as its subsidiary that was incorporated with the authorization under Article 52-17(1) of the Act or has obtained the authorization under that paragraph or the proviso to paragraph (3) of that Article), the term \"three months\" in those provisions is deemed to be replaced with \"six months\"", entity]
structure «第十六条の六第一項の読替え» where
  deriving Repr, DecidableEq

/-- 第一項: 状況 w において、その者が外国所在銀行持株会社（銀行を子会社とする外国の持株会社であつて、法第
五十二条の十七第一項の認可を受けて設立され、又は同項若しくは同条第三項ただし書の認可を受けているもの）である。 -/
@[provision "16_6/1", term "外国所在銀行持株会社（銀行を子会社とする外国の持株会社であつて、法第五十二条の十七第一項の認可を受けて設立され、又は同項若しくは同条第三項ただし書の認可を受けているものをいう。）" en "foreign-located bank holding company (a foreign holding company having a bank as its subsidiary that was incorporated with the authorization under Article 52-17(1) of the Act or has obtained the authorization under that paragraph or the proviso to paragraph (3) of that Article)"]
def «外国所在銀行持株会社» (w : «持株会社の事実») («持株会社» : Ref «民法».«人») : Prop :=
  «第十六条の四_銀行を子会社とする外国の持株会社» w «持株会社» ∧ «第五十二条の十七の認可を受けている» w «持株会社»

instance (w : «持株会社の事実») (p : Ref «民法».«人») : Decidable («外国所在銀行持株会社» w p) := by
  unfold «外国所在銀行持株会社»; infer_instance

/-- 第一項: その銀行持株会社が外国所在銀行持株会社であり、法第五十二条の二十八第一項から第五項までの規定が
適用される（同条第六項の銀行持株会社でない。）。 -/
@[provision "16_6/1", term "外国所在銀行持株会社（銀行を子会社とする外国の持株会社であつて、法第五十二条の十七第一項の認可を受けて設立され、又は同項若しくは同条第三項ただし書の認可を受けているものをいう。）に係る法第五十二条の二十八第三項及び第五項の規定の適用" en "application of Article 52-28(3) and (5) of the Act to a foreign-located bank holding company"]
def «第十六条の六_第五十二条の二十八が適用される外国所在銀行持株会社» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  «外国所在銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
    «第五十二条の二十八_適用される銀行持株会社» w «銀行持株会社»

instance (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») :
    Decidable («第十六条の六_第五十二条の二十八が適用される外国所在銀行持株会社» w p) := by
  unfold «第十六条の六_第五十二条の二十八が適用される外国所在銀行持株会社»; infer_instance

/-! ## 第五十二条の二十八第三項 -/

/-- 第一項（法第五十二条の二十八第三項・第五項の読替え）: 期間の末日（中間事業年度又は事業年度の末日）の経過後
六月以内（末日の翌日から六月の期間）。 -/
@[provision "16_6/1", applies "356AC0000000059:52_28/3" reading "三月以内" "六月以内",
  term "経過後六月以内" en "within six months after the end of"
  context "その事業年度経過後六月以内に連結"]
def «第十六条の六_経過後六月以内» («末日» : Date) : Deadline :=
  .between («末日».addDays 1) («民法».«期間の末日» { «期間» := .months 6, «期間の初日» := «末日», «午前零時から始まる» := false })

/-- 第一項（法第五十二条の二十八第三項の読替え）: 公告の期限。ただし書（やむを得ない理由により当該六月以内に
公告をすることができない場合の、内閣総理大臣の承認を受けた延期）により延期したときは延期後の期日まで、そうで
なければ末日経過後六月以内。延期の判断は法第五十二条の二十八第三項ただし書の定義による。 -/
@[provision "16_6/1", applies "356AC0000000059:52_28/3" reading "三月以内" "六月以内",
  term "ただし、やむを得ない理由により当該六月以内にこれらの書類の公告をすることができない場合には、内閣総理大臣の承認を受けて、当該公告を延期することができる"
    en "provided, however, that where it cannot give public notice of these documents within the six months for unavoidable reasons, it may postpone the public notice with the approval of the Prime Minister"]
def «第十六条の六_公告の期限» («末日» : Date) («延期» : Option Date) : Deadline :=
  match «延期» with
  | some e => .onOrBefore e
  | none => «第十六条の六_経過後六月以内» «末日»

/-- 第一項（法第五十二条の二十八第三項の読替え）: 外国所在銀行持株会社（第四項の銀行持株会社を除く。）は、
内閣府令で定めるところにより、その中間事業年度経過後六月以内に中間連結貸借対照表等を公告しなければならない
（ただし書による延期があるときは延期後の期日まで。特定の者に対して負う義務ではない。）。 -/
@[provision "16_6/1", applies "356AC0000000059:52_28/3" reading "三月以内" "六月以内",
  term "その中間事業年度経過後六月以内に中間連結貸借対照表等を"
    en "(must give public notice of) the interim consolidated balance sheet, etc. within six months after the end of its interim business year"]
def «第十六条の六_中間連結貸借対照表等の公告義務» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十六条の六_第五十二条の二十八が適用される外国所在銀行持株会社» w «銀行持株会社» ∧
      ¬ «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八_銀行持株会社の書類» w «銀行持株会社» «書類» .«中間連結貸借対照表等» then
    some { obligor := .person «銀行持株会社», owedTo := .none,
           deadline := «第十六条の六_公告の期限» («第五十二条の二十八_書類の末日» w «書類»)
             («第五十二条の二十八第三項ただし書_延期後の公告の期日» w «書類») }
  else none

/-- 第一項（法第五十二条の二十八第三項の読替え）: 外国所在銀行持株会社（第四項の銀行持株会社を除く。）は、
内閣府令で定めるところにより、その事業年度経過後六月以内に連結貸借対照表等を公告しなければならない（ただし書に
よる延期があるときは延期後の期日まで。特定の者に対して負う義務ではない。）。 -/
@[provision "16_6/1", applies "356AC0000000059:52_28/3" reading "三月以内" "六月以内",
  term "その事業年度経過後六月以内に連結貸借対照表等を公告しなければならない"
    en "must give public notice of the consolidated balance sheet, etc. within six months after the end of its business year"]
def «第十六条の六_連結貸借対照表等の公告義務» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十六条の六_第五十二条の二十八が適用される外国所在銀行持株会社» w «銀行持株会社» ∧
      ¬ «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八_銀行持株会社の書類» w «銀行持株会社» «書類» .«連結貸借対照表等» then
    some { obligor := .person «銀行持株会社», owedTo := .none,
           deadline := «第十六条の六_公告の期限» («第五十二条の二十八_書類の末日» w «書類»)
             («第五十二条の二十八第三項ただし書_延期後の公告の期日» w «書類») }
  else none

/-! ## 第五十二条の二十八第四項（読み替えた第三項の期限による要旨の公告） -/

/-- 第一項（法第五十二条の二十八第三項の読替え・同条第四項）: 公告方法が第五十七条第一号に掲げる方法である
外国所在銀行持株会社は、中間連結貸借対照表等の要旨を、読み替えた第三項の期限（中間事業年度経過後六月以内。
準用する同項ただし書による延期があるときは延期後の期日まで）に公告することで足りる。 -/
@[provision "16_6/1", applies "356AC0000000059:52_28/4",
  term "その公告方法が第五十七条第一号に掲げる方法である銀行持株会社は、内閣府令で定めるところにより、" "中間連結貸借対照表等" "の要旨を公告することで足りる"
    en "a bank holding company whose method of public notice is that in Article 57(i) may, as specified by Cabinet Office Order, give public notice of a summary of its interim consolidated balance sheet, etc."]
def «第十六条の六_中間連結貸借対照表等の要旨の公告義務» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十六条の六_第五十二条の二十八が適用される外国所在銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八_銀行持株会社の書類» w «銀行持株会社» «書類» .«中間連結貸借対照表等» then
    some { obligor := .person «銀行持株会社», owedTo := .none,
           deadline := «第十六条の六_公告の期限» («第五十二条の二十八_書類の末日» w «書類»)
             («第五十二条の二十八第四項_準用する第三項ただし書_延期後の公告の期日» w «書類») }
  else none

/-- 第一項（法第五十二条の二十八第三項の読替え・同条第四項）: 公告方法が第五十七条第一号に掲げる方法である
外国所在銀行持株会社は、連結貸借対照表等の要旨を、読み替えた第三項の期限（事業年度経過後六月以内。延期が
あるときは延期後の期日まで）に公告することで足りる。 -/
@[provision "16_6/1", applies "356AC0000000059:52_28/4",
  term "その公告方法が第五十七条第一号に掲げる方法である銀行持株会社は、内閣府令で定めるところにより、" "連結貸借対照表等の要旨を公告することで足りる"
    en "a bank holding company whose method of public notice is that in Article 57(i) may, as specified by Cabinet Office Order, give public notice of a summary of its consolidated balance sheet, etc."]
def «第十六条の六_連結貸借対照表等の要旨の公告義務» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十六条の六_第五十二条の二十八が適用される外国所在銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社» w «銀行持株会社» ∧
      «第五十二条の二十八_銀行持株会社の書類» w «銀行持株会社» «書類» .«連結貸借対照表等» then
    some { obligor := .person «銀行持株会社», owedTo := .none,
           deadline := «第十六条の六_公告の期限» («第五十二条の二十八_書類の末日» w «書類»)
             («第五十二条の二十八第四項_準用する第三項ただし書_延期後の公告の期日» w «書類») }
  else none

/-! ## 第五十二条の二十八第五項 -/

/-- 第一項（法第五十二条の二十八第五項の読替え）: 前項に規定する外国所在銀行持株会社は、内閣府令で定めるところ
により、書類の末日（中間事業年度又は事業年度の末日）の経過後六月以内に、書類の内容である情報を、五年間継続して
電磁的方法により不特定多数の者が提供を受けることができる状態に置く措置をとることができる。その措置をとつた。 -/
@[provision "16_6/1", applies "356AC0000000059:52_28/5" reading "三月以内" "六月以内",
  term "前項に規定する銀行持株会社は、内閣府令で定めるところにより、その中間事業年度経過後六月以内に中間連結貸借対照表等を、その事業年度経過後六月以内に連結貸借対照表等の内容である情報を、五年間継続して電磁的方法により不特定多数の者が提供を受けることができる状態に置く措置をとる"
    en "the bank holding company prescribed in the preceding paragraph takes, as specified by Cabinet Office Order, measures to make the information in its interim consolidated balance sheet, etc. within six months after the end of its interim business year, or in its consolidated balance sheet, etc. within six months after the end of its business year, continuously available to many unspecified persons by electronic means for five years"]
def «第十六条の六_電磁的方法による措置をとつた» (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  «第十六条の六_第五十二条の二十八が適用される外国所在銀行持株会社» w «銀行持株会社» ∧
    «第五十二条の二十八第四項_公告方法が日刊新聞紙に掲載する方法である銀行持株会社» w «銀行持株会社» ∧
    «第五十二条の二十八第五項_内閣府令で定めるところにより措置をとつた» w «書類» ∧
    w.«第五十二条の二十八_措置を五年間継続した» «書類» = true ∧
    ∃ f ∈ (w.«第五十二条の二十八_電磁的方法による措置をとつた日» «書類»).toList,
      («第十六条の六_経過後六月以内» («第五十二条の二十八_書類の末日» w «書類»)).metBy f false = true

instance (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第十六条の六_電磁的方法による措置をとつた» w p d) := by
  unfold «第十六条の六_電磁的方法による措置をとつた»; infer_instance

/-- 第一項（法第五十二条の二十八第五項後段）: 前段の措置をとつた場合には、第三項の規定による公告をしたものと
みなす。書類について、期限内に公告をした又は公告をしたものとみなされる。 -/
@[provision "16_6/1", applies "356AC0000000059:52_28/5" reading "三月以内" "六月以内",
  term "この場合においては、第三項の規定による公告をしたものとみなす"
    en "in this case, the public notice under paragraph (3) is deemed to have been given"]
def «第十六条の六_公告をしたものとみなす» (dl : Deadline) (w : «第五十二条の二十八の事実»)
    («銀行持株会社» : Ref «民法».«人») («書類» : Ref «第五十二条の二十八の書類») : Prop :=
  «第五十二条の二十八第四項_要旨を期限内に公告した» dl w «書類» ∨
    «第十六条の六_電磁的方法による措置をとつた» w «銀行持株会社» «書類»

instance (dl : Deadline) (w : «第五十二条の二十八の事実») (p : Ref «民法».«人») (d : Ref «第五十二条の二十八の書類») :
    Decidable («第十六条の六_公告をしたものとみなす» dl w p d) := by
  unfold «第十六条の六_公告をしたものとみなす»; infer_instance

end «銀行法施行令»
