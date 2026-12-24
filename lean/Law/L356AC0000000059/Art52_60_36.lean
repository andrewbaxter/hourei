import Horei
import Law.L411AC0000000093.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の六十の三十六（廃止の届出等）

電子決済等取扱業者の廃止等の届出（第一項）、全部廃止による登録の失効とみなし規定（第二項）、
廃止等の公告及び掲示（第三項）、公告の届出（第四項）、債務の履行の完了及び顧客の財産の返還
（第五項）、電子公告についての会社法の規定の準用（第六項・第七項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 届出等をする者は `Ref «民法».«人»` であり、電子決済等取扱業者・外国電子決済等取扱業者であるかは
  第二条第十八項・第十九項の定義でその人について判断する。廃止の範囲（廃止していなければ none）、
  倒産手続の申立て、届出をしたかはその人の事実である。事実は廃止等の前の時点のものとする（第二項の
  「電子決済等取扱業者であつた者」は、廃止の時に電子決済等取扱業者であつた者）。
* 第二項後段のみなしは、本文の二つの目的のいずれかの行為について問う（目的の別を受け取る。）。
* 第三項の廃止等の行為は実体（`«廃止等の行為»`）であり、その人がしようとする行為を
  `«しようとする廃止等の行為»` がすべて挙げる。行為の種類、日、公告・掲示、電子公告の継続と中断は
  行為の事実である。
* 第三項の「その日の三十日前までに」は、その日と公告の日との間に中三十日を置く（その日の
  三十一日前の日までに）ものとする。「内閣府令で定めるところにより」は委任事項の入力とする。
* 第一項の「遅滞なく」、第四項の「直ちに」、第五項の「速やかに」は判断を要する期限であり、
  履行したかは入力とする。
* 義務は `Option (Duty …)` で、義務を負う者と相手方を示す。第一項・第四項の届出は内閣総理大臣に対する
  もので、第五十九条により届出を受ける権限を行う行政機関に対して負う。第三項・第五項・第六項の義務は
  特定の者に対して負うものではない。
* 第六項・第七項の準用先である会社法（平成十七年法律第八十六号）第九百四十条第一項第一号・
  第三項、第九百四十一条、第九百四十六条、第九百四十七条、第九百五十一条第二項、第九百五十三条、
  第九百五十五条は未符号化のため、準用後の文言で規則を書き、`applies` で準用先を示す。読替えは
  政令に委任された技術的読替えのみで、この条は読替えを定めないので、準用先の文言をそのまま用いる。
  第九百四十条第一項の「当該各号に定める日までの間、継続して電子公告による公告をし」たかは行為の
  事実（真偽値）とする。第九百四十条第三項第二号の公告期間は、公告の日の午前零時から第三項の
  「その日」の終わりまでとして分で数える。「必要な技術的読替え」は政令（未符号化）に委任された事項の
  入力とする。
* 第七項で準用する会社法の調査機関は人（`Ref «民法».«人»`）であり、外国電子決済等取扱業者が
  その行為の電子公告について電子公告調査を求めた調査機関を `«電子公告調査を求めた調査機関»` が挙げる。
  調査機関の義務（第九百四十六条・第九百五十五条第一項）は調査機関が負い、調査の実施・報告・通知・
  記録は調査機関と行為との事実である。第九百四十六条第一項・第四項の義務は調査委託者（その
  電子決済等取扱業者）に対して、第三項の報告義務は法務大臣（`«法務省設置法».«法務大臣»`）に対して負う。
* 第九百四十七条の電子公告調査を行うことができない場合は、公告をする者と調査機関との関係で判断する:
  第一号は同じ人であること、第二号は調査機関を子会社とする株式会社であること（会社法第二条第三号の
  子会社。両者の事実）、第三号は調査機関の理事等（`«理事等»` がすべて挙げる。）のうち公告をする法人の
  理事等又は職員である者又は過去二年間にそうであつた者の割合、第四号は調査機関（個人）又はその代表権を
  有する理事等が公告をする法人の理事等又は職員であること。
* 第九百五十一条第二項・第九百五十五条第二項の請求は実体であり、請求をした者は人である。調査委託者
  その他の利害関係人であるかは、請求をした者がその電子決済等取扱業者（調査委託者）であるか、又は調査機関の
  利害関係人であるかで判断する。財務諸表等・調査記録簿等が電磁的記録をもつて作成されているかは調査機関の
  事実とする。
* 第九百五十三条の改善命令は法務大臣の権限であり、命ずることができるかを判断する。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項第一号・第二項: 電子決済等取扱業の廃止の範囲（全部又は一部）。 -/
@[provision "52_60_36/1/1", term "全部又は一部" en "all or part"]
inductive «電子決済等取扱業の廃止の範囲» where
  /-- 一部を廃止した。 -/
  | «一部を廃止した»
  /-- 全部を廃止した。 -/
  | «全部を廃止した»
  deriving Repr, DecidableEq
attribute [provision "52_60_36/1/1", term "一部" en "part"] «銀行法».«電子決済等取扱業の廃止の範囲».«一部を廃止した»
attribute [provision "52_60_36/1/1", term "全部" en "all"] «銀行法».«電子決済等取扱業の廃止の範囲».«全部を廃止した»

/-- 第一項第二号括弧書: 破産手続開始の申立て等に当たる申立ての種類。 -/
@[provision "52_60_36/1/2", term "破産手続開始の申立て等（破産手続開始の申立て、再生手続開始の申立て、更生手続開始の申立て、特別清算開始の申立て又は外国倒産処理手続の承認の申立て（外国の法令上これらに相当する申立てを含む。）をいう。）"
    en "petition for commencement of bankruptcy proceedings, etc. (a petition for commencement of bankruptcy, rehabilitation, reorganization or special liquidation proceedings, or for recognition of foreign insolvency proceedings, including equivalent petitions under foreign laws)"]
inductive «電子決済等取扱業者に係る倒産手続の申立ての種類» where
  /-- 破産手続開始の申立て。 -/
  | «破産手続開始の申立て»
  /-- 再生手続開始の申立て。 -/
  | «再生手続開始の申立て»
  /-- 更生手続開始の申立て。 -/
  | «更生手続開始の申立て»
  /-- 特別清算開始の申立て。 -/
  | «特別清算開始の申立て»
  /-- 外国倒産処理手続の承認の申立て。 -/
  | «外国倒産処理手続の承認の申立て»
  /-- 外国の法令上これらに相当する申立て。 -/
  | «外国の法令上これらに相当する申立て»
  deriving Repr, DecidableEq
attribute [provision "52_60_36/1/2", term "破産手続開始の申立て" context "（破産手続開始の申立て、" en "petition for commencement of bankruptcy proceedings"] «銀行法».«電子決済等取扱業者に係る倒産手続の申立ての種類».«破産手続開始の申立て»
attribute [provision "52_60_36/1/2", term "再生手続開始の申立て" en "petition for commencement of rehabilitation proceedings"] «銀行法».«電子決済等取扱業者に係る倒産手続の申立ての種類».«再生手続開始の申立て»
attribute [provision "52_60_36/1/2", term "更生手続開始の申立て" en "petition for commencement of reorganization proceedings"] «銀行法».«電子決済等取扱業者に係る倒産手続の申立ての種類».«更生手続開始の申立て»
attribute [provision "52_60_36/1/2", term "特別清算開始の申立て" en "petition for commencement of special liquidation"] «銀行法».«電子決済等取扱業者に係る倒産手続の申立ての種類».«特別清算開始の申立て»
attribute [provision "52_60_36/1/2", term "外国倒産処理手続の承認の申立て" en "petition for recognition of foreign insolvency proceedings"] «銀行法».«電子決済等取扱業者に係る倒産手続の申立ての種類».«外国倒産処理手続の承認の申立て»
attribute [provision "52_60_36/1/2", term "外国の法令上これらに相当する申立て" en "equivalent petition under foreign laws"] «銀行法».«電子決済等取扱業者に係る倒産手続の申立ての種類».«外国の法令上これらに相当する申立て»

/-- 第三項: 公告及び掲示を要する行為の種類。 -/
@[provision "52_60_36/3", term "電子決済等取扱業の全部若しくは一部の廃止をし、電子決済等取扱業の全部若しくは一部の譲渡をし、合併（当該電子決済等取扱業者が合併により消滅する場合の当該合併に限る。）をし、合併及び破産手続開始の決定以外の理由による解散をし、又は会社分割による電子決済等取扱業の全部若しくは一部の承継をさせ"
    en "discontinue all or part of the electronic payment handling services, transfer all or part of them, merge (only where the provider disappears in the merger), dissolve for a reason other than merger or an order commencing bankruptcy proceedings, or have all or part of them succeeded by company split"]
inductive «第三項の廃止等の行為» where
  /-- 電子決済等取扱業の全部又は一部の廃止。 -/
  | «電子決済等取扱業の廃止»
  /-- 電子決済等取扱業の全部又は一部の譲渡（事業譲渡）。 -/
  | «電子決済等取扱業の譲渡»
  /-- 合併（当該電子決済等取扱業者が合併により消滅するかは行為の事実
  `«合併により当該電子決済等取扱業者が消滅する»`）。 -/
  | «合併»
  /-- 解散（合併及び破産手続開始の決定以外の理由によるかは行為の事実
  `«合併及び破産手続開始の決定以外の理由による解散である»`）。 -/
  | «解散»
  /-- 会社分割による電子決済等取扱業の全部又は一部の承継。 -/
  | «会社分割による電子決済等取扱業の承継»
  deriving Repr, DecidableEq
attribute [provision "52_60_36/3", term "電子決済等取扱業の全部若しくは一部の廃止をし" en "discontinue all or part of the electronic payment handling services"] «銀行法».«第三項の廃止等の行為».«電子決済等取扱業の廃止»
attribute [provision "52_60_36/3", term "電子決済等取扱業の全部若しくは一部の譲渡をし" en "transfer all or part of the electronic payment handling services"] «銀行法».«第三項の廃止等の行為».«電子決済等取扱業の譲渡»
attribute [provision "52_60_36/3", term "合併（当該電子決済等取扱業者が合併により消滅する場合の当該合併に限る。）をし" en "merge (only a merger in which the provider disappears)"] «銀行法».«第三項の廃止等の行為».«合併»
attribute [provision "52_60_36/3", term "合併及び破産手続開始の決定以外の理由による解散をし" en "dissolve for a reason other than merger or an order commencing bankruptcy proceedings"] «銀行法».«第三項の廃止等の行為».«解散»
attribute [provision "52_60_36/3", term "会社分割による電子決済等取扱業の全部若しくは一部の承継をさせ" en "have all or part of the electronic payment handling services succeeded by company split"] «銀行法».«第三項の廃止等の行為».«会社分割による電子決済等取扱業の承継»

/-- 第三項から第七項まで: 電子決済等取扱業者がしようとする一の廃止等の行為（その公告等を含む。）。 -/
@[provision "52_60_36/3", term "電子決済等取扱業の全部若しくは一部の廃止をし、電子決済等取扱業の全部若しくは一部の譲渡をし、合併（当該電子決済等取扱業者が合併により消滅する場合の当該合併に限る。）をし、合併及び破産手続開始の決定以外の理由による解散をし、又は会社分割による電子決済等取扱業の全部若しくは一部の承継をさせようとする"
    en "an intended discontinuance, transfer, merger, dissolution or succession by company split", entity]
structure «廃止等の行為» where
  deriving Repr, DecidableEq

/-- 第七項（会社法第九百五十一条第二項の準用）: 調査機関の財務諸表等についての一の請求。 -/
@[provision "52_60_36/7", applies "417AC0000000086:951/2", term "請求" context "次に掲げる請求をすることができる"
    en "request (concerning financial statements, etc.)", entity]
structure «調査機関の財務諸表等の請求» where
  deriving Repr, DecidableEq

/-- 第七項（会社法第九百五十五条第二項の準用）: 調査記録簿等についての一の請求。 -/
@[provision "52_60_36/7", applies "417AC0000000086:955/2", term "請求" context "次に掲げる請求をすることができる"
    en "request (concerning investigation record books, etc.)", entity]
structure «調査記録簿等の請求» where
  deriving Repr, DecidableEq

/-- 第七項（会社法第九百五十一条第二項各号の準用）: 財務諸表等についての請求の種類。 -/
@[provision "52_60_36/7", applies "417AC0000000086:951/2", term "次に掲げる請求"
    en "the requests listed below (concerning financial statements, etc.)"]
