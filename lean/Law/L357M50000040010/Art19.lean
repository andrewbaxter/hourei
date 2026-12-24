import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art20
import Law.L356AC0000000059.Art47
import Law.L356AC0000000059.Art59
import Law.L357M50000040010.Art5
import Law.L357M50000040010.Art13_6_3
import Law.L357M50000040010.Art14

/-! # 銀行法施行規則 第十九条（貸借対照表等の公告等）

第一項（中間貸借対照表等・貸借対照表等の様式）、第二項（中間連結貸借対照表等・連結貸借対照表等の様式）、
第三項（法第二十条第三項の内閣府令で定める電磁的記録）、第四項（公告の延期の承認申請書の提出）、第五項
（金融庁長官等の審査）、第六項（公告すべき要旨の様式）、第七項・第八項（法第二十条第六項の内閣府令で定める
電磁的方法）、第九項（自動公衆送信装置を使用する方法による措置）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行は人（`Ref «民法».«人»`）であり、一の銀行の一の事業年度に係る中間貸借対照表等、貸借対照表等、中間連結
  貸借対照表等又は連結貸借対照表等は法第二十条の実体 `«第二十条の書類»` である。書類の種類、作成すべき者、
  作成・公告・措置の事実は法第二十条の事実であり、本条はそれを拡張する。作成・公告の義務の有無、第五項に規定
  する銀行か等は同条の定義で判断する。
* 書類を作成した様式、公告した要旨を定めた様式、延期の承認を受けようとすること、法第二十条第六項の措置に
  用いた方法・装置は書類の事実である。様式（別紙様式第六号〜第八号の二）は e-Gov に本文データがないので、
  作成した様式を列挙 `«第十九条_別紙様式»` で問い、作成すべき様式と一致するかで判断する。
* 括弧書の様式（特定取引勘定設置銀行、外国銀行支店、特定取引勘定届出外国銀行支店にあつては…）は、その括弧書を
  含む様式の定義（`«第十九条第一項_中間貸借対照表等の様式»` 等）が、施行規則第十四条の
  `«第十四条_外国銀行支店である»`・`«第十四条_特定取引勘定届出外国銀行支店»` と施行規則第十三条の六の三第三項の
  `«第十三条の六の三_特定取引勘定設置銀行»` をその銀行について呼んで選ぶ（状況は第十四条の事実を拡張する。）。
  外国銀行支店に当たるときは外国銀行支店の様式による（括弧書の順序による。）。
* 承認申請書は実体（`«第十九条第四項の承認申請書»`）であり、書類の公告の延期について提出したものをすべて挙げる。
  提出した日、提出した先（行政機関）、理由書の添付、金融庁長官等が審査したかはその申請書の事実である。
* 作成の義務（第一項・第二項）は法第二十条の作成の義務が生ずるときに期限の定めのない義務として生ずる。銀行が
  負い、特定の者に対して負うものではない（`.none`）。
* 第四項の承認申請書の提出は承認を受けようとするときの義務で、承認を要する延期は法第二十条第四項の三月の期間の
  末日以後の公告に係るものであるから、その末日に対する `Deadline.inAdvanceOf` とする。銀行が、法第二十条第四項
  ただし書の承認の権限（`«第二十条第四項の承認の権限»`）を行う行政機関（法第五十九条）に対して負う。この権限の
  定数は法第二十条の移行で宣言されなかつたので、本条で宣言する（同じ名の文字列 `"銀行法第二十条第四項の承認"`）。
  第五項の審査は期限の定めがないので `.continuing` とし、同じ行政機関が、申請をした銀行に対して負う。
* 第三項・第七項（第八項の要件を含む。）は法第二十条第三項・第六項の委任事項に答える（`defines`）。第九項の措置の
  方法は、法第二十条第六項の措置について期限の定めのない義務とする。第九項の装置は実体
  （`«第十九条第九項の装置»`）であり、インターネットへの接続と自動公衆送信の機能はその装置の事実
  （`«第十九条第九項の装置の事実»`。施行規則第三十四条の二十五第五項も同じ方法を用いる。）である。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"


/-! ## 事実 -/

/-- 第一項・第二項・第六項: 別紙様式（及びその第一・第二の別）。様式の内容は e-Gov に本文データがない。 -/
@[provision "19/1", term "別紙様式" en "annexed form" context "別紙様式第六号第一（"]
inductive «第十九条_別紙様式» where
  /-- 別紙様式第六号第一。 -/
  | «第六号第一»
  /-- 別紙様式第六号第二。 -/
  | «第六号第二»
  /-- 別紙様式第六号の二第一。 -/
  | «第六号の二第一»
  /-- 別紙様式第六号の二第二。 -/
  | «第六号の二第二»
  /-- 別紙様式第六号の三第一。 -/
  | «第六号の三第一»
  /-- 別紙様式第六号の三第二。 -/
  | «第六号の三第二»
  /-- 別紙様式第六号の四第一。 -/
  | «第六号の四第一»
  /-- 別紙様式第六号の四第二。 -/
  | «第六号の四第二»
  /-- 別紙様式第七号第一。 -/
  | «第七号第一»
  /-- 別紙様式第七号第二。 -/
  | «第七号第二»
  /-- 別紙様式第七号の二第一。 -/
  | «第七号の二第一»
  /-- 別紙様式第七号の二第二。 -/
  | «第七号の二第二»
  /-- 別紙様式第七号の三第一。 -/
  | «第七号の三第一»
  /-- 別紙様式第七号の三第二。 -/
  | «第七号の三第二»
  /-- 別紙様式第七号の四第一。 -/
  | «第七号の四第一»
  /-- 別紙様式第七号の四第二（第六項の「別紙様式七号の四第二」）。 -/
  | «第七号の四第二»
  /-- 別紙様式第八号第一。 -/
  | «第八号第一»
  /-- 別紙様式第八号第二。 -/
  | «第八号第二»
  /-- 別紙様式第八号の二第一。 -/
  | «第八号の二第一»
  /-- 別紙様式第八号の二第二。 -/
  | «第八号の二第二»
  deriving Repr, DecidableEq
