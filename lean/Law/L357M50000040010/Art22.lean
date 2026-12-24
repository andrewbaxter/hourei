import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L410AC1000000130.Organs
import Law.L417AC0000000086.Company
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art14_2
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art16_4
import Law.L356AC0000000059.Art30
import Law.L357M50000040010.Art5
import Law.L357M50000040010.Art17_4_3
import Law.L357M50000040010.Art17_5
import Law.L357M50000040010.Art17_5_2

/-! # 銀行法施行規則 第二十二条（合併の認可の申請）

銀行が法第三十条第一項の合併の認可を受けようとするときに認可申請書に添付する書面（第一項各号）と、
第一項第十一号の二・第十三号の議決権への法第二条第十一項の準用（第二項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 申請をする銀行、合併の当事者、子会社とする会社などは人（`Ref «民法».«人»`）、合併は法第三十条の実体
  （`«合併»`）、合併の認可の申請（認可申請書）は本条の実体（`«第二十二条の合併の認可の申請»`）である。規定は申請時の状況
  `w`（`«第二十二条の事実»`）、合併後の状況 `«合併後»`（`«第二十二条の合併後の事実»`）、申請をする銀行
  （`«銀行»`）と申請を受け取る。同じ `Ref` は両方の状況で同じ者である（旧符号化の `«第二十二条の合併の認可の
  申請»` の記録は、申請者・合併の事実・合併前後の関係者・各会社の事実を一の値に持たせていた。）。
* その銀行がその申請により認可を受けようとすることは銀行と申請の間の事実、申請に係る合併・金融庁長官に提出したか・
  添付した各書面は申請の事実（会社に関する書面は申請と会社の事実）である。合併の当事者と合併後存続し又は合併により
  設立される会社は法第三十条の事実による。合併により消滅する会社は、当事者のうち合併後存続し又は合併により設立
  される会社でない者とする。
* 旧符号化は添付書面を書面の種類の一覧として問い、各号が求める一覧（`«第二十二条第一項の添付書面»` 等）を
  計算した。本符号化は書面ごとに添付したかを問い、各号の定義はその号の書面が添付されていることを述べる
  （第十七条の五の二と同じ。）。号の名前（`«第二十二条第一項第五号の書面»` 等）は保つ。第十一号・第十一号の二の
  「第十七条の五第一項第四号に掲げる書面」「第十七条の五の二第一項第四号に掲げる書面」は、本文の言うとおり一の書面
  として添付したかを問う。
* 合併後の状況は第十七条の五の二の `«第十七条の五の二の会社の事実»`（法第十六条の四・第十七条の四の三の事実）に、
  第十二号の子会社等（法第十四条の二第二号）のための `«第十四条の二の銀行の事実»` と、第九号・第九号の二の機関設計
  のための `«会社法».«会社の事実»` を併せたものとする。第十一号・第十一号の二・第十三号の「当該合併により」は、
  合併後の状況でそうであり、申請時の状況 `w` でそうでないこととし、対象の会社は合併後の状況の人
  （`«この状況の人»`）のうちに求める。
* 子会社対象会社（法第十六条の二第一項）、同項第十五号に掲げる会社（銀行業高度化等会社）、第十七条の四の三に規定
  する会社、法第十六条の四第一項の国内の会社は第十七条の五の二の定義を、他業銀行業高度化等会社は第十七条の五
  第三項の定義を、外国の銀行業高度化等会社は第十七条の五の二第一項の定義を合併後の状況で用いる（旧符号化の
  `«第二十二条_銀行業高度化等会社»`・`«第二十二条_第十七条の四の三に規定する会社»`・判断の対象の会社の一覧・
  会社の事実を番号で引く定義はなくなつた。）。
* 株券発行会社（会社法第百十七条第七項）は施行規則第五条の人の事実 `«株券発行会社である»` と同条の
  `«施行規則第五条_株券発行会社»` による（同じ事実を二度問わないため、`w` は同条の状況を拡張する。）。
* 未符号化の参照（PLACEHOLDER）: 会社法第七百八十四条の二・第七百九十六条の二・第八百五条の二（請求）、
  第七百八十九条第二項・第三項等（公告及び催告、異議を述べた債権者）。いずれも合併と会社の事実を読む外部の定義と
  する。株式の併合をするかは合併と会社の事実、新株予約権を発行しているかは会社の事実とする。合併と会社の
  会社法の事実（請求、公告の方法、異議を述べた債権者、株式の併合）は `«第二十二条の合併の会社法の事実»` に置き、
  同じ事実を問う第三十四条の二十九（銀行持株会社の合併）の状況もこれを拡張して本条の定義を呼ぶ。
* 提出義務は、申請をする銀行が本条の名指す金融庁長官（`«金融庁設置法».«金融庁長官»`）に対して負う。本条は提出の
  期限を定めない（旧符号化は本文にない「合併がその効力を生ずる日」を期限としていたが、除いた。）。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 銀行がする、法第三十条第一項の規定による合併の認可についての一の申請（認可申請書）。 -/
@[provision "22/1", entity, term "認可申請書" en "application for authorization (of a merger)"]
structure «第二十二条の合併の認可の申請» where
  deriving Repr, DecidableEq


/-- 第一項第六号から第七号まで: 合併とその当事者である会社についての会社法の事実（同法は未符号化）。第三十四条の
二十九（銀行持株会社の合併の認可の申請）も同じ事実を問うので、同条の状況もこれを拡張する。 -/
@[provision "22/1", situation]
structure «第二十二条の合併の会社法の事実» where
  /-- 第六号: その合併について、その会社に会社法第七百八十四条の二、第七百九十六条の二又は第八百五条の二の規定に
  よる請求をした株主があるか（同法は未符号化）。 -/
  «第二十二条_会社法第七百八十四条の二等の請求をした株主がある» :
    («合併» : Ref «合併») → («会社» : Ref «民法».«人») → Bool
  /-- 第六号の二: その合併について、その会社が会社法第七百八十九条第三項若しくは第七百九十九条第三項又は第八百十条
  第三項（同法第七百九十三条第二項・第八百十三条第二項において準用する場合を含む。）の規定により公告を官報のほか
  時事に関する事項を掲載する日刊新聞紙又は電子公告によつてしたか（同法は未符号化）。 -/
  «第二十二条_公告を官報のほか日刊新聞紙又は電子公告によつてした» :
    («合併» : Ref «合併») → («会社» : Ref «民法».«人») → Bool
  /-- 第六号の二: その合併について、その会社がした会社法第七百八十九条第二項等の公告及び催告に対し異議を述べた
  債権者があるか（同法は未符号化）。 -/
  «第二十二条_異議を述べた債権者がある» : («合併» : Ref «合併») → («会社» : Ref «民法».«人») → Bool
  /-- 第七号: その合併に当たり、その会社が株式の併合をするか。 -/
  «第二十二条_株式の併合をする» : («合併» : Ref «合併») → («会社» : Ref «民法».«人») → Bool
attribute [provision "22/1/6", term "会社法第七百八十四条の二、第七百九十六条の二又は第八百五条の二の規定による請求をした株主がある" en "there is a shareholder who made a demand under Article 784-2, 796-2 or 805-2 of the Companies Act"] «銀行法施行規則».«第二十二条の合併の会社法の事実».«第二十二条_会社法第七百八十四条の二等の請求をした株主がある»
attribute [provision "22/1/6_2", term "同法第七百八十九条第三項（同法第七百九十三条第二項において準用する場合を含む。以下同じ。）若しくは第七百九十九条第三項又は第八百十条第三項（同法第八百十三条第二項において準用する場合を含む。以下同じ。）の規定により公告を官報のほか時事に関する事項を掲載する日刊新聞紙又は電子公告によつてした" en "gave public notice under Article 789(3), 799(3) or 810(3) of that Act in the Official Gazette and in a daily newspaper publishing current affairs or by electronic public notice"] «銀行法施行規則».«第二十二条の合併の会社法の事実».«第二十二条_公告を官報のほか日刊新聞紙又は電子公告によつてした»
attribute [provision "22/1/6_2", term "異議を述べた債権者がある" en "there is a creditor who has raised an objection"] «銀行法施行規則».«第二十二条の合併の会社法の事実».«第二十二条_異議を述べた債権者がある»
attribute [provision "22/1/7", term "株式の併合をする" en "carries out a share consolidation"] «銀行法施行規則».«第二十二条の合併の会社法の事実».«第二十二条_株式の併合をする»