inductive «調査機関の財務諸表等の請求の種類» where
  /-- 第一号: 財務諸表等が書面をもつて作成されているときは、当該書面の閲覧又は謄写の請求。 -/
  | «書面の閲覧又は謄写»
  /-- 第二号: 前号の書面の謄本又は抄本の交付の請求。 -/
  | «書面の謄本又は抄本の交付»
  /-- 第三号: 財務諸表等が電磁的記録をもつて作成されているときは、記録された事項を法務省令で定める
  方法により表示したものの閲覧又は謄写の請求。 -/
  | «電磁的記録を表示したものの閲覧又は謄写»
  /-- 第四号: 前号の電磁的記録に記録された事項を電磁的方法であつて調査機関の定めたものにより提供する
  ことの請求又は当該事項を記載した書面の交付の請求。 -/
  | «電磁的記録の事項の電磁的方法による提供又は書面の交付»
  deriving Repr, DecidableEq
attribute [provision "52_60_36/7", applies "417AC0000000086:951/2/1", term "当該書面の閲覧又は謄写の請求" en "request to inspect or copy the documents"] «銀行法».«調査機関の財務諸表等の請求の種類».«書面の閲覧又は謄写»
attribute [provision "52_60_36/7", applies "417AC0000000086:951/2/2", term "前号の書面の謄本又は抄本の交付の請求" en "request for a transcript or extract of the documents"] «銀行法».«調査機関の財務諸表等の請求の種類».«書面の謄本又は抄本の交付»
attribute [provision "52_60_36/7", applies "417AC0000000086:951/2/3", term "当該電磁的記録に記録された事項を法務省令で定める方法により表示したものの閲覧又は謄写の請求" en "request to inspect or copy the matters recorded in the electronic records as displayed by the method specified by Ministry of Justice Order"] «銀行法».«調査機関の財務諸表等の請求の種類».«電磁的記録を表示したものの閲覧又は謄写»
attribute [provision "52_60_36/7", applies "417AC0000000086:951/2/4", term "前号の電磁的記録に記録された事項を電磁的方法であって調査機関の定めたものにより提供することの請求又は当該事項を記載した書面の交付の請求" en "request to provide the recorded matters by electronic means set by the agency, or for a document stating them"] «銀行法».«調査機関の財務諸表等の請求の種類».«電磁的記録の事項の電磁的方法による提供又は書面の交付»

/-- 第七項（会社法第九百五十五条第二項各号の準用）: 調査記録簿等についての請求の種類。 -/
@[provision "52_60_36/7", applies "417AC0000000086:955/2", term "次に掲げる請求"
    en "the requests listed below (concerning investigation record books, etc.)"]
inductive «調査記録簿等の請求の種類» where
  /-- 第一号: 調査記録簿等が書面をもつて作成されているときは、当該書面の写しの交付の請求。 -/
  | «書面の写しの交付»
  /-- 第二号: 調査記録簿等が電磁的記録をもつて作成されているときは、記録された事項を電磁的方法で
  あつて調査機関の定めたものにより提供することの請求又は当該事項を記載した書面の交付の請求。 -/
  | «電磁的記録の事項の電磁的方法による提供又は書面の交付»
  deriving Repr, DecidableEq
attribute [provision "52_60_36/7", applies "417AC0000000086:955/2/1", term "当該書面の写しの交付の請求" en "request for a copy of the documents"] «銀行法».«調査記録簿等の請求の種類».«書面の写しの交付»
attribute [provision "52_60_36/7", applies "417AC0000000086:955/2/2", term "当該電磁的記録に記録された事項を電磁的方法であって調査機関の定めたものにより提供することの請求又は当該事項を記載した書面の交付の請求" en "request to provide the recorded matters by electronic means set by the agency, or for a document stating them"] «銀行法».«調査記録簿等の請求の種類».«電磁的記録の事項の電磁的方法による提供又は書面の交付»

/-- 第一項各号: 届出をすべき場合の別（第一号の廃止、第二号の破産手続開始の申立て等）。 -/
@[provision "52_60_36/1", term "次の各号" en "the following items (the case requiring notification)"]
inductive «第一項各号の場合» where
  /-- 第一号: 電子決済等取扱業の全部又は一部を廃止したとき。 -/
  | «第一号»
  /-- 第二号: 当該電子決済等取扱業者について破産手続開始の申立て等が行われたとき。 -/
  | «第二号»
  deriving Repr, DecidableEq
attribute [provision "52_60_36/1/1", term "廃止した" en "has discontinued (item (i))"] «銀行法».«第一項各号の場合».«第一号»
attribute [provision "52_60_36/1/2", term "破産手続開始の申立て等" en "petition for commencement of bankruptcy proceedings, etc. (item (ii))"] «銀行法».«第一項各号の場合».«第二号»

/-- 第五十二条の六十の三十六の判断に必要な、電子決済等取扱業者の廃止等、その公告、電子公告調査及び
調査機関に関する事実。 -/
@[provision "52_60_36", situation]
structure «第五十二条の六十の三十六の事実» extends «電子決済等取扱業の事実», «権限の委任の事実» where
  /-- 第一項第一号・第二項: その者の電子決済等取扱業の廃止の範囲（廃止していなければ none）。 -/
  «廃止の範囲» : Ref «民法».«人» → Option «電子決済等取扱業の廃止の範囲»
  /-- 第一項: その号に該当する場合の届出を遅滞なく内閣総理大臣に行つたか（「遅滞なく」は判断を要する。）。 -/
  «第一項の届出を遅滞なく行つた» : Ref «民法».«人» → «第一項各号の場合» → Bool
  /-- 第一項第二号: その者について行われた申立て（すべてを挙げる。）。 -/
  «取扱業者について行われた倒産手続の申立て» : Ref «民法».«人» →
    List «電子決済等取扱業者に係る倒産手続の申立ての種類»
  /-- 第三項: その者がしようとする廃止等の行為（すべてを挙げる。）。 -/
  «しようとする廃止等の行為» : Ref «民法».«人» → List (Ref «廃止等の行為»)
  /-- 第三項: 行為の種類。 -/
  «廃止等の行為の種類» : Ref «廃止等の行為» → «第三項の廃止等の行為»
  /-- 第三項括弧書: その合併により当該電子決済等取扱業者が消滅するか（合併である場合に限つて問う。）。 -/
  «合併により当該電子決済等取扱業者が消滅する» : Ref «廃止等の行為» → Bool
  /-- 第三項: その解散が合併及び破産手続開始の決定以外の理由によるものであるか（解散である場合に限つて問う。）。 -/
  «合併及び破産手続開始の決定以外の理由による解散である» : Ref «廃止等の行為» → Bool
  /-- 第五項括弧書: その行為（廃止又は解散）の公告が、その他の事由により当該業務の承継に係る公告であるか
  （事業譲渡、合併又は会社分割は行為の種類がいう。）。 -/
  «その他の事由により当該業務の承継に係る公告である» : Ref «廃止等の行為» → Bool
  /-- 第三項: 行為をする日（第三項の「その日」）。 -/
  «廃止等の行為をする日» : Ref «廃止等の行為» → Date
  /-- 第三項: その旨を公告した日。公告していなければ none。 -/
  «廃止等の旨を公告した日» : Ref «廃止等の行為» → Option Date
  /-- 第三項: 公告が内閣府令で定めるところによるものであるか（委任事項）。 -/
  «廃止等の公告が内閣府令で定めるところによる» : Ref «廃止等の行為» → Bool
  /-- 第三項: 全ての営業所の公衆の目につきやすい場所に掲示した日。掲示していなければ none。 -/
  «全ての営業所に廃止等の旨を掲示した日» : Ref «廃止等の行為» → Option Date
  /-- 第四項: 公告をした旨を直ちに内閣総理大臣に届け出たか（「直ちに」は判断を要する。）。 -/
  «公告をした旨を直ちに届け出た» : Ref «廃止等の行為» → Bool
  /-- 第五項: 廃止しようとする電子決済等取扱業に関し負担する債務の履行を速やかに完了したか
  （「速やかに」は判断を要する。）。 -/
  «廃止しようとする業に関し負担する債務の履行を速やかに完了した» : Ref «廃止等の行為» → Bool
  /-- 第五項: 当該電子決済等取扱業に関し管理する顧客の財産を速やかに返還したか
  （「速やかに」は判断を要する。）。 -/
  «廃止しようとする業に関し管理する顧客の財産を速やかに返還した» : Ref «廃止等の行為» → Bool
  /-- 第六項・第七項: 第三項の公告を電子公告によりするか。 -/
  «廃止等の公告を電子公告によりする» : Ref «廃止等の行為» → Bool
  /-- 会社法第九百四十条第一項: 当該各号に定める日（第一号の当該特定の日。第三項の「その日」）までの間、
  継続して電子公告による公告をしたか（電子公告による場合に限つて問う。）。 -/
  «定める日までの間継続して電子公告による公告をした» : Ref «廃止等の行為» → Bool
  /-- 会社法第九百四十条第三項: 公告期間中に生じた公告の中断の時間の合計（分）。中断がなければ 0。 -/
  «電子公告の中断が生じた時間の合計の分数» : Ref «廃止等の行為» → Nat
  /-- 会社法第九百四十条第三項第一号: 公告の中断が生ずることにつき善意でかつ重大な過失がないこと又は
  正当な事由があるか（判断を要する事項）。 -/
  «電子公告の中断につき善意無重過失又は正当な事由がある» : Ref «廃止等の行為» → Bool
  /-- 会社法第九百四十条第三項第三号: 公告の中断が生じたことを知つた後速やかにその旨、中断が生じた
  時間及び中断の内容を当該公告に付して公告したか（「速やかに」は判断を要する。）。 -/
  «電子公告の中断を知つた後速やかにその旨等を付して公告した» : Ref «廃止等の行為» → Bool
  /-- 第六項後段・第七項後段: 政令で定める必要な技術的読替えによる要件を満たしているか（委任事項）。 -/
  «電子公告が政令で定める技術的読替えによる要件を満たす» : Ref «廃止等の行為» → Bool
  /-- 会社法第九百四十一条: その行為の電子公告について、電子公告調査を行うことを求めた調査機関
  （すべてを挙げる。求めていなければ空。）。 -/
  «電子公告調査を求めた調査機関» : Ref «廃止等の行為» → List (Ref «民法».«人»)
  /-- 会社法第九百四十六条第一項: 調査機関にその電子公告調査を行わない正当な理由があるか
  （判断を要する事項）。 -/
  «調査機関に電子公告調査を行わない正当な理由がある» :
    («調査機関» : Ref «民法».«人») → («廃止等の行為» : Ref «廃止等の行為») → Bool
  /-- 会社法第九百四十六条第一項: 調査機関がその行為の電子公告について電子公告調査を行つたか。 -/
  «調査機関が電子公告調査を行つた» :
    («調査機関» : Ref «民法».«人») → («廃止等の行為» : Ref «廃止等の行為») → Bool
  /-- 会社法第九百四十六条第二項: 調査機関が公正に、かつ、法務省令で定める方法により電子公告調査を
  行つたか。 -/
  «調査機関が公正にかつ法務省令で定める方法により電子公告調査を行つた» :
    («調査機関» : Ref «民法».«人») → («廃止等の行為» : Ref «廃止等の行為») → Bool
  /-- 会社法第九百四十六条第三項: 調査機関が調査委託者の商号その他の法務省令で定める事項を法務大臣
  に報告したか。 -/
  «調査機関が調査委託者の商号等を法務大臣に報告した» :
    («調査機関» : Ref «民法».«人») → («廃止等の行為» : Ref «廃止等の行為») → Bool
  /-- 会社法第九百四十六条第四項: 調査機関が電子公告調査の後遅滞なく調査委託者に対して電子公告調査の
  結果を通知したか（「遅滞なく」は判断を要する。）。 -/
  «調査機関が電子公告調査の結果を遅滞なく通知した» :
    («調査機関» : Ref «民法».«人») → («廃止等の行為» : Ref «廃止等の行為») → Bool
  /-- 会社法第九百四十七条柱書: 調査機関又はその理事等がその行為の公告に関与した場合として法務省令で
  定める場合に該当するか（委任事項）。 -/
  «調査機関等が公告に関与した場合として法務省令で定める場合に該当する» :
    («調査機関» : Ref «民法».«人») → («廃止等の行為» : Ref «廃止等の行為») → Bool
  /-- 会社法第九百五十五条第一項: 調査機関が調査記録簿等を備え、その電子公告調査に関し法務省令で
  定めるものを記載し、又は記録し、及び当該調査記録簿等を保存しているか。 -/
  «調査機関が調査記録簿等を備え記載し保存している» :
    («調査機関» : Ref «民法».«人») → («廃止等の行為» : Ref «廃止等の行為») → Bool
  /-- 会社法第九百四十七条第二号: 前者が後者を子会社（会社法第二条第三号）とするか。 -/
  «会社法の子会社とする» : («親会社» : Ref «民法».«人») → («子会社» : Ref «民法».«人») → Bool
  /-- 会社法第九百四十七条第三号: その法人（調査機関）の理事等（理事、取締役、執行役、業務を執行する
  社員、監事若しくは監査役又はこれらに準ずる者。すべてを挙げる。）。 -/
  «理事等» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- 会社法第九百四十七条第三号・第四号: 前者が後者（法人）の理事等又は職員であるか。 -/
  «理事等又は職員である» : («者» : Ref «民法».«人») → («法人» : Ref «民法».«人») → Bool
  /-- 会社法第九百四十七条第三号括弧書: 前者が過去二年間に後者（法人）の理事等又は職員であつたか。 -/
  «過去二年間に理事等又は職員であつた» : («者» : Ref «民法».«人») → («法人» : Ref «民法».«人») → Bool
  /-- 会社法第九百四十七条第四号: 前者（理事等）が後者（調査機関）の代表権を有するか。 -/
  «代表権を有する» : («理事等» : Ref «民法».«人») → («調査機関» : Ref «民法».«人») → Bool
  /-- 会社法第九百五十一条第二項: 調査機関の財務諸表等が電磁的記録をもつて作成されているか（でなければ
  書面をもつて作成されている。）。 -/
  «財務諸表等が電磁的記録をもつて作成されている» : Ref «民法».«人» → Bool
  /-- 会社法第九百五十五条第二項: 調査機関の調査記録簿等が電磁的記録をもつて作成されているか（でなければ
  書面をもつて作成されている。）。 -/
  «調査記録簿等が電磁的記録をもつて作成されている» : Ref «民法».«人» → Bool
  /-- 会社法第九百五十一条第二項・第九百五十五条第二項: 前者が後者（調査機関）の利害関係人であるか。 -/
  «調査機関の利害関係人である» : («者» : Ref «民法».«人») → («調査機関» : Ref «民法».«人») → Bool
  /-- 会社法第九百五十一条第二項: 財務諸表等の請求の種類。 -/
  «財務諸表等の請求の種類» : Ref «調査機関の財務諸表等の請求» → «調査機関の財務諸表等の請求の種類»
  /-- 会社法第九百五十一条第二項: 財務諸表等の請求をした者。 -/
  «財務諸表等の請求をした者» : Ref «調査機関の財務諸表等の請求» → Ref «民法».«人»
  /-- 会社法第九百五十一条第二項: 請求が調査機関の業務時間内にされたか。 -/
  «財務諸表等の請求が調査機関の業務時間内である» : Ref «調査機関の財務諸表等の請求» → Bool
  /-- 会社法第九百五十一条第二項ただし書: 調査機関の定めた費用を支払つたか。 -/
  «財務諸表等の請求に係る調査機関の定めた費用を支払つた» : Ref «調査機関の財務諸表等の請求» → Bool
  /-- 会社法第九百五十五条第二項: 調査記録簿等の請求の種類。 -/
  «調査記録簿等の請求の種類» : Ref «調査記録簿等の請求» → «調査記録簿等の請求の種類»
  /-- 会社法第九百五十五条第二項: 調査記録簿等の請求をした者。 -/
  «調査記録簿等の請求をした者» : Ref «調査記録簿等の請求» → Ref «民法».«人»
  /-- 会社法第九百五十五条第二項: 請求が調査機関の業務時間内にされたか。 -/
  «調査記録簿等の請求が調査機関の業務時間内である» : Ref «調査記録簿等の請求» → Bool
  /-- 会社法第九百五十五条第二項: 請求が調査記録簿等のうち利害関係がある部分に限られるか。 -/
  «調査記録簿等の請求が利害関係がある部分に限られる» : Ref «調査記録簿等の請求» → Bool
  /-- 会社法第九百五十五条第二項ただし書: 調査機関の定めた費用を支払つたか。 -/
  «調査記録簿等の請求に係る調査機関の定めた費用を支払つた» : Ref «調査記録簿等の請求» → Bool
