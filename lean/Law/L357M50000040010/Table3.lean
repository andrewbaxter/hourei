import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_52

/-! # 銀行法施行規則 別表第三（第三十四条の六十一関係）

銀行代理業者の廃業等の届出について、届出事項ごとの記載事項及び添付書類を定める表。
別表第二・別表第四と同じ形で、行ごとの定義（記載事項の一覧・添付書類の一覧）をデータで符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 一の届出は実体（`«別表第三の届出»`）であり、届出事項、届出書に記載した事項、添付した書類はその届出の事実
  （`«別表第三の届出の事実»`）とする。
* 表は届出をした者を名指さない。規定は表の区分を判断する者（`Ref «民法».«人»`。この表を用いる第三十四条の六十一では
  廃業等をした銀行代理業者）を引数に取る。届出書を誰が提出したかは同条（`«第三十四条の六十一_提出した届出書»`）が問う。
* 表の見出し（届出事項 ｜ 記載事項 ｜ 添付書類）は、届出事項が表のいずれかの行に当たり、その行の記載事項がすべて
  記載され、添付書類がすべて添付されていること（`«別表第三に適合する»`）であり、各行はその行の定義（行全体の文言）
  である。行の定義は、その行の届出事項の文言が問う事柄（第五行は銀行代理業者である個人、第六行から第八行までは
  銀行代理業者である法人、第九行は預金等媒介業務の種別に係る登録等）に当たらなければ `none` を返す。
* 第二行の添付書類二（株主総会の議事録）は「法人であるときは」に限る。
* 第九行の金融サービスの提供及び利用環境の整備等に関する法律第十二条の登録・第十六条第一項の
  変更登録（預金等媒介業務の種別に係るもの）は未符号化であり、その登録等の別（法第五十二条の五十二の
  `«金融サービス仲介業の登録の別»`）を届出事項の値とし、それが預金等媒介業務の種別（変更登録にあつては、その追加）
  に係るものであるかは、同条第一項第六号の判断（`«第五十二条の五十二第一項第六号に該当することとなつた»`、
  届出をした者の事実）による（PLACEHOLDER）。
-/

open Horei

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 表の列 -/

/-- 届出事項（第一列）。 -/
@[provision "別表第三/1", term "届出事項" en "matters notified"]
inductive «別表第三の届出事項» where
  /-- 第二行: 銀行代理業を廃止したとき。 -/
  | «銀行代理業を廃止した»
  /-- 第三行: 会社分割（吸収分割）により銀行代理業の全部の承継をさせたとき。 -/
  | «吸収分割により銀行代理業の全部の承継をさせた»
  /-- 第四行: 銀行代理業の全部の譲渡をしたとき。 -/
  | «銀行代理業の全部の譲渡をした»
  /-- 第五行: 銀行代理業者である個人が死亡したとき。 -/
  | «銀行代理業者である個人が死亡した»
  /-- 第六行: 銀行代理業者である法人が合併により消滅したとき。 -/
  | «銀行代理業者である法人が合併により消滅した»
  /-- 第七行: 銀行代理業者である法人が破産手続開始の決定により解散したとき。 -/
  | «銀行代理業者である法人が破産手続開始の決定により解散した»
  /-- 第八行: 銀行代理業者である法人が合併及び破産手続開始の決定以外の理由により解散したとき。 -/
  | «銀行代理業者である法人がその他の理由により解散した»
  /-- 第九行: 金融サービスの提供及び利用環境の整備等に関する法律第十二条の登録又は同法第十六条第一項の
  変更登録を受けたとき。その登録等の別を伴う。 -/
  | «金融サービス仲介業の登録又は変更登録を受けた» («登録の別» : «銀行法».«金融サービス仲介業の登録の別»)
  deriving Repr, DecidableEq
