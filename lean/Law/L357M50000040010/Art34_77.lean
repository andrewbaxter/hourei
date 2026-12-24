import Horei
import Law.L129AC0000000089.Art141
import Law.L323AC0000000120.Organs
import Law.L410AC1000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_63
import Law.L356AC0000000059.Art52_65
import Law.L356AC0000000059.Art52_79
import Law.L357M50000040010.Art34_68

/-! # 銀行法施行規則 第三十四条の七十七（届出事項）

指定紛争解決機関が法第五十二条の七十九の届出をするときの届出書と添付書類（第一項）、同条第二号の
「内閣府令で定めるとき」（第二項各号）及び第二項第八号・第九号の届出の期限（第三項）を符号化する。

* 第二項（`«第三十四条の七十七第二項の内閣府令で定めるとき»`）は法第五十二条の七十九第二号の委任事項
  `«銀行法».«第五十二条の七十九_内閣府令で定めるとき»` に答える（`defines`）。第一項の提出義務は、同条の事由
  （第一号の事由は同条の定義により、第二号の事由は本条第二項により）に当たるときに生ずる。
* 親法人・子法人（第二項第二号括弧書）は本条の定義 `«第三十四条の七十七_親法人»`・`«第三十四条の七十七_子法人»`
  （法第二条の議決権の数え方による。）とし、第三号・第四号もこれを用いる。第三号から
  第五号までの「…でなくなつた」「…こととなつた」は、事由の前の状況（`«事由の前»`）と現在の状況とを比べて判断する。
  第四号後段の「子法人の議決権を取得し、若しくは保有したとき」は、現在子法人である者について、当該機関の保有する
  議決権の数が増え、又は事由の前には子法人でなかつた場合とする。第五号の「百分の五を超える」は超える場合に限る。
* 第六号の「指定申請書を提出後」は、当該機関が内閣総理大臣に提出した指定申請書に係る申請の日（法第五十二条の
  六十二・第五十二条の六十三の事実）以後に役員等となつた（事由の日。同日を含む。）場合とする。
* 第九号の加入銀行業関係業者は法第五十二条の六十五第二項の `«第五十二条の六十五第二項の加入銀行業関係業者»` による。
* 第一項の提出義務は法と同じく `.continuing` とする。第三項の期限は知つた日（事由の日）から一月以内とし、
  金融庁長官への届出なので末日を行政機関の休日から繰り下げる（休日は規則の引数）。いずれも本条が名指す
  金融庁長官に対して負う。
* 第一項第二号の暴力団員等（法第五十二条の六十九）は誓約の内容を示すだけで結論を左右しない。

読み方（関係による符号化。`Horei.Relation`）:

* 指定紛争解決機関は人（`Ref «民法».«人»`）であり、届出は法第五十二条の七十九の実体 `«第五十二条の七十九の届出事由»`
  （一の事由）ごとに問う。事由が生じた機関・事由の別（同条第一号又はその他）・事由の日・届出の日（届出書を提出した
  日）は同条の事実をそのまま用いる。参照符号化は事由ごとの記録 `«第三十四条の七十七の届出»` に関係者の一覧と
  機関の記録を持ち、関係する団体や業者を番号で指していた。
* 本条の状況 `«第三十四条の七十七の事実»` は法第五十二条の六十三・第五十二条の七十九・第五十二条の六十五の状況と
  法第二条の議決権の状況を拡張し、その他の事由がどの号に当たるか（`«第三十四条の七十七_次に掲げるときに該当する»` が
  成り立つときにのみ `«第三十四条の七十七_該当する事由»` を読む）、号ごとに
  事由に係る人（変更をした団体、親法人でなくなつた者、子法人、議決権を取得等した者、申込みをした者、行為を行つた
  加入銀行業関係業者）、第八号・第九号の行為の事実、第一項の添付書類の記載を事由の事実とする。
* 第六号の指定申請書を提出した日、第九号の当該機関が締結している契約は、参照符号化では事由の記録の欄であつたが、
  法第五十二条の六十二・第五十二条の六十三・第五十二条の六十五の事実を用いる。 -/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第二項各号: その他の事由が当たる号の別。 -/
@[provision "34_77/2", term "次に掲げる" en "the following cases"]
inductive «第三十四条の七十七第二項の事由の別» where
  /-- 第一号: 定款又はこれに準ずる定めを変更した。 -/
  | «定款等の変更»
  /-- 第二号: 親法人又は子法人が商号若しくは名称、主たる営業所若しくは事務所の所在地又は事業の内容を変更した。 -/
  | «親法人等の商号等の変更»
  /-- 第三号: 親法人が親法人でなくなつた。 -/
  | «親法人でなくなつた»
  /-- 第四号前段: 子法人が子法人でなくなつた。 -/
  | «子法人でなくなつた»
  /-- 第四号後段: 子法人の議決権を取得し、又は保有した。 -/
  | «子法人の議決権の取得等»
  /-- 第五号: 総株主等の議決権の百分の五を超える議決権が一の者により取得され、又は保有されることとなつた。 -/
  | «百分の五を超える議決権の取得等»
  /-- 第六号: 新たに役員等となつた者がいる。 -/
  | «新たな役員等»
  /-- 第七号: 銀行業関係業者からの手続実施基本契約の締結の申込みを拒否した。 -/
  | «締結の申込みの拒否»
  /-- 第八号: 法令又は業務規程に反する行為が発生した事実を知つた。 -/
  | «役員等の違反行為の発生»
  /-- 第九号: 加入銀行業関係業者又はその役員等が業務規程に反する行為を行つた事実を知つた。 -/
  | «加入銀行業関係業者等の違反行為»
  deriving Repr, DecidableEq
