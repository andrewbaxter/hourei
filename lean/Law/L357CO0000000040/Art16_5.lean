import Horei
import Law.L129AC0000000089.Art141
import Law.L323AC0000000120.Organs
import Law.L410AC1000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_17
import Law.L357CO0000000040.Art16_4

/-! # 銀行法施行令 第十六条の五（外国の特定持株会社に係る届出の期限に関する特例）

法第五十二条の十七第二項の特定持株会社が銀行を子会社とする外国の持株会社である場合の届出期限の特例
（事業年度経過後三月以内に代えて六月以内、ただし書の金融庁長官の承認による延長）を符号化する。

* 特定持株会社であるかは法第五十二条の十七の `«特定持株会社»`（取引等の前の状況、取引等の後の状況、会社、
  取引等）により、銀行を子会社とする外国の持株会社であるかは施行令第十六条の四の
  `«第十六条の四_銀行を子会社とする外国の持株会社»` を取引等の後の状況における同じ会社について判断する。
* 法第五十二条の十七第二項の届出義務は期間（三月）を `«特定持株会社の届出期間»` に固定しているので、本条の
  期限（六月以内。ただし書の延長があればその期限）で届出義務を書き直す。届出の日は同条の事実の
  `«持株会社になつた旨を届け出た日»` を用い、期間の末日は民法第百四十一条（`«民法».«期間の末日»`）により、行政機関の休日による
  繰延べも同条と同じく行う。本条が適用されない
  特定持株会社については法の届出義務をそのまま呼ぶ（`«第十六条の五_特例適用後の特定持株会社の届出義務»`）。
* ただし書の「本国（設立に当たつて準拠した法令を制定した国）の商業帳簿の作成に関する法令又は慣行その他の正当な
  事由により当該六月以内に届出をすることができない」は判断を要する事項（open）とし、本国はその判断の中で考慮
  される。延長の承認（承認された延長後の期限）は入力とする。

読み方（関係による符号化。`Horei.Relation`）:

* 持株会社は人（`Ref «民法».«人»`）、持株会社になる原因の事由は法第五十二条の十七の実体
  `«持株会社となる取引等»` である。正当な事由と延長後の期限はその取引等（届出）の事実として本条の状況
  `«第十六条の五の事実»`（法第五十二条の十七の状況を拡張する。）に置く（参照符号化は法第五十二条の十七の事実の
  記録を値として持つていた。）。行政機関の休日は誰の事実でもないので、法第五十二条の十七と同じく規定の引数とする。
* 本条は届出の相手方を「金融庁長官」と名指すので、本条の届出義務は金融庁長官（`«金融庁設置法».«金融庁長官»`）に
  対して負う（法第五十九条による権限の委任を経ない。）。参照符号化は期限だけを返していたが、義務者と相手方を
  示す `Duty` とした。
-/


open Horei «銀行法»

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 事実 -/

/-- 第一項: 特定持株会社が銀行を子会社とする外国の持株会社である場合の届出に関する事実（法第五十二条の十七の
取引等の後の状況に、取引等ごとのただし書の事実を加えたもの）。 -/
@[provision "16_5/1", situation]
structure «第十六条の五の事実» extends «第五十二条の十七の事実» where
  /-- ただし書: その取引等についての届出を、本国（当該外国の持株会社の設立に当たつて準拠した法令を制定した国）の
  商業帳簿の作成に関する法令又は慣行その他の正当な事由により、当該六月以内にすることができないか（判断を要する
  事項）。 -/
  «第十六条の五_正当な事由により六月以内に届出をすることができない» : Ref «持株会社となる取引等» → Bool
  /-- ただし書: その取引等についての届出の期限を金融庁長官の承認を受けて延長した場合の延長後の期限（承認を受けて
  いなければ none）。 -/
  «第十六条の五_金融庁長官の承認を受けて延長した届出の期限» : Ref «持株会社となる取引等» → Option Date
