import Horei
import Law.L323AC0000000120.Organs
import Law.L410AC1000000130.Organs
import Law.L411AC0000000089.Organs
import Law.L411AC0000000095.Organs
import Law.L132AC0000000048.Offices
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art19
import Law.L356AC0000000059.Art47
import Law.L356AC0000000059.Art52_17
import Law.L357CO0000000040.Art17_2
import Law.L357CO0000000040.Art17_3
import Law.L357CO0000000040.Art17_4
import Law.L357CO0000000040.Art17_4_2
import Law.L357CO0000000040.Art17_5
import Law.L357M50000040010.Art18
import Law.L416AC0000000075.Bankruptcy

/-! # 銀行法施行規則 第三十七条（経由官庁）

銀行、外国銀行支店、銀行の主要株主等、銀行を子会社とする持株会社、銀行代理業者、電子決済等取扱業者及び電子決済等
代行業者が申請書等を金融庁長官又は財務局長等に提出するときに経由すべき官庁（第一項〜第十項）を符号化する。

* 各項の義務は、経由すべき行政機関を定める定義（`«第三十七条第一項_経由先»` 等。義務が生じないときは none）と、
  それが生じるときの義務（`Option (Duty …)`）とする。義務は提出する者が負い、提出先（金融庁長官、財務局長又は
  福岡財務支局長）に対して負うものとし、期限の定めがないので `.continuing` とする。履行は、経由した行政機関が
  経由すべき行政機関であることで判断する（`«第三十七条_経由の義務を満たす»`）。第二項・第七項〜第十項は共通の内容
  `«第三十七条_財務事務所長等を経由する内容»` を、第一項・第三項〜第六項は `«第三十七条_金融庁長官への提出の経由先»`
  を呼ぶ。第十項は第二項を「本店」を「主たる事務所」と読み替えて準用する。
* 「その他の金融庁長官が別に定めるもの」（第一項・第五項・第六項）、「金融庁長官が別に定める銀行」（第四項）は
  告示への委任（`status "delegated"`）、第三項の「金融庁長官の指定する外国銀行支店」は指定の有無の入力とする。

読み方（関係による符号化。`Horei.Relation`）:

* 一の申請書等の提出は実体（`«第三十七条の申請書等の提出»`）であり、提出する者（人）、提出する書面の別、提出先と
  経由した行政機関（行政機関）、申請書等に係る長官権限の行使（令第十七条の二〜第十七条の四の実体）、金融庁長官が
  別に定めるものに係るかは、その提出の事実である（`«第三十七条の提出の事実»`）。旧符号化の一の記録
  （`«第三十七条の提出»`。提出する者の別ごとに関係者・主体・所在地の管轄を伴う構成子 `«第三十七条_提出者»`）は
  これらの事実と、提出する者を名指す規則の引数に置き換わる。
* 行政機関は `Ref «国家行政組織法».«行政機関»` であり、旧符号化の `«第三十七条_経由する者»`・`«第三十七条_経由の別»`
  （財務局・財務事務所の番号）はなくなつた。所在地を管轄する財務局長（福岡財務支局長）は令第十七条の二の
  `«第十七条の二_所在地を管轄する財務局長等»`（所在地は `«破産法».«破産法第五条第一項の営業所の事実».«営業所の所在地»`）による。財務事務所等の管轄区域は
  都道府県より細かいので、営業所ごとに「その所在地を管轄する財務事務所長等」を事実
  `«第三十七条_所在地を管轄する財務事務所長等»`（管轄区域内になければ none）として問う。「福岡財務支局の管轄区域
  （財務事務所の管轄区域を除く。）」は、財務事務所等の管轄区域内にないときに限り財務局長等を求めることで表す。
  小樽出張所長・北見出張所長は本条が名指すので定数を置く（財務事務所長は個別に名指されないので定数を置かない。）。
* 提出の事実の状況は第十八条の状況（令第十七条の二、法第十九条の報告書、外国銀行支店の事実を含む。）、令第十七条の三
  の状況（持株会社）及び法第二条の銀行主要株主の事実を拡張する。銀行代理業者・電子決済等取扱業者・電子決済等代行業者
  の事実は令第十七条の四・第十七条の四の二・第十七条の五の状況であり、本条の状況がこれらを拡張する（第四十条と同じ）。令第十七条の二・第十七条の三の指定は会社分割等の後の状況も要する。
* 第一項: 銀行は法第二条の `«銀行»`、外国銀行支店を除くことは施行規則第十三条の二の `«外国銀行支店»` でないことで
  表す。本店は令第十七条の二の `«第十七条の二_本店»`。ただし書の「令第十七条の二第四項の規定により金融庁長官が指定
  するもの」は申請書等に係る令第十七条の二の長官権限の行使について同条の `«第十七条の二第四項_金融庁長官の指定する
  もの»` で判断する（第五項・第六項も同じく令第十七条の三・第十七条の四による。）。
* 第三項: 外国銀行支店は施行規則第十三条の二の `«外国銀行支店»`、主たる外国銀行支店は令第十七条の二の本店（外国銀行
  支店にあつては主たる外国銀行支店）。「第十八条第一項に規定する中間業務報告書又は同条第二項に規定する業務報告書」は、
  提出する書面が法第十九条の報告書（`Ref «第十九条の報告書»`）で、その外国銀行支店が作成するものであり、種類が
  中間業務報告書又は業務報告書であるものとする（旧符号化の `«第十八条_報告書の別»` は第十八条の移行でなくなり、
  報告書の種類は法第十九条の `«第十九条の報告書の種類»` による。）。
* 第四項: 申請書等を提出する者の主要株主としての別（保有者になろうとする者、保有者である法人を設立しようとする者、
  保有者）のいずれかとして提出するか（Bool）と、そのときの別と対象の銀行は提出の事実とし、現に保有者であるかは法第二条の
  `«銀行の主要株主基準値以上の数の議決権の保有者»` で判断する。「金融庁長官が別に定める銀行」は銀行についての事実。
* 第五項: 銀行を子会社とする持株会社（であつた会社を含む。）は令第十七条の三の
  `«第十七条の三_銀行を子会社とする持株会社又はであつた会社»`、主たる事務所は `«破産法».«破産法第五条第一項の営業所の事実».«主たる営業所»`。
* 第六項・第七項: 銀行代理業者は法第二条の `«銀行代理業者»`、外国に主たる営業所又は事務所を有するものの除外は
  `«破産法».«外国に主たる営業所を有する»`、主たる営業所又は事務所は令第十七条の四の `«第十七条の四_主たる営業所等»`。
* 第八項: 電子決済等取扱業者は法第二条の `«電子決済等取扱業者»`、主たる営業所（外国電子決済等取扱業者にあつては
  国内における主たる営業所）は令第十七条の四の二の `«第十七条の四の二_主たる営業所»`。
* 第九項: 電子決済等代行業者は法第二条の `«電子決済等代行業者»`、除外（外国法人又は外国に住所を有する個人であつて
  国内に営業所又は事務所を有しない者）と主たる営業所等は令第十七条の五の `«第十七条の五_外国法人又は外国に住所を
  有する個人»`・`«第十七条の五_国内に営業所又は事務所を有しない»`・`«第十七条の五_主たる営業所等»` による（旧符号化は
  法第五十二条の六十一の三十の事実と国内に営業所又は事務所を有するかの入力を用いていた。令第十七条の五が同じ定めを
  持つのでそれを用い、法第五十二条の六十一の三十は import しない。）。
-/


open Horei «銀行法» «銀行法施行令»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"


/-! ## 財務事務所長等 -/

/-- 第一項括弧書: 小樽出張所長（財務事務所等の長）。 -/
@[provision "37/1", term "小樽出張所" en "Otaru Branch Office"]
def «小樽出張所長» : Ref «国家行政組織法».«行政機関» := named% "小樽出張所長"

/-- 第一項括弧書: 北見出張所長（財務事務所等の長）。 -/
@[provision "37/1", term "北見出張所" en "Kitami Branch Office"]
def «北見出張所長» : Ref «国家行政組織法».«行政機関» := named% "北見出張所長"

/-! ## 事実 -/

/-- 第一項〜第十項: 一の申請書等の提出。 -/
@[provision "37/1", term "提出" context "を金融庁長官に提出するときは" en "submission", entity]
structure «第三十七条の申請書等の提出» where
  deriving Repr, DecidableEq

/-- 第四項: 申請書等を提出する者の、銀行の主要株主基準値以上の数の議決権の保有に係る別（対象の銀行を伴う）。 -/
@[provision "37/4"]
inductive «第三十七条第四項_主要株主の別» where
  /-- その銀行の主要株主基準値以上の数の議決権の保有者になろうとする者。 -/
  | «保有者になろうとする者» («第三十七条第四項_保有しようとする銀行» : Ref «民法».«人»)
  /-- その銀行の主要株主基準値以上の数の議決権の保有者である会社その他の法人を設立しようとする者。 -/
  | «保有者である法人を設立しようとする者» («第三十七条第四項_設立する法人が保有する銀行» : Ref «民法».«人»)
  /-- その銀行の主要株主基準値以上の数の議決権の保有者として提出する者（保有者であるかは法第二条で判断する。）。 -/
  | «保有者» («第三十七条第四項_保有している銀行» : Ref «民法».«人»)
  deriving Repr, DecidableEq