attribute [provision "52_60_36/1/1", term "電子決済等取扱業の全部又は一部を廃止した" en "has discontinued all or part of the electronic payment handling services (which)"] «銀行法».«第五十二条の六十の三十六の事実».«廃止の範囲»
attribute [provision "52_60_36/1", term "遅滞なく、内閣総理大臣に届け出" en "notified the Prime Minister without delay (in the case of that item)"] «銀行法».«第五十二条の六十の三十六の事実».«第一項の届出を遅滞なく行つた»
attribute [provision "52_60_36/1/2", term "当該電子決済等取扱業者について破産手続開始の申立て等（破産手続開始の申立て、再生手続開始の申立て、更生手続開始の申立て、特別清算開始の申立て又は外国倒産処理手続の承認の申立て（外国の法令上これらに相当する申立てを含む。）をいう。）が行われたとき" en "when a petition for commencement of bankruptcy proceedings, etc. has been filed against the provider (the petitions filed)"] «銀行法».«第五十二条の六十の三十六の事実».«取扱業者について行われた倒産手続の申立て»
attribute [provision "52_60_36/3", term "電子決済等取扱業の全部若しくは一部の廃止をし、電子決済等取扱業の全部若しくは一部の譲渡をし、合併（当該電子決済等取扱業者が合併により消滅する場合の当該合併に限る。）をし、合併及び破産手続開始の決定以外の理由による解散をし、又は会社分割による電子決済等取扱業の全部若しくは一部の承継をさせようとする" en "intends to discontinue, transfer, merge, dissolve or have succeeded by company split (the acts intended)"] «銀行法».«第五十二条の六十の三十六の事実».«しようとする廃止等の行為»
attribute [provision "52_60_36/3", term "電子決済等取扱業の全部若しくは一部の廃止をし、電子決済等取扱業の全部若しくは一部の譲渡をし、合併（当該電子決済等取扱業者が合併により消滅する場合の当該合併に限る。）をし、合併及び破産手続開始の決定以外の理由による解散をし、又は会社分割による電子決済等取扱業の全部若しくは一部の承継をさせ" en "discontinue, transfer, merge, dissolve or have succeeded by company split (which act)"] «銀行法».«第五十二条の六十の三十六の事実».«廃止等の行為の種類»
attribute [provision "52_60_36/3", term "当該電子決済等取扱業者が合併により消滅する" en "the provider disappears in the merger"] «銀行法».«第五十二条の六十の三十六の事実».«合併により当該電子決済等取扱業者が消滅する»
attribute [provision "52_60_36/3", term "合併及び破産手続開始の決定以外の理由による" en "for a reason other than merger or an order commencing bankruptcy proceedings"] «銀行法».«第五十二条の六十の三十六の事実».«合併及び破産手続開始の決定以外の理由による解散である»
attribute [provision "52_60_36/5", term "その他の事由により当該業務の承継に係る公告" en "public notice concerning succession of the business by another cause"] «銀行法».«第五十二条の六十の三十六の事実».«その他の事由により当該業務の承継に係る公告である»
attribute [provision "52_60_36/3", term "その日" en "that day (the day of the act)"] «銀行法».«第五十二条の六十の三十六の事実».«廃止等の行為をする日»
attribute [provision "52_60_36/3", term "その旨を公告" en "give public notice to that effect (date)"] «銀行法».«第五十二条の六十の三十六の事実».«廃止等の旨を公告した日»
attribute [provision "52_60_36/3", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order"] «銀行法».«第五十二条の六十の三十六の事実».«廃止等の公告が内閣府令で定めるところによる»
attribute [provision "52_60_36/3", term "全ての営業所の公衆の目につきやすい場所に掲示" en "post in a place easily visible to the public at all business offices (date)"] «銀行法».«第五十二条の六十の三十六の事実».«全ての営業所に廃止等の旨を掲示した日»
attribute [provision "52_60_36/4", term "直ちに、その旨を内閣総理大臣に届け出" en "immediately notify the Prime Minister to that effect"] «銀行法».«第五十二条の六十の三十六の事実».«公告をした旨を直ちに届け出た»
attribute [provision "52_60_36/5", term "廃止しようとする電子決済等取扱業に関し負担する債務の履行を速やかに完了し" en "promptly complete performance of the obligations incurred in the business to be discontinued"] «銀行法».«第五十二条の六十の三十六の事実».«廃止しようとする業に関し負担する債務の履行を速やかに完了した»
attribute [provision "52_60_36/5", term "当該電子決済等取扱業に関し管理する顧客の財産を速やかに返還し" en "promptly return the customers' property managed in that business"] «銀行法».«第五十二条の六十の三十六の事実».«廃止しようとする業に関し管理する顧客の財産を速やかに返還した»
attribute [provision "52_60_36/6", term "電子公告により第三項の規定による公告をする" en "give the public notice under paragraph 3 by electronic public notice"] «銀行法».«第五十二条の六十の三十六の事実».«廃止等の公告を電子公告によりする»
attribute [provision "52_60_36/6", applies "417AC0000000086:940/1", term "当該各号に定める日までの間、継続して電子公告による公告をし" en "continuously give the electronic public notice until the day specified in the item"] «銀行法».«第五十二条の六十の三十六の事実».«定める日までの間継続して電子公告による公告をした»
attribute [provision "52_60_36/6", applies "417AC0000000086:940/3/2", term "公告の中断が生じた時間の合計" en "total time of interruption of the public notice (minutes)"] «銀行法».«第五十二条の六十の三十六の事実».«電子公告の中断が生じた時間の合計の分数»
attribute [provision "52_60_36/6", applies "417AC0000000086:940/3/1", term "公告の中断が生ずることにつき会社が善意でかつ重大な過失がないこと又は会社に正当な事由がある" en "the company was in good faith and without gross negligence as to the interruption, or has justifiable grounds"] «銀行法».«第五十二条の六十の三十六の事実».«電子公告の中断につき善意無重過失又は正当な事由がある»
attribute [provision "52_60_36/6", applies "417AC0000000086:940/3/3", term "会社が公告の中断が生じたことを知った後速やかにその旨、公告の中断が生じた時間及び公告の中断の内容を当該公告に付して公告した" en "promptly after learning of the interruption, the company gave notice of it, its duration and its content appended to the public notice"] «銀行法».«第五十二条の六十の三十六の事実».«電子公告の中断を知つた後速やかにその旨等を付して公告した»
attribute [provision "52_60_36/6", term "必要な技術的読替え" en "necessary technical replacement of terms (whether the notice meets it)"] «銀行法».«第五十二条の六十の三十六の事実».«電子公告が政令で定める技術的読替えによる要件を満たす»
attribute [provision "52_60_36/7", applies "417AC0000000086:941/1", term "法務大臣の登録を受けた者（以下この節において「調査機関」という。）に対し、調査を行うことを求め" en "request a person registered by the Minister of Justice (investigation agency) to conduct an investigation (the agencies requested)"] «銀行法».«第五十二条の六十の三十六の事実».«電子公告調査を求めた調査機関»
attribute [provision "52_60_36/7", applies "417AC0000000086:946/1", term "正当な理由" en "justifiable grounds"] «銀行法».«第五十二条の六十の三十六の事実».«調査機関に電子公告調査を行わない正当な理由がある»
attribute [provision "52_60_36/7", applies "417AC0000000086:946/1", term "電子公告調査を行わ" en "conduct the electronic public notice investigation"] «銀行法».«第五十二条の六十の三十六の事実».«調査機関が電子公告調査を行つた»
attribute [provision "52_60_36/7", applies "417AC0000000086:946/2", term "公正に、かつ、法務省令で定める方法により電子公告調査を行わ" en "conduct the investigation fairly and by the method specified by Ministry of Justice Order"] «銀行法».«第五十二条の六十の三十六の事実».«調査機関が公正にかつ法務省令で定める方法により電子公告調査を行つた»
attribute [provision "52_60_36/7", applies "417AC0000000086:946/3", term "電子公告調査を行うことを求めた者（以下この節において「調査委託者」という。）の商号その他の法務省令で定める事項を法務大臣に報告" en "report the trade name of the client and other matters specified by Ministry of Justice Order to the Minister of Justice"] «銀行法».«第五十二条の六十の三十六の事実».«調査機関が調査委託者の商号等を法務大臣に報告した»
attribute [provision "52_60_36/7", applies "417AC0000000086:946/4", term "電子公告調査の後遅滞なく、調査委託者に対して、法務省令で定めるところにより、当該電子公告調査の結果を通知" en "notify the client of the result of the investigation without delay after it"] «銀行法».«第五十二条の六十の三十六の事実».«調査機関が電子公告調査の結果を遅滞なく通知した»
attribute [provision "52_60_36/7", applies "417AC0000000086:947/1", term "その者若しくはその理事等が電子公告による公告に関与した場合として法務省令で定める場合" en "a case specified by Ministry of Justice Order as one where that person or its directors, etc. were involved in the electronic public notice"] «銀行法».«第五十二条の六十の三十六の事実».«調査機関等が公告に関与した場合として法務省令で定める場合に該当する»
attribute [provision "52_60_36/7", applies "417AC0000000086:955/1", term "調査記録又はこれに準ずるものとして法務省令で定めるもの（以下この条において「調査記録簿等」という。）を備え、電子公告調査に関し法務省令で定めるものを記載し、又は記録し、及び当該調査記録簿等を保存" en "keep investigation record books, etc., enter or record in them what is specified concerning the investigation, and preserve them"] «銀行法».«第五十二条の六十の三十六の事実».«調査機関が調査記録簿等を備え記載し保存している»
attribute [provision "52_60_36/7", applies "417AC0000000086:947/1/2", term "当該調査機関を子会社とする" en "has the investigation agency as its subsidiary"] «銀行法».«第五十二条の六十の三十六の事実».«会社法の子会社とする»
attribute [provision "52_60_36/7", applies "417AC0000000086:947/1/3", term "当該調査機関の理事等" en "directors, etc. of the investigation agency"] «銀行法».«第五十二条の六十の三十六の事実».«理事等»
attribute [provision "52_60_36/7", applies "417AC0000000086:947/1/3", term "理事等又は職員" en "is a director, etc. or employee (of the corporation)"] «銀行法».«第五十二条の六十の三十六の事実».«理事等又は職員である»
attribute [provision "52_60_36/7", applies "417AC0000000086:947/1/3", term "過去二年間にそのいずれかであった者" en "a person who was either of them in the past two years"] «銀行法».«第五十二条の六十の三十六の事実».«過去二年間に理事等又は職員であつた»
attribute [provision "52_60_36/7", applies "417AC0000000086:947/1/4", term "当該調査機関の代表権を有する理事等" en "a director, etc. with authority to represent the investigation agency"] «銀行法».«第五十二条の六十の三十六の事実».«代表権を有する»
attribute [provision "52_60_36/7", applies "417AC0000000086:951/2/3", term "財務諸表等が電磁的記録をもって作成されている" en "the financial statements, etc. have been prepared as electronic records"] «銀行法».«第五十二条の六十の三十六の事実».«財務諸表等が電磁的記録をもつて作成されている»
attribute [provision "52_60_36/7", applies "417AC0000000086:955/2/2", term "調査記録簿等が電磁的記録をもって作成されている" en "the investigation record books, etc. have been prepared as electronic records"] «銀行法».«第五十二条の六十の三十六の事実».«調査記録簿等が電磁的記録をもつて作成されている»
attribute [provision "52_60_36/7", applies "417AC0000000086:951/2", term "利害関係人" en "is an interested person (of the investigation agency)"] «銀行法».«第五十二条の六十の三十六の事実».«調査機関の利害関係人である»
attribute [provision "52_60_36/7", applies "417AC0000000086:951/2", term "次に掲げる請求" en "the requests listed below (which one)"] «銀行法».«第五十二条の六十の三十六の事実».«財務諸表等の請求の種類»
attribute [provision "52_60_36/7", applies "417AC0000000086:951/2", term "調査委託者その他の利害関係人は、調査機関に対し、その業務時間内は、いつでも、次に掲げる請求をする" en "the client or other interested person makes the requests listed below to the investigation agency (the person making the request)"] «銀行法».«第五十二条の六十の三十六の事実».«財務諸表等の請求をした者»
attribute [provision "52_60_36/7", applies "417AC0000000086:951/2", term "その業務時間内" en "within its business hours"] «銀行法».«第五十二条の六十の三十六の事実».«財務諸表等の請求が調査機関の業務時間内である»
attribute [provision "52_60_36/7", applies "417AC0000000086:951/2", term "当該調査機関の定めた費用を支払わ" en "pay the fee set by the investigation agency"] «銀行法».«第五十二条の六十の三十六の事実».«財務諸表等の請求に係る調査機関の定めた費用を支払つた»
attribute [provision "52_60_36/7", applies "417AC0000000086:955/2", term "次に掲げる請求" en "the requests listed below (which one)"] «銀行法».«第五十二条の六十の三十六の事実».«調査記録簿等の請求の種類»
attribute [provision "52_60_36/7", applies "417AC0000000086:955/2", term "調査委託者その他の利害関係人は、調査機関に対し、その業務時間内は、いつでも、当該調査機関が前項又は次条第二項の規定により保存している調査記録簿等（利害関係がある部分に限る。）について、次に掲げる請求をする" en "the client or other interested person makes the requests listed below concerning the investigation record books, etc. (the person making the request)"] «銀行法».«第五十二条の六十の三十六の事実».«調査記録簿等の請求をした者»
attribute [provision "52_60_36/7", applies "417AC0000000086:955/2", term "その業務時間内" en "within its business hours"] «銀行法».«第五十二条の六十の三十六の事実».«調査記録簿等の請求が調査機関の業務時間内である»
attribute [provision "52_60_36/7", applies "417AC0000000086:955/2", term "利害関係がある部分に限る" en "limited to the part in which the requester has an interest"] «銀行法».«第五十二条の六十の三十六の事実».«調査記録簿等の請求が利害関係がある部分に限られる»
attribute [provision "52_60_36/7", applies "417AC0000000086:955/2", term "当該調査機関の定めた費用を支払わ" en "pay the fee set by the investigation agency"] «銀行法».«第五十二条の六十の三十六の事実».«調査記録簿等の請求に係る調査機関の定めた費用を支払つた»

/-! ## 権限 -/

/-- 第一項: 廃止等の届出を受ける権限。 -/
@[provision "52_60_36/1", term "内閣総理大臣に届け出"
    en "authority to receive the notification of discontinuance, etc."]
def «第五十二条の六十の三十六第一項の届出の受理の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十の三十六第一項の届出の受理"

/-- 第四項: 公告をした旨の届出を受ける権限。 -/
@[provision "52_60_36/4", term "内閣総理大臣に届け出"
    en "authority to receive the notification of the public notice"]
def «第五十二条の六十の三十六第四項の届出の受理の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十の三十六第四項の届出の受理"

/-! ## 第一項 廃止等の届出 -/

/-- 第一項第一号: 電子決済等取扱業の全部又は一部を廃止したとき。 -/
@[provision "52_60_36/1/1", term "電子決済等取扱業の全部又は一部を廃止したとき" en "when it has discontinued all or part of its electronic payment handling services"]
def «第一項第一号_廃止した» (w : «第五十二条の六十の三十六の事実») («電子決済等取扱業者» : Ref «民法».«人») :
    Prop :=
  (w.«廃止の範囲» «電子決済等取扱業者»).isSome

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») :
    Decidable («第一項第一号_廃止した» w p) := by
  unfold «第一項第一号_廃止した»; infer_instance