attribute [provision "16_5/1", term "その本国（当該銀行を子会社とする外国の持株会社の設立に当たつて準拠した法令を制定した国をいう。）の商業帳簿の作成に関する法令又は慣行その他の正当な事由により、当該六月以内にその届出をすることができない" en "cannot make the notification within the six months owing to the laws or practices on preparing commercial books of its home country (the country that enacted the laws under which the foreign holding company was incorporated) or other justifiable grounds"] «銀行法施行令».«第十六条の五の事実».«第十六条の五_正当な事由により六月以内に届出をすることができない»
attribute [provision "16_5/1", term "金融庁長官の承認を受けてその期限を延長" en "extend the deadline with the approval of the Commissioner of the Financial Services Agency"] «銀行法施行令».«第十六条の五の事実».«第十六条の五_金融庁長官の承認を受けて延長した届出の期限»

/-! ## 本条の適用 -/

/-- 第一項: 法第五十二条の十七第二項に規定する特定持株会社が銀行を子会社とする外国の持株会社である（取引等の
後の状況において、当該会社が銀行を子会社とする外国の持株会社に当たる。）。 -/
@[provision "16_5/1", term "法第五十二条の十七第二項に規定する特定持株会社が銀行を子会社とする外国の持株会社である場合には" en "where the specified holding company prescribed in Article 52-17(2) of the Act is a foreign holding company having a bank as its subsidiary"]
def «第十六条の五_外国の特定持株会社» («取引等の前» : «持株会社の事実») (w : «第十六条の五の事実»)
    («特定持株会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») : Prop :=
  «銀行法».«特定持株会社» «取引等の前» w.«to第五十二条の十七の事実» «特定持株会社» «取引等» ∧
    «第十六条の四_銀行を子会社とする外国の持株会社» w.«to持株会社の事実» «特定持株会社»

instance («取引等の前» : «持株会社の事実») (w : «第十六条の五の事実») (p : Ref «民法».«人»)
    (t : Ref «持株会社となる取引等») : Decidable («第十六条の五_外国の特定持株会社» «取引等の前» w p t) := by
  unfold «第十六条の五_外国の特定持株会社»; infer_instance

/-! ## 届出の期限 -/

/-- 第一項本文: 届出の期間（事由の生じた日の属する事業年度経過後六月以内）。 -/
@[provision "16_5/1", term "同項に規定する事由の生じた日の属する事業年度経過後六月以内"
    en "within six months after the end of the business year that includes the day on which the event prescribed in that paragraph occurred"]
def «第十六条の五_届出期間» : Period := .months 6

/-- 第一項ただし書: 本国の商業帳簿の作成に関する法令又は慣行その他の正当な事由により、当該六月以内にその届出を
することができない（判断を要する事項）。 -/
@[provision "16_5/1", term "その本国（当該銀行を子会社とする外国の持株会社の設立に当たつて準拠した法令を制定した国をいう。）の商業帳簿の作成に関する法令又は慣行その他の正当な事由により、当該六月以内にその届出をすることができない" en "cannot make the notification within the six months owing to the laws or practices on preparing commercial books of its home country or other justifiable grounds" status "open"]
def «第十六条の五_正当な事由により六月以内に届出をすることができない» (w : «第十六条の五の事実»)
    («取引等» : Ref «持株会社となる取引等») : Prop :=
  w.«第十六条の五_正当な事由により六月以内に届出をすることができない» «取引等» = true

instance (w : «第十六条の五の事実») (t : Ref «持株会社となる取引等») :
    Decidable («第十六条の五_正当な事由により六月以内に届出をすることができない» w t) := by
  unfold «第十六条の五_正当な事由により六月以内に届出をすることができない»; infer_instance

