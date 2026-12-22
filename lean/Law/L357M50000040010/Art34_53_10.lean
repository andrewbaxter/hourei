import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2

/-! # 銀行法施行規則 第三十四条の五十三の十（情報通信の技術を利用した提供）

前二条（第三十四条の五十三の八・第三十四条の五十三の九）の「電磁的方法」の定義（第一項）、
その方法が適合しなければならない基準（第二項）及び「電子情報処理組織」の定義（第三項）を
符号化する。

関係による符号化（`Horei.Relation`）:
* 銀行代理業者が記載事項を顧客に提供する一の提供は実体（`«記載事項の提供»`）であり、その方法と
  運用は、その提供についての事実（`«記載事項の提供の事実»`、銀行法第二条の `«銀行代理業の事実»` を
  拡張する。）として問う。誰が提供したかも提供についての事実（`«記載事項を提供する者»`）であり、
  旧符号化では提供と提供者を別の引数にしていたため、提供していない者にも義務を問えた。
* 記録の消去又は改変と、記載事項に係る苦情の申出は、それぞれ日付のある出来事であり、実体
  （`«記録の消去又は改変»`、`«苦情の申出»`）とする。提供についての事実がその全部を挙げ、
  日付・別・ファイル、申出日・解決日はその出来事についての事実である。
* 第一項の方法は、条文が列挙する技術的な態様のいずれに当たるかを一つの列挙
  （`«提供の方法»`）で受け取る。第一号イの方法では、顧客ファイルを顧客自身が備えるか、
  顧客との契約により備え置く者が備えるかを伴う（第二項第二号括弧書の判断に用いる）。
  銀行代理業者には、その者との契約によりファイルを備え置く者を含む（第一項第一号イ括弧書）。
  どちらの電子計算機が使われるかは本条の結論を左右しないので問わない。第一項第一号イ・ロ・ハ・ニ
  及び第二号の各方法は列挙の構成子そのもの（その号の文言を用語とする。）であり、別の定義を置かない。
  第二項第三号ただし書の「承諾を得て…提供する」方法の判断にも同じ構成子を用いる。第一号は、これに
  第三項の電子情報処理組織の使用を加える。
* 第二項各号の基準は、方法の仕組みについての事実と、記録の消去・改変という日付のある出来事から
  判断する。第三号の期間は「最後に行つた日以後五年間」であり、初日を算入する（`Period.endFrom`）。
  その末日は条文の「当該期間が終了する日」（`«五年間の末日»`）である。
* 第二項第四号ロの接続可能な状態の維持は、前号に規定する期間が終了する日（`«第三十四条の五十三の十第二項第三号の
  期間が終了する日»`。五年間の末日と、期間内に申出のあつた苦情の解決した日のうち最も遅い日）を計算し、その日までの
  間維持させたかをその日の関数の事実（`«接続可能な状態を維持させた»`）として問う。旧符号化は条文にない
  「接続可能な状態になかつた日」を問い、その前の符号化は期間と結び付かない真偽値を問うていた。
* 第二項の「適合するものでなければならない」は、電磁的方法により記載事項を提供する
  銀行代理業者が継続して負う義務（`.continuing`）として符号化し、その履行は基準への適合で
  判断する。義務は特定の者に対して負うものではない（`owedTo := .none`）。
* 前二条は未符号化であり、そこからこの定義を呼ぶ。銀行代理業者は銀行法第二条第十五項の
  定義による。 -/


-- lint: allow duplicate-definition 34_53_10/2/4/1 銀行代理業者による提供について第十四条の十一の八第二項第四号イ（銀行による提供）と同文の基準を本条が定める。第十四条の十一の八は本条を import するので、本条から同条の定義は呼べない（同条側も同文の定義として allow している。）。

open Horei

namespace «銀行法施行規則»

open «銀行法»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第三十四条の五十三の十 -/

/-- 第一項第一号イ: 顧客ファイル（専ら顧客の用に供せられるファイル）を自己の管理する電子計算機に
備え置く顧客等の別。 -/
@[provision "34_53_10/1/1/1", term "顧客等（顧客又は顧客との契約により顧客ファイル（専ら顧客の用に供せられるファイルをいう。以下この条において同じ。）を自己の管理する電子計算機に備え置く者をいう。以下この条において同じ。）" en "customer etc. (the customer or a person keeping the customer file under contract with the customer)"]
inductive «顧客ファイルの備置者» where
  /-- 顧客自身（顧客の使用に係る電子計算機に備えられた顧客ファイル）。 -/
  | «顧客»
  /-- 顧客との契約により顧客ファイルを自己の管理する電子計算機に備え置く者。 -/
  | «顧客との契約により備え置く者»
  deriving Repr, DecidableEq
attribute [provision "34_53_10/1/1/1", term "顧客" en "customer"] «銀行法施行規則».«顧客ファイルの備置者».«顧客»
attribute [provision "34_53_10/1/1/1", term "顧客との契約により顧客ファイル（専ら顧客の用に供せられるファイルをいう。以下この条において同じ。）を自己の管理する電子計算機に備え置く者" en "person keeping the customer file on a computer under its management under contract with the customer"] «銀行法施行規則».«顧客ファイルの備置者».«顧客との契約により備え置く者»