/-- 第一項第二号: 当該電子決済等取扱業者について破産手続開始の申立て等（破産手続開始の申立て、再生手続開始の
申立て、更生手続開始の申立て、特別清算開始の申立て又は外国倒産処理手続の承認の申立て（外国の法令上これらに
相当する申立てを含む。）をいう。）が行われたとき。 -/
@[provision "52_60_36/1/2", term "当該電子決済等取扱業者について破産手続開始の申立て等（破産手続開始の申立て、再生手続開始の申立て、更生手続開始の申立て、特別清算開始の申立て又は外国倒産処理手続の承認の申立て（外国の法令上これらに相当する申立てを含む。）をいう。）が行われたとき" en "when a petition for commencement of bankruptcy proceedings, etc. has been filed against the provider"]
def «第一項第二号_破産手続開始の申立て等が行われた» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«取扱業者について行われた倒産手続の申立て» «電子決済等取扱業者»,
    k ∈ [.«破産手続開始の申立て», .«再生手続開始の申立て», .«更生手続開始の申立て»,
      .«特別清算開始の申立て», .«外国倒産処理手続の承認の申立て»,
      .«外国の法令上これらに相当する申立て»]

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») :
    Decidable («第一項第二号_破産手続開始の申立て等が行われた» w p) := by
  unfold «第一項第二号_破産手続開始の申立て等が行われた»; infer_instance

/-- 第一項: 電子決済等取扱業者は、次の各号のいずれかに該当する場合には、遅滞なく、内閣総理大臣に届け出なければ
ならない（その号に該当する場合ごとに、届出を受ける権限を行う行政機関に対して負う。）。 -/
@[provision "52_60_36/1", term "電子決済等取扱業者は、次の各号のいずれかに該当する場合には、遅滞なく、内閣総理大臣に届け出なければならない"
    en "an electronic payment handling service provider must notify the Prime Minister without delay where it falls under any of the following items"]
def «第一項の届出義務» (w : «第五十二条の六十の三十六の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    («号» : «第一項各号の場合») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
      ((«号» = .«第一号» ∧ «第一項第一号_廃止した» w «電子決済等取扱業者») ∨
       («号» = .«第二号» ∧ «第一項第二号_破産手続開始の申立て等が行われた» w «電子決済等取扱業者»)) then
    some { obligor := .person «電子決済等取扱業者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の六十の三十六第一項の届出の受理の権限» «電子決済等取扱業者»)
           deadline := .withoutDelay }
  else none

/-- 第一項: 次の各号のいずれかに該当する場合には、遅滞なく届け出なければならない。各号の場合の届出義務を
いずれも履行している（義務が生じない場合を含む。）。 -/
@[provision "52_60_36/1", term "遅滞なく、内閣総理大臣に届け出" en "notify the Prime Minister without delay"]
def «第一項の届出義務を履行している» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  ∀ k ∈ [«第一項各号の場合».«第一号», .«第二号»],
    ∀ _d ∈ («第一項の届出義務» w «電子決済等取扱業者» k).toList,
      w.«第一項の届出を遅滞なく行つた» «電子決済等取扱業者» k = true

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») :
    Decidable («第一項の届出義務を履行している» w p) := by
  unfold «第一項の届出義務を履行している»; infer_instance

/-! ## 第二項 登録の失効とみなし規定 -/

/-- 第二項前段: 電子決済等取扱業者が電子決済等取扱業の全部を廃止したときは、当該電子決済等取扱業者
の第五十二条の六十の三の登録は、その効力を失う。 -/
@[provision "52_60_36/2", term "電子決済等取扱業者が電子決済等取扱業の全部を廃止したときは、当該電子決済等取扱業者の第五十二条の六十の三の登録は、その効力を失う"
    en "when the provider has discontinued all of its electronic payment handling services, its registration under Article 52-60-3 loses its effect"]
def «第五十二条の六十の三の登録が効力を失う» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
  w.«廃止の範囲» «電子決済等取扱業者» = some .«全部を廃止した»

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の三の登録が効力を失う» w p) := by
  unfold «第五十二条の六十の三の登録が効力を失う»; infer_instance

/-- 第二項後段: 全部を廃止した者がする行為の目的（本文の二つの目的。みなしはこのいずれかの目的の行為について問う。）。 -/
@[provision "52_60_36/2", term "その営む電子決済等取扱業に関し負担する債務の履行を完了し、かつ、その営む電子決済等取扱業に関し管理する顧客の財産を返還する目的"
    en "the purpose of completing performance of the obligations incurred in, and returning the customers' property managed in, the business it carried on"]
inductive «廃止後の取扱業者であつた者の行為の目的» where
  /-- その営む電子決済等取扱業に関し負担する債務の履行を完了する目的。 -/
  | «負担する債務の履行を完了する»
  /-- その営む電子決済等取扱業に関し管理する顧客の財産を返還する目的。 -/
  | «管理する顧客の財産を返還する»
  deriving Repr, DecidableEq
