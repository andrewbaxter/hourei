import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art15
import Law.L356AC0000000059.Art16
import Law.L356AC0000000059.Art26
import Law.L356AC0000000059.Art27
import Law.L356AC0000000059.Art52_34
import Law.L356AC0000000059.Art52_60_2
import Law.L357M50000040010.Art5
import Law.L357M50000040010.Art16

/-! # 銀行法施行規則 第十七条（臨時休業の届出等）

法第十六条（臨時休業等）の委任を受けた事項を符号化する。第一項（届出書と添付書面の提出）、第二項（届出等を
要しない法第十六条第一項の「内閣府令で定める場合」）、第三項（店頭掲示の期間）、第四項（ウェブサイトに
よる閲覧）、第五項（公告及び閲覧を要しない法第十六条第三項の場合）、第六項（店頭掲示を要しない法第十六条
第四項の場合）。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）、一の営業所における一の休止又は再開は法第十六条の実体
  `«第十六条の休止又は再開»` であり、規定は状況、銀行と休止又は再開を受け取る。本条の事実はその休止又は再開
  の事実として問う（`«第十七条の臨時休業等の事実»` は法第十六条の状況を拡張する。）。法第十六条第一項・第三項・
  第四項の「内閣府令で定める場合」の入力を本条第二項・第五項・第六項の判断で置き換えた法第十六条の状況
  （各義務の本体で組み立てる。）により、法の届出・掲示・閲覧の義務を判断する。
* 届出書は実体（`«第十七条の届出書»`）であり、その休止又は再開について提出した届出書をすべて挙げる。提出先
  （行政機関。第五条の `«金融庁長官等»` で判断する。）と添付した書面は届出書の事実である（参照版では提出先を
  金融庁長官等の別の列挙で問うていた。）。
* 第二項第一号の命令は、法第二十六条第一項の命令（同条の実体 `«第二十六条の命令»`。相手方と内容は同条の事実）、
  法第二十七条の処分（処分を受けた銀行と処分の内容）、法第五十二条の三十四第一項の処分（業務の停止の命令は
  停止を命ずる銀行を持つ。）及び同条第四項の停止命令（停止を命ぜられた銀行と範囲）の列挙で受け取り、
  当該銀行に対する業務の停止の命令であるかを判断する（参照版では法第二十六条・第二十七条の命令の相手方を
  問わなかつた。）。
* 第二項第二号の「法第十五条第一項に規定する休日」は法第十五条の `«銀行が休日とする日»`（当該銀行の事実）の
  うち同項の `«第十五条_銀行の休日とすることができる日»` に当たる日、「前条第一項に規定する営業時間」は第十六条の
  午前九時から午後三時まで（`«第一項の営業時間の始め»`・`«第一項の営業時間の終わり»`）とする。時刻は午前零時
  からの分数。同項の政令で定める日の一覧は法第十五条と同じく規則の引数とする。
* 第二項第三号・第五項第一号・第六項第一号の無人の営業所は、法第十六条第三項・第四項と同じ事実
  （`«第十六条_無人の営業所である»`）で判断する。
* 第二項第六号の「外国に所在する」営業所は、休止する営業所の所在地（共通の事実 `«営業所の所在地»`）が外国で
  あることで判断する（参照版では真偽値の入力であつた。）。
* 第二項第七号の「当該銀行を所属銀行とする銀行代理業者（法第五十二条の六十の二第二項の規定により銀行代理業者と
  みなされた銀行等を含む。）」は、法第二条第十六項の `«所属銀行»` と、法第五十二条の六十の二第二項の
  `«第五十二条の六十の二第二項_銀行代理業者とみなされる銀行等»` で判断する。銀行代理業の業務を休止した者は
  その休止又は再開の事実（人）として問う（参照版では関係者の番号であつた。）。
* 第二項第四号の「確実に見込まれる」、第五号の「重大な危険を生じさせるおそれ」、第三項ただし書の「広範に
  提供されている」、第五項第三号の「適切な方法」は判断を要する（`status "open"`）。
* 第一項の提出は法第十六条第一項の届出そのものであり、その義務（銀行が届出を受ける権限を行う行政機関に対して
  負い、直ちにする。）による。第三項・第四項の掲示・掲載は、定める日まで継続する義務（`.continuing`。特定の者
  に対して負うものではない。）とし、本文の述べるとおり「当該各号に定める日までの間、継続して営業所の店頭に掲示」
  したか、「前項の期間、当該銀行のウェブサイトに掲載する方法により」したかを問う（参照版では本文にない「継続した
  最後の日」を問うていた。）。定める日は各号により計算して示す。
* 第二項第四号の「休業期間が一営業日以内」は、そのとおりの事実として問う（参照版では本文にない営業日数を
  問うていた。）。第二項第二号の休止する時は、当該休日（日）又は時間（時刻の範囲）のいずれかであり、いずれでも
  なければ none とする。
-/

-- lint: allow reference 17/1/2 第二号は添付する書面の種類（法第十六条第一項の掲示及び同条第二項の閲覧に供する措置の方法を記載した書面）を名指すもので、同条の要件を判断しない。法第十六条第一項の届出義務は «第十七条第一項の提出義務» が呼ぶ。「同条第二項」は法第十六条第二項であり、施行規則第十六条第二項ではない。
-- lint: allow party 17/2/7 「当該銀行」は法第十六条第一項により業務を休止する銀行（本項の判断が受け取る «銀行»）であり、法第三十七条の «第三十七条_事項に係る銀行»（廃止・合併・解散の事項に係る銀行）は本号が引く定義ではない。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項各号: 届出書に添付する書面。 -/
@[provision "17/1", term "次に掲げる書面" en "the following documents"]
inductive «第十七条_添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号: 法第十六条第一項の規定による掲示及び同条第二項の規定による閲覧に供する措置の方法を記載した書面。 -/
  | «掲示及び閲覧に供する措置の方法を記載した書面»
  /-- 第三号: その他金融庁長官が必要と認める事項を記載した書面。 -/
  | «金融庁長官が必要と認める事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "17/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第十七条_添付書面».«理由書»