/-- 第一項: 記載事項（書面に記載すべき事項）を顧客に提供する方法の別。 -/
@[provision "34_53_10/1", term "次に掲げる方法" en "the following methods"]
inductive «提供の方法» where
  /-- 第一号イ: 銀行代理業者の使用に係る電子計算機と顧客等の使用に係る電子計算機とを接続する
  電気通信回線を通じて記載事項を送信し、顧客等の使用に係る電子計算機に備えられた顧客ファイルに
  記録する方法。顧客ファイルを備える者を伴う。 -/
  | «第一号イ» («備置者» : «顧客ファイルの備置者»)
  /-- 第一号ロ: 銀行代理業者の使用に係る電子計算機に備えられたファイルに記録された記載事項を
  電気通信回線を通じて顧客の閲覧に供し、顧客等の使用に係る電子計算機に備えられた当該顧客の
  顧客ファイルに当該記載事項を記録する方法。 -/
  | «第一号ロ»
  /-- 第一号ハ: 銀行代理業者の使用に係る電子計算機に備えられた顧客ファイルに記録された記載事項を
  電気通信回線を通じて顧客の閲覧に供する方法。 -/
  | «第一号ハ»
  /-- 第一号ニ: 閲覧ファイル（銀行代理業者の使用に係る電子計算機に備えられたファイルであつて、
  同時に複数の顧客の閲覧に供するため記載事項を記録させるもの）に記録された記載事項を
  電気通信回線を通じて顧客の閲覧に供する方法。 -/
  | «第一号ニ»
  /-- 第二号: 電磁的記録媒体をもつて調製するファイルに記載事項を記録したものを交付する方法。 -/
  | «第二号»
  deriving Repr, DecidableEq
attribute [provision "34_53_10/1/1/1", term "銀行代理業者（当該銀行代理業者との契約によりファイルを自己の管理する電子計算機に備え置き、これを書面に記載すべき事項（以下この条において「記載事項」という。）を提供する相手方（以下この条において「顧客」という。）又は当該銀行代理業者の用に供する者を含む。以下この条において同じ。）の使用に係る電子計算機と顧客等（顧客又は顧客との契約により顧客ファイル（専ら顧客の用に供せられるファイルをいう。以下この条において同じ。）を自己の管理する電子計算機に備え置く者をいう。以下この条において同じ。）の使用に係る電子計算機とを接続する電気通信回線を通じて記載事項を送信し、顧客等の使用に係る電子計算機に備えられた顧客ファイルに記録する方法" en "method of transmitting the stated matters via a telecommunications line and recording them in the customer file on the customer etc.'s computer"] «銀行法施行規則».«提供の方法».«第一号イ»
attribute [provision "34_53_10/1/1/2", term "銀行代理業者の使用に係る電子計算機に備えられたファイルに記録された記載事項を電気通信回線を通じて顧客の閲覧に供し、顧客等の使用に係る電子計算機に備えられた当該顧客の顧客ファイルに当該記載事項を記録する方法" en "method of making the stated matters available for viewing and recording them in the customer's customer file"] «銀行法施行規則».«提供の方法».«第一号ロ»
attribute [provision "34_53_10/1/1/3", term "銀行代理業者の使用に係る電子計算機に備えられた顧客ファイルに記録された記載事項を電気通信回線を通じて顧客の閲覧に供する方法" en "method of making the stated matters in the customer file on the bank agent's computer available for viewing"] «銀行法施行規則».«提供の方法».«第一号ハ»
attribute [provision "34_53_10/1/1/4", term "閲覧ファイル（銀行代理業者の使用に係る電子計算機に備えられたファイルであつて、同時に複数の顧客の閲覧に供するため記載事項を記録させるファイルをいう。以下この条において同じ。）に記録された記載事項を電気通信回線を通じて顧客の閲覧に供する方法" en "method of making the stated matters in the viewing file available for viewing"] «銀行法施行規則».«提供の方法».«第一号ニ»
attribute [provision "34_53_10/1/2", term "電磁的記録媒体をもつて調製するファイルに記載事項を記録したものを交付する方法" en "method of delivering a file prepared with an electronic or magnetic recording medium recording the stated matters"] «銀行法施行規則».«提供の方法».«第二号»

/-- 第二項第三号: 消去し又は改変された記録がイ又はロに掲げる事項のいずれであるか。 -/
@[provision "34_53_10/2/3", term "次に掲げる事項" en "which of the following matters"]
inductive «ファイルの別» where
  /-- イ: 顧客ファイルに記録された記載事項。 -/
  | «顧客ファイル»
  /-- ロ: 閲覧ファイルに記録された記載事項。 -/
  | «閲覧ファイル»
  deriving Repr, DecidableEq
attribute [provision "34_53_10/2/3/1", term "顧客ファイルに記録された記載事項" en "the stated matters recorded in the customer file"] «銀行法施行規則».«ファイルの別».«顧客ファイル»
attribute [provision "34_53_10/2/3/2", term "閲覧ファイルに記録された記載事項" en "the stated matters recorded in the viewing file"] «銀行法施行規則».«ファイルの別».«閲覧ファイル»

/-- 第二項第三号: 記録に対してされた行為の別。 -/
@[provision "34_53_10/2/3", term "消去し又は改変する" en "erase or alter"]
inductive «消去又は改変の別» where
  /-- 消去。 -/
  | «消去»
  /-- 改変。 -/
  | «改変»
  deriving Repr, DecidableEq
attribute [provision "34_53_10/2/3", term "消去し" en "erase"] «銀行法施行規則».«消去又は改変の別».«消去»
attribute [provision "34_53_10/2/3", term "改変" en "alter"] «銀行法施行規則».«消去又は改変の別».«改変»