attribute [provision "34_77/2/1", term "定款又はこれに準ずる定めを変更" en "changed its articles of incorporation or rules equivalent thereto"] «銀行法施行規則».«第三十四条の七十七第二項の事由の別».«定款等の変更»
attribute [provision "34_77/2/2", term "商号若しくは名称、主たる営業所若しくは事務所の所在地又は事業の内容を変更" en "changed its trade name or name, the location of its principal business office or office, or its business content"] «銀行法施行規則».«第三十四条の七十七第二項の事由の別».«親法人等の商号等の変更»
attribute [provision "34_77/2/3", term "親法人でなくなつた" en "ceased to be the parent juridical person"] «銀行法施行規則».«第三十四条の七十七第二項の事由の別».«親法人でなくなつた»
attribute [provision "34_77/2/4", term "子法人でなくなつた" en "ceased to be a subsidiary juridical person"] «銀行法施行規則».«第三十四条の七十七第二項の事由の別».«子法人でなくなつた»
attribute [provision "34_77/2/4", term "子法人の議決権を取得し、若しくは保有した" en "acquired or held voting rights in a subsidiary juridical person"] «銀行法施行規則».«第三十四条の七十七第二項の事由の別».«子法人の議決権の取得等»
attribute [provision "34_77/2/5", term "総株主等の議決権の百分の五を超える議決権が一の者により取得され、又は保有されることとなつた" en "voting rights exceeding five percent of the voting rights of all shareholders, etc. came to be acquired or held by one person"] «銀行法施行規則».«第三十四条の七十七第二項の事由の別».«百分の五を超える議決権の取得等»
attribute [provision "34_77/2/6", term "新たに指定紛争解決機関の役員等となつた者がいる" en "there is a person who has newly become an officer, etc. of the designated dispute resolution organization"] «銀行法施行規則».«第三十四条の七十七第二項の事由の別».«新たな役員等»
attribute [provision "34_77/2/7", term "当該申込みを拒否" en "refused the application"] «銀行法施行規則».«第三十四条の七十七第二項の事由の別».«締結の申込みの拒否»
attribute [provision "34_77/2/8", term "法令又は当該指定紛争解決機関の業務規程に反する行為が発生した事実を知つた" en "came to know the fact that an act in violation of laws and regulations or the operational rules of the designated dispute resolution organization occurred"] «銀行法施行規則».«第三十四条の七十七第二項の事由の別».«役員等の違反行為の発生»
attribute [provision "34_77/2/9", term "加入銀行業関係業者又はその役員等が指定紛争解決機関の業務規程に反する行為を行つた事実を知つた" en "came to know the fact that a member bank-related business operator or its officer, etc. committed an act in violation of the operational rules of the designated dispute resolution organization"] «銀行法施行規則».«第三十四条の七十七第二項の事由の別».«加入銀行業関係業者等の違反行為»

/-- 第二項第八号: 行為をした役員等の属する者の別。 -/
@[provision "34_77/2/8", term "指定紛争解決機関又はその業務の委託先の役員等" en "officers, etc. of the designated dispute resolution organization or of its outsourcee"]
inductive «第三十四条の七十七第二項第八号の行為者» where
  /-- 指定紛争解決機関の役員等。 -/
  | «指定紛争解決機関の役員等»
  /-- 業務の委託先の役員等。 -/
  | «業務の委託先の役員等»
  deriving Repr, DecidableEq
attribute [provision "34_77/2/8", term "指定紛争解決機関" "の役員等" en "officers, etc. of the designated dispute resolution organization" context "指定紛争解決機関又はその業務の委託先の役員等"] «銀行法施行規則».«第三十四条の七十七第二項第八号の行為者».«指定紛争解決機関の役員等»
attribute [provision "34_77/2/8", term "その業務の委託先の役員等" en "officers, etc. of its outsourcee"] «銀行法施行規則».«第三十四条の七十七第二項第八号の行為者».«業務の委託先の役員等»

/-- 第三十四条の七十七の判断に必要な、指定紛争解決機関の届出の事由とその届出書に関する事実（法第五十二条の
六十三の指定申請、法第五十二条の七十九の届出、法第五十二条の六十五の業務、法第二条の議決権の保有の事実を拡張
する。）。 -/
@[provision "34_77", situation]
structure «第三十四条の七十七の事実» extends «第五十二条の六十三の指定申請の事実», «第五十二条の七十九の届出の事実»,
    «指定紛争解決機関の業務の事実», «子会社の事実» where
  /-- 第二項: その他の事由が次に掲げるときのいずれかに当たるか（法第五十二条の七十九の事由の別がその他である場合に
  限つて問う。）。 -/
  «第三十四条の七十七_次に掲げるときに該当する» : Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第二項各号: その他の事由が当たる号（`«第三十四条の七十七_次に掲げるときに該当する»` が成り立つときにのみ読む。）。 -/
  «第三十四条の七十七_該当する事由» : Ref «第五十二条の七十九の届出事由» → «第三十四条の七十七第二項の事由の別»
  /-- 第二項第二号: 商号若しくは名称、主たる営業所若しくは事務所の所在地又は事業の内容を変更した法人その他の団体。 -/
  «第三十四条の七十七_変更をした団体» : Ref «第五十二条の七十九の届出事由» → Ref «民法».«人»
  /-- 第二項第三号: 親法人でなくなつた法人その他の団体。 -/
  «第三十四条の七十七_親法人でなくなつた団体» : Ref «第五十二条の七十九の届出事由» → Ref «民法».«人»
  /-- 第二項第四号: 子法人でなくなつた、又は議決権を取得し、若しくは保有した法人その他の団体。 -/
  «第三十四条の七十七_子法人に係る団体» : Ref «第五十二条の七十九の届出事由» → Ref «民法».«人»
  /-- 第二項第五号: 議決権を取得し、又は保有することとなつた一の者。 -/
  «第三十四条の七十七_議決権を取得等した者» : Ref «第五十二条の七十九の届出事由» → Ref «民法».«人»
  /-- 第二項第七号: 手続実施基本契約の締結の申込みをした者。 -/
  «第三十四条の七十七_締結の申込みをした者» : Ref «第五十二条の七十九の届出事由» → Ref «民法».«人»
  /-- 第二項第八号: 行為をした役員等の属する者の別。 -/
  «第三十四条の七十七_行為をした役員等の属する者» :
    Ref «第五十二条の七十九の届出事由» → «第三十四条の七十七第二項第八号の行為者»
  /-- 第二項第八号: 行為が当該指定紛争解決機関が委託する業務に係るものか（業務の委託先の役員等の行為について問う）。 -/
  «第三十四条の七十七_当該指定紛争解決機関が委託する業務に係る» : Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第二項第八号: 紛争解決等業務を遂行するに際しての行為であるか。 -/
  «第三十四条の七十七_紛争解決等業務を遂行するに際しての行為である» : Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第二項第八号: 法令又は当該指定紛争解決機関の業務規程に反する行為であるか。 -/
  «第三十四条の七十七_法令又は業務規程に反する行為である» : Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第二項第九号: 行為を行つた銀行業関係業者（又は行為を行つた役員等の属する銀行業関係業者）。 -/
  «第三十四条の七十七_行為を行つた銀行業関係業者» : Ref «第五十二条の七十九の届出事由» → Ref «民法».«人»
  /-- 第二項第九号: 指定紛争解決機関の業務規程に反する行為であるか。 -/
  «第三十四条の七十七_業務規程に反する行為である» : Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第一項: 届出書に理由書その他参考となるべき事項を記載した書類を添付したか。 -/
  «第三十四条の七十七_理由書その他参考となるべき事項を記載した書類を添付した» :
    Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第一項第一号: 手続実施基本契約を締結し、又は終了した年月日及び銀行業関係業者の商号を記載したか。 -/
  «第三十四条の七十七_契約の年月日及び銀行業関係業者の商号を記載した» : Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第一項第二号: 役員等となつた者が暴力団員等でないことの当該者による誓約を記載したか。 -/
  «第三十四条の七十七_暴力団員等でないことの誓約を記載した» : Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第一項第三号: 義務を履行することが確実でないと見込まれる理由及び銀行業関係業者の商号を記載したか。 -/
  «第三十四条の七十七_義務の履行が確実でないと見込まれる理由及び商号を記載した» :
    Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第一項第四号イ: 行為が発生した営業所又は事務所の名称を記載したか。 -/
  «第三十四条の七十七_行為が発生した営業所又は事務所の名称を記載した» : Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第一項第四号ロ: 行為をした役員等の氏名又は商号若しくは名称及び役職名を記載したか。 -/
  «第三十四条の七十七_行為をした役員等の氏名等及び役職名を記載した» : Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第一項第四号ハ: 行為の概要を記載したか。 -/
  «第三十四条の七十七_行為の概要を記載した» : Ref «第五十二条の七十九の届出事由» → Bool
  /-- 第一項第四号ニ: 改善策を記載したか。 -/
  «第三十四条の七十七_改善策を記載した» : Ref «第五十二条の七十九の届出事由» → Bool