attribute [provision "17/1/2", term "法第十六条第一項の規定による掲示及び同条第二項の規定による閲覧に供する措置の方法を記載した書面" en "document stating the methods of the posting under Article 16(1) of the Act and of the measure for public inspection under paragraph (2) of that Article"] «銀行法施行規則».«第十七条_添付書面».«掲示及び閲覧に供する措置の方法を記載した書面»
attribute [provision "17/1/3", term "その他金融庁長官が必要と認める事項を記載した書面" en "document stating other matters the Commissioner of the Financial Services Agency finds necessary"] «銀行法施行規則».«第十七条_添付書面».«金融庁長官が必要と認める事項を記載した書面»

/-- 第二項第一号: 銀行の業務の全部又は一部の停止を命ずることがある命令又は処分の根拠規定。 -/
@[provision "17/2/1", term "法第二十六条第一項、第二十七条又は第五十二条の三十四第一項若しくは第四項の規定"
    en "Article 26(1), Article 27 or Article 52-34(1) or (4) of the Act"]
inductive «第十七条_休止に係る命令» where
  /-- 法第二十六条第一項の規定による命令。 -/
  | «法第二十六条第一項の命令» («命令» : Ref «第二十六条の命令»)
  /-- 法第二十七条の規定による処分（処分を受けた銀行と処分の内容）。 -/
  | «法第二十七条の処分» («処分を受けた銀行» : Ref «民法».«人») («処分» : «第二十七条の処分»)
  /-- 法第五十二条の三十四第一項の規定による処分。 -/
  | «法第五十二条の三十四第一項の処分» («処分» : «第五十二条の三十四第一項の処分»)
  /-- 法第五十二条の三十四第四項の規定による業務の全部又は一部の停止の命令（停止を命ぜられた銀行と停止の範囲）。 -/
  | «法第五十二条の三十四第四項の業務の停止の命令» («業務の停止を命ぜられた銀行» : Ref «民法».«人»)
      («範囲» : «停止の範囲»)
  deriving Repr, DecidableEq
attribute [provision "17/2/1", term "法第二十六条第一項" en "Article 26(1) of the Act"] «銀行法施行規則».«第十七条_休止に係る命令».«法第二十六条第一項の命令»
attribute [provision "17/2/1", term "第二十七条" en "Article 27"] «銀行法施行規則».«第十七条_休止に係る命令».«法第二十七条の処分»
attribute [provision "17/2/1", term "第五十二条の三十四第一項" en "Article 52-34(1)"] «銀行法施行規則».«第十七条_休止に係る命令».«法第五十二条の三十四第一項の処分»
attribute [provision "17/2/1", term "第四項" en "paragraph (4) (of Article 52-34)"] «銀行法施行規則».«第十七条_休止に係る命令».«法第五十二条の三十四第四項の業務の停止の命令»

/-- 第二項第二号: 業務を休止する当該休日又は時間。 -/
@[provision "17/2/2", term "当該休日又は時間" en "the holiday or hours concerned"]
inductive «第十七条_休止する時» where
  /-- ある日（終日）。 -/
  | «日» («休止する日» : Date)
  /-- ある日の時間帯（開始時刻から終了時刻まで。午前零時からの分数）。 -/
  | «時間» («休止を開始する時刻» : Nat) («休止を終了する時刻» : Nat)
  deriving Repr, DecidableEq
attribute [provision "17/2/2", term "当該休日" en "the holiday concerned"] «銀行法施行規則».«第十七条_休止する時».«日»
attribute [provision "17/2/2", term "時間" context "当該休日又は時間" en "the hours concerned"] «銀行法施行規則».«第十七条_休止する時».«時間»

/-- 第一項: 臨時の休止又は再開の届出に係る一の届出書。 -/
@[provision "17/1", term "届出書" en "notification form", entity]
structure «第十七条の届出書» where
  deriving Repr, DecidableEq