/-- 第二項第三号ただし書: 顧客の承諾の方式（書面、銀行代理業者のファイルに記録する方法又は第一項第二号に掲げる方法に
限られる。承諾を得たかは方式ごとに問う。）。 -/
@[provision "34_53_10/2/3", term "顧客の承諾" en "customer's consent (its form)"]
inductive «承諾の方式» where
  /-- 書面による承諾。 -/
  | «書面»
  /-- 銀行代理業者の使用に係る電子計算機に備えられたファイルに記録する方法による承諾。 -/
  | «銀行代理業者のファイルに記録する方法»
  /-- 第一項第二号に掲げる方法による承諾。 -/
  | «第一項第二号に掲げる方法»
  deriving Repr, DecidableEq
attribute [provision "34_53_10/2/3", term "書面" context "書面、銀行代理業者" en "in writing"] «銀行法施行規則».«承諾の方式».«書面»
attribute [provision "34_53_10/2/3", term "銀行代理業者の使用に係る電子計算機に備えられたファイルに記録する方法" en "by recording in a file on the bank agent's computer"] «銀行法施行規則».«承諾の方式».«銀行代理業者のファイルに記録する方法»
attribute [provision "34_53_10/2/3", term "同項第二号に掲げる方法" context "同項第二号に掲げる方法による承諾" en "by the method in item (ii) of that paragraph"] «銀行法施行規則».«承諾の方式».«第一項第二号に掲げる方法»

/-- 第一項第一号イ: 銀行代理業者が記載事項（書面に記載すべき事項）を顧客に提供する一の提供。 -/
@[provision "34_53_10/1/1/1", term "これを書面に記載すべき事項（以下この条において「記載事項」という。）を提供する" en "provision of the matters to be stated in a document", entity]
structure «記載事項の提供» where
  deriving Repr, DecidableEq

/-- 第二項第三号: イ又はロに掲げる事項が消去され又は改変された一の出来事。 -/
@[provision "34_53_10/2/3", term "次に掲げる事項を消去し又は改変する" en "erasure or alteration of the following matters", entity]
structure «記録の消去又は改変» where
  deriving Repr, DecidableEq

/-- 第二項第三号: 当該記載事項に係る一の苦情の申出。 -/
@[provision "34_53_10/2/3", term "苦情の申出" en "complaint", entity]
structure «苦情の申出» where
  deriving Repr, DecidableEq

/-- 本条の判断に必要な、記載事項の提供、その方法と運用、記録の消去又は改変及び苦情の申出に
関する事実。 -/
@[provision "34_53_10", situation]
structure «記載事項の提供の事実» extends «銀行法».«銀行代理業の事実» where
  /-- 第一項第一号イ: 記載事項を顧客に提供する者（銀行代理業者であるかは銀行法第二条第十五項による。）。 -/
  «記載事項を提供する者» : Ref «記載事項の提供» → Ref «民法».«人»
  /-- 第一項: 提供の方法。 -/
  «方法» : Ref «記載事項の提供» → «提供の方法»
  /-- 第三項: 使用する電子計算機の構成が、銀行代理業者の使用に係る電子計算機と、顧客ファイルを備えた
  顧客等又は銀行代理業者の使用に係る電子計算機とを電気通信回線で接続したものであるか。 -/
  «電気通信回線で接続している» : Ref «記載事項の提供» → Bool
  /-- 第二項第一号: 顧客が顧客ファイル又は閲覧ファイルへの記録を出力することにより書面を作成できるか。 -/
  «出力により書面を作成できる» : Ref «記載事項の提供» → Bool
  /-- 第二項第二号: 記載事項を顧客ファイル又は閲覧ファイルに記録する旨又は記録した旨を顧客に対し
  通知するものであるか。 -/
  «記録する旨又は記録した旨を通知する» : Ref «記載事項の提供» → Bool
  /-- 第二項第二号ただし書: 顧客が当該記載事項を閲覧していたことを確認したか。 -/
  «顧客が閲覧していたことを確認した» : Ref «記載事項の提供» → Bool
  /-- 第二項第三号: 記載事項に掲げられた取引を最後に行つた日。 -/
  «取引を最後に行つた日» : Ref «記載事項の提供» → Date
  /-- 第二項第三号括弧書: 当該記載事項に係る苦情の申出（すべてを挙げる。）。 -/
  «当該記載事項に係る苦情の申出» : Ref «記載事項の提供» → List (Ref «苦情の申出»)
  /-- 第二項第三号括弧書: 苦情の申出があつた日。 -/
  «苦情の申出があつた日» : Ref «苦情の申出» → Date
  /-- 第二項第三号括弧書: 当該苦情が解決した日（解決していなければない。）。 -/
  «当該苦情が解決した日» : Ref «苦情の申出» → Option Date
  /-- 第二項第三号: 記載事項の記録に対してされた消去又は改変（すべてを挙げる。）。 -/
  «記録に対してされた消去又は改変» : Ref «記載事項の提供» → List (Ref «記録の消去又は改変»)
  /-- 第二項第三号: 消去又は改変がされた日。 -/
  «消去又は改変がされた日» : Ref «記録の消去又は改変» → Date
  /-- 第二項第三号: 消去されたか改変されたか。 -/
  «消去されたか改変されたか» : Ref «記録の消去又は改変» → «消去又は改変の別»
  /-- 第二項第三号: 消去又は改変がされたのがイ又はロに掲げる事項のいずれであるか。 -/
  «消去又は改変がされた記録のあるファイル» : Ref «記録の消去又は改変» → «ファイルの別»
  /-- 第二項第三号ただし書: 閲覧に供している記載事項を書面により交付したか。 -/
  «閲覧に供している記載事項を書面により交付した» : Ref «記載事項の提供» → Bool
  /-- 第二項第三号ただし書: その方式による顧客の承諾を得たか。 -/
  «顧客の承諾» : Ref «記載事項の提供» → «承諾の方式» → Bool
  /-- 第二項第三号ただし書: 承諾を得て当該記載事項を提供した方法。 -/
  «承諾を得て提供した方法» : Ref «記載事項の提供» → List «提供の方法»
  /-- 第二項第三号ただし書: 顧客による当該記載事項に係る消去の指図があるか。 -/
  «顧客による消去の指図がある» : Ref «記載事項の提供» → Bool
  /-- 第二項第四号イ: 顧客が閲覧ファイルを閲覧するために必要な情報を顧客ファイルに記録するものであるか。 -/
  «閲覧に必要な情報を顧客ファイルに記録する» : Ref «記載事項の提供» → Bool
  /-- 第二項第四号ロ: その日（前号に規定する期間を経過する日。規定が計算して渡す。）までの間、顧客ファイルと
  閲覧ファイルとを電気通信回線を通じて接続可能な状態を維持させたか。 -/
  «接続可能な状態を維持させた» : Ref «記載事項の提供» → («期間を経過する日» : Date) → Bool
  /-- 第二項第四号ロただし書: 閲覧の提供を受けた顧客が、接続可能な状態を維持させることについて不要である旨
  通知したか。 -/
  «顧客が接続の維持は不要である旨通知した» : Ref «記載事項の提供» → Bool