attribute [provision "19/1", term "別紙様式第六号第一" en "Annexed Form No. 6, Part 1"] «銀行法施行規則».«第十九条_別紙様式».«第六号第一»
attribute [provision "19/6", term "別紙様式第六号第二" en "Annexed Form No. 6, Part 2"] «銀行法施行規則».«第十九条_別紙様式».«第六号第二»
attribute [provision "19/1", term "別紙様式第六号の二第一" en "Annexed Form No. 6-2, Part 1"] «銀行法施行規則».«第十九条_別紙様式».«第六号の二第一»
attribute [provision "19/6", term "別紙様式第六号の二第二" en "Annexed Form No. 6-2, Part 2"] «銀行法施行規則».«第十九条_別紙様式».«第六号の二第二»
attribute [provision "19/1", term "別紙様式第六号の三第一" en "Annexed Form No. 6-3, Part 1"] «銀行法施行規則».«第十九条_別紙様式».«第六号の三第一»
attribute [provision "19/6", term "別紙様式第六号の三第二" en "Annexed Form No. 6-3, Part 2"] «銀行法施行規則».«第十九条_別紙様式».«第六号の三第二»
attribute [provision "19/1", term "別紙様式第六号の四第一" en "Annexed Form No. 6-4, Part 1"] «銀行法施行規則».«第十九条_別紙様式».«第六号の四第一»
attribute [provision "19/6", term "別紙様式第六号の四第二" en "Annexed Form No. 6-4, Part 2"] «銀行法施行規則».«第十九条_別紙様式».«第六号の四第二»
attribute [provision "19/1", term "別紙様式第七号第一" en "Annexed Form No. 7, Part 1"] «銀行法施行規則».«第十九条_別紙様式».«第七号第一»
attribute [provision "19/6", term "別紙様式第七号第二" en "Annexed Form No. 7, Part 2"] «銀行法施行規則».«第十九条_別紙様式».«第七号第二»
attribute [provision "19/1", term "別紙様式第七号の二第一" en "Annexed Form No. 7-2, Part 1"] «銀行法施行規則».«第十九条_別紙様式».«第七号の二第一»
attribute [provision "19/6", term "別紙様式第七号の二第二" en "Annexed Form No. 7-2, Part 2"] «銀行法施行規則».«第十九条_別紙様式».«第七号の二第二»
attribute [provision "19/1", term "別紙様式第七号の三第一" en "Annexed Form No. 7-3, Part 1"] «銀行法施行規則».«第十九条_別紙様式».«第七号の三第一»
attribute [provision "19/6", term "別紙様式第七号の三第二" en "Annexed Form No. 7-3, Part 2"] «銀行法施行規則».«第十九条_別紙様式».«第七号の三第二»
attribute [provision "19/1", term "別紙様式第七号の四第一" en "Annexed Form No. 7-4, Part 1"] «銀行法施行規則».«第十九条_別紙様式».«第七号の四第一»
attribute [provision "19/6", term "別紙様式七号の四第二" en "Annexed Form No. 7-4, Part 2"] «銀行法施行規則».«第十九条_別紙様式».«第七号の四第二»
attribute [provision "19/2", term "別紙様式第八号第一" en "Annexed Form No. 8, Part 1"] «銀行法施行規則».«第十九条_別紙様式».«第八号第一»
attribute [provision "19/6", term "別紙様式第八号第二" en "Annexed Form No. 8, Part 2"] «銀行法施行規則».«第十九条_別紙様式».«第八号第二»
attribute [provision "19/2", term "別紙様式第八号の二第一" en "Annexed Form No. 8-2, Part 1"] «銀行法施行規則».«第十九条_別紙様式».«第八号の二第一»
attribute [provision "19/6", term "別紙様式第八号の二第二" en "Annexed Form No. 8-2, Part 2"] «銀行法施行規則».«第十九条_別紙様式».«第八号の二第二»

/-- 第三項: 電磁的記録として作られた記録の別。 -/
@[provision "19/3", term "電子計算機に備えられたファイル又は電磁的記録媒体をもつて調製するファイルに情報を記録したもの" en "information recorded in a file kept in a computer or in a file prepared with an electronic or magnetic recording medium"]
inductive «第十九条第三項_記録の別» where
  /-- 電子計算機に備えられたファイルに情報を記録したもの。 -/
  | «電子計算機に備えられたファイルに情報を記録したもの»
  /-- 電磁的記録媒体をもつて調製するファイルに情報を記録したもの。 -/
  | «電磁的記録媒体をもつて調製するファイルに情報を記録したもの»
  deriving Repr, DecidableEq
attribute [provision "19/3", term "電子計算機に備えられたファイル" en "a file kept in a computer"] «銀行法施行規則».«第十九条第三項_記録の別».«電子計算機に備えられたファイルに情報を記録したもの»
attribute [provision "19/3", term "電磁的記録媒体をもつて調製するファイル" en "a file prepared with an electronic or magnetic recording medium"] «銀行法施行規則».«第十九条第三項_記録の別».«電磁的記録媒体をもつて調製するファイルに情報を記録したもの»

/-- 第七項: 情報通信の技術を利用する方法の別。 -/
@[provision "19/7", term "情報通信の技術を利用する方法" en "method using information and communications technology"]
inductive «第十九条第七項_方法» where
  /-- 第一号イ: 送信者の使用に係る電子計算機と受信者の使用に係る電子計算機とを接続する電気通信回線を通じて
  送信し、受信者の使用に係る電子計算機に備えられたファイルに記録する方法。 -/
  | «第一号イの方法»
  /-- 第一号ロ: 送信者の使用に係る電子計算機に備えられたファイルに記録された情報の内容を電気通信回線を通じて
  情報の提供を受ける者の閲覧に供し、当該情報の提供を受ける者の使用に係る電子計算機に備えられたファイルに当該
  情報を記録する方法。 -/
  | «第一号ロの方法»
  /-- 第二号: 電磁的記録媒体をもつて調製するファイルに情報を記録したものを交付する方法。 -/
  | «第二号の方法»
  deriving Repr, DecidableEq
attribute [provision "19/7/1/1", term "送信者の使用に係る電子計算機と受信者の使用に係る電子計算機とを接続する電気通信回線を通じて送信し、受信者の使用に係る電子計算機に備えられたファイルに記録する方法" en "a method of transmitting through a telecommunications line connecting the sender's computer and the recipient's computer and recording in a file kept in the recipient's computer"] «銀行法施行規則».«第十九条第七項_方法».«第一号イの方法»
attribute [provision "19/7/1/2", term "送信者の使用に係る電子計算機に備えられたファイルに記録された情報の内容を電気通信回線を通じて情報の提供を受ける者の閲覧に供し、当該情報の提供を受ける者の使用に係る電子計算機に備えられたファイルに当該情報を記録する方法" en "a method of making the content of information recorded in a file kept in the sender's computer available for inspection by the person receiving it through a telecommunications line and recording that information in a file kept in that person's computer"] «銀行法施行規則».«第十九条第七項_方法».«第一号ロの方法»
attribute [provision "19/7/2", term "電磁的記録媒体をもつて調製するファイルに情報を記録したものを交付する方法" en "a method of delivering information recorded in a file prepared with an electronic or magnetic recording medium"] «銀行法施行規則».«第十九条第七項_方法».«第二号の方法»