attribute [provision "37/4", term "銀行の主要株主基準値以上の数の議決権の保有者になろうとする者" en "person intending to become a holder of voting rights in a bank at or above the major shareholder threshold"] «銀行法施行規則».«第三十七条第四項_主要株主の別».«保有者になろうとする者»
attribute [provision "37/4", term "銀行の主要株主基準値以上の数の議決権の保有者である会社その他の法人を設立しようとする者" en "person intending to incorporate a company or other corporation holding voting rights in a bank at or above the major shareholder threshold"] «銀行法施行規則».«第三十七条第四項_主要株主の別».«保有者である法人を設立しようとする者»
attribute [provision "37/4", term "銀行の主要株主基準値以上の数の議決権の保有者" context "銀行の主要株主基準値以上の数の議決権の保有者は" en "holder of voting rights in a bank at or above the major shareholder threshold"] «銀行法施行規則».«第三十七条第四項_主要株主の別».«保有者»

/-- 第三十七条の判断に必要な、申請書等の提出とその経由に関する事実、財務事務所等の管轄、外国銀行支店に対する指定、
主要株主と金融庁長官が別に定める銀行に関する事実。第十八条の状況（令第十七条の二の事実、法第十九条の報告書を含む。）、
令第十七条の三の状況、法第二条の銀行主要株主の事実並びに令第十七条の四・第十七条の四の二・第十七条の五の状況（銀行代理業者・
電子決済等取扱業者・電子決済等代行業者とその営業所の事実）を拡張する。 -/
@[provision "37", situation]
structure «第三十七条の提出の事実» extends «第十八条の事実», «第十七条の三の事実», «銀行主要株主の事実»,
    «銀行法施行令».«第十七条の四の事実», «銀行法施行令».«第十七条の四の二の事実», «銀行法施行令».«第十七条の五の事実» where
  /-- 申請書等を提出する者。 -/
  «第三十七条_提出する者» : Ref «第三十七条の申請書等の提出» → Ref «民法».«人»
  /-- 提出する書面が、申請書、業務報告書その他この府令に規定する書面であるか。 -/
  «第三十七条_この府令に規定する書面» : Ref «第三十七条の申請書等の提出» → Bool
  /-- 第三項: 提出する書面である法第十九条の報告書（法第十九条の報告書でなければ none）。 -/
  «第三十七条第三項_提出する報告書» : Ref «第三十七条の申請書等の提出» → Option (Ref «第十九条の報告書»)
  /-- 提出先（金融庁長官、財務局長又は福岡財務支局長）。 -/
  «第三十七条_提出先» : Ref «第三十七条の申請書等の提出» → Ref «国家行政組織法».«行政機関»
  /-- 第一項ただし書: 当該申請書等に係る令第十七条の二の長官権限の行使（係るものがなければ none）。 -/
  «第三十七条第一項_申請書等に係る令第十七条の二の長官権限の行使» :
    Ref «第三十七条の申請書等の提出» → Option (Ref «第十七条の二の長官権限の行使»)
  /-- 第五項ただし書: 当該申請書等に係る令第十七条の三の長官権限の行使（係るものがなければ none）。 -/
  «第三十七条第五項_申請書等に係る令第十七条の三の長官権限の行使» :
    Ref «第三十七条の申請書等の提出» → Option (Ref «第十七条の二の長官権限の行使»)
  /-- 第六項ただし書: 当該申請書等に係る令第十七条の四の長官権限の行使（係るものがなければ none）。 -/
  «第三十七条第六項_申請書等に係る令第十七条の四の長官権限の行使» :
    Ref «第三十七条の申請書等の提出» → Option (Ref «第十七条の四の長官権限の行使»)
  /-- 当該申請書等が、金融庁長官が別に定めるもの（告示）に係るものであるか（委任事項）。 -/
  «第三十七条_金融庁長官が別に定めるものに係る申請書等である» : Ref «第三十七条の申請書等の提出» → Bool
  /-- 経由した行政機関（経由せずに提出したときは none）。 -/
  «第三十七条_経由した行政機関» : Ref «第三十七条の申請書等の提出» → Option (Ref «国家行政組織法».«行政機関»)
  /-- その営業所又は事務所の所在地を管轄する財務事務所長等（財務事務所長、小樽出張所長又は北見出張所長。所在地が
  財務事務所等の管轄区域内になければ none）。 -/
  «第三十七条_所在地を管轄する財務事務所長等» :
    Ref «商法».«営業所» → Option (Ref «国家行政組織法».«行政機関»)
  /-- 第三項ただし書: 金融庁長官が、当該外国銀行支店を指定しているか。 -/
  «第三十七条第三項_金融庁長官が指定している» : Ref «民法».«人» → Bool
  /-- 第四項: 申請書等を提出する者が、銀行の主要株主基準値以上の数の議決権の保有者になろうとする者、その保有者である
  会社その他の法人を設立しようとする者又はその保有者のいずれかとして提出するか。 -/
  «第三十七条第四項_提出する者が主要株主等である» : Ref «第三十七条の申請書等の提出» → Bool
  /-- 第四項: 申請書等を提出する者の主要株主としての別と対象の銀行（主要株主等であるときにのみ読む。）。 -/
  «第三十七条第四項_提出する者の主要株主としての別» :
    Ref «第三十七条の申請書等の提出» → «第三十七条第四項_主要株主の別»
  /-- 第四項ただし書: その銀行が、金融庁長官が別に定める銀行（告示）であるか（委任事項）。 -/
  «第三十七条第四項_金融庁長官が別に定める銀行である» : Ref «民法».«人» → Bool