/-- 本条の判断に必要な、銀行の営業所における臨時の休止又は再開に関する事実（休止又は再開ごと）。法第十六条の
状況（営業所・公告方法・権限の委任を含む。）、法第二十六条の命令、法第十五条の休日、法第五十二条の六十の二の
銀行等と第五条の金融庁長官等の事実を拡張する。 -/
@[provision "17", situation]
structure «第十七条の臨時休業等の事実» extends «第十六条の臨時休業等の事実», «第二十六条の命令の事実»,
    «第十五条の休日の事実», «第五十二条の六十の二の銀行等の事実», «金融庁長官等の事実» where
  /-- 第一項: その休止又は再開について提出した届出書（すべてを挙げる。）。 -/
  «第十七条_届出書» : Ref «第十六条の休止又は再開» → List (Ref «第十七条の届出書»)
  /-- 第一項: その届出書を提出した先の行政機関。 -/
  «第十七条_届出書を提出した先» : Ref «第十七条の届出書» → Ref «国家行政組織法».«行政機関»
  /-- 第一項: その届出書に添付した書面。 -/
  «第十七条_届出書に添付した書面» : Ref «第十七条の届出書» → List «第十七条_添付書面»
  /-- 第二項第一号: 当該休止について発せられた法第二十六条第一項、第二十七条又は第五十二条の三十四第一項若しくは
  第四項の規定による命令又は処分（すべてを挙げる。）。 -/
  «第十七条_休止の原因となつた命令» : Ref «第十六条の休止又は再開» → List «第十七条_休止に係る命令»
  /-- 第二項第二号: 業務を休止する当該休日又は時間（いずれでもなければ none）。 -/
  «第十七条_休止する時» : Ref «第十六条の休止又は再開» → Option «第十七条_休止する時»
  /-- 第二項第二号: 当該営業所が、当該休日又は時間に業務の全部又は一部を営むものであるか。 -/
  «第十七条_営業所が当該休日又は時間に業務を営む» : Ref «第十六条の休止又は再開» → Bool
  /-- 第二項第四号: 休業期間が一営業日以内であるか。 -/
  «第十七条_休業期間が一営業日以内» : Ref «第十六条の休止又は再開» → Bool
  /-- 第二項第四号: 業務が速やかに再開されることが確実に見込まれるか（判断を要する。）。 -/
  «第十七条_業務が速やかに再開されることが確実に見込まれる» : Ref «第十六条の休止又は再開» → Bool
  /-- 第二項第五号: 台風、地震その他の異常な気象、海象又は地象により営業所においてその業務を営むことが当該
  営業所の役員、職員又は利用者の生命又は身体に重大な危険を生じさせるおそれがあることにより休止するか
  （判断を要する。）。 -/
  «第十七条_異常な気象等により生命又は身体に重大な危険を生じさせるおそれがあることにより休止する» :
    Ref «第十六条の休止又は再開» → Bool
  /-- 第二項第七号: 当該休止が当該銀行のために営む銀行代理業の業務の全部又は一部の休止に伴うものであるか。 -/
  «第十七条_銀行代理業の業務の休止に伴う休止である» : Ref «第十六条の休止又は再開» → Bool
  /-- 第二項第七号: 銀行代理業の業務を休止した銀行代理業者（上の場合に限り問う。）。 -/
  «第十七条_銀行代理業の業務を休止した者» : Ref «第十六条の休止又は再開» → Ref «民法».«人»
  /-- 第三項: 業務の全部又は一部を再開する日（休止の場合）又は再開した日（再開の場合）。定まつていなければ
  none。 -/
  «第十七条_業務を再開する日» : Ref «第十六条の休止又は再開» → Option Date
  /-- 第三項ただし書: その業務の全部又は一部の再開に関する情報が既に当該営業所の利用者に広範に提供されている
  か（判断を要する。）。 -/
  «第十七条_再開に関する情報が既に利用者に広範に提供されている» : Ref «第十六条の休止又は再開» → Bool
  /-- 第三項: 掲示の区分に応じ、当該各号に定める日までの間、継続して営業所の店頭に掲示したか。 -/
  «第十七条_定める日までの間継続して店頭に掲示した» : Ref «第十六条の休止又は再開» → Bool
  /-- 第四項: 閲覧に供する措置を当該銀行のウェブサイトに掲載する方法によりしたか。 -/
  «第十七条_閲覧に供する措置をウェブサイトに掲載する方法によりした» : Ref «第十六条の休止又は再開» → Bool
  /-- 第四項: 閲覧に供する措置を前項の期間（掲示の区分に応じ当該各号に定める日まで）したか。 -/
  «第十七条_前項の期間閲覧に供した» : Ref «第十六条の休止又は再開» → Bool
  /-- 第五項第三号: 銀行のウェブサイトへの掲載その他の適切な方法により法第十六条第一項の規定により公告すべき
  内容である情報を提供するか（判断を要する。）。 -/
  «第十七条_適切な方法により公告すべき内容である情報を提供する» : Ref «第十六条の休止又は再開» → Bool