attribute [provision "別表第三/2", term "銀行代理業を廃止した" en "has abolished bank agency business"] «銀行法施行規則».«別表第三の届出事項».«銀行代理業を廃止した»
attribute [provision "別表第三/3", term "会社分割（吸収分割）により銀行代理業の全部の承継をさせた" en "has had all of its bank agency business succeeded by company split (absorption-type split)"] «銀行法施行規則».«別表第三の届出事項».«吸収分割により銀行代理業の全部の承継をさせた»
attribute [provision "別表第三/4", term "銀行代理業の全部の譲渡をした" en "has transferred all of its bank agency business"] «銀行法施行規則».«別表第三の届出事項».«銀行代理業の全部の譲渡をした»
attribute [provision "別表第三/5", term "銀行代理業者である個人が死亡した" context "銀行代理業者である個人が死亡したとき" en "a bank agent who is an individual has died"] «銀行法施行規則».«別表第三の届出事項».«銀行代理業者である個人が死亡した»
attribute [provision "別表第三/6", term "銀行代理業者である法人が合併により消滅した" en "a bank agent that is a juridical person has ceased to exist by merger"] «銀行法施行規則».«別表第三の届出事項».«銀行代理業者である法人が合併により消滅した»
attribute [provision "別表第三/7", term "銀行代理業者である法人が破産手続開始の決定により解散した" en "a bank agent that is a juridical person has dissolved by an order commencing bankruptcy proceedings"] «銀行法施行規則».«別表第三の届出事項».«銀行代理業者である法人が破産手続開始の決定により解散した»
attribute [provision "別表第三/8", term "銀行代理業者である法人が合併及び破産手続開始の決定以外の理由により解散した" en "a bank agent that is a juridical person has dissolved for a reason other than merger or an order commencing bankruptcy proceedings"] «銀行法施行規則».«別表第三の届出事項».«銀行代理業者である法人がその他の理由により解散した»
attribute [provision "別表第三/9", term "金融サービスの提供及び利用環境の整備等に関する法律第十二条の登録（預金等媒介業務の種別に係るものに限る。）又は同法第十六条第一項の変更登録（預金等媒介業務の種別の追加に係るものに限る。）を受けた" en "has received registration under Article 12 of the Act on Provision and Improvement of the Environment for Use of Financial Services (limited to the deposit intermediation type) or change registration under Article 16(1) of that Act (limited to adding the deposit intermediation type)"] «銀行法施行規則».«別表第三の届出事項».«金融サービス仲介業の登録又は変更登録を受けた»

/-- 記載事項（第二列）に掲げる事項。 -/
@[provision "別表第三/1", term "記載事項" en "matters to be stated"]
inductive «別表第三の記載事項» where
  /-- 第二行: 廃業年月日。 -/
  | «廃業年月日»
  /-- 第三行: 承継先の商号。 -/
  | «承継先の商号»
  /-- 第三行: 吸収分割年月日。 -/
  | «吸収分割年月日»
  /-- 第四行: 譲渡先の商号又は名称。 -/
  | «譲渡先の商号又は名称»
  /-- 第四行: 譲渡年月日。 -/
  | «譲渡年月日»
  /-- 第五行: 死亡年月日。 -/
  | «死亡年月日»
  /-- 第六行: 合併の相手方の商号又は名称。 -/
  | «合併の相手方の商号又は名称»
  /-- 第六行: 合併年月日。 -/
  | «合併年月日»
  /-- 第六行: 合併の方法。 -/
  | «合併の方法»
  /-- 第七行: 破産手続開始の申立てを行つた年月日。 -/
  | «破産手続開始の申立てを行つた年月日»
  /-- 第七行: 破産手続開始の決定を受けた年月日。 -/
  | «破産手続開始の決定を受けた年月日»
  /-- 第八行: 解散年月日。 -/
  | «解散年月日»
  /-- 第九行: 登録又は変更登録を受けた年月日。 -/
  | «登録又は変更登録を受けた年月日»
  deriving Repr, DecidableEq
attribute [provision "別表第三/2", term "廃業年月日" en "date of closure of business"] «銀行法施行規則».«別表第三の記載事項».«廃業年月日»
attribute [provision "別表第三/3", term "承継先の商号" en "trade name of the successor"] «銀行法施行規則».«別表第三の記載事項».«承継先の商号»
attribute [provision "別表第三/3", term "吸収分割年月日" en "date of the absorption-type split"] «銀行法施行規則».«別表第三の記載事項».«吸収分割年月日»
attribute [provision "別表第三/4", term "譲渡先の商号又は名称" en "trade name or name of the transferee"] «銀行法施行規則».«別表第三の記載事項».«譲渡先の商号又は名称»
attribute [provision "別表第三/4", term "譲渡年月日" en "date of transfer"] «銀行法施行規則».«別表第三の記載事項».«譲渡年月日»
attribute [provision "別表第三/5", term "死亡年月日" en "date of death"] «銀行法施行規則».«別表第三の記載事項».«死亡年月日»
attribute [provision "別表第三/6", term "合併の相手方の商号又は名称" en "trade name or name of the other party to the merger"] «銀行法施行規則».«別表第三の記載事項».«合併の相手方の商号又は名称»
attribute [provision "別表第三/6", term "合併年月日" en "date of the merger"] «銀行法施行規則».«別表第三の記載事項».«合併年月日»
attribute [provision "別表第三/6", term "合併の方法" en "method of the merger"] «銀行法施行規則».«別表第三の記載事項».«合併の方法»
attribute [provision "別表第三/7", term "破産手続開始の申立てを行つた年月日" en "date of filing the petition for commencement of bankruptcy proceedings"] «銀行法施行規則».«別表第三の記載事項».«破産手続開始の申立てを行つた年月日»
attribute [provision "別表第三/7", term "破産手続開始の決定を受けた年月日" en "date of receiving the order commencing bankruptcy proceedings"] «銀行法施行規則».«別表第三の記載事項».«破産手続開始の決定を受けた年月日»
attribute [provision "別表第三/8", term "解散年月日" en "date of dissolution"] «銀行法施行規則».«別表第三の記載事項».«解散年月日»
attribute [provision "別表第三/9", term "登録又は変更登録を受けた年月日" en "date of receiving the registration or change registration"] «銀行法施行規則».«別表第三の記載事項».«登録又は変更登録を受けた年月日»