attribute [provision "52_60_36/2", term "その営む電子決済等取扱業に関し負担する債務の履行を完了し" en "complete performance of the obligations incurred in the business it carried on"] «銀行法».«廃止後の取扱業者であつた者の行為の目的».«負担する債務の履行を完了する»
attribute [provision "52_60_36/2", term "その営む電子決済等取扱業に関し管理する顧客の財産を返還する" en "return the customers' property managed in the business it carried on"] «銀行法».«廃止後の取扱業者であつた者の行為の目的».«管理する顧客の財産を返還する»

/-- 第二項後段: 当該電子決済等取扱業者であつた者は、その営む電子決済等取扱業に関し負担する債務の
履行を完了し、かつ、その営む電子決済等取扱業に関し管理する顧客の財産を返還する目的の範囲内に
おいては、なお電子決済等取扱業者とみなす。 -/
@[provision "52_60_36/2", term "この場合において、当該電子決済等取扱業者であつた者は、その営む電子決済等取扱業に関し負担する債務の履行を完了し、かつ、その営む電子決済等取扱業に関し管理する顧客の財産を返還する目的の範囲内においては、なお電子決済等取扱業者とみなす"
    en "in this case, the former provider is still deemed an electronic payment handling service provider within the scope of the purpose of completing its obligations and returning customers' property"]
def «なお電子決済等取扱業者とみなす» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者であつた者» : Ref «民法».«人»)
    (_m : «廃止後の取扱業者であつた者の行為の目的») : Prop :=
  «第五十二条の六十の三の登録が効力を失う» w «電子決済等取扱業者であつた者»

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人»)
    (m : «廃止後の取扱業者であつた者の行為の目的») :
    Decidable («なお電子決済等取扱業者とみなす» w p m) := by
  unfold «なお電子決済等取扱業者とみなす»; infer_instance

/-! ## 第三項 公告及び掲示 -/

/-- 第三項: 電子決済等取扱業者がしようとする行為であつて、第三項の行為（廃止、譲渡、合併により消滅する
場合の合併、合併及び破産手続開始の決定以外の理由による解散、会社分割による承継）に当たる。 -/
@[provision "52_60_36/3", term "電子決済等取扱業の全部若しくは一部の廃止をし、電子決済等取扱業の全部若しくは一部の譲渡をし、合併（当該電子決済等取扱業者が合併により消滅する場合の当該合併に限る。）をし、合併及び破産手続開始の決定以外の理由による解散をし、又は会社分割による電子決済等取扱業の全部若しくは一部の承継をさせようとするとき"
    en "when the provider intends to discontinue, transfer, merge (disappearing), dissolve (for a reason other than merger or bankruptcy) or have succeeded by company split"]
def «電子決済等取扱業者がしようとする第三項の行為» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») (a : Ref «廃止等の行為») : Prop :=
  «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
  a ∈ w.«しようとする廃止等の行為» «電子決済等取扱業者» ∧
  (match w.«廃止等の行為の種類» a with
   | .«電子決済等取扱業の廃止» => true
   | .«電子決済等取扱業の譲渡» => true
   | .«合併» => w.«合併により当該電子決済等取扱業者が消滅する» a
   | .«解散» => w.«合併及び破産手続開始の決定以外の理由による解散である» a
   | .«会社分割による電子決済等取扱業の承継» => true) = true

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («電子決済等取扱業者がしようとする第三項の行為» w p a) := by
  unfold «電子決済等取扱業者がしようとする第三項の行為»; infer_instance

/-- 第三項: 公告及び掲示の期限（その日の三十日前まで。その日と公告の日との間に中三十日を置く。）。 -/
@[provision "52_60_36/3", term "その日の三十日前まで" en "by thirty days before that day"]
def «第三項の公告等の期限» (w : «第五十二条の六十の三十六の事実») (a : Ref «廃止等の行為») : Date :=
  (w.«廃止等の行為をする日» a).subDays 31

/-- 第三項: 「内閣府令で定めるところにより」（委任事項）。 -/
@[provision "52_60_36/3", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order" status "delegated"]
def «第三項の内閣府令で定めるところによる» (w : «第五十二条の六十の三十六の事実») (a : Ref «廃止等の行為») :
    Prop :=
  w.«廃止等の公告が内閣府令で定めるところによる» a = true

instance (w : «第五十二条の六十の三十六の事実») (a : Ref «廃止等の行為») :
    Decidable («第三項の内閣府令で定めるところによる» w a) := by
  unfold «第三項の内閣府令で定めるところによる»; infer_instance

/-- 第三項: 電子決済等取扱業者は、第三項の行為をしようとするときは、その日の三十日前までに、
内閣府令で定めるところにより、その旨を公告するとともに、全ての営業所の公衆の目につきやすい場所に
掲示しなければならない（特定の者に対して負う義務ではない。）。 -/
@[provision "52_60_36/3", term "電子決済等取扱業者は、電子決済等取扱業の全部若しくは一部の廃止をし、電子決済等取扱業の全部若しくは一部の譲渡をし、合併（当該電子決済等取扱業者が合併により消滅する場合の当該合併に限る。）をし、合併及び破産手続開始の決定以外の理由による解散をし、又は会社分割による電子決済等取扱業の全部若しくは一部の承継をさせようとするときは、その日の三十日前までに、内閣府令で定めるところにより、その旨を公告するとともに、全ての営業所の公衆の目につきやすい場所に掲示しなければならない"
    en "a provider intending such an act must, by thirty days before that day, give public notice to that effect as specified by Cabinet Office Order and post it in a place easily visible to the public at all business offices"]
def «第三項の公告及び掲示の義務» (w : «第五十二条の六十の三十六の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    (a : Ref «廃止等の行為») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «電子決済等取扱業者がしようとする第三項の行為» w «電子決済等取扱業者» a then
    some { obligor := .person «電子決済等取扱業者», owedTo := .none
           deadline := .onOrBefore («第三項の公告等の期限» w a) }
  else none

/-- 第三項: しようとする各行為について、期限までに内閣府令で定めるところにより公告し、かつ、
全ての営業所に掲示している。 -/
@[provision "52_60_36/3", term "その日の三十日前までに、内閣府令で定めるところにより、その旨を公告するとともに、全ての営業所の公衆の目につきやすい場所に掲示し"
    en "by thirty days before that day, give public notice as specified by Cabinet Office Order and post it at all business offices"]
def «第三項の公告及び掲示の義務を履行している» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  ∀ a ∈ w.«しようとする廃止等の行為» «電子決済等取扱業者»,
    ∀ d ∈ («第三項の公告及び掲示の義務» w «電子決済等取扱業者» a).toList,
      (∃ f ∈ (w.«廃止等の旨を公告した日» a).toList, d.deadline.metBy f false = true) ∧
      «第三項の内閣府令で定めるところによる» w a ∧
      (∃ f ∈ (w.«全ての営業所に廃止等の旨を掲示した日» a).toList, d.deadline.metBy f false = true)

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») :
    Decidable («第三項の公告及び掲示の義務を履行している» w p) := by
  unfold «第三項の公告及び掲示の義務を履行している»; infer_instance

/-! ## 第四項 公告の届出 -/

/-- 第四項・第五項: 前項（第三項）の規定による公告をした（第三項の行為について公告をした）。 -/
@[provision "52_60_36/4", term "前項の規定による公告をしたとき" en "when it has given the public notice under the preceding paragraph"]
def «第三項の規定による公告をした» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») (a : Ref «廃止等の行為») : Prop :=
  «電子決済等取扱業者がしようとする第三項の行為» w «電子決済等取扱業者» a ∧
  (w.«廃止等の旨を公告した日» a).isSome

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («第三項の規定による公告をした» w p a) := by
  unfold «第三項の規定による公告をした»; infer_instance

/-- 第四項: 電子決済等取扱業者は、前項の規定による公告をしたときは、直ちに、その旨を内閣総理大臣に
届け出なければならない（届出を受ける権限を行う行政機関に対して負う。）。 -/
@[provision "52_60_36/4", term "電子決済等取扱業者は、前項の規定による公告をしたときは、直ちに、その旨を内閣総理大臣に届け出なければならない"
    en "a provider that has given the public notice under the preceding paragraph must immediately notify the Prime Minister to that effect"]
def «第四項の公告の届出義務» (w : «第五十二条の六十の三十六の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    (a : Ref «廃止等の行為») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三項の規定による公告をした» w «電子決済等取扱業者» a then
    some { obligor := .person «電子決済等取扱業者»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の六十の三十六第四項の届出の受理の権限» «電子決済等取扱業者»)
           deadline := .immediately }
  else none

/-- 第四項: 公告をした各行為について、直ちに届け出ている。 -/
@[provision "52_60_36/4", term "直ちに、その旨を内閣総理大臣に届け出" en "immediately notify the Prime Minister to that effect"]
def «第四項の公告の届出義務を履行している» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  ∀ a ∈ w.«しようとする廃止等の行為» «電子決済等取扱業者»,
    ∀ _d ∈ («第四項の公告の届出義務» w «電子決済等取扱業者» a).toList,
      w.«公告をした旨を直ちに届け出た» a = true

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») :
    Decidable («第四項の公告の届出義務を履行している» w p) := by
  unfold «第四項の公告の届出義務を履行している»; infer_instance

/-! ## 第五項 債務の履行の完了及び顧客の財産の返還 -/

/-- 第五項括弧書: 事業譲渡、合併又は会社分割その他の事由により当該業務の承継に係る公告である。 -/
@[provision "52_60_36/5", term "事業譲渡、合併又は会社分割その他の事由により当該業務の承継に係る公告" en "public notice concerning succession of the business by business transfer, merger, company split or other cause"]
def «第五項_業務の承継に係る公告» (w : «第五十二条の六十の三十六の事実») (a : Ref «廃止等の行為») : Prop :=
  match w.«廃止等の行為の種類» a with
  | .«電子決済等取扱業の廃止» => w.«その他の事由により当該業務の承継に係る公告である» a = true
  | .«電子決済等取扱業の譲渡» => True
  | .«合併» => True
  | .«解散» => w.«その他の事由により当該業務の承継に係る公告である» a = true
  | .«会社分割による電子決済等取扱業の承継» => True

instance (w : «第五十二条の六十の三十六の事実») (a : Ref «廃止等の行為») :
    Decidable («第五項_業務の承継に係る公告» w a) := by
  unfold «第五項_業務の承継に係る公告»; split <;> infer_instance

/-- 第五項（債務の履行）: 第三項の規定による公告をした場合（業務の承継に係る公告をした場合を除く。）
には、廃止しようとする電子決済等取扱業に関し負担する債務の履行を速やかに完了しなければならない。 -/
@[provision "52_60_36/5", term "電子決済等取扱業者は、第三項の規定による公告をした場合（事業譲渡、合併又は会社分割その他の事由により当該業務の承継に係る公告をした場合を除く。）には、廃止しようとする電子決済等取扱業に関し負担する債務の履行を速やかに完了し" "なければならない"
    en "a provider that has given the public notice under paragraph 3 (other than one concerning succession of the business) must promptly complete performance of the obligations incurred in the business to be discontinued"]