/-- 第一項: 合併の認可の申請に関する事実（申請時の状況）。 -/
@[provision "22/1", situation]
structure «第二十二条の事実» extends «第十七条の五の二の会社の事実», «第五条の認可申請の事実»,
    «第二十二条の合併の会社法の事実» where
  /-- 第一項: その銀行がその申請により法第三十条第一項の合併の認可を受けようとするか。 -/
  «第二十二条_認可を受けようとする» :
    («銀行» : Ref «民法».«人») → («申請» : Ref «第二十二条の合併の認可の申請») → Bool
  /-- その申請に係る合併（その申請が求める合併の認可の合併）。 -/
  «第二十二条_申請に係る合併» : Ref «第二十二条の合併の認可の申請» → Ref «合併»
  /-- 第一項: 認可申請書を金融庁長官に提出したか。 -/
  «第二十二条_認可申請書を金融庁長官に提出した» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第七号の二: その会社が新株予約権を発行しているか。 -/
  «第二十二条_新株予約権を発行している» : Ref «民法».«人» → Bool
  /-- 第一号: 理由書を添付したか。 -/
  «第二十二条_理由書» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第二号: 株主総会の議事録その他必要な手続があつたことを証する書面を添付したか。 -/
  «第二十二条_株主総会の議事録その他必要な手続があつたことを証する書面» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第三号: 合併契約の内容を記載した書面を添付したか。 -/
  «第二十二条_合併契約の内容を記載した書面» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第四号: 合併費用を記載した書面を添付したか。 -/
  «第二十二条_合併費用を記載した書面» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第五号（第十号において掲げる場合を含む。）: その会社の最終の貸借対照表、損益計算書及び株主資本等変動計算書
  並びに最近の日計表を添付したか。 -/
  «第二十二条_最終の貸借対照表等及び最近の日計表» :
    («申請» : Ref «第二十二条の合併の認可の申請») → («会社» : Ref «民法».«人») → Bool
  /-- 第六号: その会社の株主がした請求に係る手続の経過を記載した書面を添付したか。 -/
  «第二十二条_請求に係る手続の経過を記載した書面» :
    («申請» : Ref «第二十二条の合併の認可の申請») → («会社» : Ref «民法».«人») → Bool
  /-- 第六号の二: その会社が会社法第七百八十九条第二項若しくは第七百九十九条第二項又は第八百十条第二項の規定による
  公告及び催告をしたことを証する書面を添付したか。 -/
  «第二十二条_公告及び催告をしたことを証する書面» :
    («申請» : Ref «第二十二条の合併の認可の申請») → («会社» : Ref «民法».«人») → Bool
  /-- 第六号の二括弧書: その会社が官報のほか時事に関する事項を掲載する日刊新聞紙又は電子公告による公告をしたことを
  証する書面を添付したか。 -/
  «第二十二条_官報のほか日刊新聞紙又は電子公告による公告をしたことを証する書面» :
    («申請» : Ref «第二十二条の合併の認可の申請») → («会社» : Ref «民法».«人») → Bool
  /-- 第六号の二: その会社が異議を述べた債権者に対し弁済し若しくは相当の担保を提供し若しくは当該債権者に弁済を
  受けさせることを目的として相当の財産を信託したこと又は当該合併をしても当該債権者を害するおそれがないことを
  証する書面を添付したか。 -/
  «第二十二条_異議を述べた債権者に対する弁済等を証する書面» :
    («申請» : Ref «第二十二条の合併の認可の申請») → («会社» : Ref «民法».«人») → Bool
  /-- 第七号: その会社が会社法第二百十九条第一項本文の規定による公告をしたことを証する書面又は当該株式の全部に
  ついて株券を発行していないことを証する書面を添付したか。 -/
  «第二十二条_株券に係る公告をしたこと又は株券を発行していないことを証する書面» :
    («申請» : Ref «第二十二条の合併の認可の申請») → («会社» : Ref «民法».«人») → Bool
  /-- 第七号の二: その会社が会社法第二百九十三条第一項の規定による公告をしたことを証する書面又は同項に規定する
  新株予約権証券を発行していないことを証する書面を添付したか。 -/
  «第二十二条_新株予約権証券に係る公告をしたこと又は発行していないことを証する書面» :
    («申請» : Ref «第二十二条の合併の認可の申請») → («会社» : Ref «民法».«人») → Bool
  /-- 第八号: 私的独占の禁止及び公正取引の確保に関する法律第十五条第二項の規定による届出をしたことを証明する書面を
  添付したか。 -/
  «第二十二条_独占禁止法第十五条第二項の届出をしたことを証明する書面» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第九号: 合併後存続する銀行又は合併により設立される銀行の定款を添付したか。 -/
  «第二十二条_合併後の銀行の定款» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第九号: 合併後の銀行の取締役の履歴書を添付したか。 -/
  «第二十二条_取締役の履歴書» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第九号: 合併後の銀行の監査役の履歴書を添付したか。 -/
  «第二十二条_監査役の履歴書» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第九号括弧書: 合併後の銀行（指名委員会等設置会社）の執行役の履歴書を添付したか。 -/
  «第二十二条_執行役の履歴書» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第九号: 営業所の位置及び当該銀行を所属銀行とする銀行代理業者の当該銀行のために銀行代理業を営む営業所又は
  事務所の設置の状況を記載した書面を添付したか。 -/
  «第二十二条_営業所の位置及び銀行代理業者の営業所等の設置の状況を記載した書面» :
    Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第九号: 合併後における収支及び単体自己資本比率の見込みを記載した書面を添付したか。 -/
  «第二十二条_合併後における収支及び単体自己資本比率の見込みを記載した書面» :
    Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第九号の二: 合併後の銀行の会計参与の履歴書を添付したか。 -/
  «第二十二条_会計参与の履歴書» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第九号の三: 合併後の銀行の会計監査人の履歴書を添付したか。 -/
  «第二十二条_会計監査人の履歴書» : Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第十号: 銀行でない当事者であるその会社の従前の定款を添付したか。 -/
  «第二十二条_従前の定款» :
    («申請» : Ref «第二十二条の合併の認可の申請») → («会社» : Ref «民法».«人») → Bool
  /-- 第十一号: その子会社対象会社に関する第十七条の五第一項第四号に掲げる書面を添付したか。 -/
  «第二十二条_第十七条の五第一項第四号に掲げる書面» :
    («申請» : Ref «第二十二条の合併の認可の申請») → («会社» : Ref «民法».«人») → Bool
  /-- 第十一号の二: その会社に関する第十七条の五の二第一項第四号に掲げる書面を添付したか。 -/
  «第二十二条_第十七条の五の二第一項第四号に掲げる書面» :
    («申請» : Ref «第二十二条の合併の認可の申請») → («会社» : Ref «民法».«人») → Bool
  /-- 第十二号: 合併後の銀行及びその子会社等の収支及び連結自己資本比率の見込みを記載した書面を添付したか。 -/
  «第二十二条_銀行及び子会社等の収支及び連結自己資本比率の見込みを記載した書面» :
    Ref «第二十二条の合併の認可の申請» → Bool
  /-- 第十三号: その国内の会社の名称及び業務の内容を記載した書面を添付したか。 -/
  «第二十二条_国内の会社の名称及び業務の内容を記載した書面» :
    («申請» : Ref «第二十二条の合併の認可の申請») → («会社» : Ref «民法».«人») → Bool
  /-- 第十四号: その他法第三十一条の規定による審査をするため参考となるべき事項を記載した書面を添付したか。 -/
  «第二十二条_審査の参考となるべき事項を記載した書面» : Ref «第二十二条の合併の認可の申請» → Bool