/-- 添付書類（第三列）に掲げる書類。 -/
@[provision "別表第三/1", term "添付書類" en "documents to be attached"]
inductive «別表第三の添付書類» where
  /-- 理由書。 -/
  | «理由書»
  /-- 第二行二: 銀行代理業を廃止することを決定した株主総会（これに準ずる機関を含む。）の議事録。 -/
  | «廃止を決定した株主総会の議事録»
  /-- 第二行三: 廃業までの日程を記載した書面（顧客情報管理の取扱い等を含む。）。 -/
  | «廃業までの日程を記載した書面»
  /-- 第二行四: 廃業後の措置を記載した書面（顧客情報管理の取扱い等を含む。）。 -/
  | «廃業後の措置を記載した書面»
  /-- 第三行二: 吸収分割契約の内容を記載した書面。 -/
  | «吸収分割契約の内容を記載した書面»
  /-- 第三行三: 吸収分割承継会社の登記事項証明書（これに準ずるものを含む。）。 -/
  | «吸収分割承継会社の登記事項証明書»
  /-- 第三行四: 銀行代理業の全部の承継をさせることを決定した株主総会又は取締役会（これらに準ずる
  機関を含む。）の議事録その他必要な手続があつたことを証する書面。 -/
  | «承継をさせることを決定した議事録その他手続を証する書面»
  /-- 第三行五: 会社分割の手続を記載した書面。 -/
  | «会社分割の手続を記載した書面»
  /-- 第四行二: 譲渡契約の内容を記載した書面。 -/
  | «譲渡契約の内容を記載した書面»
  /-- 第四行三・第六行三: 法人の登記事項証明書（これに準ずるものを含む。）。 -/
  | «法人の登記事項証明書»
  /-- 第四行四: 銀行代理業の全部の譲渡をすることを決定した株主総会又は取締役会の議事録その他必要な
  手続があつたことを証する書面。 -/
  | «譲渡をすることを決定した議事録その他手続を証する書面»
  /-- 第四行五: 事業譲渡の手続を記載した書面。 -/
  | «事業譲渡の手続を記載した書面»
  /-- 第五行一: 当該銀行代理業者である個人の除籍簿の謄本。 -/
  | «除籍簿の謄本»
  /-- 第五行二: 銀行代理業者である個人が死亡した後の措置を記載した書面（顧客情報管理の取扱い等を
  含む。）。 -/
  | «死亡した後の措置を記載した書面»
  /-- 第六行二: 合併契約の内容を記載した書面。 -/
  | «合併契約の内容を記載した書面»
  /-- 第六行四: 合併することを決定した株主総会又は取締役会の議事録その他必要な手続があつたことを
  証する書面。 -/
  | «合併することを決定した議事録その他手続を証する書面»
  /-- 第六行五: 合併の手続を記載した書面。 -/
  | «合併の手続を記載した書面»
  /-- 第七行一: 裁判所が破産管財人を選定したことを証する書面。 -/
  | «破産管財人を選定したことを証する書面»
  /-- 第七行二: 破産手続開始の決定後の措置を記載した書面（顧客情報管理の取扱い等を含む。）。 -/
  | «破産手続開始の決定後の措置を記載した書面»
  /-- 第八行二: 清算人に係る登記事項証明書（これに準ずるものを含む。）。 -/
  | «清算人に係る登記事項証明書»
  /-- 第八行三: 清算人による解散後の措置を記載した書面（顧客情報管理の取扱い等を含む。）。 -/
  | «清算人による解散後の措置を記載した書面»
  /-- 第九行二: 金融サービスの提供及び利用環境の整備等に関する法律第十四条第二項（同法第十六条第二項
  において準用する場合を含む。）の通知の写し。 -/
  | «登録の通知の写し»
  deriving Repr, DecidableEq