/-- 第一項ただし書: 正当な事由により六月以内に届出をすることができない場合に、金融庁長官の承認を受けて延長した
期限（その場合でなければ、又は承認を受けていなければ none）。 -/
@[provision "16_5/1", term "ただし、その本国（当該銀行を子会社とする外国の持株会社の設立に当たつて準拠した法令を制定した国をいう。）の商業帳簿の作成に関する法令又は慣行その他の正当な事由により、当該六月以内にその届出をすることができない場合には、金融庁長官の承認を受けてその期限を延長することができる" en "provided, however, that where it cannot make the notification within the six months owing to such grounds, it may extend the deadline with the approval of the Commissioner of the Financial Services Agency"]
def «第十六条の五_延長後の届出の期限» (w : «第十六条の五の事実») («取引等» : Ref «持株会社となる取引等») :
    Option Date :=
  if «第十六条の五_正当な事由により六月以内に届出をすることができない» w «取引等» then
    w.«第十六条の五_金融庁長官の承認を受けて延長した届出の期限» «取引等»
  else none

/-- 第一項: 銀行を子会社とする外国の持株会社は、法第五十二条の十七第二項の規定にかかわらず、同項に規定する事由
の生じた日の属する事業年度経過後六月以内に、同項に規定する事項を金融庁長官に届け出るものとする（末日が行政
機関の休日に当たるときは翌開庁日まで）。ただし書により金融庁長官の承認を受けて期限を延長したときは、その延長
後の期限までに届け出る。 -/
@[provision "16_5/1", term "法第五十二条の十七第二項に規定する特定持株会社が銀行を子会社とする外国の持株会社である場合には、当該銀行を子会社とする外国の持株会社は、同項の規定にかかわらず、同項に規定する事由の生じた日の属する事業年度経過後六月以内に、同項に規定する事項を金融庁長官に届け出るものとする。ただし、その本国（当該銀行を子会社とする外国の持株会社の設立に当たつて準拠した法令を制定した国をいう。）の商業帳簿の作成に関する法令又は慣行その他の正当な事由により、当該六月以内にその届出をすることができない場合には、金融庁長官の承認を受けてその期限を延長することができる" en "where the specified holding company is a foreign holding company having a bank as its subsidiary, that holding company shall, notwithstanding that paragraph, notify the Commissioner of the Financial Services Agency of the matters prescribed in that paragraph within six months after the end of the business year that includes the day on which the event occurred; provided, however, that it may extend the deadline with the Commissioner's approval where it cannot do so within the six months for justifiable grounds"]
def «第十六条の五_外国の特定持株会社の届出義務» («行政機関の休日» : List Date) («取引等の前» : «持株会社の事実»)
    (w : «第十六条の五の事実») («特定持株会社» : Ref «民法».«人») («取引等» : Ref «持株会社となる取引等») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十六条の五_外国の特定持株会社» «取引等の前» w «特定持株会社» «取引等» then
    some { obligor := .person «特定持株会社»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline :=
             match «第十六条の五_延長後の届出の期限» w «取引等» with
             | some e => .onOrBefore e
             | none =>
               .between (w.«事由の生じた日の属する事業年度の終了の日» «取引等»)
                 (Date.rollForward
                   («民法».«期間の末日» { «期間» := «第十六条の五_届出期間», «期間の初日» := w.«事由の生じた日の属する事業年度の終了の日» «取引等», «午前零時から始まる» := false })
                   «行政機関の休日» true) }
  else none

/-- 第一項: 特定持株会社の届出義務（銀行を子会社とする外国の持株会社であれば本条の期限、そうでなければ法第
五十二条の十七第二項の期限）。 -/
@[provision "16_5/1", term "同項の規定にかかわらず" en "notwithstanding the provisions of that paragraph"]
def «第十六条の五_特例適用後の特定持株会社の届出義務» («行政機関の休日» : List Date)
    («取引等の前» : «持株会社の事実») (w : «第十六条の五の事実») («特定持株会社» : Ref «民法».«人»)
    («取引等» : Ref «持株会社となる取引等») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十六条の五_外国の特定持株会社» «取引等の前» w «特定持株会社» «取引等» then
    «第十六条の五_外国の特定持株会社の届出義務» «行政機関の休日» «取引等の前» w «特定持株会社» «取引等»
  else «特定持株会社の届出義務» «行政機関の休日» «取引等の前» w.«to第五十二条の十七の事実» «特定持株会社» «取引等»

end «銀行法施行令»