attribute [provision "34_53_10/1/1/1", term "これを書面に記載すべき事項（以下この条において「記載事項」という。）を提供する" en "provider of the stated matters"] «銀行法施行規則».«記載事項の提供の事実».«記載事項を提供する者»
attribute [provision "34_53_10/1", term "電磁的方法" en "electronic or magnetic means used"] «銀行法施行規則».«記載事項の提供の事実».«方法»
attribute [provision "34_53_10/3", term "銀行代理業者の使用に係る電子計算機と、顧客ファイルを備えた顧客等又は銀行代理業者の使用に係る電子計算機とを電気通信回線で接続した" en "connects the bank agent's computer with the computer of the customer etc. having the customer file or of the bank agent via a telecommunications line"] «銀行法施行規則».«記載事項の提供の事実».«電気通信回線で接続している»
attribute [provision "34_53_10/2/1", term "顧客が顧客ファイル又は閲覧ファイルへの記録を出力することにより書面を作成できる" en "allows the customer to create a document by outputting the records in the customer file or viewing file"] «銀行法施行規則».«記載事項の提供の事実».«出力により書面を作成できる»
attribute [provision "34_53_10/2/2", term "記載事項を顧客ファイル又は閲覧ファイルに記録する旨又は記録した旨を顧客に対し通知する" en "notifies the customer that the matters will be or have been recorded in the customer file or viewing file"] «銀行法施行規則».«記載事項の提供の事実».«記録する旨又は記録した旨を通知する»
attribute [provision "34_53_10/2/2", term "顧客が当該記載事項を閲覧していたことを確認した" en "has confirmed that the customer had viewed the matters"] «銀行法施行規則».«記載事項の提供の事実».«顧客が閲覧していたことを確認した»
attribute [provision "34_53_10/2/3", term "記載事項に掲げられた取引を最後に行つた日" en "date of the last transaction listed in the matters"] «銀行法施行規則».«記載事項の提供の事実».«取引を最後に行つた日»
attribute [provision "34_53_10/2/3", term "当該記載事項に係る苦情の申出" en "complaints concerning the matters"] «銀行法施行規則».«記載事項の提供の事実».«当該記載事項に係る苦情の申出»
attribute [provision "34_53_10/2/3", term "当該記載事項に係る苦情の申出があつた" en "date the complaint concerning the matters was filed"] «銀行法施行規則».«記載事項の提供の事実».«苦情の申出があつた日»
attribute [provision "34_53_10/2/3", term "当該苦情が解決した日" en "date the complaint was resolved"] «銀行法施行規則».«記載事項の提供の事実».«当該苦情が解決した日»
attribute [provision "34_53_10/2/3", term "次に掲げる事項を消去し又は改変することができない" en "erasures or alterations of the following matters (which must not be possible)"] «銀行法施行規則».«記載事項の提供の事実».«記録に対してされた消去又は改変»
attribute [provision "34_53_10/2/3", term "次に掲げる事項を消去し又は改変する" en "date of the erasure or alteration"] «銀行法施行規則».«記載事項の提供の事実».«消去又は改変がされた日»
attribute [provision "34_53_10/2/3", term "消去し又は改変する" en "whether erased or altered"] «銀行法施行規則».«記載事項の提供の事実».«消去されたか改変されたか»
attribute [provision "34_53_10/2/3", term "次に掲げる事項" en "which of the following matters was erased or altered"] «銀行法施行規則».«記載事項の提供の事実».«消去又は改変がされた記録のあるファイル»
attribute [provision "34_53_10/2/3", term "閲覧に供している記載事項を書面により交付する" en "has delivered in writing the matters made available for viewing"] «銀行法施行規則».«記載事項の提供の事実».«閲覧に供している記載事項を書面により交付した»
attribute [provision "34_53_10/2/3", term "顧客の承諾" en "customer's consent"] «銀行法施行規則».«記載事項の提供の事実».«顧客の承諾»
attribute [provision "34_53_10/2/3", term "同項第一号イ若しくはロ若しくは同項第二号に掲げる方法により提供する" en "methods by which the matters are provided under item (i)(a) or (b) or item (ii) of that paragraph"] «銀行法施行規則».«記載事項の提供の事実».«承諾を得て提供した方法»
attribute [provision "34_53_10/2/3", term "顧客による当該記載事項に係る消去の指図がある" en "has an instruction from the customer to erase the matters"] «銀行法施行規則».«記載事項の提供の事実».«顧客による消去の指図がある»
attribute [provision "34_53_10/2/4/1", term "顧客が閲覧ファイルを閲覧するために必要な情報を顧客ファイルに記録する" en "records in the customer file the information the customer needs to view the viewing file"] «銀行法施行規則».«記載事項の提供の事実».«閲覧に必要な情報を顧客ファイルに記録する»
attribute [provision "34_53_10/2/4/2", term "前号に規定する期間を経過するまでの間において、イの規定により顧客が閲覧ファイルを閲覧するために必要な情報を記録した顧客ファイルと当該閲覧ファイルとを電気通信回線を通じて接続可能な状態を維持させ" en "kept the customer file and the viewing file connectable via a telecommunications line until the period in the preceding item ended"] «銀行法施行規則».«記載事項の提供の事実».«接続可能な状態を維持させた»
attribute [provision "34_53_10/2/4/2", term "閲覧の提供を受けた顧客が接続可能な状態を維持させることについて不要である旨通知した" en "has been notified by the customer receiving the viewing that maintaining the connectable state is unnecessary"] «銀行法施行規則».«記載事項の提供の事実».«顧客が接続の維持は不要である旨通知した»