attribute [provision "別表第三/2", term "理由書" en "statement of reasons"] «銀行法施行規則».«別表第三の添付書類».«理由書»
attribute [provision "別表第三/2", term "銀行代理業を廃止することを決定した株主総会（これに準ずる機関を含む。）の議事録" en "minutes of the shareholders' meeting (including its equivalent organ) that decided to abolish bank agency business"] «銀行法施行規則».«別表第三の添付書類».«廃止を決定した株主総会の議事録»
attribute [provision "別表第三/2", term "廃業までの日程を記載した書面（顧客情報管理の取扱い等を含む。）" en "document stating the schedule until closure of business (including the handling of customer information management, etc.)"] «銀行法施行規則».«別表第三の添付書類».«廃業までの日程を記載した書面»
attribute [provision "別表第三/2", term "廃業後の措置を記載した書面（顧客情報管理の取扱い等を含む。）" en "document stating the measures after closure of business (including the handling of customer information management, etc.)"] «銀行法施行規則».«別表第三の添付書類».«廃業後の措置を記載した書面»
attribute [provision "別表第三/3", term "吸収分割契約の内容を記載した書面" en "document stating the content of the absorption-type split agreement"] «銀行法施行規則».«別表第三の添付書類».«吸収分割契約の内容を記載した書面»
attribute [provision "別表第三/3", term "吸収分割承継会社の登記事項証明書（これに準ずるものを含む。）" en "certificate of registered matters of the succeeding company in the absorption-type split (including its equivalent)"] «銀行法施行規則».«別表第三の添付書類».«吸収分割承継会社の登記事項証明書»
attribute [provision "別表第三/3", term "銀行代理業の全部の承継をさせることを決定した株主総会又は取締役会（これらに準ずる機関を含む。以下この表において同じ。）の議事録その他必要な手続があつたことを証する書面" en "minutes of the shareholders' meeting or board of directors (including their equivalent organs) that decided to have all of the bank agency business succeeded, or other document certifying that the necessary procedures were taken"] «銀行法施行規則».«別表第三の添付書類».«承継をさせることを決定した議事録その他手続を証する書面»
attribute [provision "別表第三/3", term "会社分割の手続を記載した書面" en "document stating the procedures of the company split"] «銀行法施行規則».«別表第三の添付書類».«会社分割の手続を記載した書面»
attribute [provision "別表第三/4", term "譲渡契約の内容を記載した書面" en "document stating the content of the transfer agreement"] «銀行法施行規則».«別表第三の添付書類».«譲渡契約の内容を記載した書面»
attribute [provision "別表第三/4", term "法人の登記事項証明書（これに準ずるものを含む。以下この表において同じ。）" en "certificate of registered matters of the juridical person (including its equivalent)"] «銀行法施行規則».«別表第三の添付書類».«法人の登記事項証明書»
attribute [provision "別表第三/4", term "銀行代理業の全部の譲渡をすることを決定した株主総会又は取締役会の議事録その他必要な手続があつたことを証する書面" en "minutes of the shareholders' meeting or board of directors that decided to transfer all of the bank agency business, or other document certifying that the necessary procedures were taken"] «銀行法施行規則».«別表第三の添付書類».«譲渡をすることを決定した議事録その他手続を証する書面»
attribute [provision "別表第三/4", term "事業譲渡の手続を記載した書面" en "document stating the procedures of the business transfer"] «銀行法施行規則».«別表第三の添付書類».«事業譲渡の手続を記載した書面»
attribute [provision "別表第三/5", term "当該銀行代理業者である個人の除籍簿の謄本" en "transcript of the removed family register of that bank agent who is an individual"] «銀行法施行規則».«別表第三の添付書類».«除籍簿の謄本»
attribute [provision "別表第三/5", term "銀行代理業者である個人が死亡した後の措置を記載した書面（顧客情報管理の取扱い等を含む。）" en "document stating the measures after the death of the bank agent who is an individual (including the handling of customer information management, etc.)"] «銀行法施行規則».«別表第三の添付書類».«死亡した後の措置を記載した書面»
attribute [provision "別表第三/6", term "合併契約の内容を記載した書面" en "document stating the content of the merger agreement"] «銀行法施行規則».«別表第三の添付書類».«合併契約の内容を記載した書面»
attribute [provision "別表第三/6", term "合併することを決定した株主総会又は取締役会の議事録その他必要な手続があつたことを証する書面" en "minutes of the shareholders' meeting or board of directors that decided to merge, or other document certifying that the necessary procedures were taken"] «銀行法施行規則».«別表第三の添付書類».«合併することを決定した議事録その他手続を証する書面»
attribute [provision "別表第三/6", term "合併の手続を記載した書面" en "document stating the procedures of the merger"] «銀行法施行規則».«別表第三の添付書類».«合併の手続を記載した書面»
attribute [provision "別表第三/7", term "裁判所が破産管財人を選定したことを証する書面" en "document certifying that the court has appointed a bankruptcy trustee"] «銀行法施行規則».«別表第三の添付書類».«破産管財人を選定したことを証する書面»
attribute [provision "別表第三/7", term "破産手続開始の決定後の措置を記載した書面（顧客情報管理の取扱い等を含む。）" en "document stating the measures after the order commencing bankruptcy proceedings (including the handling of customer information management, etc.)"] «銀行法施行規則».«別表第三の添付書類».«破産手続開始の決定後の措置を記載した書面»
attribute [provision "別表第三/8", term "清算人に係る登記事項証明書（これに準ずるものを含む。）" en "certificate of registered matters concerning the liquidator (including its equivalent)"] «銀行法施行規則».«別表第三の添付書類».«清算人に係る登記事項証明書»
attribute [provision "別表第三/8", term "清算人による解散後の措置を記載した書面（顧客情報管理の取扱い等を含む。）" en "document stating the measures by the liquidator after dissolution (including the handling of customer information management, etc.)"] «銀行法施行規則».«別表第三の添付書類».«清算人による解散後の措置を記載した書面»
attribute [provision "別表第三/9", term "金融サービスの提供及び利用環境の整備等に関する法律第十四条第二項（同法第十六条第二項において準用する場合を含む。）の通知の写し" en "copy of the notice under Article 14(2) of the Act on Provision and Improvement of the Environment for Use of Financial Services (including as applied mutatis mutandis under Article 16(2) of that Act)"] «銀行法施行規則».«別表第三の添付書類».«登録の通知の写し»