attribute [provision "17/1", term "届出書" en "notification forms submitted"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_届出書»
attribute [provision "17/1", term "金融庁長官等に提出" en "authority to which the form was submitted (the Commissioner of the Financial Services Agency etc.)"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_届出書を提出した先»
attribute [provision "17/1", term "届出書に次に掲げる書面を添付し" en "documents attached to the notification form"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_届出書に添付した書面»
attribute [provision "17/2/1", term "法第二十六条第一項、第二十七条又は第五十二条の三十四第一項若しくは第四項の規定" en "orders or dispositions under Article 26(1), Article 27 or Article 52-34(1) or (4) of the Act concerning the suspension"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_休止の原因となつた命令»
attribute [provision "17/2/2", term "当該休日又は時間" en "the holiday or hours on which business is suspended"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_休止する時»
attribute [provision "17/2/2", term "業務の全部又は一部を営む" en "conducts all or part of its business"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_営業所が当該休日又は時間に業務を営む»
attribute [provision "17/2/4", term "休業期間が一営業日以内" en "the closure period is within one business day"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_休業期間が一営業日以内»
attribute [provision "17/2/4", term "業務が速やかに再開されることが確実に見込まれる" en "prompt resumption of business is certainly expected"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_業務が速やかに再開されることが確実に見込まれる»
attribute [provision "17/2/5", term "台風、地震その他の異常な気象、海象又は地象により営業所においてその業務を営むことが当該営業所の役員、職員又は利用者の生命又は身体に重大な危険を生じさせるおそれがあることにより当該営業所の業務の全部又は一部を休止する場合" en "the case of suspending all or part of the business of a business office because, due to a typhoon, earthquake or other abnormal weather, sea or earth conditions, conducting business there risks seriously endangering the life or body of its officers, employees or users"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_異常な気象等により生命又は身体に重大な危険を生じさせるおそれがあることにより休止する»
attribute [provision "17/2/7", term "当該銀行のために営む銀行代理業の業務の全部又は一部の休止に伴い" en "accompanying the suspension of all or part of the bank agency business conducted for the bank"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_銀行代理業の業務の休止に伴う休止である»
attribute [provision "17/2/7", term "銀行代理業者" en "bank agent (in which the bank agency business was suspended)"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_銀行代理業の業務を休止した者»
attribute [provision "17/3/1", term "業務の全部又は一部を再開する日" en "date of resuming all or part of the business"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_業務を再開する日»
attribute [provision "17/3", term "その業務の全部又は一部の再開に関する情報が既に当該営業所の利用者に広範に提供されている" en "information on the resumption of all or part of the business has already been widely provided to the users of the business office"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_再開に関する情報が既に利用者に広範に提供されている»
attribute [provision "17/3", term "次の各号に掲げる掲示の区分に応じ、当該各号に定める日までの間、継続して営業所の店頭に掲示" en "posted continuously at the business office until the day specified in the relevant item, according to the category of posting"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_定める日までの間継続して店頭に掲示した»
attribute [provision "17/4", term "当該銀行のウェブサイトに掲載する方法により" en "by posting on the bank's website"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_閲覧に供する措置をウェブサイトに掲載する方法によりした»
attribute [provision "17/4", term "前項の期間" en "for the period under the preceding paragraph"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_前項の期間閲覧に供した»
attribute [provision "17/5/3", term "銀行のウェブサイトへの掲載その他の適切な方法により法第十六条第一項の規定により公告すべき内容である情報を提供する場合" en "the case of providing, by posting on the bank's website or other appropriate means, the information that is to be publicly notified under Article 16(1) of the Act"] «銀行法施行規則».«第十七条の臨時休業等の事実».«第十七条_適切な方法により公告すべき内容である情報を提供する»

/-! ## 第二項 法第十六条第一項の内閣府令で定める場合 -/

/-- 命令が当該銀行に対する業務の全部又は一部の停止の命令である（法第二十六条第一項の命令にあつてはその相手方、
法第二十七条の処分にあつては処分を受けた銀行、法第五十二条の三十四の命令にあつては停止を命ずる銀行が当該
銀行であるもの）。 -/
@[provision "17/2/1", term "銀行の業務の全部又は一部の停止を命ぜられた"
    en "the bank has been ordered to suspend all or part of its business"]
def «第十七条_業務の停止の命令である» (w : «第十七条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (o : «第十七条_休止に係る命令») : Prop :=
  match o with
  | .«法第二十六条第一項の命令» c =>
      w.«第二十六条の命令の相手方» c = «銀行» ∧
        «第二十六条第一項の業務の停止の命令である» w.«to第二十六条の命令の事実» c
  | .«法第二十七条の処分» r (.«業務の停止の命令» _) => r = «銀行»
  | .«法第五十二条の三十四第一項の処分» (.«子会社である銀行の業務の停止の命令» b _) => b = «銀行»
  | .«法第五十二条の三十四第四項の業務の停止の命令» b _ => b = «銀行»
  | _ => False

instance (w : «第十七条の臨時休業等の事実») (b : Ref «民法».«人») (o : «第十七条_休止に係る命令») :
    Decidable («第十七条_業務の停止の命令である» w b o) := by
  unfold «第十七条_業務の停止の命令である»; split <;> infer_instance

/-- 第二項第一号: 法第二十六条第一項、第二十七条又は第五十二条の三十四第一項若しくは第四項の規定により銀行の
業務の全部又は一部の停止を命ぜられた場合。 -/
@[provision "17/2/1", term "法第二十六条第一項、第二十七条又は第五十二条の三十四第一項若しくは第四項の規定により銀行の業務の全部又は一部の停止を命ぜられた場合"
    en "the case where the bank has been ordered to suspend all or part of its business under Article 26(1), Article 27 or Article 52-34(1) or (4) of the Act"]
def «第十七条第二項第一号» (w : «第十七条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  ∃ o ∈ w.«第十七条_休止の原因となつた命令» t, «第十七条_業務の停止の命令である» w «銀行» o

instance (w : «第十七条の臨時休業等の事実») (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第二項第一号» w b t) := by
  unfold «第十七条第二項第一号»; infer_instance

/-- 第二項第二号: 法第十五条第一項に規定する休日（日曜日その他政令で定める日で、当該銀行が休日とするもの）又は
前条第一項に規定する営業時間（午前九時から午後三時まで）以外の時間である。 -/
@[provision "17/2/2", term "法第十五条第一項に規定する休日又は前条第一項に規定する営業時間以外の時間"
    en "a holiday under Article 15(1) of the Act or hours outside the business hours under paragraph (1) of the preceding Article"]
def «第十七条第二項第二号_休日又は営業時間以外の時間» (h : «第十五条第一項の政令で定める日の一覧»)
    (w : «第十七条の臨時休業等の事実») («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») : Prop :=
  match w.«第十七条_休止する時» t with
  | some (.«日» d) =>
      d ∈ w.«銀行が休日とする日» «銀行» ∧ «第十五条_銀行の休日とすることができる日» h d
  | some (.«時間» s e) => e ≤ «第一項の営業時間の始め» ∨ «第一項の営業時間の終わり» ≤ s
  | none => False

instance (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第二項第二号_休日又は営業時間以外の時間» h w b t) := by
  unfold «第十七条第二項第二号_休日又は営業時間以外の時間»; split <;> infer_instance

/-- 第二項第二号: 法第十五条第一項に規定する休日又は前条第一項に規定する営業時間以外の時間に、業務の全部又は
一部を営む銀行の営業所において、当該休日又は時間における業務の全部又は一部を休止する場合。 -/
@[provision "17/2/2", term "法第十五条第一項に規定する休日又は前条第一項に規定する営業時間以外の時間に、業務の全部又は一部を営む銀行の営業所において、当該休日又は時間における業務の全部又は一部を休止する場合"
    en "the case of suspending, at a business office that conducts business on a holiday or outside business hours, all or part of its business on that holiday or in those hours"]
def «第十七条第二項第二号» (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十七条_営業所が当該休日又は時間に業務を営む» t = true ∧
    «第十七条第二項第二号_休日又は営業時間以外の時間» h w «銀行» t

instance (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第二項第二号» h w b t) := by
  unfold «第十七条第二項第二号»; infer_instance

/-- 第二項第三号: 銀行の無人の営業所においてその業務の全部又は一部を休止する場合。 -/
@[provision "17/2/3", term "銀行の無人の営業所においてその業務の全部又は一部を休止する場合"
    en "the case of suspending all or part of the business at an unmanned business office of the bank"]
def «第十七条第二項第三号» (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十六条_無人の営業所である» (w.«第十六条_休止又は再開をする営業所» t) = true ∧
    w.«第十六条_休止又は再開の別» t = .«臨時の休止»

instance (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第二項第三号» w t) := by
  unfold «第十七条第二項第三号»; infer_instance

/-- 第二項第四号: 業務が速やかに再開されることが確実に見込まれる（判断を要する。）。 -/
@[provision "17/2/4", term "業務が速やかに再開されることが確実に見込まれる"
    en "prompt resumption of business is certainly expected" status "open"]
def «第十七条第二項第四号_速やかな再開が確実に見込まれる» (w : «第十七条の臨時休業等の事実»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十七条_業務が速やかに再開されることが確実に見込まれる» t = true

instance (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第二項第四号_速やかな再開が確実に見込まれる» w t) := by
  unfold «第十七条第二項第四号_速やかな再開が確実に見込まれる»; infer_instance

/-- 第二項第四号: 休業期間が一営業日以内で、業務が速やかに再開されることが確実に見込まれる場合。 -/
@[provision "17/2/4", term "休業期間が一営業日以内で、業務が速やかに再開されることが確実に見込まれる場合"
    en "the case where the closure period is within one business day and prompt resumption is certainly expected"]
def «第十七条第二項第四号» (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十七条_休業期間が一営業日以内» t = true ∧ «第十七条第二項第四号_速やかな再開が確実に見込まれる» w t

instance (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第二項第四号» w t) := by
  unfold «第十七条第二項第四号»; infer_instance

/-- 第二項第五号: 台風、地震その他の異常な気象、海象又は地象により営業所においてその業務を営むことが当該
営業所の役員、職員又は利用者の生命又は身体に重大な危険を生じさせるおそれがあることにより当該営業所の業務の
全部又は一部を休止する場合（判断を要する。）。 -/
@[provision "17/2/5", term "台風、地震その他の異常な気象、海象又は地象により営業所においてその業務を営むことが当該営業所の役員、職員又は利用者の生命又は身体に重大な危険を生じさせるおそれがあることにより当該営業所の業務の全部又は一部を休止する場合" en "the case of suspending all or part of the business of a business office because, due to a typhoon, earthquake or other abnormal weather, sea or earth conditions, conducting business there risks seriously endangering the life or body of its officers, employees or users" status "open"]
def «第十七条第二項第五号» (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十七条_異常な気象等により生命又は身体に重大な危険を生じさせるおそれがあることにより休止する» t = true

instance (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第二項第五号» w t) := by
  unfold «第十七条第二項第五号»; infer_instance

/-- 第二項第六号: 外国に所在する銀行又はその委託を受けて当該銀行の業務を営む者の当該業務を営む営業所において
その業務の全部又は一部を休止する場合（休止する営業所の所在地が外国である。）。 -/
@[provision "17/2/6", term "外国に所在する銀行又はその委託を受けて当該銀行の業務を営む者の当該業務を営む営業所においてその業務の全部又は一部を休止する場合"
    en "the case of suspending all or part of the business at a business office located in a foreign country where the bank or a person entrusted by it conducts the bank's business"]
def «第十七条第二項第六号» (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«営業所の所在地» (w.«第十六条_休止又は再開をする営業所» t) = .«外国»

instance (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第二項第六号» w t) := by
  unfold «第十七条第二項第六号»; infer_instance

/-- 法第五十二条の六十の二第二項の規定により銀行代理業者とみなされた銀行等（同条第一項に規定する銀行等）。
同項の `«第五十二条の六十の二第二項_銀行代理業者とみなされる銀行等»` による。 -/
@[provision "17/2/7", term "法第五十二条の六十の二第二項の規定により銀行代理業者とみなされた銀行等（同条第一項に規定する銀行等をいう。）"
    en "bank etc. (as defined in Article 52-60-2(1) of the Act) deemed to be a bank agent under paragraph (2) of that Article"]
def «第五十二条の六十の二第二項_銀行代理業者とみなされた銀行等» (w : «第五十二条の六十の二の銀行等の事実»)
    («銀行等» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の二第二項_銀行代理業者とみなされる銀行等» w «銀行等»

instance (w : «第五十二条の六十の二の銀行等の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二第二項_銀行代理業者とみなされた銀行等» w p) := by
  unfold «第五十二条の六十の二第二項_銀行代理業者とみなされた銀行等»; infer_instance

/-- 第二項第七号括弧書: その者が、当該銀行を所属銀行とする銀行代理業者（法第五十二条の六十の二第二項の規定に
より銀行代理業者とみなされた銀行等であつて当該銀行のために銀行代理業を営むものを含む。）である。 -/
@[provision "17/2/7", term "当該銀行を所属銀行とする銀行代理業者（法第五十二条の六十の二第二項の規定により銀行代理業者とみなされた銀行等（同条第一項に規定する銀行等をいう。）を含む。次項において同じ。）"
    en "bank agent whose principal bank is the bank (including a bank etc. deemed to be a bank agent under Article 52-60-2(2) of the Act)"]
def «第十七条_当該銀行を所属銀行とする銀行代理業者» (w : «第五十二条の六十の二の銀行等の事実»)
    («銀行代理業者» «銀行» : Ref «民法».«人») : Prop :=
  «所属銀行» w.«to銀行代理業の事実» «銀行代理業者» «銀行» ∨
    («第五十二条の六十の二第二項_銀行代理業者とみなされた銀行等» w «銀行代理業者» ∧
      ∃ a ∈ w.«営業として行う代理又は媒介» «銀行代理業者»,
        w.«代理又は媒介の本人» a = «銀行» ∧ «銀行のために行う第十四項各号の行為» w.«to銀行代理業の事実» a)

instance (w : «第五十二条の六十の二の銀行等の事実») (p b : Ref «民法».«人») :
    Decidable («第十七条_当該銀行を所属銀行とする銀行代理業者» w p b) := by
  unfold «第十七条_当該銀行を所属銀行とする銀行代理業者»; infer_instance

/-- 第二項第七号: 当該銀行を所属銀行とする銀行代理業者において当該銀行のために営む銀行代理業の業務の全部又は
一部の休止に伴い銀行の業務の全部又は一部を休止する場合。 -/
@[provision "17/2/7", term "当該銀行を所属銀行とする銀行代理業者（法第五十二条の六十の二第二項の規定により銀行代理業者とみなされた銀行等（同条第一項に規定する銀行等をいう。）を含む。次項において同じ。）において当該銀行のために営む銀行代理業の業務の全部又は一部の休止に伴い銀行の業務の全部又は一部を休止する場合"
    en "the case of suspending all or part of the bank's business accompanying the suspension of all or part of the bank agency business conducted for the bank by a bank agent whose principal bank is the bank"]
def «第十七条第二項第七号» (w : «第十七条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十七条_銀行代理業の業務の休止に伴う休止である» t = true ∧
    «第十七条_当該銀行を所属銀行とする銀行代理業者» w.«to第五十二条の六十の二の銀行等の事実»
      (w.«第十七条_銀行代理業の業務を休止した者» t) «銀行»

instance (w : «第十七条の臨時休業等の事実») (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第二項第七号» w b t) := by
  unfold «第十七条第二項第七号»; infer_instance

/-- 第二項: 法第十六条第一項に規定する内閣府令で定める場合は、次に掲げる場合（第一号〜第七号のいずれか）
とする。 -/
@[provision "17/2", term "法第十六条第一項に規定する内閣府令で定める場合は、次に掲げる場合とする" en "the cases specified by Cabinet Office Order under Article 16(1) of the Act are the following cases"]
def «第十七条第二項の場合» (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») : Prop :=
  «第十七条第二項第一号» w «銀行» t ∨ «第十七条第二項第二号» h w «銀行» t ∨ «第十七条第二項第三号» w t ∨
    «第十七条第二項第四号» w t ∨ «第十七条第二項第五号» w t ∨ «第十七条第二項第六号» w t ∨
    «第十七条第二項第七号» w «銀行» t

instance (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第二項の場合» h w b t) := by
  unfold «第十七条第二項の場合»; infer_instance

/-! ## 第五項 法第十六条第三項の内閣府令で定める場合 -/

/-- 第五項第一号: 銀行の無人の営業所において臨時にその業務の全部又は一部を休止する場合。 -/
@[provision "17/5/1", term "銀行の無人の営業所において臨時にその業務の全部又は一部を休止する場合"
    en "the case of temporarily suspending all or part of the business at an unmanned business office of the bank"]
def «第十七条第五項第一号» (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十六条_無人の営業所である» (w.«第十六条_休止又は再開をする営業所» t) = true ∧
    w.«第十六条_休止又は再開の別» t = .«臨時の休止»

instance (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第五項第一号» w t) := by
  unfold «第十七条第五項第一号»; infer_instance

/-- 第五項第二号: 第二項第二号又は第四号から第七号までのいずれかに該当する場合。 -/
@[provision "17/5/2", term "第二項第二号又は第四号から第七号までのいずれかに該当する場合"
    en "the case falling under item (ii) or any of items (iv) to (vii) of paragraph (2)"]
def «第十七条第五項第二号» (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») : Prop :=
  «第十七条第二項第二号» h w «銀行» t ∨ «第十七条第二項第四号» w t ∨ «第十七条第二項第五号» w t ∨
    «第十七条第二項第六号» w t ∨ «第十七条第二項第七号» w «銀行» t

instance (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第五項第二号» h w b t) := by
  unfold «第十七条第五項第二号»; infer_instance

/-- 第五項第三号: 銀行のウェブサイトへの掲載その他の適切な方法により法第十六条第一項の規定により公告すべき
内容である情報を提供する場合（「適切な方法」は判断を要する。）。 -/
@[provision "17/5/3", term "銀行のウェブサイトへの掲載その他の適切な方法により法第十六条第一項の規定により公告すべき内容である情報を提供する場合" en "the case of providing, by posting on the bank's website or other appropriate means, the information that is to be publicly notified under Article 16(1) of the Act" status "open"]
def «第十七条第五項第三号» (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十七条_適切な方法により公告すべき内容である情報を提供する» t = true

instance (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第五項第三号» w t) := by
  unfold «第十七条第五項第三号»; infer_instance

/-- 第五項: 法第十六条第三項に規定する内閣府令で定める場合は、次に掲げる場合とする。 -/
@[provision "17/5", term "法第十六条第三項に規定する内閣府令で定める場合は、次に掲げる場合とする" en "the cases specified by Cabinet Office Order under Article 16(3) of the Act are the following cases"]
def «第十七条第五項の場合» (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») : Prop :=
  «第十七条第五項第一号» w t ∨ «第十七条第五項第二号» h w «銀行» t ∨ «第十七条第五項第三号» w t

instance (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第五項の場合» h w b t) := by
  unfold «第十七条第五項の場合»; infer_instance

/-! ## 第六項 法第十六条第四項の内閣府令で定める場合 -/

/-- 第六項第一号: 銀行の無人の営業所において臨時にその業務の一部を休止する場合。 -/
@[provision "17/6/1", term "銀行の無人の営業所において臨時にその業務の一部を休止する場合"
    en "the case of temporarily suspending part of the business at an unmanned business office of the bank"]
def «第十七条第六項第一号» (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十六条_無人の営業所である» (w.«第十六条_休止又は再開をする営業所» t) = true ∧
    w.«第十六条_休止又は再開の別» t = .«臨時の休止» ∧
    w.«第十六条_業務の範囲» t = .«一部»

instance (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第六項第一号» w t) := by
  unfold «第十七条第六項第一号»; infer_instance

/-- 第六項第二号: 第二項第二号、第四号又は第五号に該当する場合。 -/
@[provision "17/6/2", term "第二項第二号、第四号又は第五号に該当する場合"
    en "the case falling under item (ii), (iv) or (v) of paragraph (2)"]
def «第十七条第六項第二号» (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») : Prop :=
  «第十七条第二項第二号» h w «銀行» t ∨ «第十七条第二項第四号» w t ∨ «第十七条第二項第五号» w t

instance (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第六項第二号» h w b t) := by
  unfold «第十七条第六項第二号»; infer_instance

/-- 第六項: 法第十六条第四項に規定する内閣府令で定める場合は、次に掲げる場合とする。 -/
@[provision "17/6", term "法第十六条第四項に規定する内閣府令で定める場合は、次に掲げる場合とする" en "the cases specified by Cabinet Office Order under Article 16(4) of the Act are the following cases"]
def «第十七条第六項の場合» (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») : Prop :=
  «第十七条第六項第一号» w t ∨ «第十七条第六項第二号» h w «銀行» t

instance (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第六項の場合» h w b t) := by
  unfold «第十七条第六項の場合»; infer_instance

/-! ## 第一項 届出書

法第十六条の義務は、同条第一項・第三項・第四項の「内閣府令で定める場合」の入力を、当該銀行の休止又は再開に
ついて本条第二項・第五項・第六項により判断した法第十六条の状況で判断する。 -/

/-- 第一項: 銀行は、法第十六条第一項の規定によるその業務の全部又は一部の休止又は再開の届出をしようとする
ときは、届出書に次に掲げる書面を添付して金融庁長官等に提出しなければならない。届出は同項により直ちにし、
届出を受ける権限を行う行政機関（法第五十九条）に対して負う。 -/
@[provision "17/1", term "銀行は、法第十六条第一項の規定によるその業務の全部又は一部の休止又は再開の届出をしようとするときは、届出書に次に掲げる書面を添付して金融庁長官等に提出しなければならない" en "a bank, when it intends to notify the suspension or resumption of all or part of its business under Article 16(1) of the Act, must submit a notification form with the following documents attached to the Commissioner of the Financial Services Agency etc."]
def «第十七条第一項の提出義務» (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  «第十六条第一項の届出義務»
    { w.«to第十六条の臨時休業等の事実» with
      «第十六条第一項_内閣府令で定める場合に当たる» := fun t => decide («第十七条第二項の場合» h w «銀行» t)
      «第十六条第三項_その他の内閣府令で定める場合に当たる» := fun t => decide («第十七条第五項の場合» h w «銀行» t)
      «第十六条第四項_その他の内閣府令で定める場合に当たる» := fun t => decide («第十七条第六項の場合» h w «銀行» t) }
    «銀行» t

/-- 第一項: 提出義務を満たす（法第十六条第一項の届出義務を満たし、各号の書面のすべてを添付した届出書を
金融庁長官等に提出した。）。 -/
@[provision "17/1"]
def «第十七条第一項の提出義務を満たす» (h : «第十五条第一項の政令で定める日の一覧»)
    (w : «第十七条の臨時休業等の事実») («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») : Prop :=
  ∀ _d ∈ («第十七条第一項の提出義務» h w «銀行» t).toList,
    «第十六条第一項の届出義務を満たす»
      { w.«to第十六条の臨時休業等の事実» with
        «第十六条第一項_内閣府令で定める場合に当たる» := fun t => decide («第十七条第二項の場合» h w «銀行» t)
        «第十六条第三項_その他の内閣府令で定める場合に当たる» := fun t => decide («第十七条第五項の場合» h w «銀行» t)
        «第十六条第四項_その他の内閣府令で定める場合に当たる» := fun t => decide («第十七条第六項の場合» h w «銀行» t) }
      «銀行» t ∧
    ∃ f ∈ w.«第十七条_届出書» t,
      «金融庁長官等» w.«to金融庁長官等の事実» (w.«第十七条_届出書を提出した先» f) ∧
      ∀ s ∈ [«第十七条_添付書面».«理由書», .«掲示及び閲覧に供する措置の方法を記載した書面»,
          .«金融庁長官が必要と認める事項を記載した書面»],
        s ∈ w.«第十七条_届出書に添付した書面» f

instance (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第一項の提出義務を満たす» h w b t) := by
  unfold «第十七条第一項の提出義務を満たす»; infer_instance

/-! ## 第三項 掲示の期間 -/

/-- 第三項第一号: 法第十六条第一項前段の規定による掲示（休止の掲示）にあつては、銀行が臨時にその業務の全部
又は一部を休止した営業所においてその業務の全部又は一部を再開する日。 -/
@[provision "17/3/1", term "法第十六条第一項前段の規定による掲示銀行が臨時にその業務の全部又は一部を休止した営業所においてその業務の全部又は一部を再開する日"
    en "for a posting under the first sentence of Article 16(1) of the Act: the day on which the bank resumes all or part of its business at the business office where it temporarily suspended it"]
def «第十七条第三項第一号の日» (w : «第十七条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Option Date :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» then w.«第十七条_業務を再開する日» t else none

/-- 第三項第二号: 法第十六条第一項後段の規定による掲示（再開の掲示）にあつては、銀行が臨時にその業務の全部
又は一部を休止した営業所においてその業務の全部又は一部を再開した日後一月を経過する日。 -/
@[provision "17/3/2", term "法第十六条第一項後段の規定による掲示銀行が臨時にその業務の全部又は一部を休止した営業所においてその業務の全部又は一部を再開した日後一月を経過する日"
    en "for a posting under the second sentence of Article 16(1) of the Act: the day on which one month elapses after the day the bank resumed all or part of its business at the business office where it temporarily suspended it"]
def «第十七条第三項第二号の日» (w : «第十七条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Option Date :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» then
    (w.«第十七条_業務を再開する日» t).map (fun d => Period.lastDay d (.months 1))
  else none

/-- 第三項: 掲示の区分（前段の休止の掲示又は後段の再開の掲示）に応じ、当該各号に定める日。 -/
@[provision "17/3", term "次の各号に掲げる掲示の区分に応じ、当該各号に定める日"
    en "the day specified in the relevant item according to the category of posting"]
def «第十七条第三項の定める日» (w : «第十七条の臨時休業等の事実») («銀行» : Ref «民法».«人»)
    (t : Ref «第十六条の休止又は再開») : Option Date :=
  match w.«第十六条_休止又は再開の別» t with
  | .«臨時の休止» => «第十七条第三項第一号の日» w «銀行» t
  | .«臨時に休止した業務の再開» => «第十七条第三項第二号の日» w «銀行» t

/-- 第三項ただし書: その業務の全部又は一部の再開に関する情報が既に当該営業所の利用者に広範に提供されている
（判断を要する。）。 -/
@[provision "17/3", term "その業務の全部又は一部の再開に関する情報が既に当該営業所の利用者に広範に提供されている" en "information on the resumption of all or part of the business has already been widely provided to the users of the business office" status "open"]
def «第十七条第三項_再開に関する情報が広範に提供されている» (w : «第十七条の臨時休業等の事実»)
    (t : Ref «第十六条の休止又は再開») : Prop :=
  w.«第十七条_再開に関する情報が既に利用者に広範に提供されている» t = true

instance (w : «第十七条の臨時休業等の事実») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第三項_再開に関する情報が広範に提供されている» w t) := by
  unfold «第十七条第三項_再開に関する情報が広範に提供されている»; infer_instance

/-- 第三項: 法第十六条第一項の規定により掲示する場合には、各号の掲示の区分に応じ、当該各号に定める日までの間、
継続して営業所の店頭に掲示しなければならない。ただし、第二号に掲げる掲示については、再開に関する情報が既に
当該営業所の利用者に広範に提供されているときは、この限りでない（銀行が負い、特定の者に対して負うものでは
ない。）。 -/
@[provision "17/3", term "法第十六条第一項の規定により掲示する場合には、次の各号に掲げる掲示の区分に応じ、当該各号に定める日までの間、継続して営業所の店頭に掲示しなければならない。ただし、第二号に掲げる掲示については、その業務の全部又は一部の再開に関する情報が既に当該営業所の利用者に広範に提供されているときは、この限りでない" en "where posting under Article 16(1) of the Act, the bank must post continuously at the business office until the day specified in the relevant item, according to the category of posting; this does not apply to a posting under item (ii) where information on the resumption has already been widely provided to the users of the business office"]
def «第十七条第三項の継続掲示義務» (h : «第十五条第一項の政令で定める日の一覧»)
    (w : «第十七条の臨時休業等の事実») («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第十六条第一項の掲示義務»
        { w.«to第十六条の臨時休業等の事実» with
          «第十六条第一項_内閣府令で定める場合に当たる» := fun t => decide («第十七条第二項の場合» h w «銀行» t)
          «第十六条第三項_その他の内閣府令で定める場合に当たる» := fun t => decide («第十七条第五項の場合» h w «銀行» t)
          «第十六条第四項_その他の内閣府令で定める場合に当たる» := fun t => decide («第十七条第六項の場合» h w «銀行» t) }
        «銀行» t).isSome ∧
      ¬ (w.«第十六条_休止又は再開の別» t = .«臨時に休止した業務の再開» ∧
        «第十七条第三項_再開に関する情報が広範に提供されている» w t)
  then some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第三項: 継続掲示義務を満たす（掲示の区分に応じ、当該各号に定める日（`«第十七条第三項の定める日»`）までの間、
継続して営業所の店頭に掲示した。）。 -/
@[provision "17/3"]
def «第十七条第三項の継続掲示義務を満たす» (h : «第十五条第一項の政令で定める日の一覧»)
    (w : «第十七条の臨時休業等の事実») («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») : Prop :=
  ∀ _d ∈ («第十七条第三項の継続掲示義務» h w «銀行» t).toList,
    w.«第十七条_定める日までの間継続して店頭に掲示した» t = true

instance (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第三項の継続掲示義務を満たす» h w b t) := by
  unfold «第十七条第三項の継続掲示義務を満たす»; infer_instance

/-! ## 第四項 ウェブサイトによる閲覧 -/

/-- 第四項: 法第十六条第二項の銀行は、同項の規定による閲覧に供する措置をするときは、前項の期間、当該銀行の
ウェブサイトに掲載する方法によりしなければならない（銀行が負い、特定の者に対して負うものではない。）。 -/
@[provision "17/4", term "法第十六条第二項の銀行は、同項の規定による閲覧に供する措置をするときは、前項の期間、当該銀行のウェブサイトに掲載する方法によりしなければならない" en "a bank under Article 16(2) of the Act, when taking the measure for public inspection under that paragraph, must do so for the period under the preceding paragraph by posting on its website"]
def «第十七条第四項の掲載義務» (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («第十六条第二項の閲覧義務»
        { w.«to第十六条の臨時休業等の事実» with
          «第十六条第一項_内閣府令で定める場合に当たる» := fun t => decide («第十七条第二項の場合» h w «銀行» t)
          «第十六条第三項_その他の内閣府令で定める場合に当たる» := fun t => decide («第十七条第五項の場合» h w «銀行» t)
          «第十六条第四項_その他の内閣府令で定める場合に当たる» := fun t => decide («第十七条第六項の場合» h w «銀行» t) }
        «銀行» t).isSome then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第四項: 掲載義務を満たす（前項の期間、ウェブサイトに掲載する方法により閲覧に供する措置をした。）。 -/
@[provision "17/4"]
def «第十七条第四項の掲載義務を満たす» (h : «第十五条第一項の政令で定める日の一覧»)
    (w : «第十七条の臨時休業等の事実») («銀行» : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») : Prop :=
  ∀ _d ∈ («第十七条第四項の掲載義務» h w «銀行» t).toList,
    w.«第十七条_前項の期間閲覧に供した» t = true ∧
      w.«第十七条_閲覧に供する措置をウェブサイトに掲載する方法によりした» t = true

instance (h : «第十五条第一項の政令で定める日の一覧») (w : «第十七条の臨時休業等の事実»)
    (b : Ref «民法».«人») (t : Ref «第十六条の休止又は再開») :
    Decidable («第十七条第四項の掲載義務を満たす» h w b t) := by
  unfold «第十七条第四項の掲載義務を満たす»; infer_instance

end «銀行法施行規則»