attribute [provision "22/1", term "法第三十条第一項の規定による合併の認可を受けようとする" en "seeks authorization of a merger under Article 30(1) of the Act"] «銀行法施行規則».«第二十二条の事実».«第二十二条_認可を受けようとする»
attribute [provision "22/1", term "合併の認可" en "authorization of a merger (the merger applied for)"] «銀行法施行規則».«第二十二条の事実».«第二十二条_申請に係る合併»
attribute [provision "22/1", term "金融庁長官に提出" en "submits to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第二十二条の事実».«第二十二条_認可申請書を金融庁長官に提出した»
attribute [provision "22/1/7_2", term "新株予約権を発行している" en "has issued share options"] «銀行法施行規則».«第二十二条の事実».«第二十二条_新株予約権を発行している»
attribute [provision "22/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第二十二条の事実».«第二十二条_理由書»
attribute [provision "22/1/2", term "株主総会の議事録その他必要な手続があつたことを証する書面" en "the minutes of the shareholders' meeting or other documents proving that the necessary procedures were taken"] «銀行法施行規則».«第二十二条の事実».«第二十二条_株主総会の議事録その他必要な手続があつたことを証する書面»
attribute [provision "22/1/3", term "合併契約の内容を記載した書面" en "a document stating the contents of the merger agreement"] «銀行法施行規則».«第二十二条の事実».«第二十二条_合併契約の内容を記載した書面»
attribute [provision "22/1/4", term "合併費用を記載した書面" en "a document stating the merger costs"] «銀行法施行規則».«第二十二条の事実».«第二十二条_合併費用を記載した書面»
attribute [provision "22/1/5", term "最終の貸借対照表、損益計算書及び株主資本等変動計算書並びに最近の日計表" en "the latest balance sheet, profit and loss statement and statement of changes in shareholders' equity, and the latest daily statement"] «銀行法施行規則».«第二十二条の事実».«第二十二条_最終の貸借対照表等及び最近の日計表»
attribute [provision "22/1/6", term "当該請求に係る手続の経過を記載した書面" en "a document stating the progress of the procedures for the demand"] «銀行法施行規則».«第二十二条の事実».«第二十二条_請求に係る手続の経過を記載した書面»
attribute [provision "22/1/6_2", term "会社法第七百八十九条第二項（第三号を除き、同法第七百九十三条第二項において準用する場合を含む。以下同じ。）若しくは第七百九十九条第二項又は第八百十条第二項（第三号を除き、同法第八百十三条第二項において準用する場合を含む。以下同じ。）の規定による公告及び催告" "をしたこと" "を証する書面" en "a document proving that public notice and demand under Article 789(2), 799(2) or 810(2) of the Companies Act were given"] «銀行法施行規則».«第二十二条の事実».«第二十二条_公告及び催告をしたことを証する書面»
attribute [provision "22/1/6_2", term "これらの方法による公告）をしたこと" "を証する書面" en "a document proving that public notice was given by those methods"] «銀行法施行規則».«第二十二条の事実».«第二十二条_官報のほか日刊新聞紙又は電子公告による公告をしたことを証する書面»
attribute [provision "22/1/6_2", term "当該債権者に対し弁済し若しくは相当の担保を提供し若しくは当該債権者に弁済を受けさせることを目的として相当の財産を信託したこと又は当該合併をしても当該債権者を害するおそれがないことを証する書面" en "a document proving that the company paid, provided reasonable security to, or entrusted reasonable property for payment to the creditor, or that the merger is not likely to harm the creditor"] «銀行法施行規則».«第二十二条の事実».«第二十二条_異議を述べた債権者に対する弁済等を証する書面»
attribute [provision "22/1/7", term "会社法第二百十九条第一項本文の規定による公告をしたことを証する書面又は当該株式の全部について株券を発行していないことを証する書面" en "a document proving public notice under the main clause of Article 219(1) of the Companies Act, or a document proving that no share certificates have been issued for any of the shares"] «銀行法施行規則».«第二十二条の事実».«第二十二条_株券に係る公告をしたこと又は株券を発行していないことを証する書面»
attribute [provision "22/1/7_2", term "会社法第二百九十三条第一項の規定による公告をしたことを証する書面又は同項に規定する新株予約権証券を発行していないことを証する書面" en "a document proving public notice under Article 293(1) of the Companies Act, or a document proving that no share option certificates prescribed in that paragraph have been issued"] «銀行法施行規則».«第二十二条の事実».«第二十二条_新株予約権証券に係る公告をしたこと又は発行していないことを証する書面»
attribute [provision "22/1/8", term "私的独占の禁止及び公正取引の確保に関する法律（昭和二十二年法律第五十四号）第十五条第二項の規定による届出をしたことを証明する書面" en "a document certifying the notification under Article 15(2) of the Act on Prohibition of Private Monopolization and Maintenance of Fair Trade"] «銀行法施行規則».«第二十二条の事実».«第二十二条_独占禁止法第十五条第二項の届出をしたことを証明する書面»
attribute [provision "22/1/9", term "合併後存続する銀行又は合併により設立される銀行の定款" en "the articles of incorporation of the bank surviving or incorporated by the merger"] «銀行法施行規則».«第二十二条の事実».«第二十二条_合併後の銀行の定款»
attribute [provision "22/1/9", term "取締役" "の履歴書" context "定款、取締役及び" en "résumés of the directors"] «銀行法施行規則».«第二十二条の事実».«第二十二条_取締役の履歴書»
attribute [provision "22/1/9", term "監査役" "の履歴書" en "résumés of the company auditors"] «銀行法施行規則».«第二十二条の事実».«第二十二条_監査役の履歴書»
attribute [provision "22/1/9", term "執行役" en "executive officers (their résumés)"] «銀行法施行規則».«第二十二条の事実».«第二十二条_執行役の履歴書»
attribute [provision "22/1/9", term "営業所の位置及び当該銀行を所属銀行とする銀行代理業者の当該銀行のために銀行代理業を営む営業所又は事務所の設置の状況を記載した書面" en "a document stating the locations of the business offices and the establishment of business offices or offices of bank agents conducting bank agency business for the bank as their principal bank"] «銀行法施行規則».«第二十二条の事実».«第二十二条_営業所の位置及び銀行代理業者の営業所等の設置の状況を記載した書面»
attribute [provision "22/1/9", term "合併後における収支及び単体自己資本比率の見込みを記載した書面" en "a document stating the projected income and expenditure and non-consolidated capital adequacy ratio after the merger"] «銀行法施行規則».«第二十二条の事実».«第二十二条_合併後における収支及び単体自己資本比率の見込みを記載した書面»
attribute [provision "22/1/9_2", term "当該銀行の会計参与の履歴書" en "résumés of the accounting advisors of the bank"] «銀行法施行規則».«第二十二条の事実».«第二十二条_会計参与の履歴書»
attribute [provision "22/1/9_3", term "合併後存続する銀行又は合併により設立される銀行の会計監査人の履歴書" en "résumés of the financial auditors of the bank surviving or incorporated by the merger"] «銀行法施行規則».«第二十二条の事実».«第二十二条_会計監査人の履歴書»
attribute [provision "22/1/10", term "当該銀行でない当事者の従前の定款" en "the existing articles of incorporation of the party that is not a bank"] «銀行法施行規則».«第二十二条の事実».«第二十二条_従前の定款»
attribute [provision "22/1/11", term "当該子会社対象会社に関する第十七条の五第一項第四号に掲げる書面" en "the documents listed in Article 17-5(1)(iv) concerning the company eligible to be a subsidiary"] «銀行法施行規則».«第二十二条の事実».«第二十二条_第十七条の五第一項第四号に掲げる書面»
attribute [provision "22/1/11_2", term "当該会社に関する第十七条の五の二第一項第四号に掲げる書面" en "the documents listed in Article 17-5-2(1)(iv) concerning the company"] «銀行法施行規則».«第二十二条の事実».«第二十二条_第十七条の五の二第一項第四号に掲げる書面»
attribute [provision "22/1/12", term "当該銀行及び当該子会社等の収支及び連結自己資本比率の見込みを記載した書面" en "a document stating the projected income and expenditure and consolidated capital adequacy ratio of the bank and its subsidiaries, etc."] «銀行法施行規則».«第二十二条の事実».«第二十二条_銀行及び子会社等の収支及び連結自己資本比率の見込みを記載した書面»
attribute [provision "22/1/13", term "当該国内の会社の名称及び業務の内容を記載した書面" en "a document stating the name and business of the domestic company"] «銀行法施行規則».«第二十二条の事実».«第二十二条_国内の会社の名称及び業務の内容を記載した書面»
attribute [provision "22/1/14", term "その他法第三十一条の規定による審査をするため参考となるべき事項を記載した書面" en "a document stating other matters useful for the examination under Article 31 of the Act"] «銀行法施行規則».«第二十二条の事実».«第二十二条_審査の参考となるべき事項を記載した書面»

/-- 第一項: 合併後の状況。申請時の状況（«第二十二条の事実»）の後の時点の同じ世界（その状況を拡張する。）で、
子会社・議決権・会社の類型（第十七条の五の二の会社の事実）、子会社等（法第十四条の二）及び会社の機関設計（会社法）を
判断する。 -/
@[provision "22/1", situation]
structure «第二十二条の合併後の事実» extends «第二十二条の事実», «銀行法».«第十四条の二の銀行の事実»,
    «会社法».«会社の事実» where

/-! ## 用語 -/

/-- 第十号: その者が合併の当事者である。 -/
@[provision "22/1/10", term "合併の当事者" en "party to the merger"]
def «第二十二条_合併の当事者» (w : «第三十条第一項の合併の事実») («合併» : Ref «合併») («当事者» : Ref «民法».«人») :
    Prop :=
  «当事者» ∈ w.«合併の当事者である会社» «合併»

instance (w : «第三十条第一項の合併の事実») (m : Ref «合併») (p : Ref «民法».«人») :
    Decidable («第二十二条_合併の当事者» w m p) := by
  unfold «第二十二条_合併の当事者»; infer_instance

/-- 第九号: 合併後存続する銀行又は合併により設立される銀行。 -/
@[provision "22/1/9", term "合併後存続する銀行又は合併により設立される銀行"
    en "the bank surviving the merger or incorporated by the merger"]
def «第二十二条_合併後の銀行» (w : «第三十条第一項の合併の事実») («合併» : Ref «合併») : Ref «民法».«人» :=
  w.«合併後存続し又は合併により設立される会社» «合併»

/-- 第七号・第七号の二: 当事者が合併により消滅する会社である（合併後存続する会社でない。）。 -/
@[provision "22/1/7", term "合併により消滅する会社" en "company dissolved by the merger"]
def «第二十二条_合併により消滅する会社» (w : «第三十条第一項の合併の事実») («合併» : Ref «合併»)
    («当事者» : Ref «民法».«人») : Prop :=
  «第二十二条_合併の当事者» w «合併» «当事者» ∧ «当事者» ≠ «第二十二条_合併後の銀行» w «合併»

instance (w : «第三十条第一項の合併の事実») (m : Ref «合併») (p : Ref «民法».«人») :
    Decidable («第二十二条_合併により消滅する会社» w m p) := by
  unfold «第二十二条_合併により消滅する会社»; infer_instance

-- PLACEHOLDER 417AC0000000086:784_2 «第二十二条_会社法第七百八十四条の二等の請求をした株主がある»
/-- 第六号: 会社法第七百八十四条の二、第七百九十六条の二又は第八百五条の二の規定による請求をした株主がある
（同法が符号化されるまでは入力）。 -/
@[provision "22/1/6", term "会社法第七百八十四条の二、第七百九十六条の二又は第八百五条の二の規定による請求をした株主がある"
    en "there is a shareholder who made a demand under Article 784-2, 796-2 or 805-2 of the Companies Act"
    status "external"]
def «第二十二条_会社法第七百八十四条の二等の請求をした株主がある» (w : «第二十二条の合併の会社法の事実»)
    («合併» : Ref «合併»)
    («当事者» : Ref «民法».«人») : Prop :=
  w.«第二十二条_会社法第七百八十四条の二等の請求をした株主がある» «合併» «当事者» = true

instance (w : «第二十二条の合併の会社法の事実») (m : Ref «合併») (p : Ref «民法».«人») :
    Decidable («第二十二条_会社法第七百八十四条の二等の請求をした株主がある» w m p) := by
  unfold «第二十二条_会社法第七百八十四条の二等の請求をした株主がある»; infer_instance

-- PLACEHOLDER 417AC0000000086:789/3 «第二十二条_公告を官報のほか日刊新聞紙又は電子公告によつてした»
/-- 第六号の二括弧書: 会社法第七百八十九条第三項若しくは第七百九十九条第三項又は第八百十条第三項の規定により
公告を官報のほか時事に関する事項を掲載する日刊新聞紙又は電子公告によつてした（同法が符号化されるまでは入力）。 -/
@[provision "22/1/6_2", term "同法第七百八十九条第三項（同法第七百九十三条第二項において準用する場合を含む。以下同じ。）若しくは第七百九十九条第三項又は第八百十条第三項（同法第八百十三条第二項において準用する場合を含む。以下同じ。）の規定により公告を官報のほか時事に関する事項を掲載する日刊新聞紙又は電子公告によつてした"
    en "gave public notice under Article 789(3), 799(3) or 810(3) of that Act in the Official Gazette and in a daily newspaper publishing current affairs or by electronic public notice"
    status "external"]
def «第二十二条_公告を官報のほか日刊新聞紙又は電子公告によつてした» (w : «第二十二条の合併の会社法の事実»)
    («合併» : Ref «合併»)
    («当事者» : Ref «民法».«人») : Prop :=
  w.«第二十二条_公告を官報のほか日刊新聞紙又は電子公告によつてした» «合併» «当事者» = true

instance (w : «第二十二条の合併の会社法の事実») (m : Ref «合併») (p : Ref «民法».«人») :
    Decidable («第二十二条_公告を官報のほか日刊新聞紙又は電子公告によつてした» w m p) := by
  unfold «第二十二条_公告を官報のほか日刊新聞紙又は電子公告によつてした»; infer_instance

-- PLACEHOLDER 417AC0000000086:789/1 «第二十二条_異議を述べた債権者がある»
/-- 第六号の二: 会社法の規定による公告及び催告に対し異議を述べた債権者がある（同法が符号化されるまでは入力）。 -/
@[provision "22/1/6_2", term "異議を述べた債権者がある" en "there is a creditor who has raised an objection"
    status "external"]
def «第二十二条_異議を述べた債権者がある» (w : «第二十二条の合併の会社法の事実»)
    («合併» : Ref «合併»)
    («当事者» : Ref «民法».«人») : Prop :=
  w.«第二十二条_異議を述べた債権者がある» «合併» «当事者» = true

instance (w : «第二十二条の合併の会社法の事実») (m : Ref «合併») (p : Ref «民法».«人») :
    Decidable («第二十二条_異議を述べた債権者がある» w m p) := by
  unfold «第二十二条_異議を述べた債権者がある»; infer_instance

/-- 第七号: 株券発行会社（会社法第百十七条第七項。施行規則第五条の外部の定義による。）。 -/
@[provision "22/1/7", term "株券発行会社" en "company issuing share certificates" status "external"]
def «第二十二条_株券発行会社» (w : «第二十二条の事実») («会社» : Ref «民法».«人») : Prop :=
  «施行規則第五条_株券発行会社» w.«to第五条の認可申請の事実» «会社»

instance (w : «第二十二条の事実») (p : Ref «民法».«人») : Decidable («第二十二条_株券発行会社» w p) := by
  unfold «第二十二条_株券発行会社»; infer_instance

/-- 第十一号の二: 他業銀行業高度化等会社（第十七条の五第三項: 法第十六条の二第一項第十五号に掲げる会社（第十七条の
四の三に規定する会社及び外国の会社を除く。））である（合併後の状況で判断する。）。 -/
@[provision "22/1/11_2", term "他業銀行業高度化等会社" en "other-business banking advancement company"]
def «第二十二条_他業銀行業高度化等会社» («合併後» : «第二十二条の合併後の事実») («当該銀行» «当該会社» : Ref «民法».«人») («判断の日» : Date) :
    Prop :=
  «第十七条の五第三項の他業銀行業高度化等会社» «合併後».«to第十七条の五の二の会社の事実» «当該銀行» «当該会社» «判断の日»

instance (v : «第二十二条の合併後の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («第二十二条_他業銀行業高度化等会社» v b c d) := by
  unfold «第二十二条_他業銀行業高度化等会社»; infer_instance

/-- 第十一号の二: 外国の銀行業高度化等会社（第十七条の五の二第一項: 法第十六条の二第一項第十五号に掲げる会社であつて
外国の会社であるもの）である（合併後の状況で判断する。）。 -/
@[provision "22/1/11_2", term "外国の銀行業高度化等会社" en "foreign banking advancement company"]
def «第二十二条_外国の銀行業高度化等会社» («合併後» : «第二十二条の合併後の事実») («当該銀行» «当該会社» : Ref «民法».«人») («判断の日» : Date) :
    Prop :=
  «外国の銀行業高度化等会社» «合併後».«to第十七条の五の二の会社の事実» «当該銀行» «当該会社» «判断の日»

instance (v : «第二十二条の合併後の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («第二十二条_外国の銀行業高度化等会社» v b c d) := by
  unfold «第二十二条_外国の銀行業高度化等会社»; infer_instance

/-! ## 第二項 議決権 -/

/-- 第二項: 法第二条第十一項の前項第十一号の二及び第十三号の議決権への準用。 -/
@[provision "22/2", term "法第二条第十一項の規定は、前項第十一号の二及び第十三号に規定する議決権について準用する"
    en "Article 2(11) of the Act applies mutatis mutandis to the voting rights prescribed in items 11-2 and 13 of the preceding paragraph",
    entity]
structure «第二十二条第二項の準用» where
  deriving Repr, DecidableEq

/-- 第二項: 前項第十一号の二及び第十三号に規定する議決権。当該銀行又はその子会社が当該会社の議決権を合算してその
基準議決権数（法第十六条の四第一項）を超えて保有する（議決権の数は法第二条第十一項により数える。）。 -/
@[provision "22/2", term "前項第十一号の二及び第十三号に規定する議決権"
    en "voting rights prescribed in items 11-2 and 13 of the preceding paragraph (held in excess of the base number)",
    applies "356AC0000000059:2/11"]
def «第二十二条第二項_銀行等が合算して基準議決権数を超えて保有する» (w : «銀行法».«子会社の事実»)
    («当該銀行» «当該会社» : Ref «民法».«人») : Prop :=
  «銀行法».«合算してその基準議決権数を超える» w («銀行法».«当該銀行又はその子会社» w «当該銀行») «当該会社»

instance (w : «銀行法».«子会社の事実») (b c : Ref «民法».«人») :
    Decidable («第二十二条第二項_銀行等が合算して基準議決権数を超えて保有する» w b c) := by
  unfold «第二十二条第二項_銀行等が合算して基準議決権数を超えて保有する»; infer_instance

/-! ## 申請の場合 -/

/-- 第一項: 銀行が、その申請により法第三十条第一項の規定による合併の認可を受けようとするとき（当該銀行が当事者
である合併が同項の「合併」に当たる。）。 -/
@[provision "22/1", term "銀行は、法第三十条第一項の規定による合併の認可を受けようとするとき"
    en "when a bank seeks authorization of a merger under Article 30(1) of the Act"]
def «第二十二条_合併の認可を受けようとする» (w : «第二十二条の事実») («銀行» : Ref «民法».«人»)
    («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  w.«第二十二条_認可を受けようとする» «銀行» «申請» = true ∧
  «第二十二条_合併の当事者» w.«to第三十条第一項の合併の事実» (w.«第二十二条_申請に係る合併» «申請») «銀行» ∧
  «第三十条第一項の合併» w.«to第三十条第一項の合併の事実» (w.«第二十二条_申請に係る合併» «申請»)

instance (w : «第二十二条の事実») (b : Ref «民法».«人») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条_合併の認可を受けようとする» w b a) := by
  unfold «第二十二条_合併の認可を受けようとする»; infer_instance

/-! ## 第一項 添付書面 -/

/-- 第一号: 理由書。 -/
@[provision "22/1/1", term "理由書" en "has attached: statement of reasons"]
def «第二十二条第一項第一号の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  w.«第二十二条_理由書» «申請» = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第一号の書面» w a) := by
  unfold «第二十二条第一項第一号の書面»; infer_instance

/-- 第二号: 株主総会の議事録その他必要な手続があつたことを証する書面。 -/
@[provision "22/1/2", term "株主総会の議事録その他必要な手続があつたことを証する書面"
    en "has attached: the minutes of the shareholders' meeting or other documents proving that the necessary procedures were taken"]
def «第二十二条第一項第二号の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  w.«第二十二条_株主総会の議事録その他必要な手続があつたことを証する書面» «申請» = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第二号の書面» w a) := by
  unfold «第二十二条第一項第二号の書面»; infer_instance

/-- 第三号: 合併契約の内容を記載した書面。 -/
@[provision "22/1/3", term "合併契約の内容を記載した書面" en "has attached: a document stating the contents of the merger agreement"]
def «第二十二条第一項第三号の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  w.«第二十二条_合併契約の内容を記載した書面» «申請» = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第三号の書面» w a) := by
  unfold «第二十二条第一項第三号の書面»; infer_instance

/-- 第四号: 合併費用を記載した書面。 -/
@[provision "22/1/4", term "合併費用を記載した書面" en "has attached: a document stating the merger costs"]
def «第二十二条第一項第四号の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  w.«第二十二条_合併費用を記載した書面» «申請» = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第四号の書面» w a) := by
  unfold «第二十二条第一項第四号の書面»; infer_instance