/-- 別表第三による一の届出（届出書とその添付書類）。 -/
@[provision "別表第三/1", term "届出" en "notification", entity]
structure «別表第三の届出» where
  deriving Repr, DecidableEq

/-- 別表第三の判断に必要な、届出と、表の区分を判断する者に関する事実。その者が銀行代理業者であるかは銀行法第二条の
事実で、法人・個人の別は人の事実で判断する。第九行の登録等が預金等媒介業務の種別に係るものかは法第五十二条の五十二の
事実で判断する。 -/
@[provision "別表第三/1", situation]
structure «別表第三の届出の事実» extends «銀行法».«第五十二条の五十二の事実», «銀行法».«銀行代理業の事実», «民法».«人の事実» where
  /-- 届出事項（表の第一列のいずれに当たる届出か）。 -/
  «別表第三_届出事項» : Ref «別表第三の届出» → «別表第三の届出事項»
  /-- 届出書に記載した事項（すべてを挙げる。）。 -/
  «別表第三_記載した事項» : Ref «別表第三の届出» → List «別表第三の記載事項»
  /-- 添付した書類（すべてを挙げる。）。 -/
  «別表第三_添付した書類» : Ref «別表第三の届出» → List «別表第三の添付書類»
attribute [provision "別表第三/1", term "届出事項" en "matter notified"] «銀行法施行規則».«別表第三の届出の事実».«別表第三_届出事項»
attribute [provision "別表第三/1", term "記載事項" en "matters stated"] «銀行法施行規則».«別表第三の届出の事実».«別表第三_記載した事項»
attribute [provision "別表第三/1", term "添付書類" en "attached documents"] «銀行法施行規則».«別表第三の届出の事実».«別表第三_添付した書類»

/-! ## 行ごとの内容

各行の定義は、その行の届出事項の文言が問う事柄に当たるときにその行の記載事項と添付書類の一覧を返し、当たらない
ときは `none` を返す。 -/

/-- 第二行: 銀行代理業を廃止したとき ｜ 廃業年月日 ｜ 一 理由書 二 法人であるときは、銀行代理業を
廃止することを決定した株主総会（これに準ずる機関を含む。）の議事録 三 廃業までの日程を記載した書面
四 廃業後の措置を記載した書面（いずれも顧客情報管理の取扱い等を含む。）。 -/
@[provision "別表第三/2", term "銀行代理業を廃止したとき ｜ 廃業年月日 ｜ 一　理由書　二　法人であるときは、銀行代理業を廃止することを決定した株主総会（これに準ずる機関を含む。）の議事録　三　廃業までの日程を記載した書面（顧客情報管理の取扱い等を含む。）　四　廃業後の措置を記載した書面（顧客情報管理の取扱い等を含む。）" en "row 2: abolition of bank agency business | matters to be stated | documents to be attached"]
def «別表第三第二行» (w : «別表第三の届出の事実») («届出者» : Ref «民法».«人») :
    Option (List «別表第三の記載事項» × List «別表第三の添付書類») :=
  some ([.«廃業年月日»],
   [.«理由書»] ++
     (if «民法».«法人» (w.«人としての事実» «届出者») then [.«廃止を決定した株主総会の議事録»] else []) ++
   [.«廃業までの日程を記載した書面», .«廃業後の措置を記載した書面»])