def «第五項の債務の履行の完了義務» (w : «第五十二条の六十の三十六の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    (a : Ref «廃止等の行為») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if unless' («第三項の規定による公告をした» w «電子決済等取扱業者» a) («第五項_業務の承継に係る公告» w a)
  then some { obligor := .person «電子決済等取扱業者», owedTo := .none, deadline := .promptly }
  else none

/-- 第五項（顧客の財産の返還）: 同じ場合に、当該電子決済等取扱業に関し管理する顧客の財産を速やかに
返還しなければならない。 -/
@[provision "52_60_36/5", term "電子決済等取扱業者は、第三項の規定による公告をした場合（事業譲渡、合併又は会社分割その他の事由により当該業務の承継に係る公告をした場合を除く。）には、" "当該電子決済等取扱業に関し管理する顧客の財産を速やかに返還しなければならない"
    en "in the same case, the provider must promptly return the customers' property managed in that business"]
def «第五項の顧客の財産の返還義務» (w : «第五十二条の六十の三十六の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    (a : Ref «廃止等の行為») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if unless' («第三項の規定による公告をした» w «電子決済等取扱業者» a) («第五項_業務の承継に係る公告» w a)
  then some { obligor := .person «電子決済等取扱業者», owedTo := .none, deadline := .promptly }
  else none

/-- 第五項: 各行為について、債務の履行を速やかに完了し、かつ、顧客の財産を速やかに返還している
（義務が果たされたかは義務の関数であり、固有の文言を持たない。）。 -/
@[provision "52_60_36/5"]
def «第五項の義務を満たす» (w : «第五十二条の六十の三十六の事実») («電子決済等取扱業者» : Ref «民法».«人») :
    Prop :=
  ∀ a ∈ w.«しようとする廃止等の行為» «電子決済等取扱業者»,
    (∀ _d ∈ («第五項の債務の履行の完了義務» w «電子決済等取扱業者» a).toList,
      (w.«廃止しようとする業に関し負担する債務の履行を速やかに完了した» a) = true) ∧
    (∀ _d ∈ («第五項の顧客の財産の返還義務» w «電子決済等取扱業者» a).toList,
      (w.«廃止しようとする業に関し管理する顧客の財産を速やかに返還した» a) = true)

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») :
    Decidable («第五項の義務を満たす» w p) := by
  unfold «第五項の義務を満たす»; infer_instance

/-! ## 第六項・第七項 電子公告（会社法の準用） -/

/-- 第六項: 会社法第九百四十条第一項（第一号に係る部分に限る。）及び第三項の準用（政令で定める技術的読替えを
含む。）。 -/
@[provision "52_60_36/6", term "会社法第九百四十条第一項（第一号に係る部分に限る。）及び第三項（電子公告の公告期間等）の規定は、電子決済等取扱業者（外国電子決済等取扱業者を除く。）が電子公告により第三項の規定による公告をする場合について準用する。この場合において、必要な技術的読替えは、政令で定める"
    en "Article 940(1) (as far as item (i) is concerned) and (3) of the Companies Act apply mutatis mutandis where an electronic payment handling service provider (other than a foreign one) gives the public notice under paragraph 3 by electronic public notice; necessary technical replacements are specified by Cabinet Order", entity]
structure «第六項の準用» where
  deriving Repr, DecidableEq

/-- 第七項: 会社法第九百四十条第一項（第一号に係る部分に限る。）及び第三項、第九百四十一条、第九百四十六条、
第九百四十七条、第九百五十一条第二項、第九百五十三条並びに第九百五十五条の準用（政令で定める技術的読替えを
含む。）。 -/
@[provision "52_60_36/7", term "会社法第九百四十条第一項（第一号に係る部分に限る。）及び第三項（電子公告の公告期間等）、第九百四十一条（電子公告調査）、第九百四十六条（調査の義務等）、第九百四十七条（電子公告調査を行うことができない場合）、第九百五十一条第二項（財務諸表等の備置き及び閲覧等）、第九百五十三条（改善命令）並びに第九百五十五条（調査記録簿等の記載等）の規定は、外国電子決済等取扱業者である電子決済等取扱業者が電子公告により第三項の規定による公告をする場合について準用する。この場合において、必要な技術的読替えは、政令で定める"
    en "Articles 940(1) (item (i)) and (3), 941, 946, 947, 951(2), 953 and 955 of the Companies Act apply mutatis mutandis where a provider that is a foreign electronic payment handling service provider gives the public notice under paragraph 3 by electronic public notice; necessary technical replacements are specified by Cabinet Order", entity]
structure «第七項の準用» where
  deriving Repr, DecidableEq

/-- 第六項・第七項: 電子決済等取扱業者が電子公告により第三項の規定による公告をする場合。 -/
@[provision "52_60_36/6", term "電子公告により第三項の規定による公告をする場合"
    en "where it gives the public notice under paragraph 3 by electronic public notice"]
def «取扱業者による電子公告» (w : «第五十二条の六十の三十六の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    (a : Ref «廃止等の行為») : Prop :=
  «第三項の規定による公告をした» w «電子決済等取扱業者» a ∧ w.«廃止等の公告を電子公告によりする» a = true

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («取扱業者による電子公告» w p a) := by
  unfold «取扱業者による電子公告»; infer_instance

/-- 第六項: 電子決済等取扱業者（外国電子決済等取扱業者を除く。）が電子公告により第三項の規定による
公告をする場合。 -/
@[provision "52_60_36/6", term "電子決済等取扱業者（外国電子決済等取扱業者を除く。）が電子公告により第三項の規定による公告をする場合"
    en "where an electronic payment handling service provider (other than a foreign one) gives the public notice under paragraph 3 by electronic public notice"]
def «内国の取扱業者による電子公告» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») (a : Ref «廃止等の行為») : Prop :=
  «取扱業者による電子公告» w «電子決済等取扱業者» a ∧
  ¬ «外国電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者»

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («内国の取扱業者による電子公告» w p a) := by
  unfold «内国の取扱業者による電子公告»; infer_instance

/-- 第七項: 外国電子決済等取扱業者である電子決済等取扱業者が電子公告により第三項の規定による公告を
する場合。 -/
@[provision "52_60_36/7", term "外国電子決済等取扱業者である電子決済等取扱業者が電子公告により第三項の規定による公告をする場合"
    en "where a provider that is a foreign electronic payment handling service provider gives the public notice under paragraph 3 by electronic public notice"]
def «外国電子決済等取扱業者による電子公告» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») (a : Ref «廃止等の行為») : Prop :=
  «取扱業者による電子公告» w «電子決済等取扱業者» a ∧
  «外国電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者»

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («外国電子決済等取扱業者による電子公告» w p a) := by
  unfold «外国電子決済等取扱業者による電子公告»; infer_instance

/-- 第六項後段・第七項後段: 必要な技術的読替えは、政令で定める（委任事項）。 -/
@[provision "52_60_36/6", term "必要な技術的読替え" en "necessary technical replacement of terms"
    status "delegated"]
def «第六項第七項の政令で定める技術的読替えによる» (w : «第五十二条の六十の三十六の事実»)
    (a : Ref «廃止等の行為») : Prop :=
  w.«電子公告が政令で定める技術的読替えによる要件を満たす» a = true

instance (w : «第五十二条の六十の三十六の事実») (a : Ref «廃止等の行為») :
    Decidable («第六項第七項の政令で定める技術的読替えによる» w a) := by
  unfold «第六項第七項の政令で定める技術的読替えによる»; infer_instance

/-- 第六項・第七項（会社法第九百四十条第一項第一号の準用）: 電子公告によりこの法律の規定による公告をする
場合には、特定の日の一定の期間前に公告しなければならない場合における当該公告は、当該特定の日（第三項の
「その日」）までの間、継続して電子公告による公告をしなければならない（特定の者に対して負う義務ではない。）。 -/
@[provision "52_60_36/6", applies "417AC0000000086:940/1/1",
    term "株式会社又は持分会社が電子公告によりこの法律の規定による公告をする場合には、次の各号に掲げる公告の区分に応じ、当該各号に定める日までの間、継続して電子公告による公告をしなければならない"
    en "where a company gives public notice by electronic public notice, it must continue the electronic public notice until the day specified in the relevant item"]