/-! ### 第三項 電子情報処理組織 -/

/-- 第三項: 第一項第一号の「電子情報処理組織」とは、銀行代理業者の使用に係る電子計算機と、
顧客ファイルを備えた顧客等又は銀行代理業者の使用に係る電子計算機とを電気通信回線で接続した
電子情報処理組織をいう。 -/
@[provision "34_53_10/3", term "第一項第一号の「電子情報処理組織」とは、銀行代理業者の使用に係る電子計算機と、顧客ファイルを備えた顧客等又は銀行代理業者の使用に係る電子計算機とを電気通信回線で接続した電子情報処理組織をいう" en "the electronic data processing system in paragraph (1)(i) means one connecting the bank agent's computer with the computer of the customer etc. having the customer file or of the bank agent via a telecommunications line"]
def «第三十四条の五十三の十第三項_電子情報処理組織を使用する» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  w.«電気通信回線で接続している» «提供» = true

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第三項_電子情報処理組織を使用する» w x) := by
  unfold «第三十四条の五十三の十第三項_電子情報処理組織を使用する»; infer_instance

/-! ### 第一項 電磁的方法 -/

/-- 第一項第一号: 電子情報処理組織を使用する方法のうち、イからニまでに掲げるものにより提供する。 -/
@[provision "34_53_10/1/1", term "電子情報処理組織を使用する方法のうち次に掲げるもの" en "those methods using an electronic data processing system listed below"]
def «第三十四条の五十三の十第一項第一号の方法» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  «第三十四条の五十三の十第三項_電子情報処理組織を使用する» w «提供» ∧
  ((w.«方法» «提供» = .«第一号イ» .«顧客» ∨ w.«方法» «提供» = .«第一号イ» .«顧客との契約により備え置く者») ∨
    w.«方法» «提供» = .«第一号ロ» ∨
    w.«方法» «提供» = .«第一号ハ» ∨
    w.«方法» «提供» = .«第一号ニ»)

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第一項第一号の方法» w x) := by
  unfold «第三十四条の五十三の十第一項第一号の方法»; infer_instance

/-- 第一項: 前二条の「電磁的方法」とは、次に掲げる方法をいう（その提供が電磁的方法による。）。 -/
@[provision "34_53_10/1", term "前二条の「電磁的方法」とは、次に掲げる方法をいう" en "\"electronic or magnetic means\" in the preceding two articles means the following methods"]
def «電磁的方法» (w : «記載事項の提供の事実») («提供» : Ref «記載事項の提供») : Prop :=
  «第三十四条の五十三の十第一項第一号の方法» w «提供» ∨
  w.«方法» «提供» = .«第二号»

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») : Decidable («電磁的方法» w x) := by
  unfold «電磁的方法»; infer_instance

/-! ### 第二項 基準 -/

/-- 第二項第一号: 顧客が顧客ファイル又は閲覧ファイルへの記録を出力することにより書面を作成
できるものであること。 -/
@[provision "34_53_10/2/1", term "顧客が顧客ファイル又は閲覧ファイルへの記録を出力することにより書面を作成できるものであること" en "allows the customer to create a document by outputting the records in the customer file or viewing file"]
def «第三十四条の五十三の十第二項第一号の基準» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  w.«出力により書面を作成できる» «提供» = true

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第二項第一号の基準» w x) := by
  unfold «第三十四条の五十三の十第二項第一号の基準»; infer_instance

/-- 第二項第二号: 前項第一号イ、ハ又はニに掲げる方法（顧客の使用に係る電子計算機に備えられた
顧客ファイルに記載事項を記録する方法を除く。）である。 -/
@[provision "34_53_10/2/2", term "前項第一号イ、ハ又はニに掲げる方法（顧客の使用に係る電子計算機に備えられた顧客ファイルに記載事項を記録する方法を除く。）" en "the methods in paragraph (1)(i)(a), (c) or (d) (excluding recording in the customer file on the customer's computer)"]
def «第三十四条の五十三の十第二項第二号_通知を要する方法» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  w.«方法» «提供» = .«第一号イ» .«顧客との契約により備え置く者» ∨
  w.«方法» «提供» = .«第一号ハ» ∨
  w.«方法» «提供» = .«第一号ニ»

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第二項第二号_通知を要する方法» w x) := by
  unfold «第三十四条の五十三の十第二項第二号_通知を要する方法»; infer_instance