/-- 第三行: 会社分割（吸収分割）により銀行代理業の全部の承継をさせたとき ｜ 一 承継先の商号 二 吸収分割
年月日 ｜ 一 理由書 二 吸収分割契約の内容を記載した書面 三 吸収分割承継会社の登記事項証明書 四 承継を
決定した株主総会又は取締役会の議事録その他必要な手続があつたことを証する書面 五 会社分割の手続を
記載した書面。 -/
@[provision "別表第三/3", term "会社分割（吸収分割）により銀行代理業の全部の承継をさせたとき ｜ 一　承継先の商号　二　吸収分割年月日 ｜ 一　理由書　二　吸収分割契約の内容を記載した書面　三　吸収分割承継会社の登記事項証明書（これに準ずるものを含む。）　四　銀行代理業の全部の承継をさせることを決定した株主総会又は取締役会（これらに準ずる機関を含む。以下この表において同じ。）の議事録その他必要な手続があつたことを証する書面　五　会社分割の手続を記載した書面" en "row 3: succession of all of the bank agency business by absorption-type split | matters to be stated | documents to be attached"]
def «別表第三第三行» : Option (List «別表第三の記載事項» × List «別表第三の添付書類») :=
  some ([.«承継先の商号», .«吸収分割年月日»],
   [.«理由書», .«吸収分割契約の内容を記載した書面», .«吸収分割承継会社の登記事項証明書»,
    .«承継をさせることを決定した議事録その他手続を証する書面», .«会社分割の手続を記載した書面»])

/-- 第四行: 銀行代理業の全部の譲渡をしたとき ｜ 一 譲渡先の商号又は名称 二 譲渡年月日 ｜ 一 理由書
二 譲渡契約の内容を記載した書面 三 法人の登記事項証明書 四 譲渡を決定した株主総会又は取締役会の議事録
その他必要な手続があつたことを証する書面 五 事業譲渡の手続を記載した書面。 -/
@[provision "別表第三/4", term "銀行代理業の全部の譲渡をしたとき ｜ 一　譲渡先の商号又は名称　二　譲渡年月日 ｜ 一　理由書　二　譲渡契約の内容を記載した書面　三　法人の登記事項証明書（これに準ずるものを含む。以下この表において同じ。）　四　銀行代理業の全部の譲渡をすることを決定した株主総会又は取締役会の議事録その他必要な手続があつたことを証する書面　五　事業譲渡の手続を記載した書面" en "row 4: transfer of all of the bank agency business | matters to be stated | documents to be attached"]
def «別表第三第四行» : Option (List «別表第三の記載事項» × List «別表第三の添付書類») :=
  some ([.«譲渡先の商号又は名称», .«譲渡年月日»],
   [.«理由書», .«譲渡契約の内容を記載した書面», .«法人の登記事項証明書»,
    .«譲渡をすることを決定した議事録その他手続を証する書面», .«事業譲渡の手続を記載した書面»])

/-- 第五行: 銀行代理業者である個人が死亡したとき ｜ 死亡年月日 ｜ 一 除籍簿の謄本 二 死亡した後の措置を
記載した書面（顧客情報管理の取扱い等を含む。）。届出者が銀行代理業者である個人であるときに限る。 -/
@[provision "別表第三/5", term "銀行代理業者である個人が死亡したとき ｜ 死亡年月日 ｜ 一　当該銀行代理業者である個人の除籍簿の謄本　二　銀行代理業者である個人が死亡した後の措置を記載した書面（顧客情報管理の取扱い等を含む。）" en "row 5: death of a bank agent who is an individual | matters to be stated | documents to be attached"]
def «別表第三第五行» (w : «別表第三の届出の事実») («届出者» : Ref «民法».«人») :
    Option (List «別表第三の記載事項» × List «別表第三の添付書類») :=
  if «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «届出者» ∧ «民法».«個人» (w.«人としての事実» «届出者») then
    some ([.«死亡年月日»], [.«除籍簿の謄本», .«死亡した後の措置を記載した書面»])
  else none