def «電子公告の継続義務» (w : «第五十二条の六十の三十六の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    (a : Ref «廃止等の行為») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «取扱業者による電子公告» w «電子決済等取扱業者» a
  then some { obligor := .person «電子決済等取扱業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第六項・第七項（会社法第九百四十条第三項第二号）: 公告の中断が生じた時間の合計が公告期間の十分の
一を超えない。公告期間は公告の日の午前零時から特定の日の終わりまでとして分で数える。 -/
@[provision "52_60_36/6", applies "417AC0000000086:940/3/2",
    term "公告の中断が生じた時間の合計が公告期間の十分の一を超えない"
    en "the total time of interruption does not exceed one tenth of the public notice period"]
def «電子公告の中断が公告期間の十分の一を超えない» (w : «第五十二条の六十の三十六の事実»)
    (a : Ref «廃止等の行為») : Prop :=
  ∀ s ∈ (w.«廃止等の旨を公告した日» a).toList,
    10 * w.«電子公告の中断が生じた時間の合計の分数» a ≤
      (((w.«廃止等の行為をする日» a).ordinal + 1) - s.ordinal) * 1440

instance (w : «第五十二条の六十の三十六の事実») (a : Ref «廃止等の行為») :
    Decidable («電子公告の中断が公告期間の十分の一を超えない» w a) := by
  unfold «電子公告の中断が公告期間の十分の一を超えない»; infer_instance

/-- 第六項・第七項（会社法第九百四十条第三項の準用）: 公告期間中公告の中断が生じた場合において、
一 中断が生ずることにつき善意でかつ重大な過失がないこと又は正当な事由があること、二 中断が生じた
時間の合計が公告期間の十分の一を超えないこと、三 中断を知つた後速やかにその旨等を当該公告に付して
公告したこと、のいずれにも該当するときは、その中断は当該公告の効力に影響を及ぼさない。 -/
@[provision "52_60_36/6", applies "417AC0000000086:940/3",
    term "前二項の規定にかかわらず、これらの規定により電子公告による公告をしなければならない期間（以下この章において「公告期間」という。）中公告の中断（不特定多数の者が提供を受けることができる状態に置かれた情報がその状態に置かれないこととなったこと又はその情報がその状態に置かれた後改変されたことをいう。以下この項において同じ。）が生じた場合において、次のいずれにも該当するときは、その公告の中断は、当該公告の効力に影響を及ぼさない"
    en "where an interruption of the public notice occurs during the public notice period and all of the following apply, the interruption does not affect the validity of the notice"]
def «電子公告の中断が効力に影響を及ぼさない» (w : «第五十二条の六十の三十六の事実»)
    (a : Ref «廃止等の行為») : Prop :=
  w.«電子公告の中断が生じた時間の合計の分数» a > 0 ∧
  w.«電子公告の中断につき善意無重過失又は正当な事由がある» a = true ∧
  «電子公告の中断が公告期間の十分の一を超えない» w a ∧
  w.«電子公告の中断を知つた後速やかにその旨等を付して公告した» a = true

instance (w : «第五十二条の六十の三十六の事実») (a : Ref «廃止等の行為») :
    Decidable («電子公告の中断が効力に影響を及ぼさない» w a) := by
  unfold «電子公告の中断が効力に影響を及ぼさない»; infer_instance

/-- 第六項・第七項: 電子公告をする各行為について、特定の日まで継続して電子公告をし（中断があつても
効力に影響を及ぼさない場合を含む。）、政令で定める技術的読替えによる要件を満たしている。 -/
@[provision "52_60_36/6", applies "417AC0000000086:940/1/1",
    term "当該各号に定める日までの間、継続して電子公告による公告をし"
    en "continue the electronic public notice until the day specified in the relevant item"]
def «電子公告の継続義務を履行している» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  ∀ a ∈ w.«しようとする廃止等の行為» «電子決済等取扱業者»,
    ∀ _d ∈ («電子公告の継続義務» w «電子決済等取扱業者» a).toList,
      w.«定める日までの間継続して電子公告による公告をした» a = true ∧
      (w.«電子公告の中断が生じた時間の合計の分数» a = 0 ∨
        «電子公告の中断が効力に影響を及ぼさない» w a) ∧
      «第六項第七項の政令で定める技術的読替えによる» w a

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») :
    Decidable («電子公告の継続義務を履行している» w p) := by
  unfold «電子公告の継続義務を履行している»; infer_instance

/-! ### 第七項 電子公告調査（外国電子決済等取扱業者） -/

/-- 第七項（会社法第九百四十一条の準用）: 外国電子決済等取扱業者は、電子公告により第三項の公告を
しようとするときは、公告期間中、当該公告の内容である情報が不特定多数の者が提供を受けることが
できる状態に置かれているかどうかについて、調査機関に対し、調査を行うことを求めなければならない。
時期の定めは公告期間に係るもので、別の期限はないので `.continuing` とする。求める調査機関は
定まつていないので、特定の者に対して負う義務ではない。 -/
@[provision "52_60_36/7", applies "417AC0000000086:941/1",
    term "この法律又は他の法律の規定による公告（第四百四十条第一項の規定による公告を除く。以下この節において同じ。）を電子公告によりしようとする会社は、公告期間中、当該公告の内容である情報が不特定多数の者が提供を受けることができる状態に置かれているかどうかについて、法務省令で定めるところにより、法務大臣の登録を受けた者（以下この節において「調査機関」という。）に対し、調査を行うことを求めなければならない"
    en "a company intending to give public notice by electronic public notice must, during the public notice period, request an investigation agency to investigate whether the information is available to many and unspecified persons"]
def «電子公告調査を求める義務» (w : «第五十二条の六十の三十六の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    (a : Ref «廃止等の行為») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «外国電子決済等取扱業者による電子公告» w «電子決済等取扱業者» a
  then some { obligor := .person «電子決済等取扱業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第七項（会社法第九百四十一条）: 電子公告をする各行為について、いずれかの調査機関に電子公告調査を
求めている。 -/
@[provision "52_60_36/7", applies "417AC0000000086:941/1",
    term "公告期間中、当該公告の内容である情報が不特定多数の者が提供を受けることができる状態に置かれているかどうかについて、法務省令で定めるところにより、法務大臣の登録を受けた者（以下この節において「調査機関」という。）に対し、調査を行うことを求め"
    en "request an investigation agency, during the public notice period, to investigate whether the information is available to many and unspecified persons"]
def «電子公告調査を求める義務を履行している» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  ∀ a ∈ w.«しようとする廃止等の行為» «電子決済等取扱業者»,
    ∀ _d ∈ («電子公告調査を求める義務» w «電子決済等取扱業者» a).toList,
      (w.«電子公告調査を求めた調査機関» a).isEmpty = false

instance (w : «第五十二条の六十の三十六の事実») (p : Ref «民法».«人») :
    Decidable («電子公告調査を求める義務を履行している» w p) := by
  unfold «電子公告調査を求める義務を履行している»; infer_instance

/-- 外国電子決済等取扱業者の電子公告について、その調査機関が電子公告調査を求められた。 -/
@[provision "52_60_36/7", applies "417AC0000000086:946/1", term "電子公告調査を行うことを求められた"
    en "has been requested to conduct an electronic public notice investigation"]
def «電子公告調査を求められた» (w : «第五十二条の六十の三十六の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    («調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») : Prop :=
  «外国電子決済等取扱業者による電子公告» w «電子決済等取扱業者» a ∧
  «調査機関» ∈ w.«電子公告調査を求めた調査機関» a

instance (w : «第五十二条の六十の三十六の事実») (p c : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («電子公告調査を求められた» w p c a) := by
  unfold «電子公告調査を求められた»; infer_instance

/-- 会社法第九百四十六条第一項「正当な理由」（判断を要する事項）。 -/
@[provision "52_60_36/7", applies "417AC0000000086:946/1",
    term "正当な理由" en "justifiable grounds" status "open"]
def «調査を行わない正当な理由がある» (w : «第五十二条の六十の三十六の事実») («調査機関» : Ref «民法».«人»)
    (a : Ref «廃止等の行為») : Prop :=
  w.«調査機関に電子公告調査を行わない正当な理由がある» «調査機関» a = true

instance (w : «第五十二条の六十の三十六の事実») (c : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («調査を行わない正当な理由がある» w c a) := by
  unfold «調査を行わない正当な理由がある»; infer_instance

/-- 調査機関がその電子公告調査を求められ、それを行つた（第九百四十六条第二項から第四項まで及び
第九百五十五条第一項の義務が生ずる場合）。 -/
@[provision "52_60_36/7", applies "417AC0000000086:946/3", term "電子公告調査を行う場合"
    en "where it conducts an electronic public notice investigation"]
def «求められた電子公告調査を行つた» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») : Prop :=
  «電子公告調査を求められた» w «電子決済等取扱業者» «調査機関» a ∧
  w.«調査機関が電子公告調査を行つた» «調査機関» a = true

instance (w : «第五十二条の六十の三十六の事実») (p c : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («求められた電子公告調査を行つた» w p c a) := by
  unfold «求められた電子公告調査を行つた»; infer_instance

/-- 第七項（会社法第九百四十六条第一項の準用）: 調査機関は、電子公告調査を行うことを求められたときは、
正当な理由がある場合を除き、電子公告調査を行わなければならない（求めた調査委託者に対して負う。）。 -/
@[provision "52_60_36/7", applies "417AC0000000086:946/1",
    term "調査機関は、電子公告調査を行うことを求められたときは、正当な理由がある場合を除き、電子公告調査を行わなければならない"
    en "an investigation agency, when requested, must conduct the investigation unless it has justifiable grounds"]
def «調査機関の電子公告調査を行う義務» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if unless' («電子公告調査を求められた» w «電子決済等取扱業者» «調査機関» a)
      («調査を行わない正当な理由がある» w «調査機関» a)
  then some { obligor := .person «調査機関», owedTo := .person «電子決済等取扱業者», deadline := .continuing }
  else none

/-- 第七項（会社法第九百四十六条第二項の準用）: 調査機関は、公正に、かつ、法務省令で定める方法により
電子公告調査を行わなければならない（特定の者に対して負う義務ではない。）。 -/
@[provision "52_60_36/7", applies "417AC0000000086:946/2",
    term "調査機関は、公正に、かつ、法務省令で定める方法により電子公告調査を行わなければならない"
    en "an investigation agency must conduct the investigation fairly and by the method specified by Ministry of Justice Order"]
def «調査機関の公正な方法による調査の義務» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «求められた電子公告調査を行つた» w «電子決済等取扱業者» «調査機関» a
  then some { obligor := .person «調査機関», owedTo := .none, deadline := .continuing }
  else none

/-- 第七項（会社法第九百四十六条第三項の準用）: 調査機関は、電子公告調査を行う場合には、調査委託者の
商号その他の法務省令で定める事項を法務大臣に報告しなければならない（法務大臣に対して負う。）。 -/
@[provision "52_60_36/7", applies "417AC0000000086:946/3",
    term "調査機関は、電子公告調査を行う場合には、法務省令で定めるところにより、電子公告調査を行うことを求めた者（以下この節において「調査委託者」という。）の商号その他の法務省令で定める事項を法務大臣に報告しなければならない"
    en "an investigation agency conducting an investigation must report the trade name of the client and other matters specified by Ministry of Justice Order to the Minister of Justice"]
def «調査機関の法務大臣への報告義務» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «求められた電子公告調査を行つた» w «電子決済等取扱業者» «調査機関» a
  then some { obligor := .person «調査機関», owedTo := .organ «法務省設置法».«法務大臣»,
              deadline := .continuing }
  else none

/-- 第七項（会社法第九百四十六条第四項の準用）: 調査機関は、電子公告調査の後遅滞なく、調査委託者に
対して、当該電子公告調査の結果を通知しなければならない（調査委託者に対して負う。）。 -/
@[provision "52_60_36/7", applies "417AC0000000086:946/4",
    term "調査機関は、電子公告調査の後遅滞なく、調査委託者に対して、法務省令で定めるところにより、当該電子公告調査の結果を通知しなければならない"
    en "an investigation agency must notify the client of the result without delay after the investigation"]
def «調査機関の結果の通知義務» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «求められた電子公告調査を行つた» w «電子決済等取扱業者» «調査機関» a
  then some { obligor := .person «調査機関», owedTo := .person «電子決済等取扱業者», deadline := .withoutDelay }
  else none

/-- 第七項（会社法第九百五十三条の準用）: 調査機関が第九百四十六条の規定に違反している（同条の義務の
いずれかを履行していない。）。 -/
@[provision "52_60_36/7", applies "417AC0000000086:953/1", term "調査機関が第九百四十六条の規定に違反している"
    en "the investigation agency violates Article 946"]
def «調査機関が第九百四十六条の規定に違反している» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») : Prop :=
  ¬ ((∀ _d ∈ («調査機関の電子公告調査を行う義務» w «電子決済等取扱業者» «調査機関» a).toList,
      (w.«調査機関が電子公告調査を行つた» «調査機関» a) = true) ∧
    (∀ _d ∈ («調査機関の公正な方法による調査の義務» w «電子決済等取扱業者» «調査機関» a).toList,
      (w.«調査機関が公正にかつ法務省令で定める方法により電子公告調査を行つた» «調査機関» a) = true) ∧
    (∀ _d ∈ («調査機関の法務大臣への報告義務» w «電子決済等取扱業者» «調査機関» a).toList,
      (w.«調査機関が調査委託者の商号等を法務大臣に報告した» «調査機関» a) = true) ∧
    (∀ _d ∈ («調査機関の結果の通知義務» w «電子決済等取扱業者» «調査機関» a).toList,
      (w.«調査機関が電子公告調査の結果を遅滞なく通知した» «調査機関» a) = true))

instance (w : «第五十二条の六十の三十六の事実») (p c : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («調査機関が第九百四十六条の規定に違反している» w p c a) := by
  unfold «調査機関が第九百四十六条の規定に違反している»; infer_instance

/-- 会社法第九百四十七条柱書: 調査機関等が公告に関与した場合として法務省令で定める場合（委任事項）。 -/
@[provision "52_60_36/7", applies "417AC0000000086:947/1",
    term "その者若しくはその理事等が電子公告による公告に関与した場合として法務省令で定める場合"
    en "a case specified by Ministry of Justice Order as one where that person or its directors, etc. were involved in the electronic public notice"
    status "delegated"]
def «調査機関等が公告に関与した法務省令で定める場合» (w : «第五十二条の六十の三十六の事実»)
    («調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») : Prop :=
  w.«調査機関等が公告に関与した場合として法務省令で定める場合に該当する» «調査機関» a = true

instance (w : «第五十二条の六十の三十六の事実») (c : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («調査機関等が公告に関与した法務省令で定める場合» w c a) := by
  unfold «調査機関等が公告に関与した法務省令で定める場合»; infer_instance

/-- 会社法第九百四十七条第一号: 公告をする者が当該調査機関である（同じ人である。）。 -/
@[provision "52_60_36/7", applies "417AC0000000086:947/1/1", term "当該調査機関"
    en "the investigation agency itself"]
def «第九百四十七条第一号_当該調査機関» («公告をする者» «調査機関» : Ref «民法».«人») : Prop :=
  «公告をする者» = «調査機関»

instance (p c : Ref «民法».«人») : Decidable («第九百四十七条第一号_当該調査機関» p c) := by
  unfold «第九百四十七条第一号_当該調査機関»; infer_instance

/-- 会社法第九百四十七条第二号: 公告をする者が、当該調査機関が株式会社である場合における親株式会社
（当該調査機関を子会社とする株式会社）である。 -/
@[provision "52_60_36/7", applies "417AC0000000086:947/1/2",
    term "当該調査機関が株式会社である場合における親株式会社（当該調査機関を子会社とする株式会社をいう。）"
    en "where the investigation agency is a stock company, its parent stock company (a stock company having it as a subsidiary)"]
def «第九百四十七条第二号_親株式会社» (w : «第五十二条の六十の三十六の事実»)
    («公告をする者» «調査機関» : Ref «民法».«人») : Prop :=
  «株式会社» w.«to人及び法人の事実» «調査機関» ∧ «株式会社» w.«to人及び法人の事実» «公告をする者» ∧
  w.«会社法の子会社とする» «公告をする者» «調査機関» = true

instance (w : «第五十二条の六十の三十六の事実») (p c : Ref «民法».«人») :
    Decidable («第九百四十七条第二号_親株式会社» w p c) := by
  unfold «第九百四十七条第二号_親株式会社»; infer_instance

/-- 会社法第九百四十七条第三号: 公告をする者が、理事等又は職員（過去二年間にそのいずれかであつた者を
含む。）が当該調査機関の理事等に占める割合が二分の一を超える法人である。 -/
@[provision "52_60_36/7", applies "417AC0000000086:947/1/3",
    term "理事等又は職員（過去二年間にそのいずれかであった者を含む。次号において同じ。）が当該調査機関の理事等に占める割合が二分の一を超える法人"
    en "a corporation whose directors, etc. or employees (including those who were either in the past two years) account for more than half of the directors, etc. of the investigation agency"]
def «第九百四十七条第三号_理事等の過半» (w : «第五十二条の六十の三十六の事実»)
    («公告をする者» «調査機関» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «公告をする者») ∧
  (w.«理事等» «調査機関»).length <
    2 * (w.«理事等» «調査機関»).countP fun r =>
      w.«理事等又は職員である» r «公告をする者» || w.«過去二年間に理事等又は職員であつた» r «公告をする者»

instance (w : «第五十二条の六十の三十六の事実») (p c : Ref «民法».«人») :
    Decidable («第九百四十七条第三号_理事等の過半» w p c) := by
  unfold «第九百四十七条第三号_理事等の過半»; infer_instance

/-- 会社法第九百四十七条第四号: 公告をする者が、理事等又は職員のうちに当該調査機関（法人であるものを
除く。）又は当該調査機関の代表権を有する理事等が含まれている法人である。 -/
@[provision "52_60_36/7", applies "417AC0000000086:947/1/4",
    term "理事等又は職員のうちに当該調査機関（法人であるものを除く。）又は当該調査機関の代表権を有する理事等が含まれている法人"
    en "a corporation whose directors, etc. or employees include the investigation agency (unless a corporation) or a director, etc. with authority to represent it"]
def «第九百四十七条第四号_調査機関等を理事等又は職員とする法人» (w : «第五十二条の六十の三十六の事実»)
    («公告をする者» «調査機関» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «公告をする者») ∧
  ((¬ «民法».«法人» (w.«人としての事実» «調査機関») ∧
      w.«理事等又は職員である» «調査機関» «公告をする者» = true) ∨
    ∃ r ∈ w.«理事等» «調査機関»,
      w.«代表権を有する» r «調査機関» = true ∧ w.«理事等又は職員である» r «公告をする者» = true)

instance (w : «第五十二条の六十の三十六の事実») (p c : Ref «民法».«人») :
    Decidable («第九百四十七条第四号_調査機関等を理事等又は職員とする法人» w p c) := by
  unfold «第九百四十七条第四号_調査機関等を理事等又は職員とする法人»; infer_instance

/-- 第七項（会社法第九百四十七条の準用）: 調査機関は、一 当該調査機関、二 その親株式会社、三 理事等
又は職員（過去二年間にそのいずれかであつた者を含む。）が当該調査機関の理事等に占める割合が二分の一を
超える法人、四 理事等又は職員のうちに当該調査機関（法人であるものを除く。）又はその代表権を有する理事等
が含まれている法人の電子公告による公告、又はこれらの者が公告に関与した場合として法務省令で定める場合
における当該公告については、電子公告調査を行うことができない。 -/
@[provision "52_60_36/7", applies "417AC0000000086:947/1",
    term "調査機関は、次に掲げる者の電子公告による公告又はその者若しくはその理事等が電子公告による公告に関与した場合として法務省令で定める場合における当該公告については、電子公告調査を行うことができない"
    en "an investigation agency may not investigate the electronic public notice of the persons listed below, or a notice in a case specified by Ministry of Justice Order where they or their directors were involved"]
def «電子公告調査を行うことができない» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») : Prop :=
  «外国電子決済等取扱業者による電子公告» w «電子決済等取扱業者» a ∧
  («第九百四十七条第一号_当該調査機関» «電子決済等取扱業者» «調査機関» ∨
   «第九百四十七条第二号_親株式会社» w «電子決済等取扱業者» «調査機関» ∨
   «第九百四十七条第三号_理事等の過半» w «電子決済等取扱業者» «調査機関» ∨
   «第九百四十七条第四号_調査機関等を理事等又は職員とする法人» w «電子決済等取扱業者» «調査機関» ∨
   «調査機関等が公告に関与した法務省令で定める場合» w «調査機関» a)

instance (w : «第五十二条の六十の三十六の事実») (p c : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («電子公告調査を行うことができない» w p c a) := by
  unfold «電子公告調査を行うことができない»; infer_instance

/-- 会社法第九百五十一条第二項・第九百五十五条第二項: 請求をした者が調査委託者（電子公告調査を求めた
電子決済等取扱業者）その他の利害関係人である。 -/
@[provision "52_60_36/7", applies "417AC0000000086:951/2", term "調査委託者その他の利害関係人"
    en "the client or another interested person"]
def «調査委託者その他の利害関係人» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» «請求をした者» : Ref «民法».«人») : Prop :=
  «請求をした者» = «電子決済等取扱業者» ∨ w.«調査機関の利害関係人である» «請求をした者» «調査機関» = true

instance (w : «第五十二条の六十の三十六の事実») (p c q : Ref «民法».«人») :
    Decidable («調査委託者その他の利害関係人» w p c q) := by
  unfold «調査委託者その他の利害関係人»; infer_instance

/-- 第七項（会社法第九百五十一条第二項の準用）: 調査委託者その他の利害関係人は、調査機関に対し、その
業務時間内は、いつでも、各号の請求をすることができる。ただし、第二号又は第四号に掲げる請求をするには、
当該調査機関の定めた費用を支払わなければならない。 -/
@[provision "52_60_36/7", applies "417AC0000000086:951/2",
    term "調査委託者その他の利害関係人は、調査機関に対し、その業務時間内は、いつでも、次に掲げる請求をすることができる。ただし、第二号又は第四号に掲げる請求をするには、当該調査機関の定めた費用を支払わなければならない"
    en "the client or other interested persons may at any time during business hours make the requests listed below to the investigation agency; for requests under item (ii) or (iv), the fee set by the agency must be paid"]
def «調査機関の財務諸表等の請求をすることができる» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為»)
    (r : Ref «調査機関の財務諸表等の請求») : Prop :=
  «電子公告調査を求められた» w «電子決済等取扱業者» «調査機関» a ∧
  «調査委託者その他の利害関係人» w «電子決済等取扱業者» «調査機関» (w.«財務諸表等の請求をした者» r) ∧
  w.«財務諸表等の請求が調査機関の業務時間内である» r = true ∧
  (match w.«財務諸表等の請求の種類» r with
   | .«書面の閲覧又は謄写» => w.«財務諸表等が電磁的記録をもつて作成されている» «調査機関» = false
   | .«書面の謄本又は抄本の交付» =>
     w.«財務諸表等が電磁的記録をもつて作成されている» «調査機関» = false ∧
     w.«財務諸表等の請求に係る調査機関の定めた費用を支払つた» r = true
   | .«電磁的記録を表示したものの閲覧又は謄写» =>
     w.«財務諸表等が電磁的記録をもつて作成されている» «調査機関» = true
   | .«電磁的記録の事項の電磁的方法による提供又は書面の交付» =>
     w.«財務諸表等が電磁的記録をもつて作成されている» «調査機関» = true ∧
     w.«財務諸表等の請求に係る調査機関の定めた費用を支払つた» r = true)

instance (w : «第五十二条の六十の三十六の事実») (p c : Ref «民法».«人») (a : Ref «廃止等の行為»)
    (r : Ref «調査機関の財務諸表等の請求») :
    Decidable («調査機関の財務諸表等の請求をすることができる» w p c a r) := by
  unfold «調査機関の財務諸表等の請求をすることができる»; split <;> infer_instance

/-- 第七項（会社法第九百五十三条の準用）: 法務大臣は、調査機関が第九百四十六条の規定に違反していると
認めるときは、その調査機関に対し、電子公告調査を行うべきこと又は電子公告調査の方法その他の業務の
方法の改善に関し必要な措置をとるべきことを命ずることができる。 -/
@[provision "52_60_36/7", applies "417AC0000000086:953/1",
    term "法務大臣は、調査機関が第九百四十六条の規定に違反していると認めるときは、その調査機関に対し、電子公告調査を行うべきこと又は電子公告調査の方法その他の業務の方法の改善に関し必要な措置をとるべきことを命ずることができる"
    actor "法務大臣" en "the Minister of Justice may order an investigation agency found to violate Article 946 to conduct the investigation or to take necessary measures to improve its methods of business"]
def «調査機関に改善命令をすることができる» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») : Prop :=
  «電子公告調査を求められた» w «電子決済等取扱業者» «調査機関» a ∧
  «調査機関が第九百四十六条の規定に違反している» w «電子決済等取扱業者» «調査機関» a

instance (w : «第五十二条の六十の三十六の事実») (p c : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («調査機関に改善命令をすることができる» w p c a) := by
  unfold «調査機関に改善命令をすることができる»; infer_instance

/-- 第七項（会社法第九百五十五条第一項の準用）: 調査機関は、調査記録簿等を備え、電子公告調査に関し
法務省令で定めるものを記載し、又は記録し、及び当該調査記録簿等を保存しなければならない（特定の者に
対して負う義務ではない。）。 -/
@[provision "52_60_36/7", applies "417AC0000000086:955/1",
    term "調査機関は、法務省令で定めるところにより、調査記録又はこれに準ずるものとして法務省令で定めるもの（以下この条において「調査記録簿等」という。）を備え、電子公告調査に関し法務省令で定めるものを記載し、又は記録し、及び当該調査記録簿等を保存しなければならない"
    en "an investigation agency must keep investigation record books, etc., enter or record in them what is specified concerning the investigation, and preserve them"]
def «調査機関の調査記録簿等の備置義務» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «求められた電子公告調査を行つた» w «電子決済等取扱業者» «調査機関» a
  then some { obligor := .person «調査機関», owedTo := .none, deadline := .continuing }
  else none

/-- 第七項（会社法第九百五十五条第一項）: 調査記録簿等の備置義務を履行している。 -/
@[provision "52_60_36/7", applies "417AC0000000086:955/1",
    term "法務省令で定めるところにより、調査記録又はこれに準ずるものとして法務省令で定めるもの（以下この条において「調査記録簿等」という。）を備え、電子公告調査に関し法務省令で定めるものを記載し、又は記録し、及び当該調査記録簿等を保存"
    en "keep, fill in and preserve investigation record books, etc. as specified by Ministry of Justice Order"]
def «調査機関の調査記録簿等の備置義務を履行している» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為») : Prop :=
  ∀ _d ∈ («調査機関の調査記録簿等の備置義務» w «電子決済等取扱業者» «調査機関» a).toList,
    (w.«調査機関が調査記録簿等を備え記載し保存している» «調査機関» a) = true

instance (w : «第五十二条の六十の三十六の事実») (p c : Ref «民法».«人») (a : Ref «廃止等の行為») :
    Decidable («調査機関の調査記録簿等の備置義務を履行している» w p c a) := by
  unfold «調査機関の調査記録簿等の備置義務を履行している»; infer_instance

/-- 第七項（会社法第九百五十五条第二項の準用）: 調査委託者その他の利害関係人は、調査機関に対し、その
業務時間内は、いつでも、調査機関が保存している調査記録簿等（利害関係がある部分に限る。）について、
各号の請求をすることができる。ただし、当該請求をするには、当該調査機関の定めた費用を支払わなければ
ならない。 -/
@[provision "52_60_36/7", applies "417AC0000000086:955/2",
    term "調査委託者その他の利害関係人は、調査機関に対し、その業務時間内は、いつでも、当該調査機関が前項又は次条第二項の規定により保存している調査記録簿等（利害関係がある部分に限る。）について、次に掲げる請求をすることができる。ただし、当該請求をするには、当該調査機関の定めた費用を支払わなければならない"
    en "the client or other interested persons may at any time during business hours make the requests listed below concerning the investigation record books, etc. kept by the agency (limited to the parts in which they have an interest), paying the fee set by the agency"]
def «調査記録簿等の請求をすることができる» (w : «第五十二条の六十の三十六の事実»)
    («電子決済等取扱業者» «調査機関» : Ref «民法».«人») (a : Ref «廃止等の行為»)
    (r : Ref «調査記録簿等の請求») : Prop :=
  «電子公告調査を求められた» w «電子決済等取扱業者» «調査機関» a ∧
  «調査委託者その他の利害関係人» w «電子決済等取扱業者» «調査機関» (w.«調査記録簿等の請求をした者» r) ∧
  w.«調査記録簿等の請求が調査機関の業務時間内である» r = true ∧
  w.«調査記録簿等の請求が利害関係がある部分に限られる» r = true ∧
  w.«調査記録簿等の請求に係る調査機関の定めた費用を支払つた» r = true ∧
  (match w.«調査記録簿等の請求の種類» r with
   | .«書面の写しの交付» => w.«調査記録簿等が電磁的記録をもつて作成されている» «調査機関» = false
   | .«電磁的記録の事項の電磁的方法による提供又は書面の交付» =>
     w.«調査記録簿等が電磁的記録をもつて作成されている» «調査機関» = true)

instance (w : «第五十二条の六十の三十六の事実») (p c : Ref «民法».«人») (a : Ref «廃止等の行為»)
    (r : Ref «調査記録簿等の請求») : Decidable («調査記録簿等の請求をすることができる» w p c a r) := by
  unfold «調査記録簿等の請求をすることができる»; split <;> infer_instance

end «銀行法»