/-- 第九項: 措置に使用する一の装置。 -/
@[provision "19/9", term "装置" en "device" context "有する装置をいう", entity]
structure «第十九条第九項の装置» where
  deriving Repr, DecidableEq

/-- 第九項: 措置に使用する装置についての事実。 -/
@[provision "19/9", situation]
structure «第十九条第九項の装置の事実» where
  /-- その装置がインターネットに接続されているか。 -/
  «第十九条_装置がインターネットに接続されている» : Ref «第十九条第九項の装置» → Bool
  /-- その装置が、公衆の用に供する電気通信回線に接続することにより、その記録媒体のうち自動公衆送信の用に供する
  部分に記録され、又は当該装置に入力される情報を自動公衆送信する機能を有するか。 -/
  «第十九条_装置が情報を自動公衆送信する機能を有する» : Ref «第十九条第九項の装置» → Bool
attribute [provision "19/9", term "インターネットに接続された" en "is connected to the Internet"] «銀行法施行規則».«第十九条第九項の装置の事実».«第十九条_装置がインターネットに接続されている»
attribute [provision "19/9", term "公衆の用に供する電気通信回線に接続することにより、その記録媒体のうち自動公衆送信の用に供する部分に記録され、又は当該装置に入力される情報を自動公衆送信する機能を有する" en "has the function of automatically transmitting to the public, by connecting to a telecommunications line for public use, information recorded in the part of its recording medium used for automatic public transmission or input into the device"] «銀行法施行規則».«第十九条第九項の装置の事実».«第十九条_装置が情報を自動公衆送信する機能を有する»

/-- 第四項: 公告の延期の承認を受けるために提出した一の承認申請書。 -/
@[provision "19/4", term "承認申請書" en "written application for approval", entity]
structure «第十九条第四項の承認申請書» where
  deriving Repr, DecidableEq

/-- 第十九条: 銀行の書類（法第二十条の書類）の作成及び公告に関する本条の事実。法第二十条の事実、施行規則
第十四条の事実（外国銀行支店、特定取引勘定）、金融庁長官等の事実と装置の事実を拡張する。 -/
@[provision "19", situation]
structure «第十九条の事実» extends «第二十条の事実», «第十四条の事実», «金融庁長官等の事実»,
    «第十九条第九項の装置の事実» where
  /-- 第一項・第二項: その書類（電磁的記録を含む。）をその別紙様式により作成したか。 -/
  «第十九条_書類を作成した様式» : Ref «第二十条の書類» → «第十九条_別紙様式» → Bool
  /-- 第六項: 公告したその書類の要旨がその別紙様式に定めるものであるか（要旨を公告した場合に限り問う。）。 -/
  «第十九条_公告した要旨を定めた様式» : Ref «第二十条の書類» → «第十九条_別紙様式» → Bool
  /-- 第四項: その書類について、法第二十条第四項ただし書の規定による公告の延期の承認を受けようとするか。 -/
  «第十九条_公告の延期の承認を受けようとする» : Ref «第二十条の書類» → Bool
  /-- 第四項: その書類の公告の延期の承認を受けるために提出した承認申請書（すべてを挙げる。）。 -/
  «第十九条_公告の延期の承認申請書» : Ref «第二十条の書類» → List (Ref «第十九条第四項の承認申請書»)
  /-- 第四項: その承認申請書を提出した日。 -/
  «第十九条_公告の延期の承認申請書を提出した日» : Ref «第十九条第四項の承認申請書» → Date
  /-- 第四項: その承認申請書を提出した先の行政機関。 -/
  «第十九条_公告の延期の承認申請書を提出した先» :
    Ref «第十九条第四項の承認申請書» → Ref «国家行政組織法».«行政機関»
  /-- 第四項: その承認申請書に理由書を添付したか。 -/
  «第十九条_公告の延期の承認申請書に理由書を添付した» : Ref «第十九条第四項の承認申請書» → Bool
  /-- 第五項: その申請について、金融庁長官等が、当該申請をした銀行が公告の延期をすることについてやむを得ないと
  認められる理由があるかどうかを審査したか。 -/
  «第十九条_公告の延期についてやむを得ない理由があるかどうかを審査した» :
    Ref «第十九条第四項の承認申請書» → Bool
  /-- 第七項: その書類について法第二十条第六項の措置に用いた方法が次に掲げる方法（第七項各号の方法）であるか
  （措置をとつた場合に限り問う。）。 -/
  «第十九条_次に掲げる方法を用いた» : Ref «第二十条の書類» → Bool
  /-- 第七項: その書類について法第二十条第六項の措置に用いた情報通信の技術を利用する方法の別（次に掲げる方法を
  用いた場合に限り読む。）。 -/
  «第十九条_用いる情報通信の技術を利用する方法» : Ref «第二十条の書類» → «第十九条第七項_方法»
  /-- 第八項: その方法が、受信者がファイルへの記録を出力することにより書面を作成することができるものであるか。 -/
  «第十九条_受信者がファイルへの記録を出力することにより書面を作成することができる» :
    Ref «第二十条の書類» → Bool
  /-- 第九項: その書類について法第二十条第六項の措置に使用した装置（措置をとつた場合に限り問う。）。 -/
  «第十九条_措置に使用した装置» : Ref «第二十条の書類» → Ref «第十九条第九項の装置»
  /-- 第三項: その書類が電磁的記録として記録されたファイルの別（電子計算機に備えられたファイル又は電磁的記録媒体を
  もつて調製するファイル。いずれでもないとき（書面など）は none）。 -/
  «第十九条_書類を記録したファイルの別» : Ref «第二十条の書類» → Option «第十九条第三項_記録の別»