/-- 第六行: 銀行代理業者である法人が合併により消滅したとき ｜ 一 合併の相手方の商号又は名称 二 合併
年月日 三 合併の方法 ｜ 一 理由書 二 合併契約の内容を記載した書面 三 法人の登記事項証明書 四 合併する
ことを決定した株主総会又は取締役会の議事録その他必要な手続があつたことを証する書面 五 合併の手続を
記載した書面。届出者が銀行代理業者である法人であるときに限る。 -/
@[provision "別表第三/6", term "銀行代理業者である法人が合併により消滅したとき ｜ 一　合併の相手方の商号又は名称　二　合併年月日　三　合併の方法 ｜ 一　理由書　二　合併契約の内容を記載した書面　三　法人の登記事項証明書　四　合併することを決定した株主総会又は取締役会の議事録その他必要な手続があつたことを証する書面　五　合併の手続を記載した書面" en "row 6: a bank agent that is a juridical person ceasing to exist by merger | matters to be stated | documents to be attached"]
def «別表第三第六行» (w : «別表第三の届出の事実») («届出者» : Ref «民法».«人») :
    Option (List «別表第三の記載事項» × List «別表第三の添付書類») :=
  if «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «届出者» ∧ «民法».«法人» (w.«人としての事実» «届出者») then
    some ([.«合併の相手方の商号又は名称», .«合併年月日», .«合併の方法»],
     [.«理由書», .«合併契約の内容を記載した書面», .«法人の登記事項証明書»,
      .«合併することを決定した議事録その他手続を証する書面», .«合併の手続を記載した書面»])
  else none

/-- 第七行: 銀行代理業者である法人が破産手続開始の決定により解散したとき ｜ 一 破産手続開始の申立てを
行つた年月日 二 破産手続開始の決定を受けた年月日 ｜ 一 裁判所が破産管財人を選定したことを証する書面
二 破産手続開始の決定後の措置を記載した書面（顧客情報管理の取扱い等を含む。）。届出者が銀行代理業者である
法人であるときに限る。 -/
@[provision "別表第三/7", term "銀行代理業者である法人が破産手続開始の決定により解散したとき ｜ 一　破産手続開始の申立てを行つた年月日　二　破産手続開始の決定を受けた年月日 ｜ 一　裁判所が破産管財人を選定したことを証する書面　二　破産手続開始の決定後の措置を記載した書面（顧客情報管理の取扱い等を含む。）" en "row 7: a bank agent that is a juridical person dissolving by an order commencing bankruptcy proceedings | matters to be stated | documents to be attached"]
def «別表第三第七行» (w : «別表第三の届出の事実») («届出者» : Ref «民法».«人») :
    Option (List «別表第三の記載事項» × List «別表第三の添付書類») :=
  if «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «届出者» ∧ «民法».«法人» (w.«人としての事実» «届出者») then
    some ([.«破産手続開始の申立てを行つた年月日», .«破産手続開始の決定を受けた年月日»],
     [.«破産管財人を選定したことを証する書面», .«破産手続開始の決定後の措置を記載した書面»])
  else none

/-- 第八行: 銀行代理業者である法人が合併及び破産手続開始の決定以外の理由により解散したとき ｜ 解散
年月日 ｜ 一 理由書 二 清算人に係る登記事項証明書 三 清算人による解散後の措置を記載した書面（顧客情報
管理の取扱い等を含む。）。届出者が銀行代理業者である法人であるときに限る。 -/
@[provision "別表第三/8", term "銀行代理業者である法人が合併及び破産手続開始の決定以外の理由により解散したとき ｜ 解散年月日 ｜ 一　理由書　二　清算人に係る登記事項証明書（これに準ずるものを含む。）　三　清算人による解散後の措置を記載した書面（顧客情報管理の取扱い等を含む。）" en "row 8: a bank agent that is a juridical person dissolving for another reason | matters to be stated | documents to be attached"]
def «別表第三第八行» (w : «別表第三の届出の事実») («届出者» : Ref «民法».«人») :
    Option (List «別表第三の記載事項» × List «別表第三の添付書類») :=
  if «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «届出者» ∧ «民法».«法人» (w.«人としての事実» «届出者») then
    some ([.«解散年月日»],
     [.«理由書», .«清算人に係る登記事項証明書», .«清算人による解散後の措置を記載した書面»])
  else none