/-- 第五号: 最終の貸借対照表、損益計算書及び株主資本等変動計算書並びに最近の日計表（銀行である当事者ごと。銀行で
ない当事者については第十号による。）。 -/
@[provision "22/1/5", term "最終の貸借対照表、損益計算書及び株主資本等変動計算書並びに最近の日計表"
    en "has attached, for each party that is a bank: the latest balance sheet, profit and loss statement and statement of changes in shareholders' equity, and the latest daily statement"]
def «第二十二条第一項第五号の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  ∀ p ∈ w.«合併の当事者である会社» (w.«第二十二条_申請に係る合併» «申請»),
    «銀行法».«銀行» w.«to銀行の事実» p → w.«第二十二条_最終の貸借対照表等及び最近の日計表» «申請» p = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第五号の書面» w a) := by
  unfold «第二十二条第一項第五号の書面»; infer_instance

/-- 第六号: 会社法第七百八十四条の二、第七百九十六条の二又は第八百五条の二の規定による請求をした株主があるときは、
当該請求に係る手続の経過を記載した書面（当事者ごと）。 -/
@[provision "22/1/6", term "会社法第七百八十四条の二、第七百九十六条の二又は第八百五条の二の規定による請求をした株主があるときは、当該請求に係る手続の経過を記載した書面"
    en "where a shareholder has made a demand under Article 784-2, 796-2 or 805-2 of the Companies Act, a document stating the progress of the procedures for the demand"]