attribute [provision "19/1", term "により作成し" en "form by which the document was prepared"] «銀行法施行規則».«第十九条の事実».«第十九条_書類を作成した様式»
attribute [provision "19/6", term "に定めるもの" en "form in which the publicly notified summary is specified"] «銀行法施行規則».«第十九条の事実».«第十九条_公告した要旨を定めた様式»
attribute [provision "19/4", term "法第二十条第四項ただし書の規定による公告の延期の承認を受けようとする" actor "銀行" en "seeks approval of postponement of public notice under the proviso to Article 20, paragraph 4 of the Act"] «銀行法施行規則».«第十九条の事実».«第十九条_公告の延期の承認を受けようとする»
attribute [provision "19/4", term "承認申請書" en "written applications for approval submitted"] «銀行法施行規則».«第十九条の事実».«第十九条_公告の延期の承認申請書»
attribute [provision "19/4", term "承認申請書に理由書を添付して金融庁長官等に提出" actor "銀行" en "date of submitting the written application for approval with a statement of reasons attached to the Commissioner of the Financial Services Agency, etc."] «銀行法施行規則».«第十九条の事実».«第十九条_公告の延期の承認申請書を提出した日»
attribute [provision "19/4", term "金融庁長官等に提出" actor "銀行" en "authority to which the application was submitted (submitted to the Commissioner of the Financial Services Agency, etc.)"] «銀行法施行規則».«第十九条の事実».«第十九条_公告の延期の承認申請書を提出した先»
attribute [provision "19/4", term "承認申請書に理由書を添付し" actor "銀行" en "has attached a statement of reasons to the written application for approval"] «銀行法施行規則».«第十九条の事実».«第十九条_公告の延期の承認申請書に理由書を添付した»
attribute [provision "19/5", term "当該申請をした銀行が法第二十条第四項ただし書の規定による公告の延期をすることについてやむを得ないと認められる理由があるかどうかを審査" actor "金融庁長官等" en "has examined whether the bank that filed the application has a reason recognized as unavoidable for postponing the public notice under the proviso to Article 20, paragraph 4 of the Act"] «銀行法施行規則».«第十九条の事実».«第十九条_公告の延期についてやむを得ない理由があるかどうかを審査した»
attribute [provision "19/8", term "前項各号に掲げる方法" en "used one of the methods listed in the items of the preceding paragraph"] «銀行法施行規則».«第十九条の事実».«第十九条_次に掲げる方法を用いた»
attribute [provision "19/7", term "情報通信の技術を利用する方法" en "method using information and communications technology"] «銀行法施行規則».«第十九条の事実».«第十九条_用いる情報通信の技術を利用する方法»
attribute [provision "19/8", term "受信者がファイルへの記録を出力することにより書面を作成することができる" en "allows the recipient to create a document by outputting the record in the file"] «銀行法施行規則».«第十九条の事実».«第十九条_受信者がファイルへの記録を出力することにより書面を作成することができる»
attribute [provision "19/9", term "インターネットに接続された自動公衆送信装置（公衆の用に供する電気通信回線に接続することにより、その記録媒体のうち自動公衆送信の用に供する部分に記録され、又は当該装置に入力される情報を自動公衆送信する機能を有する装置をいう。以下同じ。）を使用する" en "device used (uses an automatic public transmission server connected to the Internet)"] «銀行法施行規則».«第十九条の事実».«第十九条_措置に使用した装置»
attribute [provision "19/3", term "情報を記録したもの" en "information recorded (the file in which the document is recorded)"] «銀行法施行規則».«第十九条の事実».«第十九条_書類を記録したファイルの別»

/-- 第四項: 法第二十条第四項ただし書（同条第五項において準用する場合を含む。）の公告の延期の承認の権限（内閣
総理大臣の権限。法第五十九条により委任される。）。 -/
@[provision "19/4", term "公告の延期の承認" en "power to approve postponement of public notice"]
def «第二十条第四項の承認の権限» : Ref «権限» := named% "銀行法第二十条第四項の承認"

/-! ## 第一項 -/

/-- 第一項: 中間貸借対照表等の様式。別紙様式第六号第一（特定取引勘定設置銀行にあつては別紙様式第六号の二第一、
外国銀行支店にあつては別紙様式第七号第一（特定取引勘定届出外国銀行支店にあつては、別紙様式第七号の二第一））。 -/
@[provision "19/1", term "別紙様式第六号第一（特定取引勘定設置銀行にあつては別紙様式第六号の二第一、外国銀行支店にあつては別紙様式第七号第一（特定取引勘定届出外国銀行支店にあつては、別紙様式第七号の二第一））"
    en "Annexed Form No. 6, Part 1 (Annexed Form No. 6-2, Part 1 for a bank with a trading account; Annexed Form No. 7, Part 1 for a foreign bank branch (Annexed Form No. 7-2, Part 1 for a foreign bank branch notified of a trading account))"]
def «第十九条第一項_中間貸借対照表等の様式» (w : «第十九条の事実») («銀行» : Ref «民法».«人») :
    «第十九条_別紙様式» :=
  if «第十四条_外国銀行支店である» w.«to第十四条の事実» «銀行» then
    if «第十四条_特定取引勘定届出外国銀行支店» w.«to第十四条の事実» «銀行» then .«第七号の二第一» else .«第七号第一»
  else if «第十三条の六の三_特定取引勘定設置銀行» w.«to第十三条の六の三の事実» «銀行» then .«第六号の二第一»
  else .«第六号第一»

/-- 第一項: 貸借対照表等の様式。別紙様式第六号の三第一（特定取引勘定設置銀行にあつては別紙様式第六号の四第一、
外国銀行支店にあつては別紙様式第七号の三第一（特定取引勘定届出外国銀行支店にあつては、別紙様式第七号の四第一））。 -/
@[provision "19/1", term "別紙様式第六号の三第一（特定取引勘定設置銀行にあつては別紙様式第六号の四第一、外国銀行支店にあつては別紙様式第七号の三第一（特定取引勘定届出外国銀行支店にあつては、別紙様式第七号の四第一））"
    en "Annexed Form No. 6-3, Part 1 (Annexed Form No. 6-4, Part 1 for a bank with a trading account; Annexed Form No. 7-3, Part 1 for a foreign bank branch (Annexed Form No. 7-4, Part 1 for a foreign bank branch notified of a trading account))"]
def «第十九条第一項_貸借対照表等の様式» (w : «第十九条の事実») («銀行» : Ref «民法».«人») : «第十九条_別紙様式» :=
  if «第十四条_外国銀行支店である» w.«to第十四条の事実» «銀行» then
    if «第十四条_特定取引勘定届出外国銀行支店» w.«to第十四条の事実» «銀行» then .«第七号の四第一» else .«第七号の三第一»
  else if «第十三条の六の三_特定取引勘定設置銀行» w.«to第十三条の六の三の事実» «銀行» then .«第六号の四第一»
  else .«第六号の三第一»

/-- 第一項: 法第二十条第一項の規定により作成すべき中間貸借対照表等及び貸借対照表等（同条第三項の規定により作成
された電磁的記録を含む。）は、各様式により作成しなければならない。その書類（中間貸借対照表等又は貸借対照表等）に
ついて法第二十条第一項の作成の義務が生ずるとき、銀行に期限の定めのない義務として生ずる（特定の者に対して負う
ものではない。）。 -/
@[provision "19/1", term "法第二十条第一項の規定により作成すべき中間貸借対照表等（同項に規定する中間貸借対照表等をいい、同条第三項の規定により作成された電磁的記録を含む。第六項において同じ。）は別紙様式第六号第一（特定取引勘定設置銀行にあつては別紙様式第六号の二第一、外国銀行支店にあつては別紙様式第七号第一（特定取引勘定届出外国銀行支店にあつては、別紙様式第七号の二第一））により、貸借対照表等（同条第一項に規定する貸借対照表等をいい、同条第三項の規定により作成された電磁的記録を含む。第六項において同じ。）は別紙様式第六号の三第一（特定取引勘定設置銀行にあつては別紙様式第六号の四第一、外国銀行支店にあつては別紙様式第七号の三第一（特定取引勘定届出外国銀行支店にあつては、別紙様式第七号の四第一））により作成しなければならない"
    en "The interim balance sheet, etc. to be prepared under Article 20(1) of the Act must be prepared in Annexed Form No. 6, Part 1 (...), and the balance sheet, etc. in Annexed Form No. 6-3, Part 1 (...)"]