-- PLACEHOLDER 412AC0000000101:12 «預金等媒介業務の種別に係る登録又は変更登録»
/-- 第九行上欄: 金融サービスの提供及び利用環境の整備等に関する法律第十二条の登録（預金等媒介業務の
種別に係るものに限る。）又は同法第十六条第一項の変更登録（預金等媒介業務の種別の追加に係るものに
限る。）を受けた（同法は未符号化。預金等媒介業務の種別に係るものであるかは法第五十二条の五十二第一項第六号の
判断（銀行代理業者の事実）による。）。 -/
@[provision "別表第三/9", term "金融サービスの提供及び利用環境の整備等に関する法律第十二条の登録（預金等媒介業務の種別に係るものに限る。）又は同法第十六条第一項の変更登録（預金等媒介業務の種別の追加に係るものに限る。）"
    en "registration under Article 12 of the Act on Provision and Improvement of the Environment for Use of Financial Services (limited to the deposit intermediation type) or change registration under Article 16(1) of that Act (limited to adding the deposit intermediation type)"
    status "external"]
def «預金等媒介業務の種別に係る登録又は変更登録» (w : «別表第三の届出の事実») («届出者» : Ref «民法».«人») : Prop :=
  «銀行法».«第五十二条の五十二第一項第六号に該当することとなつた» w.«to第五十二条の五十二の事実» «届出者»

instance (w : «別表第三の届出の事実») (p : Ref «民法».«人») :
    Decidable («預金等媒介業務の種別に係る登録又は変更登録» w p) := by
  unfold «預金等媒介業務の種別に係る登録又は変更登録»; infer_instance

/-- 第九行: 金融サービスの提供及び利用環境の整備等に関する法律第十二条の登録又は同法第十六条第一項の
変更登録（いずれも預金等媒介業務の種別に係るもの）を受けたとき ｜ 登録又は変更登録を受けた年月日 ｜ 一 理由書
二 同法第十四条第二項（同法第十六条第二項において準用する場合を含む。）の通知の写し。 -/
@[provision "別表第三/9", term "金融サービスの提供及び利用環境の整備等に関する法律第十二条の登録（預金等媒介業務の種別に係るものに限る。）又は同法第十六条第一項の変更登録（預金等媒介業務の種別の追加に係るものに限る。）を受けたとき ｜ 登録又は変更登録を受けた年月日 ｜ 一　理由書　二　金融サービスの提供及び利用環境の整備等に関する法律第十四条第二項（同法第十六条第二項において準用する場合を含む。）の通知の写し" en "row 9: registration or change registration under the Act on Provision and Improvement of the Environment for Use of Financial Services | matters to be stated | documents to be attached"]
def «別表第三第九行» (w : «別表第三の届出の事実») («届出者» : Ref «民法».«人») :
    Option (List «別表第三の記載事項» × List «別表第三の添付書類») :=
  if «預金等媒介業務の種別に係る登録又は変更登録» w «届出者» then
    some ([.«登録又は変更登録を受けた年月日»], [.«理由書», .«登録の通知の写し»])
  else none

/-! ## 表の適用 -/

/-- 別表第三（届出事項 ｜ 記載事項 ｜ 添付書類）: 届出について、届出事項が表のいずれかの行に当たり（その行の文言が
問う事柄は届出者について判断する。）、その行の記載事項がすべて届出書に記載され、その行の添付書類がすべて添付
されている。 -/
@[provision "別表第三/1", term "届出事項 ｜ 記載事項 ｜ 添付書類" en "matters notified | matters to be stated | documents to be attached"]
def «別表第三に適合する» (w : «別表第三の届出の事実») («届出者» : Ref «民法».«人») («届出» : Ref «別表第三の届出») :
    Prop :=
  let «行» : Option (List «別表第三の記載事項» × List «別表第三の添付書類») :=
    match w.«別表第三_届出事項» «届出» with
    | .«銀行代理業を廃止した» => «別表第三第二行» w «届出者»
    | .«吸収分割により銀行代理業の全部の承継をさせた» => «別表第三第三行»
    | .«銀行代理業の全部の譲渡をした» => «別表第三第四行»
    | .«銀行代理業者である個人が死亡した» => «別表第三第五行» w «届出者»
    | .«銀行代理業者である法人が合併により消滅した» => «別表第三第六行» w «届出者»
    | .«銀行代理業者である法人が破産手続開始の決定により解散した» => «別表第三第七行» w «届出者»
    | .«銀行代理業者である法人がその他の理由により解散した» => «別表第三第八行» w «届出者»
    | .«金融サービス仲介業の登録又は変更登録を受けた» _ => «別表第三第九行» w «届出者»
  ∃ r ∈ «行».toList,
    (∀ i ∈ r.1, i ∈ w.«別表第三_記載した事項» «届出») ∧
    (∀ d ∈ r.2, d ∈ w.«別表第三_添付した書類» «届出»)

instance (w : «別表第三の届出の事実») (p : Ref «民法».«人») (n : Ref «別表第三の届出») :
    Decidable («別表第三に適合する» w p n) := by
  unfold «別表第三に適合する»; infer_instance

end «銀行法施行規則»