/-- 第二項第二号: 前項第一号イ、ハ又はニに掲げる方法（顧客の使用に係る電子計算機に備えられた
顧客ファイルに記載事項を記録する方法を除く。）にあつては、記載事項を顧客ファイル又は閲覧ファイルに
記録する旨又は記録した旨を顧客に対し通知するものであること。ただし、顧客が当該記載事項を
閲覧していたことを確認したときは、この限りでない。 -/
@[provision "34_53_10/2/2", term "前項第一号イ、ハ又はニに掲げる方法（顧客の使用に係る電子計算機に備えられた顧客ファイルに記載事項を記録する方法を除く。）にあつては、記載事項を顧客ファイル又は閲覧ファイルに記録する旨又は記録した旨を顧客に対し通知するものであること。ただし、顧客が当該記載事項を閲覧していたことを確認したときは、この限りでない" en "for those methods, notifies the customer that the stated matters will be or have been recorded, unless it is confirmed the customer had viewed them"]
def «第三十四条の五十三の十第二項第二号の基準» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  «第三十四条の五十三の十第二項第二号_通知を要する方法» w «提供» →
    w.«顧客が閲覧していたことを確認した» «提供» = true ∨
    w.«記録する旨又は記録した旨を通知する» «提供» = true

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第二項第二号の基準» w x) := by
  unfold «第三十四条の五十三の十第二項第二号の基準»; infer_instance

/-- 第二項第三号: 記載事項に掲げられた取引を最後に行つた日以後五年間の末日（初日を算入する。）。 -/
@[provision "34_53_10/2/3", term "当該期間が終了する日" en "the day the period ends"]
def «五年間の末日» (w : «記載事項の提供の事実») («提供» : Ref «記載事項の提供») : Date :=
  Period.endFrom (w.«取引を最後に行つた日» «提供») (.years 5)


/-- 第二項第三号: 日 d が、記載事項に掲げられた取引を最後に行つた日以後五年間（当該期間が
終了する日までの間に当該記載事項に係る苦情の申出があつたときは、当該期間が終了する日又は
当該苦情が解決した日のいずれか遅い日までの間）にある（苦情が解決していなければ、なおその間である。）。 -/
@[provision "34_53_10/2/3", term "記載事項に掲げられた取引を最後に行つた日以後五年間（当該期間が終了する日までの間に当該記載事項に係る苦情の申出があつたときは、当該期間が終了する日又は当該苦情が解決した日のいずれか遅い日までの間）" en "five years from the date of the last transaction listed in the stated matters (extended to the later of the end of that period or the resolution of a complaint made before it ends)"]
def «第三十四条の五十三の十第二項第三号_消去改変禁止期間内» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») (d : Date) : Prop :=
  w.«取引を最後に行つた日» «提供» ≤ d ∧
  (d ≤ «五年間の末日» w «提供» ∨
    ∃ c ∈ w.«当該記載事項に係る苦情の申出» «提供»,
      w.«苦情の申出があつた日» c ≤ «五年間の末日» w «提供» ∧
      ∀ v ∈ (w.«当該苦情が解決した日» c).toList, d ≤ v)

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») (d : Date) :
    Decidable («第三十四条の五十三の十第二項第三号_消去改変禁止期間内» w x d) := by
  unfold «第三十四条の五十三の十第二項第三号_消去改変禁止期間内»; infer_instance

/-- 第二項第三号括弧書: 前号に規定する期間が終了する日。五年間の末日、又は当該期間が終了する日までの間に当該記載事項に
係る苦情の申出があつたときは、当該期間が終了する日又は当該苦情が解決した日のいずれか遅い日（解決していない苦情は
期間をなお継続させるので、その終期は知れない。知れている終期のうち最も遅い日を返す。）。 -/
@[provision "34_53_10/2/3", term "当該期間が終了する日又は当該苦情が解決した日のいずれか遅い日" en "the later of the day the period ends or the day the complaint was resolved"]
def «第三十四条の五十三の十第二項第三号の期間が終了する日» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Date :=
  (w.«当該記載事項に係る苦情の申出» «提供»).foldl
    (fun e c =>
      if w.«苦情の申出があつた日» c ≤ «五年間の末日» w «提供» then
        match w.«当該苦情が解決した日» c with
        | some v => if e ≤ v then v else e
        | none => e
      else e)
    («五年間の末日» w «提供»)

/-- 第二項第三号イ: 前項第一号ハに掲げる方法については、顧客ファイルに記録された記載事項（消去又は改変が
これに対してされた。）。 -/
@[provision "34_53_10/2/3/1", term "前項第一号ハに掲げる方法については、顧客ファイルに記録された記載事項" en "for the method in (1)(i)(c), the stated matters recorded in the customer file"]
def «第三十四条の五十三の十第二項第三号イの記録» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») (e : Ref «記録の消去又は改変») : Prop :=
  w.«方法» «提供» = .«第一号ハ» ∧
  w.«消去又は改変がされた記録のあるファイル» e = .«顧客ファイル»

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») (e : Ref «記録の消去又は改変») :
    Decidable («第三十四条の五十三の十第二項第三号イの記録» w x e) := by
  unfold «第三十四条の五十三の十第二項第三号イの記録»; infer_instance