def «第十九条第一項_様式による作成義務» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if (match w.«第二十条_書類の別» «書類» with
      | .«中間貸借対照表等» => «第二十条第一項_中間貸借対照表等の作成義務» w.«to第二十条の事実» «銀行» «書類»
      | .«貸借対照表等» => «第二十条第一項_貸借対照表等の作成義務» w.«to第二十条の事実» «銀行» «書類»
      | _ => none).isSome = true then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 義務が生ずるときは、その書類を作成すべき様式（中間貸借対照表等又は貸借対照表等の様式）
により作成した。 -/
@[provision "19/1"]
def «第十九条第一項の義務を満たす» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  ∀ _d ∈ («第十九条第一項_様式による作成義務» w «銀行» «書類»).toList,
    (w.«第二十条_書類の別» «書類» = .«中間貸借対照表等» →
      w.«第十九条_書類を作成した様式» «書類» («第十九条第一項_中間貸借対照表等の様式» w «銀行») = true) ∧
    (w.«第二十条_書類の別» «書類» = .«貸借対照表等» →
      w.«第十九条_書類を作成した様式» «書類» («第十九条第一項_貸借対照表等の様式» w «銀行») = true)

instance (w : «第十九条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第十九条第一項の義務を満たす» w p d) := by
  unfold «第十九条第一項の義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 法第二十条第二項の規定により作成すべき中間連結貸借対照表等及び連結貸借対照表等（同条第三項の規定に
より作成された電磁的記録を含む。）は、別紙様式第八号第一・第八号の二第一により作成しなければならない。 -/
@[provision "19/2", term "法第二十条第二項の規定により作成すべき中間連結貸借対照表等（同項に規定する中間連結貸借対照表等をいい、同条第三項の規定により作成された電磁的記録を含む。第六項において同じ。）は別紙様式第八号第一により、連結貸借対照表等（同条第二項に規定する連結貸借対照表等をいい、同条第三項の規定により作成された電磁的記録を含む。第六項において同じ。）は別紙様式第八号の二第一により作成しなければならない"
    en "The interim consolidated balance sheet, etc. to be prepared under Article 20(2) of the Act must be prepared in Annexed Form No. 8, Part 1, and the consolidated balance sheet, etc. in Annexed Form No. 8-2, Part 1"]
def «第十九条第二項_様式による作成義務» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if (match w.«第二十条_書類の別» «書類» with
      | .«中間連結貸借対照表等» =>
          «第二十条第二項_中間連結貸借対照表等の作成義務» w.«to第二十条の事実» «銀行» «書類»
      | .«連結貸借対照表等» => «第二十条第二項_連結貸借対照表等の作成義務» w.«to第二十条の事実» «銀行» «書類»
      | _ => none).isSome = true then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 義務が生ずるときは、中間連結貸借対照表等は別紙様式第八号第一、連結貸借対照表等は
別紙様式第八号の二第一により作成した。 -/
@[provision "19/2"]
def «第十九条第二項の義務を満たす» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  ∀ _d ∈ («第十九条第二項_様式による作成義務» w «銀行» «書類»).toList,
    (w.«第二十条_書類の別» «書類» = .«中間連結貸借対照表等» →
      w.«第十九条_書類を作成した様式» «書類» .«第八号第一» = true) ∧
    (w.«第二十条_書類の別» «書類» = .«連結貸借対照表等» →
      w.«第十九条_書類を作成した様式» «書類» .«第八号の二第一» = true)

instance (w : «第十九条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第十九条第二項の義務を満たす» w p d) := by
  unfold «第十九条第二項の義務を満たす»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 法第二十条第三項に規定する内閣府令で定めるものは、電子計算機に備えられたファイル又は電磁的記録媒体を
もつて調製するファイルに情報を記録したものとする。 -/
@[provision "19/3", term "法第二十条第三項に規定する内閣府令で定めるものは、電子計算機に備えられたファイル又は電磁的記録媒体をもつて調製するファイルに情報を記録したものとする" en "What is specified by Cabinet Office Order under Article 20(3) of the Act is information recorded in a file kept in a computer or in a file prepared with an electronic or magnetic recording medium", defines «銀行法».«第二十条第三項_電磁的記録»]
def «第十九条第三項_内閣府令で定める電磁的記録» (w : «第十九条の事実») («書類» : Ref «第二十条の書類») : Prop :=
  ∃ k ∈ (w.«第十九条_書類を記録したファイルの別» «書類»).toList,
    k ∈ [.«電子計算機に備えられたファイルに情報を記録したもの»,
      .«電磁的記録媒体をもつて調製するファイルに情報を記録したもの»]

instance (w : «第十九条の事実») (d : Ref «第二十条の書類») :
    Decidable («第十九条第三項_内閣府令で定める電磁的記録» w d) := by
  unfold «第十九条第三項_内閣府令で定める電磁的記録»; infer_instance

/-! ## 第四項 -/

/-- 第四項: 銀行は、法第二十条第四項ただし書（同条第五項において準用する場合を含む。）の規定による公告の延期の
承認を受けようとするときは、承認申請書に理由書を添付して金融庁長官等に提出しなければならない。その書類の公告の
義務を負う銀行が承認を受けようとするとき、延期を要する三月の期間の末日（中間の書類にあつては中間事業年度、その他
の書類にあつては事業年度の経過後三月）に先立つて、承認の権限を行う行政機関（法第五十九条）に対して提出する。 -/
@[provision "19/4", term "銀行は、法第二十条第四項ただし書の規定による公告の延期の承認を受けようとするときは、承認申請書に理由書を添付して金融庁長官等に提出しなければならない" en "A bank seeking approval of postponement of public notice under the proviso to Article 20(4) of the Act must submit a written application for approval with a statement of reasons attached to the Commissioner of the Financial Services Agency, etc."]
def «第十九条第四項_承認申請書提出義務» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to第二十条の事実».«to銀行の事実» «銀行» ∧
      ¬ «第二十条第七項_前各項の規定を適用しない» w.«to第二十条の事実» «銀行» ∧
      («第二十条第四項_公告義務» w.«to第二十条の事実» «銀行» «書類»).isSome = true ∧
      w.«第十九条_公告の延期の承認を受けようとする» «書類» = true then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第二十条第四項の承認の権限» «銀行»)
           deadline :=
             match «第二十条第四項_経過後三月以内の期限» w.«to第二十条の事実» «書類» with
             | .between _ last => .inAdvanceOf last
             | d => d }
  else none