def «第二十二条第一項第六号の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  ∀ p ∈ w.«合併の当事者である会社» (w.«第二十二条_申請に係る合併» «申請»),
    «第二十二条_会社法第七百八十四条の二等の請求をした株主がある» w.«to第二十二条の合併の会社法の事実» (w.«第二十二条_申請に係る合併» «申請») p →
      w.«第二十二条_請求に係る手続の経過を記載した書面» «申請» p = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第六号の書面» w a) := by
  unfold «第二十二条第一項第六号の書面»; infer_instance

/-- 第六号の二: 当事者ごとに、公告及び催告（官報のほか日刊新聞紙又は電子公告によつてした場合はこれらの方法による
公告）をしたことを証する書面と、異議を述べた債権者があるときは弁済等をしたこと又は害するおそれがないことを証する
書面。 -/
@[provision "22/1/6_2", term "会社法第七百八十九条第二項（第三号を除き、同法第七百九十三条第二項において準用する場合を含む。以下同じ。）若しくは第七百九十九条第二項又は第八百十条第二項（第三号を除き、同法第八百十三条第二項において準用する場合を含む。以下同じ。）の規定による公告及び催告（同法第七百八十九条第三項（同法第七百九十三条第二項において準用する場合を含む。以下同じ。）若しくは第七百九十九条第三項又は第八百十条第三項（同法第八百十三条第二項において準用する場合を含む。以下同じ。）の規定により公告を官報のほか時事に関する事項を掲載する日刊新聞紙又は電子公告によつてした場合にあつては、これらの方法による公告）をしたこと並びに異議を述べた債権者があるときは、当該債権者に対し弁済し若しくは相当の担保を提供し若しくは当該債権者に弁済を受けさせることを目的として相当の財産を信託したこと又は当該合併をしても当該債権者を害するおそれがないことを証する書面"
    en "a document proving that public notice and demand under Article 789(2), 799(2) or 810(2) of the Companies Act (or, where public notice was given in the Official Gazette and a daily newspaper or electronically, public notice by those methods) were given and, where a creditor has objected, that the company paid, provided security or entrusted property for the creditor, or that the merger is not likely to harm the creditor"]
def «第二十二条第一項第六号の二の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  ∀ p ∈ w.«合併の当事者である会社» (w.«第二十二条_申請に係る合併» «申請»),
    (if «第二十二条_公告を官報のほか日刊新聞紙又は電子公告によつてした» w.«to第二十二条の合併の会社法の事実» (w.«第二十二条_申請に係る合併» «申請») p
      then w.«第二十二条_官報のほか日刊新聞紙又は電子公告による公告をしたことを証する書面» «申請» p = true
      else w.«第二十二条_公告及び催告をしたことを証する書面» «申請» p = true) ∧
    («第二十二条_異議を述べた債権者がある» w.«to第二十二条の合併の会社法の事実» (w.«第二十二条_申請に係る合併» «申請») p →
      w.«第二十二条_異議を述べた債権者に対する弁済等を証する書面» «申請» p = true)

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第六号の二の書面» w a) := by
  unfold «第二十二条第一項第六号の二の書面»; infer_instance

/-- 第七号: 合併により消滅する会社又は株式の併合をする会社である当事者が株券発行会社である。 -/
@[provision "22/1/7", term "合併により消滅する会社又は株式の併合をする会社が株券発行会社である"
    en "the company dissolved by the merger or the company carrying out a share consolidation is a company issuing share certificates"]