/-- 第二項第三号ロ: 前項第一号ニに掲げる方法については、閲覧ファイルに記録された記載事項（消去又は改変が
これに対してされた。）。 -/
@[provision "34_53_10/2/3/2", term "前項第一号ニに掲げる方法については、閲覧ファイルに記録された記載事項" en "for the method in (1)(i)(d), the stated matters recorded in the viewing file"]
def «第三十四条の五十三の十第二項第三号ロの記録» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») (e : Ref «記録の消去又は改変») : Prop :=
  w.«方法» «提供» = .«第一号ニ» ∧
  w.«消去又は改変がされた記録のあるファイル» e = .«閲覧ファイル»

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») (e : Ref «記録の消去又は改変») :
    Decidable («第三十四条の五十三の十第二項第三号ロの記録» w x e) := by
  unfold «第三十四条の五十三の十第二項第三号ロの記録»; infer_instance

/-- 第二項第三号ただし書: 顧客の承諾（書面、銀行代理業者の使用に係る電子計算機に備えられた
ファイルに記録する方法又は同項第二号に掲げる方法による承諾に限る。）を得て同項第一号イ若しくは
ロ若しくは同項第二号に掲げる方法により提供する場合である。 -/
@[provision "34_53_10/2/3", term "顧客の承諾（書面、銀行代理業者の使用に係る電子計算機に備えられたファイルに記録する方法又は同項第二号に掲げる方法による承諾に限る。）を得て同項第一号イ若しくはロ若しくは同項第二号に掲げる方法により提供する場合" en "where provided by the method in (1)(i)(a) or (b) or (1)(ii) with the customer's consent (limited to consent in writing, by recording in the bank agent's file or by the method in (1)(ii))"]
def «第三十四条の五十三の十第二項第三号_承諾を得て他の方法により提供する場合» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  (∃ m ∈ ([.«書面», .«銀行代理業者のファイルに記録する方法», .«第一項第二号に掲げる方法»] : List «承諾の方式»),
    w.«顧客の承諾» «提供» m = true) ∧
  ∃ m ∈ w.«承諾を得て提供した方法» «提供»,
    (m = .«第一号イ» .«顧客» ∨ m = .«第一号イ» .«顧客との契約により備え置く者») ∨ m = .«第一号ロ» ∨
    m = .«第二号»

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第二項第三号_承諾を得て他の方法により提供する場合» w x) := by
  unfold «第三十四条の五十三の十第二項第三号_承諾を得て他の方法により提供する場合»; infer_instance

/-- 第二項第三号ただし書: 閲覧に供している記載事項を書面により交付する場合、承諾を得て他の
方法により提供する場合又は顧客による当該記載事項に係る消去の指図がある場合は、当該記載事項を
消去することができる。 -/
@[provision "34_53_10/2/3", term "閲覧に供している記載事項を書面により交付する場合、顧客の承諾（書面、銀行代理業者の使用に係る電子計算機に備えられたファイルに記録する方法又は同項第二号に掲げる方法による承諾に限る。）を得て同項第一号イ若しくはロ若しくは同項第二号に掲げる方法により提供する場合又は顧客による当該記載事項に係る消去の指図がある場合は、当該記載事項を消去することができる" en "the stated matters may be erased where delivered in writing, provided by another method with consent, or the customer instructs erasure"]
def «第三十四条の五十三の十第二項第三号_消去することができる場合» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  w.«閲覧に供している記載事項を書面により交付した» «提供» = true ∨
  «第三十四条の五十三の十第二項第三号_承諾を得て他の方法により提供する場合» w «提供» ∨
  w.«顧客による消去の指図がある» «提供» = true

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第二項第三号_消去することができる場合» w x) := by
  unfold «第三十四条の五十三の十第二項第三号_消去することができる場合»; infer_instance

/-- 第二項第三号: 前項第一号ハ又はニに掲げる方法にあつては、前号に規定する期間、イ又はロに
掲げる事項を消去し又は改変することができないものであること。ただし書の場合は、消去する
ことができる（改変はできない。）。 -/
@[provision "34_53_10/2/3", term "前項第一号ハ又はニに掲げる方法にあつては、記載事項に掲げられた取引を最後に行つた日以後五年間（当該期間が終了する日までの間に当該記載事項に係る苦情の申出があつたときは、当該期間が終了する日又は当該苦情が解決した日のいずれか遅い日までの間）次に掲げる事項を消去し又は改変することができないものであること。ただし、閲覧に供している記載事項を書面により交付する場合、顧客の承諾（書面、銀行代理業者の使用に係る電子計算機に備えられたファイルに記録する方法又は同項第二号に掲げる方法による承諾に限る。）を得て同項第一号イ若しくはロ若しくは同項第二号に掲げる方法により提供する場合又は顧客による当該記載事項に係る消去の指図がある場合は、当該記載事項を消去することができる" en "for the methods in (1)(i)(c) or (d), the following matters cannot be erased or altered during the period, except that they may be erased in the proviso cases"]
def «第三十四条の五十三の十第二項第三号の基準» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  (w.«方法» «提供» = .«第一号ハ» ∨
      w.«方法» «提供» = .«第一号ニ») →
    ∀ e ∈ w.«記録に対してされた消去又は改変» «提供»,
      («第三十四条の五十三の十第二項第三号イの記録» w «提供» e ∨
          «第三十四条の五十三の十第二項第三号ロの記録» w «提供» e) ∧
        «第三十四条の五十三の十第二項第三号_消去改変禁止期間内» w «提供» (w.«消去又は改変がされた日» e) →
        w.«消去されたか改変されたか» e = .«消去» ∧
          «第三十四条の五十三の十第二項第三号_消去することができる場合» w «提供»

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第二項第三号の基準» w x) := by
  unfold «第三十四条の五十三の十第二項第三号の基準»; infer_instance