attribute [provision "37/4", term "申請書等を金融庁長官に提出する" en "submits the applications etc. to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条_提出する者»
attribute [provision "37/1", term "申請書、業務報告書その他この府令に規定する書面" en "applications, business reports and other documents provided for in this Ordinance"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条_この府令に規定する書面»
attribute [provision "37/3", term "第十八条第一項に規定する中間業務報告書又は同条第二項に規定する業務報告書" en "interim business report under Article 18(1) or business report under paragraph (2) of that Article"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条第三項_提出する報告書»
attribute [provision "37/2", term "申請書等を財務局長又は福岡財務支局長に提出する" en "submits the applications etc. to the Director-General of a Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条_提出先»
attribute [provision "37/1", term "令第十七条の二第四項の規定により金融庁長官が指定するもの" en "those designated by the Commissioner under Article 17-2(4) of the Order"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条第一項_申請書等に係る令第十七条の二の長官権限の行使»
attribute [provision "37/5", term "令第十七条の三第四項の規定により金融庁長官が指定するもの" en "those designated by the Commissioner under Article 17-3(4) of the Order"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条第五項_申請書等に係る令第十七条の三の長官権限の行使»
attribute [provision "37/6", term "令第十七条の四第四項の規定により金融庁長官が指定するもの" en "those designated by the Commissioner under Article 17-4(4) of the Order"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条第六項_申請書等に係る令第十七条の四の長官権限の行使»
attribute [provision "37/1", term "金融庁長官が別に定めるもの" actor "金融庁長官" en "those specified separately by the Commissioner of the Financial Services Agency" status "delegated"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条_金融庁長官が別に定めるものに係る申請書等である»
attribute [provision "37/1", term "を経由して提出" en "submitted through"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条_経由した行政機関»
attribute [provision "37/1", term "当該所在地が財務事務所、小樽出張所又は北見出張所（以下この条において「財務事務所等」という。）の管轄区域内にある場合にあつては当該財務事務所長又は出張所長（以下この条において「財務事務所長等」という" en "where the location is within the jurisdiction of a local finance office, the Otaru Branch Office or the Kitami Branch Office (finance offices etc.), the head of that office (heads of finance offices etc.)"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条_所在地を管轄する財務事務所長等»
attribute [provision "37/3", term "金融庁長官の指定する外国銀行支店" actor "金融庁長官" en "foreign bank branch designated by the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条第三項_金融庁長官が指定している»
attribute [provision "37/4", term "銀行の主要株主基準値以上の数の議決権の保有者になろうとする者又は銀行の主要株主基準値以上の数の議決権の保有者である会社その他の法人を設立しようとする者若しくは銀行の主要株主基準値以上の数の議決権の保有者" en "is a person intending to become a holder of voting rights in a bank at or above the major shareholder threshold, a person intending to incorporate a company or other corporation that is such a holder, or such a holder"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条第四項_提出する者が主要株主等である»
attribute [provision "37/4", term "金融庁長官が別に定める銀行" actor "金融庁長官" en "bank specified separately by the Commissioner of the Financial Services Agency" status "delegated"] «銀行法施行規則».«第三十七条の提出の事実».«第三十七条第四項_金融庁長官が別に定める銀行である»

/-! ## 共通 -/

/-- 第一項括弧書: 所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内に
ある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等と
する。）。営業所（所在地 l にあるもの）について（定まらないときは none）。 -/
@[provision "37/1", term "所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所、小樽出張所又は北見出張所（以下この条において「財務事務所等」という。）の管轄区域内にある場合にあつては当該財務事務所長又は出張所長（以下この条において「財務事務所長等」という。）とする。）"
    en "Director-General of the Local Finance Bureau having jurisdiction over the location (or the Fukuoka Local Finance Branch Bureau, or the head of the finance office etc.)"]
def «第三十七条_所在地を管轄する財務局長等» (w : «第三十七条の提出の事実») («所在地» : «商法».«所在地»)
    («営業所» : Ref «商法».«営業所») : Option (Ref «国家行政組織法».«行政機関») :=
  match w.«第三十七条_所在地を管轄する財務事務所長等» «営業所» with
  | some o => some o
  | none => «第十七条の二_所在地を管轄する財務局長等» «所在地»

/-- 第一項括弧書: 申請書等（申請書、業務報告書その他この府令に規定する書面。第六項及び第七項を除く。）である。 -/
@[provision "37/1", term "申請書、業務報告書その他この府令に規定する書面（第六項及び第七項を除き、以下この条において「申請書等」という"
    en "applications, business reports and other documents provided for in this Ordinance (\"applications etc.\")"]
def «第三十七条_申請書等» (w : «第三十七条の提出の事実») («提出» : Ref «第三十七条の申請書等の提出») : Prop :=
  w.«第三十七条_この府令に規定する書面» «提出» = true

instance (w : «第三十七条の提出の事実») (x : Ref «第三十七条の申請書等の提出») :
    Decidable («第三十七条_申請書等» w x) := by
  unfold «第三十七条_申請書等»; infer_instance

/-- 第二項・第七項〜第九項: 申請書等を財務局長又は福岡財務支局長（沖縄総合事務局長を除く。）に提出する場合において。 -/
@[provision "37/2", term "申請書等を財務局長又は福岡財務支局長に提出する場合において"
    en "where submitting the applications etc. to the Director-General of a Local Finance Bureau or of the Fukuoka Local Finance Branch Bureau"]
def «第三十七条_財務局長又は福岡財務支局長に提出する» (w : «第三十七条の提出の事実»)
    («提出» : Ref «第三十七条の申請書等の提出») : Prop :=
  «内閣府設置法».«財務局長又は財務支局長» (w.«第三十七条_提出先» «提出») ∧
  w.«第三十七条_提出先» «提出» ≠ «内閣府設置法».«沖縄総合事務局長»

instance (w : «第三十七条の提出の事実») (x : Ref «第三十七条の申請書等の提出») :
    Decidable («第三十七条_財務局長又は福岡財務支局長に提出する» w x) := by
  unfold «第三十七条_財務局長又は福岡財務支局長に提出する»; infer_instance

/-- 金融庁長官が別に定めるもの（告示）に係る申請書等である（第一項・第五項・第六項ただし書。委任事項）。 -/
@[provision "37/1", term "金融庁長官が別に定めるもの" actor "金融庁長官"
    en "those specified separately by the Commissioner of the Financial Services Agency" status "delegated"]
def «第三十七条_金融庁長官が別に定めるもの» (w : «第三十七条の提出の事実») («提出» : Ref «第三十七条の申請書等の提出») :
    Prop :=
  w.«第三十七条_金融庁長官が別に定めるものに係る申請書等である» «提出» = true

instance (w : «第三十七条の提出の事実») (x : Ref «第三十七条の申請書等の提出») :
    Decidable («第三十七条_金融庁長官が別に定めるもの» w x) := by
  unfold «第三十七条_金融庁長官が別に定めるもの»; infer_instance

/-! ## 第一項・第二項 銀行 -/

/-- 第一項括弧書: 銀行（外国銀行支店を除く。以下この条において同じ。）である。 -/
@[provision "37/1", term "銀行（外国銀行支店を除く。以下この条において同じ。）"
    en "bank (excluding foreign bank branches; the same applies hereinafter in this Article)"]
def «第三十七条_銀行» (w : «第三十七条の提出の事実») («銀行» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ ¬ «外国銀行支店» w.«to第四十七条の外国銀行の事実» «銀行»

instance (w : «第三十七条の提出の事実») (p : Ref «民法».«人») : Decidable («第三十七条_銀行» w p) := by
  unfold «第三十七条_銀行»; infer_instance

/-- 第一項: 当該銀行の本店の所在地を管轄する財務局長（福岡財務支局長、財務事務所長等）。 -/
@[provision "37/1", term "当該銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所、小樽出張所又は北見出張所（以下この条において「財務事務所等」という。）の管轄区域内にある場合にあつては当該財務事務所長又は出張所長（以下この条において「財務事務所長等」という。）とする。）"
    en "Director-General of the Local Finance Bureau having jurisdiction over the location of the bank's head office (or the Fukuoka Local Finance Branch Bureau, or the head of the finance office etc.)"]
def «第三十七条第一項_本店の所在地を管轄する財務局長等» (w : «第三十七条の提出の事実») («銀行» : Ref «民法».«人») :
    Option (Ref «国家行政組織法».«行政機関») :=
  («第十七条の二_本店» w.«to第十七条の二の事実» «銀行»).bind
    (fun o => «第三十七条_所在地を管轄する財務局長等» w (w.«営業所の所在地» o) o)

/-- 第一項ただし書: 令第十七条の二第四項の規定により金融庁長官が指定するものに係る申請書等である。 -/
@[provision "37/1", term "令第十七条の二第四項の規定により金融庁長官が指定するもの"
    en "those designated by the Commissioner under Article 17-2(4) of the Order"]
def «第三十七条第一項_令第十七条の二第四項の指定に係る» (w : «第三十七条の提出の事実»)
    («会社分割等の後» : «第十六条の二の事実») («提出» : Ref «第三十七条の申請書等の提出») («判断の日» : Date) : Prop :=
  match w.«第三十七条第一項_申請書等に係る令第十七条の二の長官権限の行使» «提出» with
  | some e => «第十七条の二第四項_金融庁長官の指定するもの» w.«to第十七条の二の事実» «会社分割等の後» e «判断の日»
  | none => False

instance (w : «第三十七条の提出の事実») (u : «第十六条の二の事実») (x : Ref «第三十七条の申請書等の提出») (d : Date) :
    Decidable («第三十七条第一項_令第十七条の二第四項の指定に係る» w u x d) := by
  unfold «第三十七条第一項_令第十七条の二第四項の指定に係る»; split <;> infer_instance

/-- 第一項ただし書: 令第十七条の二第四項の規定により金融庁長官が指定するものその他の金融庁長官が別に定めるものに係る
申請書等については、この限りでない。 -/
@[provision "37/1", term "ただし、令第十七条の二第四項の規定により金融庁長官が指定するものその他の金融庁長官が別に定めるものに係る申請書等については、この限りでない"
    en "provided, however, that this does not apply to applications etc. relating to those designated by the Commissioner under Article 17-2(4) of the Order or otherwise specified separately by the Commissioner"]
def «第三十七条第一項ただし書» (w : «第三十七条の提出の事実») («会社分割等の後» : «第十六条の二の事実»)
    («提出» : Ref «第三十七条の申請書等の提出») («判断の日» : Date) : Prop :=
  «第三十七条第一項_令第十七条の二第四項の指定に係る» w «会社分割等の後» «提出» «判断の日» ∨
  «第三十七条_金融庁長官が別に定めるもの» w «提出»

instance (w : «第三十七条の提出の事実») (u : «第十六条の二の事実») (x : Ref «第三十七条の申請書等の提出») (d : Date) :
    Decidable («第三十七条第一項ただし書» w u x d) := by
  unfold «第三十七条第一項ただし書»; infer_instance

/-- 第一項本文: 銀行（外国銀行支店を除く。）は、申請書等を金融庁長官に提出するときは、当該銀行の本店の所在地を管轄する
財務局長（福岡財務支局長、財務事務所長等）を経由する。経由すべき者（該当しなければ none）。ただし書は義務で判断する。 -/
@[provision "37/1", term "銀行（外国銀行支店を除く。以下この条において同じ。）は、申請書、業務報告書その他この府令に規定する書面（第六項及び第七項を除き、以下この条において「申請書等」という。）を金融庁長官に提出するときは、当該銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所、小樽出張所又は北見出張所（以下この条において「財務事務所等」という。）の管轄区域内にある場合にあつては当該財務事務所長又は出張所長（以下この条において「財務事務所長等」という。）とする。）"
    en "a bank submitting applications etc. to the Commissioner, through the Director-General of the Local Finance Bureau having jurisdiction over its head office"]
def «第三十七条第一項_経由先» (w : «第三十七条の提出の事実») («銀行» : Ref «民法».«人»)
    («提出» : Ref «第三十七条の申請書等の提出») : Option (Ref «国家行政組織法».«行政機関») :=
  if w.«第三十七条_提出する者» «提出» = «銀行» ∧ «第三十七条_銀行» w «銀行» ∧ «第三十七条_申請書等» w «提出» ∧
      w.«第三十七条_提出先» «提出» = «金融庁設置法».«金融庁長官» then
    «第三十七条第一項_本店の所在地を管轄する財務局長等» w «銀行»
  else none

/-- 第一項: 銀行は、申請書等を金融庁長官に提出するときは、当該銀行の本店の所在地を管轄する財務局長等を経由して提出
しなければならない（期限の定めがない。）。ただし書の申請書等については、この限りでない。 -/
@[provision "37/1", term "銀行（外国銀行支店を除く。以下この条において同じ。）は、申請書、業務報告書その他この府令に規定する書面（第六項及び第七項を除き、以下この条において「申請書等」という。）を金融庁長官に提出するときは、当該銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所、小樽出張所又は北見出張所（以下この条において「財務事務所等」という。）の管轄区域内にある場合にあつては当該財務事務所長又は出張所長（以下この条において「財務事務所長等」という。）とする。）を経由して提出しなければならない。ただし、令第十七条の二第四項の規定により金融庁長官が指定するものその他の金融庁長官が別に定めるものに係る申請書等については、この限りでない"
    en "a bank must submit applications etc. to the Commissioner through the Director-General of the Local Finance Bureau having jurisdiction over its head office, except those designated or specified separately by the Commissioner"]
def «第三十七条第一項_経由義務» (w : «第三十七条の提出の事実») («会社分割等の後» : «第十六条の二の事実»)
    («銀行» : Ref «民法».«人») («提出» : Ref «第三十七条の申請書等の提出») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十七条第一項ただし書» w «会社分割等の後» «提出» «判断の日» then none
  else («第三十七条第一項_経由先» w «銀行» «提出»).map (fun _ =>
    { obligor := .person (w.«第三十七条_提出する者» «提出»)
      owedTo := .organ (w.«第三十七条_提出先» «提出»)
      deadline := .continuing })

/-- 第二項: 銀行は、申請書等を財務局長又は福岡財務支局長に提出する場合において、当該銀行の本店の所在地を管轄する
財務事務所長等があるときは、当該財務事務所長等を経由する。経由すべき者（該当しなければ none）。 -/
@[provision "37/2", term "銀行は、申請書等を財務局長又は福岡財務支局長に提出する場合において、当該銀行の本店の所在地を管轄する財務事務所長等があるときは、当該財務事務所長等"
    en "a bank submitting applications etc. to a Local Finance Bureau, through the head of the finance office etc. having jurisdiction over its head office"]
def «第三十七条第二項_経由先» (w : «第三十七条の提出の事実») («銀行» : Ref «民法».«人»)
    («提出» : Ref «第三十七条の申請書等の提出») : Option (Ref «国家行政組織法».«行政機関») :=
  if w.«第三十七条_提出する者» «提出» = «銀行» ∧ «第三十七条_銀行» w «銀行» ∧ «第三十七条_申請書等» w «提出» ∧
      «第三十七条_財務局長又は福岡財務支局長に提出する» w «提出» then
    («第十七条の二_本店» w.«to第十七条の二の事実» «銀行»).bind w.«第三十七条_所在地を管轄する財務事務所長等»
  else none

/-- 第二項: 財務事務所長等を経由して提出する義務（期限の定めがない。）。 -/
@[provision "37/2", term "銀行は、申請書等を財務局長又は福岡財務支局長に提出する場合において、当該銀行の本店の所在地を管轄する財務事務所長等があるときは、当該財務事務所長等を経由して提出しなければならない"
    en "a bank must submit applications etc. to a Local Finance Bureau through the head of the finance office etc. having jurisdiction over its head office, if any"]
def «第三十七条第二項_経由義務» (w : «第三十七条の提出の事実») («銀行» : Ref «民法».«人»)
    («提出» : Ref «第三十七条の申請書等の提出») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  («第三十七条第二項_経由先» w «銀行» «提出»).map (fun _ =>
    { obligor := .person (w.«第三十七条_提出する者» «提出»)
      owedTo := .organ (w.«第三十七条_提出先» «提出»)
      deadline := .continuing })

/-! ## 第三項 外国銀行支店 -/

/-- 第三項: 第十八条第一項に規定する中間業務報告書又は同条第二項に規定する業務報告書（法第十九条の報告書で、当該
外国銀行支店が作成するもの）である。 -/
@[provision "37/3", term "第十八条第一項に規定する中間業務報告書又は同条第二項に規定する業務報告書"
    en "interim business report under Article 18(1) or business report under paragraph (2) of that Article"]
def «第三十七条第三項_業務報告書等» (w : «第三十七条の提出の事実») («外国銀行支店» : Ref «民法».«人»)
    («提出» : Ref «第三十七条の申請書等の提出») : Prop :=
  match w.«第三十七条第三項_提出する報告書» «提出» with
  | some r =>
    w.«業務報告書を作成する者» r = «外国銀行支店» ∧
    (w.«第十九条_報告書の種類» r = .«中間業務報告書» ∨ w.«第十九条_報告書の種類» r = .«業務報告書»)
  | none => False

instance (w : «第三十七条の提出の事実») (p : Ref «民法».«人») (x : Ref «第三十七条の申請書等の提出») :
    Decidable («第三十七条第三項_業務報告書等» w p x) := by
  unfold «第三十七条第三項_業務報告書等»; split <;> infer_instance

/-- 第三項ただし書: 金融庁長官の指定する外国銀行支店である。 -/
@[provision "37/3", term "金融庁長官の指定する外国銀行支店" actor "金融庁長官"
    en "foreign bank branch designated by the Commissioner of the Financial Services Agency"]
def «第三十七条第三項_金融庁長官の指定する外国銀行支店» (w : «第三十七条の提出の事実»)
    («外国銀行支店» : Ref «民法».«人») : Prop :=
  w.«第三十七条第三項_金融庁長官が指定している» «外国銀行支店» = true

instance (w : «第三十七条の提出の事実») (p : Ref «民法».«人») :
    Decidable («第三十七条第三項_金融庁長官の指定する外国銀行支店» w p) := by
  unfold «第三十七条第三項_金融庁長官の指定する外国銀行支店»; infer_instance

/-- 第三項ただし書: 金融庁長官の指定する外国銀行支店については、この限りでない。 -/
@[provision "37/3", term "ただし、金融庁長官の指定する外国銀行支店については、この限りでない"
    en "provided, however, that this does not apply to a foreign bank branch designated by the Commissioner"]
def «第三十七条第三項ただし書» (w : «第三十七条の提出の事実») («外国銀行支店» : Ref «民法».«人») : Prop :=
  «第三十七条第三項_金融庁長官の指定する外国銀行支店» w «外国銀行支店»

instance (w : «第三十七条の提出の事実») (p : Ref «民法».«人») : Decidable («第三十七条第三項ただし書» w p) := by
  unfold «第三十七条第三項ただし書»; infer_instance

/-- 第三項: 主たる外国銀行支店の所在地を管轄する財務局長（福岡財務支局長、財務事務所長等）。主たる外国銀行支店は
令第十七条の二の本店（外国銀行支店にあつては主たる外国銀行支店）。 -/
@[provision "37/3", term "主たる外国銀行支店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）"
    en "Director-General of the Local Finance Bureau having jurisdiction over the principal foreign bank branch (or the Fukuoka Local Finance Branch Bureau, or the head of the finance office etc.)"]
def «第三十七条第三項_主たる外国銀行支店の所在地を管轄する財務局長等» (w : «第三十七条の提出の事実»)
    («外国銀行支店» : Ref «民法».«人») : Option (Ref «国家行政組織法».«行政機関») :=
  («第十七条の二_本店» w.«to第十七条の二の事実» «外国銀行支店»).bind
    (fun o => «第三十七条_所在地を管轄する財務局長等» w (w.«営業所の所在地» o) o)

/-- 第三項本文: 外国銀行支店は、中間業務報告書又は業務報告書を金融庁長官に提出するときは、主たる外国銀行支店の所在地を
管轄する財務局長（福岡財務支局長、財務事務所長等）を経由する。経由すべき者（該当しなければ none）。 -/
@[provision "37/3", term "外国銀行支店は、第十八条第一項に規定する中間業務報告書又は同条第二項に規定する業務報告書を金融庁長官に提出するときは、主たる外国銀行支店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）"
    en "a foreign bank branch submitting interim or annual business reports to the Commissioner, through the Director-General having jurisdiction over its principal branch"]
def «第三十七条第三項_経由先» (w : «第三十七条の提出の事実») («外国銀行支店» : Ref «民法».«人»)
    («提出» : Ref «第三十七条の申請書等の提出») : Option (Ref «国家行政組織法».«行政機関») :=
  if w.«第三十七条_提出する者» «提出» = «外国銀行支店» ∧
      «銀行法施行規則».«外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行支店» ∧
      «第三十七条第三項_業務報告書等» w «外国銀行支店» «提出» ∧
      w.«第三十七条_提出先» «提出» = «金融庁設置法».«金融庁長官» then
    «第三十七条第三項_主たる外国銀行支店の所在地を管轄する財務局長等» w «外国銀行支店»
  else none

/-- 第三項: 主たる外国銀行支店の所在地を管轄する財務局長等を経由して提出する義務（期限の定めがない。）。ただし書の外国
銀行支店については、この限りでない。 -/
@[provision "37/3", term "外国銀行支店は、第十八条第一項に規定する中間業務報告書又は同条第二項に規定する業務報告書を金融庁長官に提出するときは、主たる外国銀行支店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）を経由して提出しなければならない。ただし、金融庁長官の指定する外国銀行支店については、この限りでない"
    en "a foreign bank branch must submit interim or annual business reports to the Commissioner through the Director-General having jurisdiction over its principal branch, unless designated by the Commissioner"]
def «第三十七条第三項_経由義務» (w : «第三十七条の提出の事実») («外国銀行支店» : Ref «民法».«人»)
    («提出» : Ref «第三十七条の申請書等の提出») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十七条第三項ただし書» w «外国銀行支店» then none
  else («第三十七条第三項_経由先» w «外国銀行支店» «提出»).map (fun _ =>
    { obligor := .person (w.«第三十七条_提出する者» «提出»)
      owedTo := .organ (w.«第三十七条_提出先» «提出»)
      deadline := .continuing })

/-! ## 第四項 主要株主等 -/

/-- 第四項: 主要株主基準値以上の数の議決権を保有しようとする銀行又は保有している銀行（提出する者が主要株主等でないときは none）。 -/
@[provision "37/4", term "主要株主基準値以上の数の議決権を保有しようとする銀行又は保有している銀行"
    en "bank in which voting rights at or above the major shareholder threshold are to be held or are held"]
def «第三十七条第四項_保有に係る銀行» (w : «第三十七条の提出の事実») («提出» : Ref «第三十七条の申請書等の提出») :
    Option (Ref «民法».«人») :=
  if w.«第三十七条第四項_提出する者が主要株主等である» «提出» = true then
    match w.«第三十七条第四項_提出する者の主要株主としての別» «提出» with
    | .«保有者になろうとする者» b => some b
    | .«保有者である法人を設立しようとする者» b => some b
    | .«保有者» b => some b
  else none

/-- 第四項ただし書: 金融庁長官が別に定める銀行（告示。委任事項）。 -/
@[provision "37/4", term "金融庁長官が別に定める銀行" actor "金融庁長官"
    en "bank specified separately by the Commissioner of the Financial Services Agency" status "delegated"]
def «第三十七条第四項_金融庁長官が別に定める銀行» (w : «第三十七条の提出の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«第三十七条第四項_金融庁長官が別に定める銀行である» «銀行» = true

instance (w : «第三十七条の提出の事実») (p : Ref «民法».«人») :
    Decidable («第三十七条第四項_金融庁長官が別に定める銀行» w p) := by
  unfold «第三十七条第四項_金融庁長官が別に定める銀行»; infer_instance

/-- 第四項ただし書: 金融庁長官が別に定める銀行に係る申請書等については、この限りでない。 -/
@[provision "37/4", term "ただし、金融庁長官が別に定める銀行に係る申請書等については、この限りでない"
    en "provided, however, that this does not apply to applications etc. relating to banks specified separately by the Commissioner"]
def «第三十七条第四項ただし書» (w : «第三十七条の提出の事実») («提出» : Ref «第三十七条の申請書等の提出») : Prop :=
  ∃ b, «第三十七条第四項_保有に係る銀行» w «提出» = some b ∧ «第三十七条第四項_金融庁長官が別に定める銀行» w b

instance (w : «第三十七条の提出の事実») (x : Ref «第三十七条の申請書等の提出») :
    Decidable («第三十七条第四項ただし書» w x) := by
  unfold «第三十七条第四項ただし書»; infer_instance

/-- 第四項: 保有しようとする銀行又は保有している銀行の本店の所在地を管轄する財務局長（福岡財務支局長、財務事務所長等）。 -/
@[provision "37/4", term "主要株主基準値以上の数の議決権を保有しようとする銀行又は保有している銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）"
    en "Director-General of the Local Finance Bureau having jurisdiction over the head office of the bank whose voting rights are to be held or are held"]
def «第三十七条第四項_銀行の本店の所在地を管轄する財務局長等» (w : «第三十七条の提出の事実»)
    («提出» : Ref «第三十七条の申請書等の提出») : Option (Ref «国家行政組織法».«行政機関») :=
  («第三十七条第四項_保有に係る銀行» w «提出»).bind (fun b => «第三十七条第一項_本店の所在地を管轄する財務局長等» w b)

/-- 第四項本文: 銀行の主要株主基準値以上の数の議決権の保有者になろうとする者又は銀行の主要株主基準値以上の数の議決権の
保有者である会社その他の法人を設立しようとする者若しくは銀行の主要株主基準値以上の数の議決権の保有者（対象は銀行に
限る。保有者であるかは法第二条第九項による。）は、申請書等を金融庁長官に提出するときは、その銀行の本店の所在地を管轄
する財務局長（福岡財務支局長、財務事務所長等）を経由する。経由すべき者（該当しなければ none）。 -/
@[provision "37/4", term "銀行の主要株主基準値以上の数の議決権の保有者になろうとする者又は銀行の主要株主基準値以上の数の議決権の保有者である会社その他の法人を設立しようとする者若しくは銀行の主要株主基準値以上の数の議決権の保有者は、申請書等を金融庁長官に提出するときは、主要株主基準値以上の数の議決権を保有しようとする銀行又は保有している銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）"
    en "a (prospective) major shareholder of a bank submitting applications etc. to the Commissioner, through the Director-General having jurisdiction over the bank's head office"]
def «第三十七条第四項_経由先» (w : «第三十七条の提出の事実») («保有者» : Ref «民法».«人»)
    («提出» : Ref «第三十七条の申請書等の提出») : Option (Ref «国家行政組織法».«行政機関») :=
  let «主要株主等» : Bool :=
    w.«第三十七条第四項_提出する者が主要株主等である» «提出» &&
    match w.«第三十七条第四項_提出する者の主要株主としての別» «提出» with
    | .«保有者になろうとする者» b => decide («銀行法».«銀行» w.«to銀行の事実» b)
    | .«保有者である法人を設立しようとする者» b => decide («銀行法».«銀行» w.«to銀行の事実» b)
    | .«保有者» b =>
      decide («銀行法».«銀行» w.«to銀行の事実» b ∧
        «銀行の主要株主基準値以上の数の議決権の保有者» w.«to銀行主要株主の事実» «保有者» b)
  if w.«第三十七条_提出する者» «提出» = «保有者» ∧ «主要株主等» = true ∧ «第三十七条_申請書等» w «提出» ∧
      w.«第三十七条_提出先» «提出» = «金融庁設置法».«金融庁長官» then
    «第三十七条第四項_銀行の本店の所在地を管轄する財務局長等» w «提出»
  else none

/-- 第四項: 銀行の本店の所在地を管轄する財務局長等を経由して提出する義務（期限の定めがない。）。ただし書の申請書等に
ついては、この限りでない。 -/
@[provision "37/4", term "銀行の主要株主基準値以上の数の議決権の保有者になろうとする者又は銀行の主要株主基準値以上の数の議決権の保有者である会社その他の法人を設立しようとする者若しくは銀行の主要株主基準値以上の数の議決権の保有者は、申請書等を金融庁長官に提出するときは、主要株主基準値以上の数の議決権を保有しようとする銀行又は保有している銀行の本店の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）を経由して提出しなければならない。ただし、金融庁長官が別に定める銀行に係る申請書等については、この限りでない"
    en "a (prospective) major shareholder of a bank must submit applications etc. to the Commissioner through the Director-General having jurisdiction over the bank's head office, except for banks specified separately by the Commissioner"]
def «第三十七条第四項_経由義務» (w : «第三十七条の提出の事実») («保有者» : Ref «民法».«人»)
    («提出» : Ref «第三十七条の申請書等の提出») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十七条第四項ただし書» w «提出» then none
  else («第三十七条第四項_経由先» w «保有者» «提出»).map (fun _ =>
    { obligor := .person (w.«第三十七条_提出する者» «提出»)
      owedTo := .organ (w.«第三十七条_提出先» «提出»)
      deadline := .continuing })

/-! ## 第五項・第十項 銀行を子会社とする持株会社 -/

/-- 第五項括弧書: 銀行を子会社とする持株会社（銀行を子会社とする持株会社であつた会社を含む。）である（令第十七条の三
の判断による。）。 -/
@[provision "37/5", term "銀行を子会社とする持株会社（銀行を子会社とする持株会社であつた会社を含む。次項において同じ。）"
    en "bank holding company (including a company that was a bank holding company)"]
def «第三十七条第五項_銀行を子会社とする持株会社» (w : «第三十七条の提出の事実») («持株会社» : Ref «民法».«人») : Prop :=
  «第十七条の三_銀行を子会社とする持株会社又はであつた会社» w.«to第十七条の三の事実» «持株会社»

instance (w : «第三十七条の提出の事実») (p : Ref «民法».«人») :
    Decidable («第三十七条第五項_銀行を子会社とする持株会社» w p) := by
  unfold «第三十七条第五項_銀行を子会社とする持株会社»; infer_instance

/-- 第五項: 当該銀行を子会社とする持株会社の主たる事務所（ないときは none）。 -/
@[provision "37/5", term "主たる事務所" en "principal office"]
def «第三十七条第五項_主たる事務所» (w : «第三十七条の提出の事実») («持株会社» : Ref «民法».«人») :
    Option (Ref «商法».«営業所») :=
  w.«主たる営業所» «持株会社»

/-- 第五項: 当該銀行を子会社とする持株会社の主たる事務所の所在地を管轄する財務局長（福岡財務支局長、財務事務所長等）。 -/
@[provision "37/5", term "当該銀行を子会社とする持株会社の主たる事務所の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）"
    en "Director-General of the Local Finance Bureau having jurisdiction over the principal office of the bank holding company"]
def «第三十七条第五項_主たる事務所の所在地を管轄する財務局長等» (w : «第三十七条の提出の事実»)
    («持株会社» : Ref «民法».«人») : Option (Ref «国家行政組織法».«行政機関») :=
  («第三十七条第五項_主たる事務所» w «持株会社»).bind
    (fun o => «第三十七条_所在地を管轄する財務局長等» w (w.«営業所の所在地» o) o)

/-- 第五項ただし書: 令第十七条の三第四項の規定により金融庁長官が指定するものに係る申請書等である。 -/
@[provision "37/5", term "令第十七条の三第四項の規定により金融庁長官が指定するもの"
    en "those designated by the Commissioner under Article 17-3(4) of the Order"]
def «第三十七条第五項_令第十七条の三第四項の指定に係る» (w : «第三十七条の提出の事実»)
    («会社分割等の後» : «第十六条の二の事実») («提出» : Ref «第三十七条の申請書等の提出») («判断の日» : Date) : Prop :=
  match w.«第三十七条第五項_申請書等に係る令第十七条の三の長官権限の行使» «提出» with
  | some e => «第十七条の三第四項_金融庁長官の指定するもの» w.«to第十七条の三の事実» «会社分割等の後»
      (w.«第十七条の二_行使する長官権限» e) (w.«第十七条の三_権限に係る持株会社» e) «判断の日»
  | none => False

instance (w : «第三十七条の提出の事実») (u : «第十六条の二の事実») (x : Ref «第三十七条の申請書等の提出») (d : Date) :
    Decidable («第三十七条第五項_令第十七条の三第四項の指定に係る» w u x d) := by
  unfold «第三十七条第五項_令第十七条の三第四項の指定に係る»; split <;> infer_instance

/-- 第五項ただし書: 令第十七条の三第四項の規定により金融庁長官が指定するものその他の金融庁長官が別に定めるものに係る
申請書等については、この限りでない。 -/
@[provision "37/5", term "ただし、令第十七条の三第四項の規定により金融庁長官が指定するものその他の金融庁長官が別に定めるものに係る申請書等については、この限りでない"
    en "provided, however, that this does not apply to applications etc. relating to those designated by the Commissioner under Article 17-3(4) of the Order or otherwise specified separately by the Commissioner"]
def «第三十七条第五項ただし書» (w : «第三十七条の提出の事実») («会社分割等の後» : «第十六条の二の事実»)
    («提出» : Ref «第三十七条の申請書等の提出») («判断の日» : Date) : Prop :=
  «第三十七条第五項_令第十七条の三第四項の指定に係る» w «会社分割等の後» «提出» «判断の日» ∨
  «第三十七条_金融庁長官が別に定めるもの» w «提出»

instance (w : «第三十七条の提出の事実») (u : «第十六条の二の事実») (x : Ref «第三十七条の申請書等の提出») (d : Date) :
    Decidable («第三十七条第五項ただし書» w u x d) := by
  unfold «第三十七条第五項ただし書»; infer_instance

/-- 第五項本文: 銀行を子会社とする持株会社は、申請書等を金融庁長官に提出するときは、主たる事務所の所在地を管轄する
財務局長（福岡財務支局長、財務事務所長等）を経由する。経由すべき者（該当しなければ none）。 -/
@[provision "37/5", term "銀行を子会社とする持株会社（銀行を子会社とする持株会社であつた会社を含む。次項において同じ。）は、申請書等を金融庁長官に提出するときは、当該銀行を子会社とする持株会社の主たる事務所の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）"
    en "a bank holding company submitting applications etc. to the Commissioner, through the Director-General having jurisdiction over its principal office"]
def «第三十七条第五項_経由先» (w : «第三十七条の提出の事実») («持株会社» : Ref «民法».«人»)
    («提出» : Ref «第三十七条の申請書等の提出») : Option (Ref «国家行政組織法».«行政機関») :=
  if w.«第三十七条_提出する者» «提出» = «持株会社» ∧ «第三十七条第五項_銀行を子会社とする持株会社» w «持株会社» ∧
      «第三十七条_申請書等» w «提出» ∧ w.«第三十七条_提出先» «提出» = «金融庁設置法».«金融庁長官» then
    «第三十七条第五項_主たる事務所の所在地を管轄する財務局長等» w «持株会社»
  else none

/-- 第五項: 主たる事務所の所在地を管轄する財務局長等を経由して提出する義務（期限の定めがない。）。ただし書の申請書等に
ついては、この限りでない。 -/
@[provision "37/5", term "銀行を子会社とする持株会社（銀行を子会社とする持株会社であつた会社を含む。次項において同じ。）は、申請書等を金融庁長官に提出するときは、当該銀行を子会社とする持株会社の主たる事務所の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）を経由して提出しなければならない。ただし、令第十七条の三第四項の規定により金融庁長官が指定するものその他の金融庁長官が別に定めるものに係る申請書等については、この限りでない"
    en "a bank holding company must submit applications etc. to the Commissioner through the Director-General having jurisdiction over its principal office, except those designated or specified separately by the Commissioner"]
def «第三十七条第五項_経由義務» (w : «第三十七条の提出の事実») («会社分割等の後» : «第十六条の二の事実»)
    («持株会社» : Ref «民法».«人») («提出» : Ref «第三十七条の申請書等の提出») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十七条第五項ただし書» w «会社分割等の後» «提出» «判断の日» then none
  else («第三十七条第五項_経由先» w «持株会社» «提出»).map (fun _ =>
    { obligor := .person (w.«第三十七条_提出する者» «提出»)
      owedTo := .organ (w.«第三十七条_提出先» «提出»)
      deadline := .continuing })

/-- 第十項: 第二項の規定は、銀行を子会社とする持株会社について準用する。この場合において「本店」とあるのは、「主たる
事務所」と読み替えるものとする。 -/
@[provision "37/10", term "第二項の規定は、銀行を子会社とする持株会社について準用する。この場合において「本店」とあるのは、「主たる事務所」と読み替えるものとする"
    en "paragraph (2) applies mutatis mutandis to bank holding companies, reading \"head office\" as \"principal office\"", entity]
structure «第三十七条第十項の準用» where
  deriving Repr, DecidableEq

/-- 第十項（第二項の準用）: 持株会社は、申請書等を財務局長又は福岡財務支局長に提出する場合において、主たる事務所の
所在地を管轄する財務事務所長等があるときは、当該財務事務所長等を経由する。経由すべき者（該当しなければ none）。 -/
@[provision "37/10", applies "37/2" reading "本店" "主たる事務所",
  term "銀行は、申請書等を財務局長又は福岡財務支局長に提出する場合において、当該銀行の主たる事務所の所在地を管轄する財務事務所長等があるときは、当該財務事務所長等"
    en "a bank holding company submitting applications etc. to a Local Finance Bureau, through the head of the finance office etc. having jurisdiction over its principal office"]
def «第三十七条第十項_経由先» (w : «第三十七条の提出の事実») («持株会社» : Ref «民法».«人»)
    («提出» : Ref «第三十七条の申請書等の提出») : Option (Ref «国家行政組織法».«行政機関») :=
  if w.«第三十七条_提出する者» «提出» = «持株会社» ∧ «第三十七条第五項_銀行を子会社とする持株会社» w «持株会社» ∧
      «第三十七条_申請書等» w «提出» ∧ «第三十七条_財務局長又は福岡財務支局長に提出する» w «提出» then
    («第三十七条第五項_主たる事務所» w «持株会社»).bind w.«第三十七条_所在地を管轄する財務事務所長等»
  else none

/-- 第十項（第二項の準用）: 財務事務所長等を経由して提出する義務（期限の定めがない。）。 -/
@[provision "37/10", applies "37/2" reading "本店" "主たる事務所",
  term "銀行は、申請書等を財務局長又は福岡財務支局長に提出する場合において、当該銀行の主たる事務所の所在地を管轄する財務事務所長等があるときは、当該財務事務所長等を経由して提出しなければならない"
    en "a bank holding company must submit applications etc. to a Local Finance Bureau through the head of the finance office etc. having jurisdiction over its principal office, if any"]
def «第三十七条第十項_経由義務» (w : «第三十七条の提出の事実») («持株会社» : Ref «民法».«人»)
    («提出» : Ref «第三十七条の申請書等の提出») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  («第三十七条第十項_経由先» w «持株会社» «提出»).map (fun _ =>
    { obligor := .person (w.«第三十七条_提出する者» «提出»)
      owedTo := .organ (w.«第三十七条_提出先» «提出»)
      deadline := .continuing })

/-! ## 第六項・第七項 銀行代理業者 -/

/-- 第六項括弧書: 銀行代理業者（外国に主たる営業所又は事務所を有するものを除く。以下この項及び次項において同じ。）。 -/
@[provision "37/6", term "銀行代理業者（外国に主たる営業所又は事務所を有するものを除く。以下この項及び次項において同じ。）"
    en "bank agent (excluding those with a principal business office or office in a foreign country; the same applies in this and the following paragraph)"]
def «第三十七条第六項_銀行代理業者» (v : «第十七条の四の事実») («銀行代理業者» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行代理業者» v.«to銀行代理業の事実» «銀行代理業者» ∧
  ¬ «破産法».«外国に主たる営業所を有する» v.«to破産法第五条第一項の営業所の事実» «銀行代理業者»

instance (v : «第十七条の四の事実») (p : Ref «民法».«人») : Decidable («第三十七条第六項_銀行代理業者» v p) := by
  unfold «第三十七条第六項_銀行代理業者»; infer_instance

/-- 第六項括弧書: 申請書等（法第五十二条の三十七第一項の規定による申請書、銀行代理業に関する報告書その他この府令に
規定する書面。第六項及び第七項において。）である。 -/
@[provision "37/6", term "法第五十二条の三十七第一項の規定による申請書、銀行代理業に関する報告書その他この府令に規定する書面（以下この項及び次項において「申請書等」という"
    en "application under Article 52-37(1) of the Act, reports on bank agency services and other documents provided for in this Ordinance (\"applications etc.\")"]
def «第三十七条第六項_申請書等» (w : «第三十七条の提出の事実») («提出» : Ref «第三十七条の申請書等の提出») : Prop :=
  w.«第三十七条_この府令に規定する書面» «提出» = true

instance (w : «第三十七条の提出の事実») (x : Ref «第三十七条の申請書等の提出») :
    Decidable («第三十七条第六項_申請書等» w x) := by
  unfold «第三十七条第六項_申請書等»; infer_instance

/-- 第六項ただし書: 令第十七条の四第四項の規定により金融庁長官が指定するものに係る申請書等である。 -/
@[provision "37/6", term "令第十七条の四第四項の規定により金融庁長官が指定するもの"
    en "those designated by the Commissioner under Article 17-4(4) of the Order"]
def «第三十七条第六項_令第十七条の四第四項の指定に係る» (w : «第三十七条の提出の事実»)
    («提出» : Ref «第三十七条の申請書等の提出») : Prop :=
  match w.«第三十七条第六項_申請書等に係る令第十七条の四の長官権限の行使» «提出» with
  | some e => «第十七条の四第四項_金融庁長官の指定するもの» w.«to第十七条の四の事実»
      (w.«第十七条の四_行使する長官権限» e) (w.«第十七条の四_権限に係る者» e)
  | none => False

instance (w : «第三十七条の提出の事実») (x : Ref «第三十七条の申請書等の提出») :
    Decidable («第三十七条第六項_令第十七条の四第四項の指定に係る» w x) := by
  unfold «第三十七条第六項_令第十七条の四第四項の指定に係る»; split <;> infer_instance

/-- 第六項ただし書: 令第十七条の四第四項の規定により金融庁長官が指定するものその他の金融庁長官が別に定めるものに係る
申請書等については、この限りでない。 -/
@[provision "37/6", term "ただし、令第十七条の四第四項の規定により金融庁長官が指定するものその他の金融庁長官が別に定めるものに係る申請書等については、この限りでない"
    en "provided, however, that this does not apply to applications etc. relating to those designated by the Commissioner under Article 17-4(4) of the Order or otherwise specified separately by the Commissioner"]
def «第三十七条第六項ただし書» (w : «第三十七条の提出の事実»)
    («提出» : Ref «第三十七条の申請書等の提出») : Prop :=
  «第三十七条第六項_令第十七条の四第四項の指定に係る» w «提出» ∨ «第三十七条_金融庁長官が別に定めるもの» w «提出»

instance (w : «第三十七条の提出の事実») (x : Ref «第三十七条の申請書等の提出») :
    Decidable («第三十七条第六項ただし書» w x) := by
  unfold «第三十七条第六項ただし書»; infer_instance

/-- 第六項: 銀行代理業者の主たる営業所又は事務所の所在地を管轄する財務局長（福岡財務支局長、財務事務所長等）。 -/
@[provision "37/6", term "当該銀行代理業者の主たる営業所又は事務所の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）"
    en "Director-General of the Local Finance Bureau having jurisdiction over the bank agent's principal business office or office"]
def «第三十七条第六項_主たる営業所等の所在地を管轄する財務局長等» (w : «第三十七条の提出の事実») («銀行代理業者» : Ref «民法».«人») : Option (Ref «国家行政組織法».«行政機関») :=
  («第十七条の四_主たる営業所等» w.«to第十七条の四の事実» «銀行代理業者»).bind
    (fun o => «第三十七条_所在地を管轄する財務局長等» w (w.«営業所の所在地» o) o)

/-- 第六項本文: 銀行代理業者は、申請書等を金融庁長官に提出するときは、主たる営業所又は事務所の所在地を管轄する財務局長
（福岡財務支局長、財務事務所長等）を経由する。経由すべき者（該当しなければ none）。 -/
@[provision "37/6", term "銀行代理業者（外国に主たる営業所又は事務所を有するものを除く。以下この項及び次項において同じ。）は、法第五十二条の三十七第一項の規定による申請書、銀行代理業に関する報告書その他この府令に規定する書面（以下この項及び次項において「申請書等」という。）を金融庁長官に提出するときは、当該銀行代理業者の主たる営業所又は事務所の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）"
    en "a bank agent submitting applications etc. to the Commissioner, through the Director-General having jurisdiction over its principal office"]
def «第三十七条第六項_経由先» (w : «第三十七条の提出の事実»)
    («銀行代理業者» : Ref «民法».«人») («提出» : Ref «第三十七条の申請書等の提出») :
    Option (Ref «国家行政組織法».«行政機関») :=
  if w.«第三十七条_提出する者» «提出» = «銀行代理業者» ∧ «第三十七条第六項_銀行代理業者» w.«to第十七条の四の事実» «銀行代理業者» ∧
      «第三十七条第六項_申請書等» w «提出» ∧ w.«第三十七条_提出先» «提出» = «金融庁設置法».«金融庁長官» then
    «第三十七条第六項_主たる営業所等の所在地を管轄する財務局長等» w «銀行代理業者»
  else none

/-- 第六項: 主たる営業所又は事務所の所在地を管轄する財務局長等を経由して提出する義務（期限の定めがない。）。ただし書の
申請書等については、この限りでない。 -/
@[provision "37/6", term "銀行代理業者（外国に主たる営業所又は事務所を有するものを除く。以下この項及び次項において同じ。）は、法第五十二条の三十七第一項の規定による申請書、銀行代理業に関する報告書その他この府令に規定する書面（以下この項及び次項において「申請書等」という。）を金融庁長官に提出するときは、当該銀行代理業者の主たる営業所又は事務所の所在地を管轄する財務局長（当該所在地が福岡財務支局の管轄区域（財務事務所の管轄区域を除く。）内にある場合にあつては福岡財務支局長とし、当該所在地が財務事務所等の管轄区域内にある場合にあつては当該財務事務所長等とする。）を経由して提出しなければならない。ただし、令第十七条の四第四項の規定により金融庁長官が指定するものその他の金融庁長官が別に定めるものに係る申請書等については、この限りでない"
    en "a bank agent must submit applications etc. to the Commissioner through the Director-General having jurisdiction over its principal office, except those designated or specified separately by the Commissioner"]
def «第三十七条第六項_経由義務» (w : «第三十七条の提出の事実»)
    («銀行代理業者» : Ref «民法».«人») («提出» : Ref «第三十七条の申請書等の提出») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十七条第六項ただし書» w «提出» then none
  else («第三十七条第六項_経由先» w «銀行代理業者» «提出»).map (fun _ =>
    { obligor := .person (w.«第三十七条_提出する者» «提出»)
      owedTo := .organ (w.«第三十七条_提出先» «提出»)
      deadline := .continuing })

/-- 第七項: 銀行代理業者は、申請書等を財務局長又は福岡財務支局長に提出する場合において、主たる営業所又は事務所の所在地を
管轄する財務事務所長等があるときは、当該財務事務所長等を経由する。経由すべき者（該当しなければ none）。 -/
@[provision "37/7", term "銀行代理業者は、申請書等を財務局長又は福岡財務支局長に提出する場合において、当該銀行代理業者の主たる営業所又は事務所の所在地を管轄する財務事務所長等があるときは、当該財務事務所長等"
    en "a bank agent submitting applications etc. to a Local Finance Bureau, through the head of the finance office etc. having jurisdiction over its principal office"]
def «第三十七条第七項_経由先» (w : «第三十七条の提出の事実»)
    («銀行代理業者» : Ref «民法».«人») («提出» : Ref «第三十七条の申請書等の提出») :
    Option (Ref «国家行政組織法».«行政機関») :=
  if w.«第三十七条_提出する者» «提出» = «銀行代理業者» ∧ «第三十七条第六項_銀行代理業者» w.«to第十七条の四の事実» «銀行代理業者» ∧
      «第三十七条第六項_申請書等» w «提出» ∧ «第三十七条_財務局長又は福岡財務支局長に提出する» w «提出» then
    («第十七条の四_主たる営業所等» w.«to第十七条の四の事実» «銀行代理業者»).bind w.«第三十七条_所在地を管轄する財務事務所長等»
  else none

/-- 第七項: 財務事務所長等を経由して提出する義務（期限の定めがない。）。 -/
@[provision "37/7", term "銀行代理業者は、申請書等を財務局長又は福岡財務支局長に提出する場合において、当該銀行代理業者の主たる営業所又は事務所の所在地を管轄する財務事務所長等があるときは、当該財務事務所長等を経由して提出しなければならない"
    en "a bank agent must submit applications etc. to a Local Finance Bureau through the head of the finance office etc. having jurisdiction over its principal office, if any"]
def «第三十七条第七項_経由義務» (w : «第三十七条の提出の事実»)
    («銀行代理業者» : Ref «民法».«人») («提出» : Ref «第三十七条の申請書等の提出») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  («第三十七条第七項_経由先» w «銀行代理業者» «提出»).map (fun _ =>
    { obligor := .person (w.«第三十七条_提出する者» «提出»)
      owedTo := .organ (w.«第三十七条_提出先» «提出»)
      deadline := .continuing })

/-! ## 第八項 電子決済等取扱業者 -/

/-- 第八項: 電子決済等取扱業者は、法第五十二条の六十の四第一項の規定による申請書、電子決済等取扱業に関する報告書その他
この府令に規定する書面を財務局長又は福岡財務支局長に提出する場合において、主たる営業所（外国電子決済等取扱業者にあつて
は、国内における主たる営業所。令第十七条の四の二の主たる営業所）の所在地を管轄する財務事務所長等があるときは、当該財務
事務所長等を経由する。経由すべき者（該当しなければ none）。 -/
@[provision "37/8", term "電子決済等取扱業者は、法第五十二条の六十の四第一項の規定による申請書、電子決済等取扱業に関する報告書その他この府令に規定する書面を財務局長又は福岡財務支局長に提出する場合において、当該電子決済等取扱業者の主たる営業所（外国電子決済等取扱業者にあつては、国内における主たる営業所）の所在地を管轄する財務事務所長等があるときは、当該財務事務所長等"
    en "an electronic payment handling service provider submitting documents to a Local Finance Bureau, through the head of the finance office etc. having jurisdiction over its principal business office"]
def «第三十七条第八項_経由先» (w : «第三十七条の提出の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») («提出» : Ref «第三十七条の申請書等の提出») :
    Option (Ref «国家行政組織法».«行政機関») :=
  if w.«第三十七条_提出する者» «提出» = «電子決済等取扱業者» ∧
      «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
      w.«第三十七条_この府令に規定する書面» «提出» = true ∧
      «第三十七条_財務局長又は福岡財務支局長に提出する» w «提出» then
    («第十七条の四の二_主たる営業所» w.«to第十七条の四の二の事実» «電子決済等取扱業者»).bind w.«第三十七条_所在地を管轄する財務事務所長等»
  else none

/-- 第八項: 財務事務所長等を経由して提出する義務（期限の定めがない。）。 -/
@[provision "37/8", term "電子決済等取扱業者は、法第五十二条の六十の四第一項の規定による申請書、電子決済等取扱業に関する報告書その他この府令に規定する書面を財務局長又は福岡財務支局長に提出する場合において、当該電子決済等取扱業者の主たる営業所（外国電子決済等取扱業者にあつては、国内における主たる営業所）の所在地を管轄する財務事務所長等があるときは、当該財務事務所長等を経由して提出しなければならない"
    en "an electronic payment handling service provider must submit documents to a Local Finance Bureau through the head of the finance office etc. having jurisdiction over its principal business office, if any"]
def «第三十七条第八項_経由義務» (w : «第三十七条の提出の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») («提出» : Ref «第三十七条の申請書等の提出») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  («第三十七条第八項_経由先» w «電子決済等取扱業者» «提出»).map (fun _ =>
    { obligor := .person (w.«第三十七条_提出する者» «提出»)
      owedTo := .organ (w.«第三十七条_提出先» «提出»)
      deadline := .continuing })

/-! ## 第九項 電子決済等代行業者 -/

/-- 第九項括弧書: 電子決済等代行業者（外国法人又は外国に住所を有する個人であつて国内に営業所又は事務所を有しない者を
除く。）である。 -/
@[provision "37/9", term "電子決済等代行業者（外国法人又は外国に住所を有する個人であつて国内に営業所又は事務所を有しない者を除く。）"
    en "electronic payment intermediary service provider (excluding foreign corporations or individuals domiciled abroad with no business office or office in Japan)"]
def «第三十七条第九項_電子決済等代行業者» (v : «第十七条の五の事実») («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  «銀行法».«電子決済等代行業者» v.«to電子決済等代行業の事実» «電子決済等代行業者» ∧
  ¬ («第十七条の五_外国法人又は外国に住所を有する個人» v «電子決済等代行業者» ∧
    «第十七条の五_国内に営業所又は事務所を有しない» v «電子決済等代行業者»)

instance (v : «第十七条の五の事実») (p : Ref «民法».«人») : Decidable («第三十七条第九項_電子決済等代行業者» v p) := by
  unfold «第三十七条第九項_電子決済等代行業者»; infer_instance

/-- 第九項: 電子決済等代行業者は、法第五十二条の六十一の三第一項の規定による申請書、電子決済等代行業に関する報告書その他
この府令に規定する書面を財務局長又は福岡財務支局長に提出する場合において、主たる営業所等の所在地を管轄する財務事務所長等
があるときは、当該財務事務所長等を経由する。経由すべき者（該当しなければ none）。 -/
@[provision "37/9", term "電子決済等代行業者（外国法人又は外国に住所を有する個人であつて国内に営業所又は事務所を有しない者を除く。）は、法第五十二条の六十一の三第一項の規定による申請書、電子決済等代行業に関する報告書その他この府令に規定する書面を財務局長又は福岡財務支局長に提出する場合において、当該電子決済等代行業者の主たる営業所等の所在地を管轄する財務事務所長等があるときは、当該財務事務所長等"
    en "an electronic payment intermediary service provider submitting documents to a Local Finance Bureau, through the head of the finance office etc. having jurisdiction over its principal business office etc."]
def «第三十七条第九項_経由先» (w : «第三十七条の提出の事実»)
    («電子決済等代行業者» : Ref «民法».«人») («提出» : Ref «第三十七条の申請書等の提出») :
    Option (Ref «国家行政組織法».«行政機関») :=
  if w.«第三十七条_提出する者» «提出» = «電子決済等代行業者» ∧
      «第三十七条第九項_電子決済等代行業者» w.«to第十七条の五の事実» «電子決済等代行業者» ∧
      w.«第三十七条_この府令に規定する書面» «提出» = true ∧
      «第三十七条_財務局長又は福岡財務支局長に提出する» w «提出» then
    («第十七条の五_主たる営業所等» w.«to第十七条の五の事実» «電子決済等代行業者»).bind w.«第三十七条_所在地を管轄する財務事務所長等»
  else none

/-- 第九項: 財務事務所長等を経由して提出する義務（期限の定めがない。）。 -/
@[provision "37/9", term "電子決済等代行業者（外国法人又は外国に住所を有する個人であつて国内に営業所又は事務所を有しない者を除く。）は、法第五十二条の六十一の三第一項の規定による申請書、電子決済等代行業に関する報告書その他この府令に規定する書面を財務局長又は福岡財務支局長に提出する場合において、当該電子決済等代行業者の主たる営業所等の所在地を管轄する財務事務所長等があるときは、当該財務事務所長等を経由して提出しなければならない"
    en "an electronic payment intermediary service provider must submit documents to a Local Finance Bureau through the head of the finance office etc. having jurisdiction over its principal business office etc., if any"]
def «第三十七条第九項_経由義務» (w : «第三十七条の提出の事実»)
    («電子決済等代行業者» : Ref «民法».«人») («提出» : Ref «第三十七条の申請書等の提出») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  («第三十七条第九項_経由先» w «電子決済等代行業者» «提出»).map (fun _ =>
    { obligor := .person (w.«第三十七条_提出する者» «提出»)
      owedTo := .organ (w.«第三十七条_提出先» «提出»)
      deadline := .continuing })

/-! ## 全体 -/

/-- 第一項〜第十項: 当該提出について経由すべき官庁（いずれの項の義務も生じないときは none。各項は提出する者・提出先が
異なり、重ならない。ただし書に当たるときは当該項の経由を要しない。）。銀行代理業者・電子決済等取扱業者・電子決済等
代行業者の事実は本条の状況が拡張する令第十七条の四・第十七条の四の二・第十七条の五の状況で判断する。 -/
@[provision "37", term "経由して提出" context "を経由して提出しなければならない。ただし、令第十七条の二第四項" en "submit through (the authority through which documents are to be submitted)"]
def «第三十七条_経由先» (w : «第三十七条の提出の事実») («会社分割等の後» : «第十六条の二の事実»)
    («提出» : Ref «第三十七条の申請書等の提出») («判断の日» : Date) :
    Option (Ref «国家行政組織法».«行政機関») :=
  let p := w.«第三十七条_提出する者» «提出»
  ([if «第三十七条第一項ただし書» w «会社分割等の後» «提出» «判断の日» then none else «第三十七条第一項_経由先» w p «提出»,
    «第三十七条第二項_経由先» w p «提出»,
    if «第三十七条第三項ただし書» w p then none else «第三十七条第三項_経由先» w p «提出»,
    if «第三十七条第四項ただし書» w «提出» then none else «第三十七条第四項_経由先» w p «提出»,
    if «第三十七条第五項ただし書» w «会社分割等の後» «提出» «判断の日» then none else «第三十七条第五項_経由先» w p «提出»,
    if «第三十七条第六項ただし書» w «提出» then none
    else «第三十七条第六項_経由先» w p «提出»,
    «第三十七条第七項_経由先» w p «提出»,
    «第三十七条第八項_経由先» w p «提出»,
    «第三十七条第九項_経由先» w p «提出»,
    «第三十七条第十項_経由先» w p «提出»].filterMap (fun o => o)).head?

/-- 第一項〜第十項: 当該提出が、経由すべき官庁があるときは、これを経由して提出したものである（各項の義務を満たす。）。 -/
@[provision "37"]
def «第三十七条_経由の義務を満たす» (w : «第三十七条の提出の事実») («会社分割等の後» : «第十六条の二の事実»)
    («提出» : Ref «第三十七条の申請書等の提出») («判断の日» : Date) : Prop :=
  ∀ k, «第三十七条_経由先» w «会社分割等の後» «提出» «判断の日» =
    some k → w.«第三十七条_経由した行政機関» «提出» = some k

instance (w : «第三十七条の提出の事実») (u : «第十六条の二の事実») (x : Ref «第三十七条の申請書等の提出») (d : Date) :
    Decidable («第三十七条_経由の義務を満たす» w u x d) := by
  unfold «第三十七条_経由の義務を満たす»; infer_instance

end «銀行法施行規則»