def «第二十二条第一項第七号の場合» (w : «第二十二条の事実») («合併» : Ref «合併») («当事者» : Ref «民法».«人») :
    Prop :=
  («第二十二条_合併により消滅する会社» w.«to第三十条第一項の合併の事実» «合併» «当事者» ∨
    («第二十二条_合併の当事者» w.«to第三十条第一項の合併の事実» «合併» «当事者» ∧
      w.«第二十二条_株式の併合をする» «合併» «当事者» = true)) ∧
  «第二十二条_株券発行会社» w «当事者»

instance (w : «第二十二条の事実») (m : Ref «合併») (p : Ref «民法».«人») :
    Decidable («第二十二条第一項第七号の場合» w m p) := by
  unfold «第二十二条第一項第七号の場合»; infer_instance

/-- 第七号: 会社法第二百十九条第一項本文の規定による公告をしたことを証する書面又は当該株式の全部について株券を
発行していないことを証する書面（該当する当事者ごと）。 -/
@[provision "22/1/7", term "合併により消滅する会社又は株式の併合をする会社が株券発行会社であるときは、会社法第二百十九条第一項本文の規定による公告をしたことを証する書面又は当該株式の全部について株券を発行していないことを証する書面"
    en "where the company dissolved by the merger or the company carrying out a share consolidation issues share certificates, a document proving public notice under the main clause of Article 219(1) of the Companies Act or a document proving that no share certificates have been issued"]
def «第二十二条第一項第七号の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  ∀ p ∈ w.«合併の当事者である会社» (w.«第二十二条_申請に係る合併» «申請»),
    «第二十二条第一項第七号の場合» w (w.«第二十二条_申請に係る合併» «申請») p →
      w.«第二十二条_株券に係る公告をしたこと又は株券を発行していないことを証する書面» «申請» p = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第七号の書面» w a) := by
  unfold «第二十二条第一項第七号の書面»; infer_instance

/-- 第七号の二: 合併により消滅する会社が新株予約権を発行している。 -/
@[provision "22/1/7_2", term "合併により消滅する会社が新株予約権を発行している"
    en "the company dissolved by the merger has issued share options"]
def «第二十二条第一項第七号の二の場合» (w : «第二十二条の事実») («合併» : Ref «合併») («当事者» : Ref «民法».«人») :
    Prop :=
  «第二十二条_合併により消滅する会社» w.«to第三十条第一項の合併の事実» «合併» «当事者» ∧
  w.«第二十二条_新株予約権を発行している» «当事者» = true

instance (w : «第二十二条の事実») (m : Ref «合併») (p : Ref «民法».«人») :
    Decidable («第二十二条第一項第七号の二の場合» w m p) := by
  unfold «第二十二条第一項第七号の二の場合»; infer_instance

/-- 第七号の二: 会社法第二百九十三条第一項の規定による公告をしたことを証する書面又は同項に規定する新株予約権証券を
発行していないことを証する書面（該当する当事者ごと）。 -/
@[provision "22/1/7_2", term "合併により消滅する会社が新株予約権を発行しているときは、会社法第二百九十三条第一項の規定による公告をしたことを証する書面又は同項に規定する新株予約権証券を発行していないことを証する書面"
    en "where the company dissolved by the merger has issued share options, a document proving public notice under Article 293(1) of the Companies Act or a document proving that no share option certificates have been issued"]
def «第二十二条第一項第七号の二の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  ∀ p ∈ w.«合併の当事者である会社» (w.«第二十二条_申請に係る合併» «申請»),
    «第二十二条第一項第七号の二の場合» w (w.«第二十二条_申請に係る合併» «申請») p →
      w.«第二十二条_新株予約権証券に係る公告をしたこと又は発行していないことを証する書面» «申請» p = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第七号の二の書面» w a) := by
  unfold «第二十二条第一項第七号の二の書面»; infer_instance

/-- 第八号: 私的独占の禁止及び公正取引の確保に関する法律第十五条第二項の規定による届出をしたことを証明する書面。 -/
@[provision "22/1/8", term "私的独占の禁止及び公正取引の確保に関する法律（昭和二十二年法律第五十四号）第十五条第二項の規定による届出をしたことを証明する書面"
    en "has attached: a document certifying the notification under Article 15(2) of the Act on Prohibition of Private Monopolization and Maintenance of Fair Trade"]
def «第二十二条第一項第八号の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  w.«第二十二条_独占禁止法第十五条第二項の届出をしたことを証明する書面» «申請» = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第八号の書面» w a) := by
  unfold «第二十二条第一項第八号の書面»; infer_instance

/-- 第九号括弧書: 履歴書を要する役員。取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社
にあつては取締役及び執行役）の履歴書（機関設計は合併後の状況の合併後の銀行による。）。 -/
@[provision "22/1/9", term "取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社にあつては取締役及び執行役）の履歴書"
    en "résumés of the directors and company auditors (directors for a company with an audit and supervisory committee; directors and executive officers for a company with nominating committee, etc.)"]
def «第二十二条第一項第九号の役員の履歴書» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  if «会社法».«指名委員会等設置会社»
      («合併後».«会社としての事実» («第二十二条_合併後の銀行» w.«to第三十条第一項の合併の事実»
        (w.«第二十二条_申請に係る合併» «申請»))) then
    w.«第二十二条_取締役の履歴書» «申請» = true ∧ w.«第二十二条_執行役の履歴書» «申請» = true
  else if «会社法».«監査等委員会設置会社»
      («合併後».«会社としての事実» («第二十二条_合併後の銀行» w.«to第三十条第一項の合併の事実»
        (w.«第二十二条_申請に係る合併» «申請»))) then
    w.«第二十二条_取締役の履歴書» «申請» = true
  else w.«第二十二条_取締役の履歴書» «申請» = true ∧ w.«第二十二条_監査役の履歴書» «申請» = true

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第九号の役員の履歴書» w v a) := by
  unfold «第二十二条第一項第九号の役員の履歴書»; infer_instance

/-- 第九号: 合併後の銀行の定款、役員の履歴書、営業所の位置及び当該銀行を所属銀行とする銀行代理業者の営業所又は
事務所の設置の状況を記載した書面並びに合併後における収支及び単体自己資本比率の見込みを記載した書面。 -/
@[provision "22/1/9", term "合併後存続する銀行又は合併により設立される銀行の定款、取締役及び監査役（監査等委員会設置会社にあつては取締役、指名委員会等設置会社にあつては取締役及び執行役）の履歴書、営業所の位置及び当該銀行を所属銀行とする銀行代理業者の当該銀行のために銀行代理業を営む営業所又は事務所の設置の状況を記載した書面並びに合併後における収支及び単体自己資本比率の見込みを記載した書面"
    en "the articles of incorporation of the bank surviving or incorporated by the merger, résumés of its officers, a document stating the locations of business offices and of bank agents' offices, and a document stating projected income and expenditure and non-consolidated capital adequacy ratio after the merger"]
def «第二十二条第一項第九号の書面» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  w.«第二十二条_合併後の銀行の定款» «申請» = true ∧
  «第二十二条第一項第九号の役員の履歴書» w «合併後» «申請» ∧
  w.«第二十二条_営業所の位置及び銀行代理業者の営業所等の設置の状況を記載した書面» «申請» = true ∧
  w.«第二十二条_合併後における収支及び単体自己資本比率の見込みを記載した書面» «申請» = true

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第九号の書面» w v a) := by
  unfold «第二十二条第一項第九号の書面»; infer_instance

/-- 第九号の二: 合併後の銀行が会計参与設置会社である場合には、当該銀行の会計参与の履歴書。 -/
@[provision "22/1/9_2", term "合併後存続する銀行又は合併により設立される銀行が会計参与設置会社である場合には、当該銀行の会計参与の履歴書"
    en "where the bank surviving or incorporated by the merger is a company with accounting advisors, résumés of its accounting advisors"]
def «第二十二条第一項第九号の二の書面» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  «会社法».«会計参与設置会社»
      («合併後».«会社としての事実» («第二十二条_合併後の銀行» w.«to第三十条第一項の合併の事実»
        (w.«第二十二条_申請に係る合併» «申請»))) →
    w.«第二十二条_会計参与の履歴書» «申請» = true

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第九号の二の書面» w v a) := by
  unfold «第二十二条第一項第九号の二の書面»; infer_instance

/-- 第九号の三: 合併後の銀行の会計監査人の履歴書。 -/
@[provision "22/1/9_3", term "合併後存続する銀行又は合併により設立される銀行の会計監査人の履歴書"
    en "has attached: résumés of the financial auditors of the bank surviving or incorporated by the merger"]
def «第二十二条第一項第九号の三の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  w.«第二十二条_会計監査人の履歴書» «申請» = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第九号の三の書面» w a) := by
  unfold «第二十二条第一項第九号の三の書面»; infer_instance