/-- 第四項の義務を満たす: 期限内に、理由書を添付した承認申請書を金融庁長官等に提出した（義務が生じない場合を
含む。）。 -/
@[provision "19/4"]
def «第十九条第四項_承認申請書提出義務を満たす» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  ∀ d ∈ («第十九条第四項_承認申請書提出義務» w «銀行» «書類»).toList,
    ∃ a ∈ w.«第十九条_公告の延期の承認申請書» «書類»,
      d.deadline.metBy (w.«第十九条_公告の延期の承認申請書を提出した日» a) false = true ∧
      «金融庁長官等» w.«to金融庁長官等の事実» (w.«第十九条_公告の延期の承認申請書を提出した先» a) ∧
      w.«第十九条_公告の延期の承認申請書に理由書を添付した» a = true

instance (w : «第十九条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第十九条第四項_承認申請書提出義務を満たす» w p d) := by
  unfold «第十九条第四項_承認申請書提出義務を満たす»; infer_instance

/-! ## 第五項 -/

/-- 第五項: 前項の規定による承認の申請があつた（承認を受けようとする銀行が、その書類について承認申請書を金融庁
長官等に提出した。）。 -/
@[provision "19/5", term "前項の規定による承認の申請があつた" en "an application for approval under the preceding paragraph has been filed"]
def «第十九条第五項_承認の申請があつた» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») («承認申請書» : Ref «第十九条第四項の承認申請書») : Prop :=
  («第十九条第四項_承認申請書提出義務» w «銀行» «書類»).isSome = true ∧
    «承認申請書» ∈ w.«第十九条_公告の延期の承認申請書» «書類» ∧
    «金融庁長官等» w.«to金融庁長官等の事実» (w.«第十九条_公告の延期の承認申請書を提出した先» «承認申請書»)

instance (w : «第十九条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類»)
    (a : Ref «第十九条第四項の承認申請書») : Decidable («第十九条第五項_承認の申請があつた» w p d a) := by
  unfold «第十九条第五項_承認の申請があつた»; infer_instance

/-- 第五項: 金融庁長官等は、前項の規定による承認の申請があつたときは、当該申請をした銀行が法第二十条第四項
ただし書の規定による公告の延期をすることについてやむを得ないと認められる理由があるかどうかを審査するものと
する。期限の定めはない。承認の権限を行う行政機関（法第五十九条）が、申請をした銀行に対して負う。 -/
@[provision "19/5", term "金融庁長官等は、前項の規定による承認の申請があつたときは、当該申請をした銀行が法第二十条第四項ただし書の規定による公告の延期をすることについてやむを得ないと認められる理由があるかどうかを審査するものとする" en "When an application for approval under the preceding paragraph has been filed, the Commissioner of the Financial Services Agency, etc. is to examine whether the bank that filed it has a reason recognized as unavoidable for postponing the public notice under the proviso to Article 20(4) of the Act"]
def «第十九条第五項_審査義務» (w : «第十九条の事実») («銀行» : Ref «民法».«人») («書類» : Ref «第二十条の書類»)
    («承認申請書» : Ref «第十九条第四項の承認申請書») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第十九条第五項_承認の申請があつた» w «銀行» «書類» «承認申請書» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第二十条第四項の承認の権限» «銀行»)
           owedTo := .person «銀行»
           deadline := .continuing }
  else none

/-- 第五項の義務を満たす: 金融庁長官等が、やむを得ないと認められる理由があるかどうかを審査した（義務が生じない
場合を含む。）。 -/
@[provision "19/5"]
def «第十九条第五項_審査義務を満たす» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») («承認申請書» : Ref «第十九条第四項の承認申請書») : Prop :=
  ∀ _d ∈ («第十九条第五項_審査義務» w «銀行» «書類» «承認申請書»).toList,
    w.«第十九条_公告の延期についてやむを得ない理由があるかどうかを審査した» «承認申請書» = true

instance (w : «第十九条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類»)
    (a : Ref «第十九条第四項の承認申請書») : Decidable («第十九条第五項_審査義務を満たす» w p d a) := by
  unfold «第十九条第五項_審査義務を満たす»; infer_instance

/-- 第五項: 審査の結果、当該申請をした銀行が公告の延期をすることについてやむを得ないと認められる理由がある
（法第二十条第四項ただし書のやむを得ない理由。判断を要する。）。 -/
@[provision "19/5", term "当該申請をした銀行が法第二十条第四項ただし書の規定による公告の延期をすることについてやむを得ないと認められる理由がある" en "the bank that filed the application has a reason recognized as unavoidable for postponing the public notice under the proviso to Article 20(4) of the Act"]
def «第十九条第五項_やむを得ないと認められる理由がある» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») («承認申請書» : Ref «第十九条第四項の承認申請書») : Prop :=
  «第十九条第五項_承認の申請があつた» w «銀行» «書類» «承認申請書» ∧
    «第二十条第四項_やむを得ない理由により公告をすることができない» w.«to第二十条の事実» «書類»

instance (w : «第十九条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類»)
    (a : Ref «第十九条第四項の承認申請書») :
    Decidable («第十九条第五項_やむを得ないと認められる理由がある» w p d a) := by
  unfold «第十九条第五項_やむを得ないと認められる理由がある»; infer_instance

/-! ## 第六項 -/

/-- 第六項: 中間貸借対照表等の要旨の様式。別紙様式第六号第二（特定取引勘定設置銀行にあつては別紙様式第六号の二
第二、外国銀行支店にあつては別紙様式第七号第二（特定取引勘定届出外国銀行支店にあつては、別紙様式第七号の二
第二））。 -/
@[provision "19/6", term "別紙様式第六号第二（特定取引勘定設置銀行にあつては別紙様式第六号の二第二、外国銀行支店にあつては別紙様式第七号第二（特定取引勘定届出外国銀行支店にあつては、別紙様式第七号の二第二））"
    en "Annexed Form No. 6, Part 2 (Annexed Form No. 6-2, Part 2 for a bank with a trading account; Annexed Form No. 7, Part 2 for a foreign bank branch (Annexed Form No. 7-2, Part 2 for a foreign bank branch notified of a trading account))"]