/-- 第二項第四号イ: 顧客が閲覧ファイルを閲覧するために必要な情報を顧客ファイルに記録するもので
あること。 -/
@[provision "34_53_10/2/4/1", term "顧客が閲覧ファイルを閲覧するために必要な情報を顧客ファイルに記録するものであること" en "records in the customer file the information the customer needs to view the viewing file"]
def «第三十四条の五十三の十第二項第四号イの基準» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  w.«閲覧に必要な情報を顧客ファイルに記録する» «提供» = true

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第二項第四号イの基準» w x) := by
  unfold «第三十四条の五十三の十第二項第四号イの基準»; infer_instance

/-- 第二項第四号ロ: 前号に規定する期間を経過するまでの間において、イの規定により顧客が閲覧
ファイルを閲覧するために必要な情報を記録した顧客ファイルと当該閲覧ファイルとを電気通信回線を
通じて接続可能な状態を維持させること。ただし、閲覧の提供を受けた顧客が接続可能な状態を
維持させることについて不要である旨通知した場合は、この限りでない。 -/
@[provision "34_53_10/2/4/2", term "前号に規定する期間を経過するまでの間において、イの規定により顧客が閲覧ファイルを閲覧するために必要な情報を記録した顧客ファイルと当該閲覧ファイルとを電気通信回線を通じて接続可能な状態を維持させること。ただし、閲覧の提供を受けた顧客が接続可能な状態を維持させることについて不要である旨通知した場合は、この限りでない" en "keeps the customer file and the viewing file connectable via a telecommunications line until the period ends, unless the customer notified that this is unnecessary"]
def «第三十四条の五十三の十第二項第四号ロの基準» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  w.«顧客が接続の維持は不要である旨通知した» «提供» = false →
    w.«接続可能な状態を維持させた» «提供» («第三十四条の五十三の十第二項第三号の期間が終了する日» w «提供») = true

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第二項第四号ロの基準» w x) := by
  unfold «第三十四条の五十三の十第二項第四号ロの基準»; infer_instance

/-- 第二項第四号: 前項第一号ニに掲げる方法にあつては、イ及びロの基準に適合するものであること。 -/
@[provision "34_53_10/2/4", term "前項第一号ニに掲げる方法にあつては、次に掲げる基準に適合するものであること" en "for the method in (1)(i)(d), conforms to the following standards"]
def «第三十四条の五十三の十第二項第四号の基準» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  w.«方法» «提供» = .«第一号ニ» →
    «第三十四条の五十三の十第二項第四号イの基準» w «提供» ∧
      «第三十四条の五十三の十第二項第四号ロの基準» w «提供»

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第二項第四号の基準» w x) := by
  unfold «第三十四条の五十三の十第二項第四号の基準»; infer_instance

/-- 第二項: 前項各号に掲げる方法が、次に掲げる基準（第一号から第四号まで）に適合する。 -/
@[provision "34_53_10/2", term "次に掲げる基準に適合する" en "conforms to the following standards"]
def «第三十四条の五十三の十第二項の基準に適合する» (w : «記載事項の提供の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  «第三十四条の五十三の十第二項第一号の基準» w «提供» ∧
  «第三十四条の五十三の十第二項第二号の基準» w «提供» ∧
  «第三十四条の五十三の十第二項第三号の基準» w «提供» ∧
  «第三十四条の五十三の十第二項第四号の基準» w «提供»

instance (w : «記載事項の提供の事実») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第二項の基準に適合する» w x) := by
  unfold «第三十四条の五十三の十第二項の基準に適合する»; infer_instance

/-- 第二項: 前項各号に掲げる方法は、次に掲げる基準に適合するものでなければならない。
電磁的方法により記載事項を提供する銀行代理業者が、その提供について継続して負う（特定の者に対して
負うものではない。）。 -/
@[provision "34_53_10/2", term "前項各号に掲げる方法は、次に掲げる基準に適合するものでなければならない" en "duty: the methods in the items of the preceding paragraph must conform to the following standards"]
def «第三十四条の五十三の十第二項の基準適合義務» (w : «記載事項の提供の事実»)
    («銀行代理業者» : Ref «民法».«人») («提供» : Ref «記載事項の提供») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «銀行代理業者» ∧
      w.«記載事項を提供する者» «提供» = «銀行代理業者» ∧ «電磁的方法» w «提供» then
    some { obligor := .person «銀行代理業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項: 基準適合義務が果たされている（用いる方法が各号の基準に適合する）。 -/
@[provision "34_53_10/2", term "次に掲げる基準に適合するものでなければならない" en "must conform to the following standards (met)"]
def «第三十四条の五十三の十第二項の基準適合義務を果たしている» (w : «記載事項の提供の事実»)
    («銀行代理業者» : Ref «民法».«人») («提供» : Ref «記載事項の提供») : Prop :=
  ∀ _d ∈ («第三十四条の五十三の十第二項の基準適合義務» w «銀行代理業者» «提供»).toList,
    «第三十四条の五十三の十第二項の基準に適合する» w «提供»

instance (w : «記載事項の提供の事実») (a : Ref «民法».«人») (x : Ref «記載事項の提供») :
    Decidable («第三十四条の五十三の十第二項の基準適合義務を果たしている» w a x) := by
  unfold «第三十四条の五十三の十第二項の基準適合義務を果たしている»; infer_instance

end «銀行法施行規則»