/-- 第十号: 合併の当事者の一部が銀行でない場合には、当該銀行でない当事者の従前の定款及び第五号に掲げる書面。 -/
@[provision "22/1/10", term "合併の当事者の一部が銀行でない場合には、当該銀行でない当事者の従前の定款及び第五号に掲げる書面"
    en "where some of the parties to the merger are not banks, the existing articles of incorporation of those parties and the documents listed in item 5"]
def «第二十二条第一項第十号の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  ∀ p ∈ w.«合併の当事者である会社» (w.«第二十二条_申請に係る合併» «申請»),
    ¬ «銀行法».«銀行» w.«to銀行の事実» p →
      w.«第二十二条_従前の定款» «申請» p = true ∧ w.«第二十二条_最終の貸借対照表等及び最近の日計表» «申請» p = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第十号の書面» w a) := by
  unfold «第二十二条第一項第十号の書面»; infer_instance

/-- 第十一号: 合併後の銀行が当該合併により会社を子会社とする（合併後は子会社であり、申請時 `w` は子会社でない。）
場合であつて、その会社が子会社対象会社（法第十六条の二第一項）であり、銀行業高度化等会社（第十七条の四の三に規定
する会社を除く。）でない。 -/
@[provision "22/1/11", term "合併後存続する銀行又は合併により設立される銀行が当該合併により子会社対象会社（法第十六条の二第一項に規定する子会社対象会社をいい、銀行業高度化等会社（第十七条の四の三に規定する会社を除く。）を除く。次条第一項第十一号及び第二十三条第一項第九号において同じ。）を子会社とする"
    en "the bank surviving or incorporated by the merger makes a company eligible to be a subsidiary (as defined in Article 16-2(1) of the Act, excluding banking advancement companies other than those prescribed in Article 17-4-3) its subsidiary by the merger"]