attribute [provision "34_77/2", term "次に掲げるとき" en "is one of the following cases"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_次に掲げるときに該当する»
attribute [provision "34_77/2", term "次に掲げる" en "which of the following cases applies"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_該当する事由»
attribute [provision "34_77/2/2", term "親法人（指定紛争解決機関の総株主等の議決権の過半数を保有している法人その他の団体をいう。次号において同じ。）又は子法人（指定紛争解決機関が総株主等の議決権の過半数を保有している法人その他の団体をいう。第四号において同じ。）" en "the parent juridical person or subsidiary juridical person (that made the change)"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_変更をした団体»
attribute [provision "34_77/2/3", term "親法人が親法人でなくなつたとき" en "the parent juridical person that ceased to be the parent juridical person"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_親法人でなくなつた団体»
attribute [provision "34_77/2/4", term "子法人が子法人でなくなつたとき、又は子法人の議決権を取得し、若しくは保有したとき" en "the subsidiary juridical person that ceased to be one, or whose voting rights were acquired or held"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_子法人に係る団体»
attribute [provision "34_77/2/5", term "一の者" en "one person"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_議決権を取得等した者»
attribute [provision "34_77/2/7", term "銀行業関係業者から手続実施基本契約の締結の申込みがあつた" en "an application for conclusion of a basic contract for implementation of procedures was made by a bank-related business operator"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_締結の申込みをした者»
attribute [provision "34_77/2/8", term "指定紛争解決機関又はその業務の委託先の役員等" en "officers, etc. of the designated dispute resolution organization or of its outsourcee"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_行為をした役員等の属する者»
attribute [provision "34_77/2/8", term "当該指定紛争解決機関が委託する業務に係る" en "related to the services outsourced by the designated dispute resolution organization"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_当該指定紛争解決機関が委託する業務に係る»
attribute [provision "34_77/2/8", term "紛争解決等業務（業務の委託先にあつては、当該指定紛争解決機関が委託する業務に係るものに限る。）を遂行するに際して" en "in performing dispute resolution services (for an outsourcee, limited to those related to the services outsourced by the designated dispute resolution organization)"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_紛争解決等業務を遂行するに際しての行為である»
attribute [provision "34_77/2/8", term "法令又は当該指定紛争解決機関の業務規程に反する行為" en "an act in violation of laws and regulations or the operational rules of the designated dispute resolution organization"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_法令又は業務規程に反する行為である»
attribute [provision "34_77/2/9", term "加入銀行業関係業者又はその役員等" en "a member bank-related business operator or its officers, etc."] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_行為を行つた銀行業関係業者»
attribute [provision "34_77/2/9", term "指定紛争解決機関の業務規程に反する行為" en "an act in violation of the operational rules of the designated dispute resolution organization"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_業務規程に反する行為である»
attribute [provision "34_77/1", term "理由書その他参考となるべき事項" en "a statement of reasons and other matters for reference"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_理由書その他参考となるべき事項を記載した書類を添付した»
attribute [provision "34_77/1/1", term "手続実施基本契約を締結し、又は終了した年月日及び銀行業関係業者の商号" en "the date of conclusion or termination of the basic contract for implementation of procedures and the trade name of the bank-related business operator"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_契約の年月日及び銀行業関係業者の商号を記載した»
attribute [provision "34_77/1/2", term "指定紛争解決機関の役員等となつた者が暴力団員等でないことの当該役員等となつた者による誓約" en "a pledge by the person who became an officer, etc. of the designated dispute resolution organization that the person is not an organized crime group member, etc."] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_暴力団員等でないことの誓約を記載した»
attribute [provision "34_77/1/3", term "銀行業関係業者が手続実施基本契約に係る債務その他の紛争解決等業務の実施に関する義務を履行することが確実でないと見込まれる理由及び当該銀行業関係業者の商号" en "the reasons why the bank-related business operator is not expected to perform with certainty its obligations relating to the implementation of dispute resolution services, including debts under the basic contract, and its trade name"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_義務の履行が確実でないと見込まれる理由及び商号を記載した»
attribute [provision "34_77/1/4/1", term "行為が発生した営業所又は事務所の名称" en "the name of the business office or office where the act occurred"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_行為が発生した営業所又は事務所の名称を記載した»
attribute [provision "34_77/1/4/2", term "行為をした役員等の氏名又は商号若しくは名称及び役職名" en "the name or trade name and title of the officer, etc. who committed the act"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_行為をした役員等の氏名等及び役職名を記載した»
attribute [provision "34_77/1/4/3", term "行為の概要" en "an outline of the act"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_行為の概要を記載した»
attribute [provision "34_77/1/4/4", term "改善策" en "remedial measures"] «銀行法施行規則».«第三十四条の七十七の事実».«第三十四条の七十七_改善策を記載した»

/-! ## 第二項 法第五十二条の七十九第二号の内閣府令で定めるとき -/

/-- 第二項第二号: 親法人（指定紛争解決機関の総株主等の議決権の過半数を保有している法人その他の団体。次号において
同じ。）。 -/
@[provision "34_77/2/2", term "親法人（指定紛争解決機関の総株主等の議決権の過半数を保有している法人その他の団体をいう。次号において同じ。）" en "parent juridical person (a juridical person or other organization holding a majority of the voting rights of all shareholders, etc. of the designated dispute resolution organization; the same applies in the following item)"]
def «第三十四条の七十七_親法人» (w : «子会社の事実») («指定紛争解決機関» «団体» : Ref «民法».«人») : Prop :=
  «過半数の議決権を保有する» w [«団体»] «指定紛争解決機関»

instance (w : «子会社の事実») (a p : Ref «民法».«人») : Decidable («第三十四条の七十七_親法人» w a p) := by
  unfold «第三十四条の七十七_親法人»; infer_instance

/-- 第二項第二号: 子法人（指定紛争解決機関が総株主等の議決権の過半数を保有している法人その他の団体。第四号において
同じ。）。 -/
@[provision "34_77/2/2", term "子法人（指定紛争解決機関が総株主等の議決権の過半数を保有している法人その他の団体をいう。第四号において同じ。）" en "subsidiary juridical person (a juridical person or other organization a majority of whose voting rights of all shareholders, etc. is held by the designated dispute resolution organization; the same applies in item 4)"]
def «第三十四条の七十七_子法人» (w : «子会社の事実») («指定紛争解決機関» «団体» : Ref «民法».«人») : Prop :=
  «過半数の議決権を保有する» w [«指定紛争解決機関»] «団体»

instance (w : «子会社の事実») (a c : Ref «民法».«人») : Decidable («第三十四条の七十七_子法人» w a c) := by
  unfold «第三十四条の七十七_子法人»; infer_instance

/-- 第二項第一号: 定款又はこれに準ずる定めを変更したとき。 -/
@[provision "34_77/2/1", term "定款又はこれに準ずる定めを変更したとき" en "when it has changed its articles of incorporation or rules equivalent thereto"]
def «第三十四条の七十七第二項第一号該当» (w : «第三十四条の七十七の事実») («事由» : Ref «第五十二条の七十九の届出事由») :
    Prop :=
  (w.«第三十四条の七十七_次に掲げるときに該当する» «事由» = true ∧ w.«第三十四条の七十七_該当する事由» «事由» = .«定款等の変更»)

instance (w : «第三十四条の七十七の事実») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第二項第一号該当» w x) := by
  unfold «第三十四条の七十七第二項第一号該当»; infer_instance

/-- 第二項第二号: 親法人又は子法人が商号若しくは名称、主たる営業所若しくは事務所の所在地又は事業の内容を変更した
とき。 -/
@[provision "34_77/2/2", term "親法人（指定紛争解決機関の総株主等の議決権の過半数を保有している法人その他の団体をいう。次号において同じ。）又は子法人（指定紛争解決機関が総株主等の議決権の過半数を保有している法人その他の団体をいう。第四号において同じ。）が商号若しくは名称、主たる営業所若しくは事務所の所在地又は事業の内容を変更したとき" en "when the parent juridical person or a subsidiary juridical person has changed its trade name or name, the location of its principal business office or office, or its business content"]
def «第三十四条の七十七第二項第二号該当» (w : «第三十四条の七十七の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  (w.«第三十四条の七十七_次に掲げるときに該当する» «事由» = true ∧ w.«第三十四条の七十七_該当する事由» «事由» = .«親法人等の商号等の変更») ∧
    («第三十四条の七十七_親法人» w.«to子会社の事実» «指定紛争解決機関» (w.«第三十四条の七十七_変更をした団体» «事由») ∨
      «第三十四条の七十七_子法人» w.«to子会社の事実» «指定紛争解決機関» (w.«第三十四条の七十七_変更をした団体» «事由»))

instance (w : «第三十四条の七十七の事実») (a : Ref «民法».«人») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第二項第二号該当» w a x) := by
  unfold «第三十四条の七十七第二項第二号該当»; infer_instance

/-- 第二項第三号: 親法人が親法人でなくなつたとき（事由の前に親法人であつた団体が、現在は親法人でない。）。 -/
@[provision "34_77/2/3", term "親法人が親法人でなくなつたとき" en "when the parent juridical person has ceased to be the parent juridical person"]
def «第三十四条の七十七第二項第三号該当» («事由の前» : «子会社の事実») (w : «第三十四条の七十七の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  (w.«第三十四条の七十七_次に掲げるときに該当する» «事由» = true ∧ w.«第三十四条の七十七_該当する事由» «事由» = .«親法人でなくなつた») ∧
    «第三十四条の七十七_親法人» «事由の前» «指定紛争解決機関» (w.«第三十四条の七十七_親法人でなくなつた団体» «事由») ∧
    ¬ «第三十四条の七十七_親法人» w.«to子会社の事実» «指定紛争解決機関» (w.«第三十四条の七十七_親法人でなくなつた団体» «事由»)

instance (v : «子会社の事実») (w : «第三十四条の七十七の事実») (a : Ref «民法».«人»)
    (x : Ref «第五十二条の七十九の届出事由») : Decidable («第三十四条の七十七第二項第三号該当» v w a x) := by
  unfold «第三十四条の七十七第二項第三号該当»; infer_instance

/-- 第二項第四号: 子法人が子法人でなくなつたとき、又は子法人の議決権を取得し、若しくは保有したとき（現在子法人である
団体について、当該機関の保有する議決権の数が事由の前より増え、又は事由の前には子法人でなかつた。）。 -/
@[provision "34_77/2/4", term "子法人が子法人でなくなつたとき、又は子法人の議決権を取得し、若しくは保有したとき" en "when a subsidiary juridical person has ceased to be a subsidiary juridical person, or when voting rights in a subsidiary juridical person have been acquired or held"]
def «第三十四条の七十七第二項第四号該当» («事由の前» : «子会社の事実») (w : «第三十四条の七十七の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  ((w.«第三十四条の七十七_次に掲げるときに該当する» «事由» = true ∧ w.«第三十四条の七十七_該当する事由» «事由» = .«子法人でなくなつた») ∧
      «第三十四条の七十七_子法人» «事由の前» «指定紛争解決機関» (w.«第三十四条の七十七_子法人に係る団体» «事由») ∧
      ¬ «第三十四条の七十七_子法人» w.«to子会社の事実» «指定紛争解決機関» (w.«第三十四条の七十七_子法人に係る団体» «事由»)) ∨
  ((w.«第三十四条の七十七_次に掲げるときに該当する» «事由» = true ∧ w.«第三十四条の七十七_該当する事由» «事由» = .«子法人の議決権の取得等») ∧
      «第三十四条の七十七_子法人» w.«to子会社の事実» «指定紛争解決機関» (w.«第三十四条の七十七_子法人に係る団体» «事由») ∧
      («保有する議決権の数» «事由の前» «指定紛争解決機関» (w.«第三十四条の七十七_子法人に係る団体» «事由») <
          «保有する議決権の数» w.«to子会社の事実» «指定紛争解決機関» (w.«第三十四条の七十七_子法人に係る団体» «事由») ∨
        ¬ «第三十四条の七十七_子法人» «事由の前» «指定紛争解決機関» (w.«第三十四条の七十七_子法人に係る団体» «事由»)))

instance (v : «子会社の事実») (w : «第三十四条の七十七の事実») (a : Ref «民法».«人»)
    (x : Ref «第五十二条の七十九の届出事由») : Decidable («第三十四条の七十七第二項第四号該当» v w a x) := by
  unfold «第三十四条の七十七第二項第四号該当»; infer_instance

/-- 第二項第五号: 状況 w において、者 h が指定紛争解決機関の総株主等の議決権の百分の五を超える議決権を保有して
いる。 -/
@[provision "34_77/2/5", term "総株主等の議決権の百分の五を超える議決権" en "voting rights exceeding five percent of the voting rights of all shareholders, etc."]
def «第三十四条の七十七_百分の五を超える議決権を保有» (w : «子会社の事実») («指定紛争解決機関» «議決権の保有者» : Ref «民法».«人») :
    Prop :=
  «保有する議決権の数» w «議決権の保有者» «指定紛争解決機関» * 100 >
    «総株主等の議決権» w.«to人及び法人の事実» «指定紛争解決機関» * 5

instance (w : «子会社の事実») (a h : Ref «民法».«人») :
    Decidable («第三十四条の七十七_百分の五を超える議決権を保有» w a h) := by
  unfold «第三十四条の七十七_百分の五を超える議決権を保有»; infer_instance

/-- 第二項第五号: 総株主等の議決権の百分の五を超える議決権が一の者により取得され、又は保有されることとなつたとき
（事由の前には百分の五を超えていなかつた。）。 -/
@[provision "34_77/2/5", term "総株主等の議決権の百分の五を超える議決権が一の者により取得され、又は保有されることとなつたとき" en "when voting rights exceeding five percent of the voting rights of all shareholders, etc. have come to be acquired or held by one person"]
def «第三十四条の七十七第二項第五号該当» («事由の前» : «子会社の事実») (w : «第三十四条の七十七の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  (w.«第三十四条の七十七_次に掲げるときに該当する» «事由» = true ∧ w.«第三十四条の七十七_該当する事由» «事由» = .«百分の五を超える議決権の取得等») ∧
    «第三十四条の七十七_百分の五を超える議決権を保有» w.«to子会社の事実» «指定紛争解決機関»
      (w.«第三十四条の七十七_議決権を取得等した者» «事由») ∧
    ¬ «第三十四条の七十七_百分の五を超える議決権を保有» «事由の前» «指定紛争解決機関»
      (w.«第三十四条の七十七_議決権を取得等した者» «事由»)

instance (v : «子会社の事実») (w : «第三十四条の七十七の事実») (a : Ref «民法».«人»)
    (x : Ref «第五十二条の七十九の届出事由») : Decidable («第三十四条の七十七第二項第五号該当» v w a x) := by
  unfold «第三十四条の七十七第二項第五号該当»; infer_instance

/-- 第二項第六号: 法第五十二条の六十三第一項の指定申請書を提出後、新たに指定紛争解決機関の役員等となつた者がいる
とき（当該機関が提出した指定申請書に係る申請の日以後に役員等となつた。役員等となつた日は事由の日。）。 -/
@[provision "34_77/2/6", term "法第五十二条の六十三第一項の指定申請書を提出後、新たに指定紛争解決機関の役員等となつた者がいるとき" en "when there is a person who has newly become an officer, etc. of the designated dispute resolution organization after the submission of the written application for designation under Article 52-63, paragraph (1) of the Act"]
def «第三十四条の七十七第二項第六号該当» (w : «第三十四条の七十七の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  (w.«第三十四条の七十七_次に掲げるときに該当する» «事由» = true ∧ w.«第三十四条の七十七_該当する事由» «事由» = .«新たな役員等») ∧
    ∃ s ∈ w.«内閣総理大臣に提出した指定申請書» «指定紛争解決機関»,
      w.«指定の申請の日» (w.«指定申請書に係る申請» s) ≤ w.«第五十二条の七十九_事由の日» «事由»

instance (w : «第三十四条の七十七の事実») (a : Ref «民法».«人») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第二項第六号該当» w a x) := by
  unfold «第三十四条の七十七第二項第六号該当»; infer_instance

/-- 第二項第七号: 銀行業関係業者から手続実施基本契約の締結の申込みがあつた場合であつて、当該申込みを拒否したとき。 -/
@[provision "34_77/2/7", term "銀行業関係業者から手続実施基本契約の締結の申込みがあつた場合であつて、当該申込みを拒否したとき" en "when an application for conclusion of a basic contract for implementation of procedures has been made by a bank-related business operator and the application has been refused"]
def «第三十四条の七十七第二項第七号該当» (w : «第三十四条の七十七の事実») («事由» : Ref «第五十二条の七十九の届出事由») :
    Prop :=
  (w.«第三十四条の七十七_次に掲げるときに該当する» «事由» = true ∧ w.«第三十四条の七十七_該当する事由» «事由» = .«締結の申込みの拒否») ∧
    «銀行業関係業者» w.«to電子決済等取扱業の事実» (w.«第三十四条の七十七_締結の申込みをした者» «事由»)

instance (w : «第三十四条の七十七の事実») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第二項第七号該当» w x) := by
  unfold «第三十四条の七十七第二項第七号該当»; infer_instance

/-- 第二項第八号: 指定紛争解決機関又はその業務の委託先の役員等が紛争解決等業務（業務の委託先にあつては、当該指定
紛争解決機関が委託する業務に係るものに限る。）を遂行するに際して法令又は当該指定紛争解決機関の業務規程に反する行為
が発生した事実を知つたとき。 -/
@[provision "34_77/2/8", term "指定紛争解決機関又はその業務の委託先の役員等が紛争解決等業務（業務の委託先にあつては、当該指定紛争解決機関が委託する業務に係るものに限る。）を遂行するに際して法令又は当該指定紛争解決機関の業務規程に反する行為が発生した事実を知つたとき" en "when it has come to know the fact that an act in violation of laws and regulations or its operational rules occurred when officers, etc. of the designated dispute resolution organization or of its outsourcee performed dispute resolution services (for an outsourcee, limited to those related to the services outsourced by the organization)"]
def «第三十四条の七十七第二項第八号該当» (w : «第三十四条の七十七の事実») («事由» : Ref «第五十二条の七十九の届出事由») :
    Prop :=
  (w.«第三十四条の七十七_次に掲げるときに該当する» «事由» = true ∧ w.«第三十四条の七十七_該当する事由» «事由» = .«役員等の違反行為の発生») ∧
    (w.«第三十四条の七十七_行為をした役員等の属する者» «事由» = .«業務の委託先の役員等» →
      w.«第三十四条の七十七_当該指定紛争解決機関が委託する業務に係る» «事由» = true) ∧
    w.«第三十四条の七十七_紛争解決等業務を遂行するに際しての行為である» «事由» = true ∧
    w.«第三十四条の七十七_法令又は業務規程に反する行為である» «事由» = true

instance (w : «第三十四条の七十七の事実») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第二項第八号該当» w x) := by
  unfold «第三十四条の七十七第二項第八号該当»; infer_instance

/-- 第二項第九号: 加入銀行業関係業者（法第五十二条の六十五第二項）又はその役員等が指定紛争解決機関の業務規程に反する
行為を行つた事実を知つたとき。 -/
@[provision "34_77/2/9", term "加入銀行業関係業者又はその役員等が指定紛争解決機関の業務規程に反する行為を行つた事実を知つたとき" en "when it has come to know the fact that a member bank-related business operator or its officer, etc. committed an act in violation of the operational rules of the designated dispute resolution organization"]
def «第三十四条の七十七第二項第九号該当» (w : «第三十四条の七十七の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  (w.«第三十四条の七十七_次に掲げるときに該当する» «事由» = true ∧ w.«第三十四条の七十七_該当する事由» «事由» = .«加入銀行業関係業者等の違反行為») ∧
    «第五十二条の六十五第二項の加入銀行業関係業者» w.«to指定紛争解決機関の業務の事実» «指定紛争解決機関»
      (w.«第三十四条の七十七_行為を行つた銀行業関係業者» «事由») ∧
    w.«第三十四条の七十七_業務規程に反する行為である» «事由» = true

instance (w : «第三十四条の七十七の事実») (a : Ref «民法».«人») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第二項第九号該当» w a x) := by
  unfold «第三十四条の七十七第二項第九号該当»; infer_instance

/-- 第二項: 法第五十二条の七十九第二号に規定する内閣府令で定めるとき（当該指定紛争解決機関について生じた同号の
その他の事由）は、次に掲げるときとする。 -/
@[provision "34_77/2", term "法第五十二条の七十九第二号に規定する内閣府令で定めるときは、次に掲げるときとする" en "the cases specified by Cabinet Office Order prescribed in Article 52-79, item (ii) of the Act are the following cases", defines «銀行法».«第五十二条の七十九_内閣府令で定めるとき»]
def «第三十四条の七十七第二項の内閣府令で定めるとき» («事由の前» : «子会社の事実») (w : «第三十四条の七十七の事実»)
    («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» (w.«第五十二条の七十九_事由が生じた機関» «事由») ∧
    w.«第五十二条の七十九_事由の別» «事由» = .«その他» ∧
    («第三十四条の七十七第二項第一号該当» w «事由» ∨
      «第三十四条の七十七第二項第二号該当» w (w.«第五十二条の七十九_事由が生じた機関» «事由») «事由» ∨
      «第三十四条の七十七第二項第三号該当» «事由の前» w (w.«第五十二条の七十九_事由が生じた機関» «事由») «事由» ∨
      «第三十四条の七十七第二項第四号該当» «事由の前» w (w.«第五十二条の七十九_事由が生じた機関» «事由») «事由» ∨
      «第三十四条の七十七第二項第五号該当» «事由の前» w (w.«第五十二条の七十九_事由が生じた機関» «事由») «事由» ∨
      «第三十四条の七十七第二項第六号該当» w (w.«第五十二条の七十九_事由が生じた機関» «事由») «事由» ∨
      «第三十四条の七十七第二項第七号該当» w «事由» ∨
      «第三十四条の七十七第二項第八号該当» w «事由» ∨
      «第三十四条の七十七第二項第九号該当» w (w.«第五十二条の七十九_事由が生じた機関» «事由») «事由»)

instance (v : «子会社の事実») (w : «第三十四条の七十七の事実»)
    (x : Ref «第五十二条の七十九の届出事由») : Decidable («第三十四条の七十七第二項の内閣府令で定めるとき» v w x) := by
  unfold «第三十四条の七十七第二項の内閣府令で定めるとき»; infer_instance

/-! ## 第三項 第八号・第九号の届出の期限 -/

/-- 第三項: 前項第八号又は第九号に該当するときの届出は、これらの規定に規定する事実を指定紛争解決機関が知つた日
（事由の日）から一月以内に行わなければならない（金融庁長官への届出なので、末日が行政機関の休日に当たるときは繰り
下げる。当該機関が金融庁長官に対して負う。）。 -/
@[provision "34_77/3", term "前項第八号又は第九号に該当するときの届出は、これらの規定に規定する事実を指定紛争解決機関が知つた日から一月以内に行わなければならない" en "the notification when item 8 or item 9 of the preceding paragraph applies must be made within one month from the day on which the designated dispute resolution organization came to know the fact prescribed in those provisions"]
def «第三十四条の七十七第三項の届出義務» («行政機関の休日» : List Date) (w : «第三十四条の七十七の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («事由» : Ref «第五十二条の七十九の届出事由») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の七十七第二項第八号該当» w «事由» ∨
      «第三十四条の七十七第二項第九号該当» w (w.«第五十二条の七十九_事由が生じた機関» «事由») «事由» then
    some {
      obligor := .person «指定紛争解決機関»
      owedTo := .organ «金融庁設置法».«金融庁長官»
      deadline :=
        let e := «民法».«期間の末日» { «期間» := .months 1, «期間の初日» := w.«第五十二条の七十九_事由の日» «事由», «午前零時から始まる» := false }
        .between (w.«第五十二条の七十九_事由の日» «事由») (Date.rollForward e «行政機関の休日» true) }
  else none

/-- 第三項の届出義務を満たす: 期限内に届出書を提出した（義務が生じない場合を含む。）。 -/
@[provision "34_77/3"]
def «第三十四条の七十七第三項の届出義務を満たす» («行政機関の休日» : List Date) (w : «第三十四条の七十七の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  ∀ d ∈ («第三十四条の七十七第三項の届出義務» «行政機関の休日» w «指定紛争解決機関» «事由»).toList,
    ∃ f ∈ (w.«第五十二条の七十九_届出の日» «事由»).toList, d.deadline.metBy f false = true

instance (h : List Date) (w : «第三十四条の七十七の事実») (a : Ref «民法».«人»)
    (x : Ref «第五十二条の七十九の届出事由») : Decidable («第三十四条の七十七第三項の届出義務を満たす» h w a x) := by
  unfold «第三十四条の七十七第三項の届出義務を満たす»; infer_instance

/-! ## 第一項 届出書の添付書類 -/

/-- 第一項第一号: 法第五十二条の七十九第一号に掲げる場合には、手続実施基本契約を締結し、又は終了した年月日及び
銀行業関係業者の商号を記載している。 -/
@[provision "34_77/1/1", term "法第五十二条の七十九第一号に掲げる場合手続実施基本契約を締結し、又は終了した年月日及び銀行業関係業者の商号" en "in the case listed in Article 52-79, item (i) of the Act: the date of conclusion or termination of the basic contract for implementation of procedures and the trade name of the bank-related business operator"]
def «第三十四条の七十七第一項第一号の事項» (w : «第三十四条の七十七の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  «第五十二条の七十九第一号該当» w.«to第五十二条の七十九の届出の事実» «指定紛争解決機関» «事由» →
    w.«第三十四条の七十七_契約の年月日及び銀行業関係業者の商号を記載した» «事由» = true

instance (w : «第三十四条の七十七の事実») (a : Ref «民法».«人») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第一項第一号の事項» w a x) := by
  unfold «第三十四条の七十七第一項第一号の事項»; infer_instance

/-- 第一項第二号: 次項第六号に掲げる場合には、指定紛争解決機関の役員等となつた者が暴力団員等でないことの当該役員等
となつた者による誓約を記載している。 -/
@[provision "34_77/1/2", term "次項第六号に掲げる場合指定紛争解決機関の役員等となつた者が暴力団員等でないことの当該役員等となつた者による誓約" en "in the case listed in item 6 of the following paragraph: a pledge by the person who became an officer, etc. of the designated dispute resolution organization that the person is not an organized crime group member, etc."]
def «第三十四条の七十七第一項第二号の事項» (w : «第三十四条の七十七の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  «第三十四条の七十七第二項第六号該当» w «指定紛争解決機関» «事由» →
    w.«第三十四条の七十七_暴力団員等でないことの誓約を記載した» «事由» = true

instance (w : «第三十四条の七十七の事実») (a : Ref «民法».«人») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第一項第二号の事項» w a x) := by
  unfold «第三十四条の七十七第一項第二号の事項»; infer_instance

/-- 第一項第三号: 次項第七号に掲げる場合には、銀行業関係業者が手続実施基本契約に係る債務その他の紛争解決等業務の
実施に関する義務を履行することが確実でないと見込まれる理由及び当該銀行業関係業者の商号を記載している。 -/
@[provision "34_77/1/3", term "次項第七号に掲げる場合銀行業関係業者が手続実施基本契約に係る債務その他の紛争解決等業務の実施に関する義務を履行することが確実でないと見込まれる理由及び当該銀行業関係業者の商号" en "in the case listed in item 7 of the following paragraph: the reasons why the bank-related business operator is not expected to perform with certainty its obligations relating to the implementation of dispute resolution services, and its trade name"]
def «第三十四条の七十七第一項第三号の事項» (w : «第三十四条の七十七の事実») («事由» : Ref «第五十二条の七十九の届出事由») :
    Prop :=
  «第三十四条の七十七第二項第七号該当» w «事由» →
    w.«第三十四条の七十七_義務の履行が確実でないと見込まれる理由及び商号を記載した» «事由» = true

instance (w : «第三十四条の七十七の事実») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第一項第三号の事項» w x) := by
  unfold «第三十四条の七十七第一項第三号の事項»; infer_instance

/-- 第一項第四号イ: 行為が発生した営業所又は事務所の名称。 -/
@[provision "34_77/1/4/1", term "行為が発生した営業所又は事務所の名称" en "the name of the business office or office where the act occurred"]
def «第三十四条の七十七第一項第四号イ» (w : «第三十四条の七十七の事実») («事由» : Ref «第五十二条の七十九の届出事由») :
    Prop :=
  w.«第三十四条の七十七_行為が発生した営業所又は事務所の名称を記載した» «事由» = true

instance (w : «第三十四条の七十七の事実») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第一項第四号イ» w x) := by
  unfold «第三十四条の七十七第一項第四号イ»; infer_instance

/-- 第一項第四号ロ: 行為をした役員等の氏名又は商号若しくは名称及び役職名。 -/
@[provision "34_77/1/4/2", term "行為をした役員等の氏名又は商号若しくは名称及び役職名" en "the name or trade name and title of the officer, etc. who committed the act"]
def «第三十四条の七十七第一項第四号ロ» (w : «第三十四条の七十七の事実») («事由» : Ref «第五十二条の七十九の届出事由») :
    Prop :=
  w.«第三十四条の七十七_行為をした役員等の氏名等及び役職名を記載した» «事由» = true

instance (w : «第三十四条の七十七の事実») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第一項第四号ロ» w x) := by
  unfold «第三十四条の七十七第一項第四号ロ»; infer_instance

/-- 第一項第四号ハ: 行為の概要。 -/
@[provision "34_77/1/4/3", term "行為の概要" en "an outline of the act"]
def «第三十四条の七十七第一項第四号ハ» (w : «第三十四条の七十七の事実») («事由» : Ref «第五十二条の七十九の届出事由») :
    Prop :=
  w.«第三十四条の七十七_行為の概要を記載した» «事由» = true

instance (w : «第三十四条の七十七の事実») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第一項第四号ハ» w x) := by
  unfold «第三十四条の七十七第一項第四号ハ»; infer_instance

/-- 第一項第四号ニ: 改善策。 -/
@[provision "34_77/1/4/4", term "改善策" en "remedial measures"]
def «第三十四条の七十七第一項第四号ニ» (w : «第三十四条の七十七の事実») («事由» : Ref «第五十二条の七十九の届出事由») :
    Prop :=
  w.«第三十四条の七十七_改善策を記載した» «事由» = true

instance (w : «第三十四条の七十七の事実») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第一項第四号ニ» w x) := by
  unfold «第三十四条の七十七第一項第四号ニ»; infer_instance

/-- 第一項第四号: 次項第八号又は第九号に掲げる場合には、イからニまでに掲げる事項を記載している。 -/
@[provision "34_77/1/4", term "次項第八号又は第九号に掲げる場合次に掲げる事項" en "in the case listed in item 8 or item 9 of the following paragraph: the following matters"]
def «第三十四条の七十七第一項第四号の事項» (w : «第三十四条の七十七の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  «第三十四条の七十七第二項第八号該当» w «事由» ∨
      «第三十四条の七十七第二項第九号該当» w (w.«第五十二条の七十九_事由が生じた機関» «事由») «事由» →
    «第三十四条の七十七第一項第四号イ» w «事由» ∧ «第三十四条の七十七第一項第四号ロ» w «事由» ∧
    «第三十四条の七十七第一項第四号ハ» w «事由» ∧ «第三十四条の七十七第一項第四号ニ» w «事由»

instance (w : «第三十四条の七十七の事実») (a : Ref «民法».«人») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第一項第四号の事項» w a x) := by
  unfold «第三十四条の七十七第一項第四号の事項»; infer_instance

/-- 第一項: 届出書に、理由書その他参考となるべき事項（各号に掲げる場合にあつては、当該各号に定める事項を含む。）を
記載した書類が添付されている。 -/
@[provision "34_77/1", term "届出書に理由書その他参考となるべき事項（次の各号に掲げる場合にあつては、当該各号に定める事項を含む。）を記載した書類を添付" en "attaching to the written notification a document stating a statement of reasons and other matters for reference (including, in the cases listed in the following items, the matters specified in those items)"]
def «第三十四条の七十七第一項の書類が添付されている» (w : «第三十四条の七十七の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  w.«第三十四条の七十七_理由書その他参考となるべき事項を記載した書類を添付した» «事由» = true ∧
    «第三十四条の七十七第一項第一号の事項» w «指定紛争解決機関» «事由» ∧
    «第三十四条の七十七第一項第二号の事項» w «指定紛争解決機関» «事由» ∧
    «第三十四条の七十七第一項第三号の事項» w «事由» ∧
    «第三十四条の七十七第一項第四号の事項» w «指定紛争解決機関» «事由»

instance (w : «第三十四条の七十七の事実») (a : Ref «民法».«人») (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七第一項の書類が添付されている» w a x) := by
  unfold «第三十四条の七十七第一項の書類が添付されている»; infer_instance

/-- 第一項: 法第五十二条の七十九の規定による届出をしようとするとき（当該指定紛争解決機関について生じた事由が、同条
第一号の事由であるか、その他の事由であつて本条第二項の内閣府令で定めるときに当たる。）。 -/
@[provision "34_77/1", term "法第五十二条の七十九の規定による届出をしようとするとき" en "when it is to make the notification under Article 52-79 of the Act"]
def «第三十四条の七十七_法第五十二条の七十九の届出をすべきとき» («事由の前» : «子会社の事実»)
    (w : «第三十四条の七十七の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
    w.«第五十二条の七十九_事由が生じた機関» «事由» = «指定紛争解決機関» ∧
    («第五十二条の七十九第一号該当» w.«to第五十二条の七十九の届出の事実» «指定紛争解決機関» «事由» ∨
      «第三十四条の七十七第二項の内閣府令で定めるとき» «事由の前» w «事由»)

instance (v : «子会社の事実») (w : «第三十四条の七十七の事実») (a : Ref «民法».«人»)
    (x : Ref «第五十二条の七十九の届出事由») :
    Decidable («第三十四条の七十七_法第五十二条の七十九の届出をすべきとき» v w a x) := by
  unfold «第三十四条の七十七_法第五十二条の七十九の届出をすべきとき»; infer_instance

/-- 第一項: 指定紛争解決機関は、法第五十二条の七十九の規定による届出をしようとするときは、届出書に理由書その他参考と
なるべき事項（各号に掲げる場合にあつては、当該各号に定める事項を含む。）を記載した書類を添付して金融庁長官に提出
しなければならない（法の届出をすべきときに生ずる。期限は法と同じく定めがなく、第八号・第九号の場合は第三項による。
当該機関が金融庁長官に対して負う。）。 -/
@[provision "34_77/1", term "指定紛争解決機関は、法第五十二条の七十九の規定による届出をしようとするときは、届出書に理由書その他参考となるべき事項（次の各号に掲げる場合にあつては、当該各号に定める事項を含む。）を記載した書類を添付して金融庁長官に提出しなければならない" en "a designated dispute resolution organization, when it is to make the notification under Article 52-79 of the Act, must submit the written notification to the Commissioner of the Financial Services Agency with a document attached stating a statement of reasons and other matters for reference (including, in the cases listed in the following items, the matters specified in those items)"]
def «第三十四条の七十七第一項の提出義務» («事由の前» : «子会社の事実») (w : «第三十四条の七十七の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («事由» : Ref «第五十二条の七十九の届出事由») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十四条の七十七_法第五十二条の七十九の届出をすべきとき» «事由の前» w «指定紛争解決機関» «事由» then
    some {
      obligor := .person «指定紛争解決機関»
      owedTo := .organ «金融庁設置法».«金融庁長官»
      deadline := .continuing }
  else none

/-- 第一項の提出義務を満たす: 所定の書類を添付した届出書を金融庁長官に提出した。 -/
@[provision "34_77/1"]
def «第三十四条の七十七第一項の提出義務を満たす» («事由の前» : «子会社の事実») (w : «第三十四条の七十七の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («事由» : Ref «第五十二条の七十九の届出事由») : Prop :=
  ∀ _d ∈ («第三十四条の七十七第一項の提出義務» «事由の前» w «指定紛争解決機関» «事由»).toList,
    (w.«第五十二条の七十九_届出の日» «事由»).isSome = true ∧
    «第三十四条の七十七第一項の書類が添付されている» w «指定紛争解決機関» «事由»

instance (v : «子会社の事実») (w : «第三十四条の七十七の事実») (a : Ref «民法».«人»)
    (x : Ref «第五十二条の七十九の届出事由») : Decidable («第三十四条の七十七第一項の提出義務を満たす» v w a x) := by
  unfold «第三十四条の七十七第一項の提出義務を満たす»; infer_instance

end «銀行法施行規則»