def «第十九条第六項_中間貸借対照表等の要旨の様式» (w : «第十九条の事実») («銀行» : Ref «民法».«人») :
    «第十九条_別紙様式» :=
  if «第十四条_外国銀行支店である» w.«to第十四条の事実» «銀行» then
    if «第十四条_特定取引勘定届出外国銀行支店» w.«to第十四条の事実» «銀行» then .«第七号の二第二» else .«第七号第二»
  else if «第十三条の六の三_特定取引勘定設置銀行» w.«to第十三条の六の三の事実» «銀行» then .«第六号の二第二»
  else .«第六号第二»

/-- 第六項: 貸借対照表等の要旨の様式。別紙様式第六号の三第二（特定取引勘定設置銀行にあつては別紙様式第六号の四
第二、外国銀行支店にあつては別紙様式第七号の三第二（特定取引勘定届出外国銀行支店にあつては、別紙様式七号の四
第二））。 -/
@[provision "19/6", term "別紙様式第六号の三第二（特定取引勘定設置銀行にあつては別紙様式第六号の四第二、外国銀行支店にあつては別紙様式第七号の三第二（特定取引勘定届出外国銀行支店にあつては、別紙様式七号の四第二））"
    en "Annexed Form No. 6-3, Part 2 (Annexed Form No. 6-4, Part 2 for a bank with a trading account; Annexed Form No. 7-3, Part 2 for a foreign bank branch (Annexed Form No. 7-4, Part 2 for a foreign bank branch notified of a trading account))"]
def «第十九条第六項_貸借対照表等の要旨の様式» (w : «第十九条の事実») («銀行» : Ref «民法».«人») :
    «第十九条_別紙様式» :=
  if «第十四条_外国銀行支店である» w.«to第十四条の事実» «銀行» then
    if «第十四条_特定取引勘定届出外国銀行支店» w.«to第十四条の事実» «銀行» then .«第七号の四第二» else .«第七号の三第二»
  else if «第十三条の六の三_特定取引勘定設置銀行» w.«to第十三条の六の三の事実» «銀行» then .«第六号の四第二»
  else .«第六号の三第二»

/-- 第六項: 法第二十条第五項の規定により銀行が公告すべき書類の要旨は、書類の種類に応じた様式に定めるものとする。
法第二十条第五項に規定する銀行がその書類の要旨を公告したときは、その要旨はその様式に定めるものである。 -/
@[provision "19/6", term "法第二十条第五項の規定により銀行が公告すべき中間貸借対照表等の要旨は別紙様式第六号第二（特定取引勘定設置銀行にあつては別紙様式第六号の二第二、外国銀行支店にあつては別紙様式第七号第二（特定取引勘定届出外国銀行支店にあつては、別紙様式第七号の二第二））に、貸借対照表等の要旨は別紙様式第六号の三第二（特定取引勘定設置銀行にあつては別紙様式第六号の四第二、外国銀行支店にあつては別紙様式第七号の三第二（特定取引勘定届出外国銀行支店にあつては、別紙様式七号の四第二））に、中間連結貸借対照表等の要旨は別紙様式第八号第二に、連結貸借対照表等の要旨は別紙様式第八号の二第二に定めるものとする"
    en "The summary of the interim balance sheet, etc. to be publicly notified by a bank under Article 20(5) of the Act is as specified in Annexed Form No. 6, Part 2 (...), that of the balance sheet, etc. in Annexed Form No. 6-3, Part 2 (...), that of the interim consolidated balance sheet, etc. in Annexed Form No. 8, Part 2, and that of the consolidated balance sheet, etc. in Annexed Form No. 8-2, Part 2"]
def «第十九条第六項_公告した要旨が様式に定めるものである» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  («第二十条第五項に規定する銀行» w.«to第二十条の事実» «銀行» ∧
      w.«第二十条_書類を作成すべき者» «書類» = «銀行» ∧
      w.«第二十条_要旨を公告した» «書類» = true) →
    w.«第十九条_公告した要旨を定めた様式» «書類»
      (match w.«第二十条_書類の別» «書類» with
      | .«中間貸借対照表等» => «第十九条第六項_中間貸借対照表等の要旨の様式» w «銀行»
      | .«貸借対照表等» => «第十九条第六項_貸借対照表等の要旨の様式» w «銀行»
      | .«中間連結貸借対照表等» => .«第八号第二»
      | .«連結貸借対照表等» => .«第八号の二第二») = true

instance (w : «第十九条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第十九条第六項_公告した要旨が様式に定めるものである» w p d) := by
  unfold «第十九条第六項_公告した要旨が様式に定めるものである»; infer_instance

/-! ## 第七項・第八項 -/

/-- 第七項第一号: 電子情報処理組織を使用する方法のうちイ又はロに掲げるもの。 -/
@[provision "19/7/1", term "電子情報処理組織を使用する方法のうちイ又はロに掲げるもの" en "methods using an electronic data processing system listed in (a) or (b)"]
def «第十九条第七項第一号» (m : «第十九条第七項_方法») : Prop :=
  m = .«第一号イの方法» ∨ m = .«第一号ロの方法»

instance (m : «第十九条第七項_方法») : Decidable («第十九条第七項第一号» m) := by
  unfold «第十九条第七項第一号»; infer_instance

/-- 第七項: 次に掲げる方法（第一号又は第二号の方法）。その書類の措置に用いた方法が次に掲げる方法の一であるかを
その書類の事実で問い、その別（第一号イ・ロ又は第二号）はその後ろで読む。 -/
@[provision "19/7", term "次に掲げる方法" en "the methods listed below"]
def «第十九条第七項_掲げる方法» (w : «第十九条の事実») («書類» : Ref «第二十条の書類») : Prop :=
  w.«第十九条_次に掲げる方法を用いた» «書類» = true ∧
    («第十九条第七項第一号» (w.«第十九条_用いる情報通信の技術を利用する方法» «書類») ∨
      w.«第十九条_用いる情報通信の技術を利用する方法» «書類» = .«第二号の方法»)

instance (w : «第十九条の事実») (d : Ref «第二十条の書類») : Decidable («第十九条第七項_掲げる方法» w d) := by
  unfold «第十九条第七項_掲げる方法»; infer_instance

/-- 第八項: 前項各号に掲げる方法は、受信者がファイルへの記録を出力することにより書面を作成することができるもので
なければならない（その書類の措置に用いた方法について）。 -/
@[provision "19/8", term "前項各号に掲げる方法は、受信者がファイルへの記録を出力することにより書面を作成することができるものでなければならない" en "The methods listed in the items of the preceding paragraph must allow the recipient to create a document by outputting the record in the file"]
def «第十九条第八項_書面を作成することができる» (w : «第十九条の事実») («書類» : Ref «第二十条の書類») : Prop :=
  «第十九条第七項_掲げる方法» w «書類» →
    w.«第十九条_受信者がファイルへの記録を出力することにより書面を作成することができる» «書類» = true