def «第二十二条第一項第十一号の子会社対象会社» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («合併後の銀行» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «銀行法».«子会社» «合併後».«to子会社の事実» «合併後の銀行» «当該会社» ∧
  ¬ «銀行法».«子会社» w.«to子会社の事実» «合併後の銀行» «当該会社» ∧
  «銀行法».«子会社対象会社» «判断の日» «合併後».«to第十六条の二の事実» «合併後の銀行» «当該会社» ∧
  ¬ («法第十六条の二第一項第十五号に掲げる会社» «合併後».«to第十七条の五の二の会社の事実» «合併後の銀行» «当該会社» «判断の日» ∧
    ¬ «第十七条の五_第十七条の四の三に規定する会社» «合併後».«to第十七条の五の二の会社の事実» «合併後の銀行» «当該会社»)

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («第二十二条第一項第十一号の子会社対象会社» w v b c d) := by
  unfold «第二十二条第一項第十一号の子会社対象会社»; infer_instance

/-- 第十一号: 合併後の銀行が当該合併により子会社対象会社を子会社とする場合には、当該子会社対象会社に関する
第十七条の五第一項第四号に掲げる書面（子会社対象会社は合併後の状況の人のうちに求める。）。 -/
@[provision "22/1/11", term "合併後存続する銀行又は合併により設立される銀行が当該合併により子会社対象会社（法第十六条の二第一項に規定する子会社対象会社をいい、銀行業高度化等会社（第十七条の四の三に規定する会社を除く。）を除く。次条第一項第十一号及び第二十三条第一項第九号において同じ。）を子会社とする場合には、当該子会社対象会社に関する第十七条の五第一項第四号に掲げる書面"
    en "where the bank surviving or incorporated by the merger makes a company eligible to be a subsidiary its subsidiary by the merger, the documents listed in Article 17-5(1)(iv) concerning that company"]
def «第二十二条第一項第十一号の書面» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («申請» : Ref «第二十二条の合併の認可の申請») («判断の日» : Date) : Prop :=
  ∀ c ∈ «合併後».«この状況の人»,
    «第二十二条第一項第十一号の子会社対象会社» w «合併後»
        («第二十二条_合併後の銀行» w.«to第三十条第一項の合併の事実» (w.«第二十二条_申請に係る合併» «申請») ) c «判断の日» →
      w.«第二十二条_第十七条の五第一項第四号に掲げる書面» «申請» c = true

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (a : Ref «第二十二条の合併の認可の申請») (d : Date) :
    Decidable («第二十二条第一項第十一号の書面» w v a d) := by
  unfold «第二十二条第一項第十一号の書面»; infer_instance

/-- 第十一号の二: 合併後の銀行又はその子会社が、当該合併により他業銀行業高度化等会社の議決権を合算してその基準議決権
数を超えて保有すること又は外国の銀行業高度化等会社を子会社とすることとなる（合併後はそうであり、申請時 `w` は
そうでない。議決権は第二項により数える。）。 -/
@[provision "22/1/11_2", term "合併後存続する銀行若しくは合併により設立される銀行又はその子会社が、当該合併により他業銀行業高度化等会社の議決権を合算してその基準議決権数を超えて保有すること又は外国の銀行業高度化等会社を子会社とすることとなる"
    en "the bank surviving or incorporated by the merger or its subsidiaries come by the merger to hold together voting rights of an other-business banking advancement company in excess of the base number, or to make a foreign banking advancement company a subsidiary"]
def «第二十二条第一項第十一号の二の会社» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («合併後の銀行» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  («第二十二条_他業銀行業高度化等会社» «合併後» «合併後の銀行» «当該会社» «判断の日» ∧
    «第二十二条第二項_銀行等が合算して基準議決権数を超えて保有する» «合併後».«to子会社の事実»
      «合併後の銀行» «当該会社» ∧
    ¬ «第二十二条第二項_銀行等が合算して基準議決権数を超えて保有する» w.«to子会社の事実» «合併後の銀行» «当該会社») ∨
  («第二十二条_外国の銀行業高度化等会社» «合併後» «合併後の銀行» «当該会社» «判断の日» ∧
    «銀行法».«子会社» «合併後».«to子会社の事実» «合併後の銀行» «当該会社» ∧
    ¬ «銀行法».«子会社» w.«to子会社の事実» «合併後の銀行» «当該会社»)

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («第二十二条第一項第十一号の二の会社» w v b c d) := by
  unfold «第二十二条第一項第十一号の二の会社»; infer_instance

/-- 第十一号の二: 当該会社に関する第十七条の五の二第一項第四号に掲げる書面（会社は合併後の状況の人のうちに求める。）。 -/
@[provision "22/1/11_2", term "合併後存続する銀行若しくは合併により設立される銀行又はその子会社が、当該合併により他業銀行業高度化等会社の議決権を合算してその基準議決権数を超えて保有すること又は外国の銀行業高度化等会社を子会社とすることとなる場合には、当該会社に関する第十七条の五の二第一項第四号に掲げる書面"
    en "where the bank or its subsidiaries come by the merger to hold such voting rights or to make such a subsidiary, the documents listed in Article 17-5-2(1)(iv) concerning that company"]
def «第二十二条第一項第十一号の二の書面» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («申請» : Ref «第二十二条の合併の認可の申請») («判断の日» : Date) : Prop :=
  ∀ c ∈ «合併後».«この状況の人»,
    «第二十二条第一項第十一号の二の会社» w «合併後»
        («第二十二条_合併後の銀行» w.«to第三十条第一項の合併の事実» (w.«第二十二条_申請に係る合併» «申請»)) c «判断の日» →
      w.«第二十二条_第十七条の五の二第一項第四号に掲げる書面» «申請» c = true

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (a : Ref «第二十二条の合併の認可の申請») (d : Date) :
    Decidable («第二十二条第一項第十一号の二の書面» w v a d) := by
  unfold «第二十二条第一項第十一号の二の書面»; infer_instance

/-- 第十二号: 合併後の銀行が子会社等（法第十四条の二第二号）を有する（合併後の状況で判断する。）。 -/
@[provision "22/1/12", term "合併後存続する銀行又は合併により設立される銀行が子会社等を有する"
    en "the bank surviving or incorporated by the merger has subsidiaries, etc."]
def «第二十二条第一項第十二号の場合» («合併後» : «第二十二条の合併後の事実») («合併後の銀行» : Ref «民法».«人») : Prop :=
  ∃ c ∈ «第十四条の二の子会社等の一覧» «合併後».«to第十四条の二の銀行の事実» «合併後の銀行»,
    «第十四条の二の子会社等» «合併後».«to第十四条の二の銀行の事実» «合併後の銀行» c

instance (v : «第二十二条の合併後の事実») (b : Ref «民法».«人») : Decidable («第二十二条第一項第十二号の場合» v b) := by
  unfold «第二十二条第一項第十二号の場合»; infer_instance

/-- 第十二号: 子会社等を有する場合には、当該銀行及び当該子会社等の収支及び連結自己資本比率の見込みを記載した書面。 -/
@[provision "22/1/12", term "合併後存続する銀行又は合併により設立される銀行が子会社等を有する場合には、当該銀行及び当該子会社等の収支及び連結自己資本比率の見込みを記載した書面"
    en "where the bank has subsidiaries, etc., a document stating the projected income and expenditure and consolidated capital adequacy ratio of the bank and those subsidiaries, etc."]
def «第二十二条第一項第十二号の書面» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  «第二十二条第一項第十二号の場合» «合併後»
      («第二十二条_合併後の銀行» w.«to第三十条第一項の合併の事実» (w.«第二十二条_申請に係る合併» «申請»)) →
    w.«第二十二条_銀行及び子会社等の収支及び連結自己資本比率の見込みを記載した書面» «申請» = true

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第十二号の書面» w v a) := by
  unfold «第二十二条第一項第十二号の書面»; infer_instance

/-- 第十三号: 合併後の銀行又はその子会社が、当該合併により国内の会社（法第十六条の四第一項）の議決権を合算してその
基準議決権数を超えて保有することとなる（合併後は超えて保有し、申請時 `w` は超えていない。議決権は第二項により
数える。国内の会社であるかは合併をした日について判断する。）。 -/
@[provision "22/1/13", term "合併後存続する銀行若しくは合併により設立される銀行又はその子会社が、当該合併により国内の会社の議決権を合算してその基準議決権数を超えて保有することとなる"
    en "the bank surviving or incorporated by the merger or its subsidiaries come by the merger to hold together voting rights of a domestic company in excess of the base number"]
def «第二十二条第一項第十三号の国内の会社» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («合併後の銀行» «国内の会社» : Ref «民法».«人») («合併をした日» : Date) : Prop :=
  «法第十六条の四第一項の国内の会社» «合併後».«to第十七条の五の二の会社の事実» «合併後の銀行» «国内の会社» «合併をした日» ∧
  «第二十二条第二項_銀行等が合算して基準議決権数を超えて保有する» «合併後».«to子会社の事実» «合併後の銀行» «国内の会社» ∧
  ¬ «第二十二条第二項_銀行等が合算して基準議決権数を超えて保有する» w.«to子会社の事実» «合併後の銀行» «国内の会社»

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («第二十二条第一項第十三号の国内の会社» w v b c d) := by
  unfold «第二十二条第一項第十三号の国内の会社»; infer_instance

/-- 第十三号: 当該国内の会社の名称及び業務の内容を記載した書面（国内の会社は合併後の状況の人のうちに求める。）。 -/
@[provision "22/1/13", term "合併後存続する銀行若しくは合併により設立される銀行又はその子会社が、当該合併により国内の会社の議決権を合算してその基準議決権数を超えて保有することとなる場合には、当該国内の会社の名称及び業務の内容を記載した書面"
    en "where the bank or its subsidiaries come by the merger to hold voting rights of a domestic company in excess of the base number, a document stating the name and business of that domestic company"]
def «第二十二条第一項第十三号の書面» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («申請» : Ref «第二十二条の合併の認可の申請») («判断の日» : Date) : Prop :=
  ∀ c ∈ «合併後».«この状況の人»,
    «第二十二条第一項第十三号の国内の会社» w «合併後»
        («第二十二条_合併後の銀行» w.«to第三十条第一項の合併の事実» (w.«第二十二条_申請に係る合併» «申請»)) c
        («合併後».«第十六条の四_合併をした日» (w.«第二十二条_申請に係る合併» «申請»)) →
      w.«第二十二条_国内の会社の名称及び業務の内容を記載した書面» «申請» c = true

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (a : Ref «第二十二条の合併の認可の申請») (d : Date) :
    Decidable («第二十二条第一項第十三号の書面» w v a d) := by
  unfold «第二十二条第一項第十三号の書面»; infer_instance

/-- 第十四号: その他法第三十一条の規定による審査をするため参考となるべき事項を記載した書面。 -/
@[provision "22/1/14", term "その他法第三十一条の規定による審査をするため参考となるべき事項を記載した書面"
    en "has attached: a document stating other matters useful for the examination under Article 31 of the Act"]
def «第二十二条第一項第十四号の書面» (w : «第二十二条の事実») («申請» : Ref «第二十二条の合併の認可の申請») : Prop :=
  w.«第二十二条_審査の参考となるべき事項を記載した書面» «申請» = true

instance (w : «第二十二条の事実») (a : Ref «第二十二条の合併の認可の申請») :
    Decidable («第二十二条第一項第十四号の書面» w a) := by
  unfold «第二十二条第一項第十四号の書面»; infer_instance

/-- 第一項各号: 認可申請書に、各号の書面がすべて添付されている。 -/
@[provision "22/1", term "認可申請書に次に掲げる書面を添付"
    en "attaches the following documents to the application for authorization"]
def «第二十二条第一項の書面が添付されている» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («申請» : Ref «第二十二条の合併の認可の申請») («判断の日» : Date) : Prop :=
  «第二十二条第一項第一号の書面» w «申請» ∧ «第二十二条第一項第二号の書面» w «申請» ∧
  «第二十二条第一項第三号の書面» w «申請» ∧ «第二十二条第一項第四号の書面» w «申請» ∧
  «第二十二条第一項第五号の書面» w «申請» ∧ «第二十二条第一項第六号の書面» w «申請» ∧
  «第二十二条第一項第六号の二の書面» w «申請» ∧ «第二十二条第一項第七号の書面» w «申請» ∧
  «第二十二条第一項第七号の二の書面» w «申請» ∧ «第二十二条第一項第八号の書面» w «申請» ∧
  «第二十二条第一項第九号の書面» w «合併後» «申請» ∧ «第二十二条第一項第九号の二の書面» w «合併後» «申請» ∧
  «第二十二条第一項第九号の三の書面» w «申請» ∧ «第二十二条第一項第十号の書面» w «申請» ∧
  «第二十二条第一項第十一号の書面» w «合併後» «申請» «判断の日» ∧ «第二十二条第一項第十一号の二の書面» w «合併後» «申請» «判断の日» ∧
  «第二十二条第一項第十二号の書面» w «合併後» «申請» ∧ «第二十二条第一項第十三号の書面» w «合併後» «申請» «判断の日» ∧
  «第二十二条第一項第十四号の書面» w «申請»

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (a : Ref «第二十二条の合併の認可の申請») (d : Date) :
    Decidable («第二十二条第一項の書面が添付されている» w v a d) := by
  unfold «第二十二条第一項の書面が添付されている»; infer_instance

/-- 第一項: 銀行は、法第三十条第一項の規定による合併の認可を受けようとするときは、認可申請書に各号の書面を添付して
金融庁長官に提出しなければならない。期限の定めはない。申請をする銀行が、本条が提出先と定める金融庁長官に対して
負う。 -/
@[provision "22/1", term "銀行は、法第三十条第一項の規定による合併の認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない"
    en "a bank seeking authorization of a merger under Article 30(1) of the Act must submit an application for authorization with the following documents attached to the Commissioner of the Financial Services Agency"]
def «第二十二条第一項の認可申請書の提出義務» (w : «第二十二条の事実») («銀行» : Ref «民法».«人»)
    («申請» : Ref «第二十二条の合併の認可の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十二条_合併の認可を受けようとする» w «銀行» «申請» then
    some { obligor := .person «銀行»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、各号の書面を添付した認可申請書を金融庁長官に提出している。 -/
@[provision "22/1"]
def «第二十二条第一項の提出義務を満たす» (w : «第二十二条の事実») («合併後» : «第二十二条の合併後の事実»)
    («銀行» : Ref «民法».«人») («申請» : Ref «第二十二条の合併の認可の申請») («判断の日» : Date) : Prop :=
  («第二十二条第一項の認可申請書の提出義務» w «銀行» «申請»).isSome →
    w.«第二十二条_認可申請書を金融庁長官に提出した» «申請» = true ∧
    «第二十二条第一項の書面が添付されている» w «合併後» «申請» «判断の日»

instance (w : «第二十二条の事実») (v : «第二十二条の合併後の事実») (b : Ref «民法».«人»)
    (a : Ref «第二十二条の合併の認可の申請») (d : Date) : Decidable («第二十二条第一項の提出義務を満たす» w v b a d) := by
  unfold «第二十二条第一項の提出義務を満たす»; infer_instance

end «銀行法施行規則»