instance (w : «第十九条の事実») (d : Ref «第二十条の書類») :
    Decidable («第十九条第八項_書面を作成することができる» w d) := by
  unfold «第十九条第八項_書面を作成することができる»; infer_instance

/-- 第七項・第八項: 法第二十条第六項に規定する電子情報処理組織を使用する方法その他の情報通信の技術を利用する方法
であつて内閣府令で定めるものは、次に掲げる方法とする。その書類の措置に用いた方法が第七項各号に掲げる方法であつて、
第八項の要件を満たすもの。 -/
@[provision "19/7", term "法第二十条第六項に規定する電子情報処理組織を使用する方法その他の情報通信の技術を利用する方法であつて内閣府令で定めるものは、次に掲げる方法とする" en "The method using an electronic data processing system or other method using information and communications technology specified by Cabinet Office Order under Article 20(6) of the Act is any of the methods listed below", defines «銀行法».«第二十条第六項_電磁的方法»]
def «第十九条_法第二十条第六項の内閣府令で定める方法» (w : «第十九条の事実») («書類» : Ref «第二十条の書類») :
    Prop :=
  «第十九条第七項_掲げる方法» w «書類» ∧
    «第十九条第八項_書面を作成することができる» w «書類»

instance (w : «第十九条の事実») (d : Ref «第二十条の書類») :
    Decidable («第十九条_法第二十条第六項の内閣府令で定める方法» w d) := by
  unfold «第十九条_法第二十条第六項の内閣府令で定める方法»; infer_instance

/-! ## 第九項 -/

/-- 第九項括弧書: 「自動公衆送信装置」とは、公衆の用に供する電気通信回線に接続することにより、その記録媒体の
うち自動公衆送信の用に供する部分に記録され、又は当該装置に入力される情報を自動公衆送信する機能を有する装置を
いう。 -/
@[provision "19/9", term "自動公衆送信装置（公衆の用に供する電気通信回線に接続することにより、その記録媒体のうち自動公衆送信の用に供する部分に記録され、又は当該装置に入力される情報を自動公衆送信する機能を有する装置をいう。以下同じ" en "automatic public transmission server (a device with the function of automatically transmitting to the public, by connecting to a telecommunications line for public use, information recorded in the part of its recording medium used for automatic public transmission or input into the device; the same applies hereinafter)"]
def «第十九条第九項_自動公衆送信装置» (w : «第十九条第九項の装置の事実») («装置» : Ref «第十九条第九項の装置») :
    Prop :=
  w.«第十九条_装置が情報を自動公衆送信する機能を有する» «装置» = true

instance (w : «第十九条第九項の装置の事実») (a : Ref «第十九条第九項の装置») :
    Decidable («第十九条第九項_自動公衆送信装置» w a) := by
  unfold «第十九条第九項_自動公衆送信装置»; infer_instance

/-- 第九項: 第七項第一号ロに掲げる方法のうち、インターネットに接続された自動公衆送信装置を使用する方法（方法 m に
より装置を使用する。施行規則第三十四条の二十五第五項も用いる。）。 -/
@[provision "19/9", term "第七項第一号ロに掲げる方法のうち、インターネットに接続された自動公衆送信装置（公衆の用に供する電気通信回線に接続することにより、その記録媒体のうち自動公衆送信の用に供する部分に記録され、又は当該装置に入力される情報を自動公衆送信する機能を有する装置をいう。以下同じ。）を使用する方法" en "among the methods listed in paragraph 7, item 1(b), a method using an automatic public transmission server connected to the Internet"]
def «第十九条第九項_インターネットに接続された自動公衆送信装置を使用する方法» (w : «第十九条第九項の装置の事実»)
    (m : «第十九条第七項_方法») («装置» : Ref «第十九条第九項の装置») : Prop :=
  m = .«第一号ロの方法» ∧
    «第十九条第九項_自動公衆送信装置» w «装置» ∧
    w.«第十九条_装置がインターネットに接続されている» «装置» = true

instance (w : «第十九条第九項の装置の事実») (m : «第十九条第七項_方法») (a : Ref «第十九条第九項の装置») :
    Decidable («第十九条第九項_インターネットに接続された自動公衆送信装置を使用する方法» w m a) := by
  unfold «第十九条第九項_インターネットに接続された自動公衆送信装置を使用する方法»; infer_instance

/-- 第九項: 法第二十条第六項の規定による措置は、第七項第一号ロに掲げる方法のうち、インターネットに接続された
自動公衆送信装置を使用する方法によつて行うものとする。法第二十条第五項に規定する銀行がその書類について措置を
とつたときに、銀行に期限の定めのない義務として生ずる（特定の者に対して負うものではない。）。 -/
@[provision "19/9", term "法第二十条第六項の規定による措置は、第七項第一号ロに掲げる方法のうち、インターネットに接続された自動公衆送信装置（公衆の用に供する電気通信回線に接続することにより、その記録媒体のうち自動公衆送信の用に供する部分に記録され、又は当該装置に入力される情報を自動公衆送信する機能を有する装置をいう。以下同じ。）を使用する方法によつて行うものとする" en "The measure under Article 20(6) of the Act is to be taken by, among the methods listed in paragraph 7, item 1(b), the method using an automatic public transmission server connected to the Internet"]
def «第十九条第九項_措置の方法の義務» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十条第五項に規定する銀行» w.«to第二十条の事実» «銀行» ∧
      w.«第二十条_書類を作成すべき者» «書類» = «銀行» ∧
      (w.«第二十条_措置をとつた日» «書類»).isSome = true then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第九項の義務を満たす: 措置を、その書類について用いた方法と使用した装置により、第九項の方法によつて行つた
（義務が生じない場合を含む。）。 -/
@[provision "19/9"]
def «第十九条第九項_措置の方法の義務を満たす» (w : «第十九条の事実») («銀行» : Ref «民法».«人»)
    («書類» : Ref «第二十条の書類») : Prop :=
  ∀ _d ∈ («第十九条第九項_措置の方法の義務» w «銀行» «書類»).toList,
    «第十九条第九項_インターネットに接続された自動公衆送信装置を使用する方法» w.«to第十九条第九項の装置の事実»
      (w.«第十九条_用いる情報通信の技術を利用する方法» «書類») (w.«第十九条_措置に使用した装置» «書類»)

instance (w : «第十九条の事実») (p : Ref «民法».«人») (d : Ref «第二十条の書類») :
    Decidable («第十九条第九項_措置の方法の義務を満たす» w p d) := by
  unfold «第十九条第九項_措置の方法の義務を満たす»; infer_instance

end «銀行法施行規則»
