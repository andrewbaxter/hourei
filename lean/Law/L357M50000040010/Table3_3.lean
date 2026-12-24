import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2

/-! # 銀行法施行規則 別表第三の三（第三十四条の六十三の八第四項関係）

電子決済等取扱業者の変更等の届出について、届出事項ごとの記載事項及び添付書類を定める表。
表の内容は、行ごとの定義（記載事項の一覧・添付書類の一覧）としてデータで符号化する。

* 第八行（主たる営業所の名称又は所在地の変更）は、電子決済等取扱業者（銀行法第二条第十八項）が
  外国法人であり、外国に主たる営業所を有する場合に限る。
* 第九行（役員の変更）の添付書類二は就任する役員ごとに判定する。役員が法人であるかは
  `«民法».«法人»` による。役員の範囲（法第五十二条の六十の四第一項第四号）、誓約の対象
  （法第五十二条の六十の六第一項第九号イからホまで）、旧氏及び名の記載（第三十四条の六十三の八
  第二項）は、書面の有無と記載の事実を入力とする（この表は第三十四条の六十三の八から呼ばれるので、同条を
  import すると循環する。）。
* 第十一行は、顧客からの申込みの受付方法の変更を除く。
* この表の判定は、この表を用いる第三十四条の六十三の八第四項（`Law/L357M50000040010/Art34_63_8.lean`）が
  呼ぶ。

読み方（関係による符号化。`Horei.Relation`）:

* 一の届出は実体（`«別表第三の三の届出»`）であり、届出事項、届出書に記載した事項、添付した書類、就任する役員は
  その届出の事実（`«別表第三の三の届出の事実»`）とする。
* 表は届出をした者を名指さない。規定は届出者（`Ref «民法».«人»`）を引数に取り（第八行の限定はその者について
  判断する。）、届出者がその届出を提出したことはこの表を用いる第三十四条の六十三の八が問う。届出者が
  電子決済等取扱業者であるかは銀行法第二条第十八項の `«電子決済等取扱業者»` で、外国法人であるかは
  `«民法».«外国法人»` で判断する。
* 表の見出し（届出事項 ｜ 記載事項 ｜ 添付書類）は `«別表第三の三に適合する»` であり、各行はその行の定義（行全体の
  文言）である。第九行添付書類二ロの「又はこれに代わる書面」は住民票の抄本（法人であるときは当該役員の登記事項
  証明書）に代えて添付できる書面であり、いずれかを添付すれば足りる。
* 旧符号化は「外国に主たる営業所を有する」を届出事項（第八行）の値とし、「顧客からの申込みの受付方法の変更
  である」を届出事項（第十一行）の値としていた。前者は届出者の事実
  （`«別表第三の三_外国に主たる営業所を有する»`）、後者は届出の事実とし、届出事項は値を持たない。
* 就任する役員は人であり、届出ごとに `«別表第三の三_就任する役員»` がすべて挙げる（旧符号化の `«就任する役員»`
  の記録は人を含んでいたので置かない。）。添付した当該役員に係る書面、旧氏及び名の記載、ロの書面がそれを
  証するかは届出と役員の事実である。役員が法人であるかはその者の `«人としての事実»` による。
-/

open Horei

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-- 届出事項（第一列）。 -/
@[provision "別表第三の三/1", term "届出事項" en "matters notified"]
inductive «別表第三の三の届出事項» where
  /-- 第二行: 商号及び住所の変更。 -/
  | «商号及び住所の変更»
  /-- 第三行: 資本金の額の変更。 -/
  | «資本金の額の変更»
  /-- 第四行: 電子決済等取扱業を営む営業所の名称の変更。 -/
  | «営業所の名称の変更»
  /-- 第五行: 営業所の設置。 -/
  | «営業所の設置»
  /-- 第六行: 営業所の所在地の変更。 -/
  | «営業所の所在地の変更»
  /-- 第七行: 営業所の廃止。 -/
  | «営業所の廃止»
  /-- 第八行: 主たる営業所の名称又は所在地の変更（電子決済等取扱業者が外国法人であり、外国に主たる営業所を
  有する場合に限る。限定は届出者の事実で判断する。）。 -/
  | «主たる営業所の名称又は所在地の変更»
  /-- 第九行: 役員の変更。 -/
  | «役員の変更»
  /-- 第十行: 委託銀行からの委託の廃止。 -/
  | «委託銀行からの委託の廃止»
  /-- 第十一行: 電子決済等取扱業の業務の内容及び方法の変更（顧客からの申込みの受付方法の変更を除く。除外は
  届出の事実で判断する。）。 -/
  | «業務の内容及び方法の変更»
  /-- 第十二行: 顧客からの苦情又は相談に応ずる営業所の所在地又は連絡先の変更。 -/
  | «苦情又は相談に応ずる営業所の所在地又は連絡先の変更»
  /-- 第十三行: 主要株主の氏名、商号又は名称の変更。 -/
  | «主要株主の氏名商号又は名称の変更»
  /-- 第十四行: 認定電子決済等取扱事業者協会への加入。 -/
  | «認定電子決済等取扱事業者協会への加入»
  /-- 第十五行: 認定電子決済等取扱事業者協会からの脱退。 -/
  | «認定電子決済等取扱事業者協会からの脱退»
  /-- 第十六行: 委託に係る業務の内容又は委託先の変更。 -/
  | «委託に係る業務の内容又は委託先の変更»
  deriving Repr, DecidableEq
attribute [provision "別表第三の三/2", term "商号及び住所の変更" en "change of trade name and address"] «銀行法施行規則».«別表第三の三の届出事項».«商号及び住所の変更»
attribute [provision "別表第三の三/3", term "資本金の額の変更" en "change of the amount of stated capital"] «銀行法施行規則».«別表第三の三の届出事項».«資本金の額の変更»
attribute [provision "別表第三の三/4", term "電子決済等取扱業を営む営業所（以下この表において「営業所」という。）の名称の変更" en "change of the name of a business office conducting electronic payment handling service (\"business office\")"] «銀行法施行規則».«別表第三の三の届出事項».«営業所の名称の変更»
attribute [provision "別表第三の三/5", term "営業所の設置" en "establishment of a business office"] «銀行法施行規則».«別表第三の三の届出事項».«営業所の設置»
attribute [provision "別表第三の三/6", term "営業所の所在地の変更" en "change of the location of a business office"] «銀行法施行規則».«別表第三の三の届出事項».«営業所の所在地の変更»
attribute [provision "別表第三の三/7", term "営業所の廃止" en "abolition of a business office"] «銀行法施行規則».«別表第三の三の届出事項».«営業所の廃止»
attribute [provision "別表第三の三/8", term "主たる営業所の名称又は所在地の変更" en "change of the name or location of the principal business office"] «銀行法施行規則».«別表第三の三の届出事項».«主たる営業所の名称又は所在地の変更»
attribute [provision "別表第三の三/9", term "役員（法第五十二条の六十の四第一項第四号に規定する役員をいい、役員が法人であるときは、その職務を行うべき者を含む。以下この表において同じ。）の変更" en "change of officers (officers prescribed in Article 52-60-4(1)(iv) of the Act, including, where an officer is a juridical person, the person to perform its duties)"] «銀行法施行規則».«別表第三の三の届出事項».«役員の変更»
attribute [provision "別表第三の三/10", term "委託銀行からの委託の廃止" en "discontinuance of entrustment from an entrusting bank"] «銀行法施行規則».«別表第三の三の届出事項».«委託銀行からの委託の廃止»
attribute [provision "別表第三の三/11", term "電子決済等取扱業の業務の内容及び方法の変更" en "change of the content and method of electronic payment handling service"] «銀行法施行規則».«別表第三の三の届出事項».«業務の内容及び方法の変更»
attribute [provision "別表第三の三/12", term "顧客からの苦情又は相談に応ずる営業所の所在地又は連絡先の変更" en "change of the location or contact of the business office handling complaints or consultations from customers"] «銀行法施行規則».«別表第三の三の届出事項».«苦情又は相談に応ずる営業所の所在地又は連絡先の変更»
attribute [provision "別表第三の三/13", term "主要株主（第三十四条の六十三の三第一項第二号に規定する主要株主をいう。以下この表において同じ。）の氏名、商号又は名称の変更" en "change of the full name, trade name or name of a major shareholder (as prescribed in Article 34-63-3(1)(ii))"] «銀行法施行規則».«別表第三の三の届出事項».«主要株主の氏名商号又は名称の変更»
attribute [provision "別表第三の三/14", term "認定電子決済等取扱事業者協会への加入" en "joining a certified association of electronic payment handling service providers"] «銀行法施行規則».«別表第三の三の届出事項».«認定電子決済等取扱事業者協会への加入»
attribute [provision "別表第三の三/15", term "認定電子決済等取扱事業者協会からの脱退" en "withdrawal from a certified association of electronic payment handling service providers"] «銀行法施行規則».«別表第三の三の届出事項».«認定電子決済等取扱事業者協会からの脱退»
attribute [provision "別表第三の三/16", term "委託に係る業務の内容又は委託先の変更" en "change of the content of entrusted business or of the entrustee"] «銀行法施行規則».«別表第三の三の届出事項».«委託に係る業務の内容又は委託先の変更»

/-- 記載事項（第二列）に掲げる事項。 -/
@[provision "別表第三の三/1", term "記載事項" en "matters to be stated"]
inductive «別表第三の三の記載事項» where
  /-- 変更後の商号及び住所。 -/
  | «変更後の商号及び住所»
  /-- 変更前の商号及び住所。 -/
  | «変更前の商号及び住所»
  /-- 変更年月日。 -/
  | «変更年月日»
  /-- 変更前の資本金の額。 -/
  | «変更前の資本金の額»
  /-- 変更後の資本金の額。 -/
  | «変更後の資本金の額»
  /-- 変更前の営業所の名称及び所在地。 -/
  | «変更前の営業所の名称及び所在地»
  /-- 変更後の営業所の名称。 -/
  | «変更後の営業所の名称»
  /-- 設置した営業所の名称。 -/
  | «設置した営業所の名称»
  /-- 設置した営業所の所在地。 -/
  | «設置した営業所の所在地»
  /-- 設置した営業所で営む電子決済等取扱業に係る業務の内容。 -/
  | «設置した営業所で営む業務の内容»
  /-- 営業開始年月日。 -/
  | «営業開始年月日»
  /-- 営業所の名称及び変更前の所在地。 -/
  | «営業所の名称及び変更前の所在地»
  /-- 変更後の営業所の所在地。 -/
  | «変更後の営業所の所在地»
  /-- 廃止した営業所の名称及び所在地。 -/
  | «廃止した営業所の名称及び所在地»
  /-- 廃止年月日。 -/
  | «廃止年月日»
  /-- 変更前の主たる営業所の名称又は所在地。 -/
  | «変更前の主たる営業所の名称又は所在地»
  /-- 変更後の主たる営業所の名称又は所在地。 -/
  | «変更後の主たる営業所の名称又は所在地»
  /-- 変更があつた役員の氏名又は名称及び役職名。 -/
  | «変更があつた役員の氏名又は名称及び役職名»
  /-- 就任又は退任年月日。 -/
  | «就任又は退任年月日»
  /-- 委託銀行の商号。 -/
  | «委託銀行の商号»
  /-- 当該委託銀行のために電子決済等取扱業の業務を行つていた営業所の名称及び所在地。 -/
  | «委託銀行のために業務を行つていた営業所の名称及び所在地»
  /-- 業務を廃止した年月日。 -/
  | «業務を廃止した年月日»
  /-- 変更の内容。 -/
  | «変更の内容»
  /-- 変更前の顧客からの苦情又は相談に応ずる営業所の所在地又は連絡先。 -/
  | «変更前の苦情又は相談に応ずる営業所の所在地又は連絡先»
  /-- 変更後の顧客からの苦情又は相談に応ずる営業所の所在地又は連絡先。 -/
  | «変更後の苦情又は相談に応ずる営業所の所在地又は連絡先»
  /-- 変更前の主要株主の氏名、商号又は名称。 -/
  | «変更前の主要株主の氏名商号又は名称»
  /-- 変更後の主要株主の氏名、商号又は名称。 -/
  | «変更後の主要株主の氏名商号又は名称»
  /-- 加入した認定電子決済等取扱事業者協会の名称。 -/
  | «加入した協会の名称»
  /-- 加入年月日。 -/
  | «加入年月日»
  /-- 脱退した認定電子決済等取扱事業者協会の名称。 -/
  | «脱退した協会の名称»
  /-- 脱退年月日。 -/
  | «脱退年月日»
  deriving Repr, DecidableEq
attribute [provision "別表第三の三/2", term "変更後の商号及び住所" en "trade name and address after the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更後の商号及び住所»
attribute [provision "別表第三の三/2", term "変更前の商号及び住所" en "trade name and address before the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更前の商号及び住所»
attribute [provision "別表第三の三/2", term "変更年月日" en "date of change"] «銀行法施行規則».«別表第三の三の記載事項».«変更年月日»
attribute [provision "別表第三の三/3", term "変更前の資本金の額" en "amount of stated capital before the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更前の資本金の額»
attribute [provision "別表第三の三/3", term "変更後の資本金の額" en "amount of stated capital after the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更後の資本金の額»
attribute [provision "別表第三の三/4", term "変更前の名称及び所在地" en "name and location before the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更前の営業所の名称及び所在地»
attribute [provision "別表第三の三/4", term "変更後の名称" en "name after the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更後の営業所の名称»
attribute [provision "別表第三の三/5", term "設置した営業所の名称" en "name of the business office established"] «銀行法施行規則».«別表第三の三の記載事項».«設置した営業所の名称»
attribute [provision "別表第三の三/5", term "所在地" en "location"] «銀行法施行規則».«別表第三の三の記載事項».«設置した営業所の所在地»
attribute [provision "別表第三の三/5", term "設置した営業所で営む電子決済等取扱業に係る業務の内容" en "content of the electronic payment handling service business conducted at the business office established"] «銀行法施行規則».«別表第三の三の記載事項».«設置した営業所で営む業務の内容»
attribute [provision "別表第三の三/5", term "営業開始年月日" en "date of commencement of business"] «銀行法施行規則».«別表第三の三の記載事項».«営業開始年月日»
attribute [provision "別表第三の三/6", term "名称及び変更前の所在地" en "name and location before the change"] «銀行法施行規則».«別表第三の三の記載事項».«営業所の名称及び変更前の所在地»
attribute [provision "別表第三の三/6", term "変更後の所在地" en "location after the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更後の営業所の所在地»
attribute [provision "別表第三の三/7", term "廃止した営業所の名称及び所在地" en "name and location of the business office abolished"] «銀行法施行規則».«別表第三の三の記載事項».«廃止した営業所の名称及び所在地»
attribute [provision "別表第三の三/7", term "廃止年月日" en "date of abolition"] «銀行法施行規則».«別表第三の三の記載事項».«廃止年月日»
attribute [provision "別表第三の三/8", term "変更前の主たる営業所の名称又は所在地" en "name or location of the principal business office before the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更前の主たる営業所の名称又は所在地»
attribute [provision "別表第三の三/8", term "変更後の主たる営業所の名称又は所在地" en "name or location of the principal business office after the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更後の主たる営業所の名称又は所在地»
attribute [provision "別表第三の三/9", term "変更があつた役員の氏名又は名称及び役職名" en "full name or name and title of the officer changed"] «銀行法施行規則».«別表第三の三の記載事項».«変更があつた役員の氏名又は名称及び役職名»
attribute [provision "別表第三の三/9", term "就任又は退任年月日" en "date of assumption or retirement"] «銀行法施行規則».«別表第三の三の記載事項».«就任又は退任年月日»
attribute [provision "別表第三の三/10", term "委託銀行の商号" en "trade name of the entrusting bank"] «銀行法施行規則».«別表第三の三の記載事項».«委託銀行の商号»
attribute [provision "別表第三の三/10", term "当該委託銀行のために電子決済等取扱業の業務を行つていた営業所の名称及び所在地" en "name and location of the business office that conducted electronic payment handling service for that entrusting bank"] «銀行法施行規則».«別表第三の三の記載事項».«委託銀行のために業務を行つていた営業所の名称及び所在地»
attribute [provision "別表第三の三/10", term "業務を廃止した年月日" en "date of discontinuing the business"] «銀行法施行規則».«別表第三の三の記載事項».«業務を廃止した年月日»
attribute [provision "別表第三の三/11", term "変更の内容" en "content of the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更の内容»
attribute [provision "別表第三の三/12", term "変更前の顧客からの苦情又は相談に応ずる営業所の所在地又は連絡先" en "location or contact of the business office handling complaints or consultations from customers before the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更前の苦情又は相談に応ずる営業所の所在地又は連絡先»
attribute [provision "別表第三の三/12", term "変更後の顧客からの苦情又は相談に応ずる営業所の所在地又は連絡先" en "location or contact of the business office handling complaints or consultations from customers after the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更後の苦情又は相談に応ずる営業所の所在地又は連絡先»
attribute [provision "別表第三の三/13", term "変更前の主要株主の氏名、商号又は名称" en "full name, trade name or name of the major shareholder before the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更前の主要株主の氏名商号又は名称»
attribute [provision "別表第三の三/13", term "変更後の主要株主の氏名、商号又は名称" en "full name, trade name or name of the major shareholder after the change"] «銀行法施行規則».«別表第三の三の記載事項».«変更後の主要株主の氏名商号又は名称»
attribute [provision "別表第三の三/14", term "加入した認定電子決済等取扱事業者協会の名称" en "name of the certified association joined"] «銀行法施行規則».«別表第三の三の記載事項».«加入した協会の名称»
attribute [provision "別表第三の三/14", term "加入年月日" en "date of joining"] «銀行法施行規則».«別表第三の三の記載事項».«加入年月日»
attribute [provision "別表第三の三/15", term "脱退した認定電子決済等取扱事業者協会の名称" en "name of the certified association withdrawn from"] «銀行法施行規則».«別表第三の三の記載事項».«脱退した協会の名称»
attribute [provision "別表第三の三/15", term "脱退年月日" en "date of withdrawal"] «銀行法施行規則».«別表第三の三の記載事項».«脱退年月日»

/-- 添付書類（第三列）に掲げる書類（第九行の就任する役員に係る書面を除く。）。 -/
@[provision "別表第三の三/1", term "添付書類" en "documents to be attached"]
inductive «別表第三の三の添付書類» where
  /-- 変更に係る事項を記載した登記事項証明書（これに準ずるものを含む。）。 -/
  | «変更に係る事項を記載した登記事項証明書»
  /-- 理由書。 -/
  | «理由書»
  /-- 法人の登記事項証明書。 -/
  | «法人の登記事項証明書»
  /-- 業務廃止までの日程を記載した書面（顧客情報管理の取扱い等を含む。）。 -/
  | «業務廃止までの日程を記載した書面»
  /-- 業務廃止後の措置を記載した書面（顧客情報管理の取扱い等を含む。）。 -/
  | «業務廃止後の措置を記載した書面»
  /-- 変更後の電子決済等取扱業の業務の内容及び方法を記載した書面。 -/
  | «変更後の業務の内容及び方法を記載した書面»
  /-- 電子決済等取扱業の業務の内容及び方法を記載した書面の変更箇所の新旧対照表。 -/
  | «変更箇所の新旧対照表»
  /-- 株主の名簿。 -/
  | «株主の名簿»
  /-- 認定電子決済等取扱事業者協会に加入した事実を確認することができる書面。 -/
  | «協会に加入した事実を確認することができる書面»
  /-- 認定電子決済等取扱事業者協会から脱退した事実を確認することができる書面。 -/
  | «協会から脱退した事実を確認することができる書面»
  deriving Repr, DecidableEq
attribute [provision "別表第三の三/2", term "変更に係る事項を記載した登記事項証明書（これに準ずるものを含む。以下この表において同じ。）" en "certificate of registered matters stating the matters changed (including its equivalent)"] «銀行法施行規則».«別表第三の三の添付書類».«変更に係る事項を記載した登記事項証明書»
attribute [provision "別表第三の三/3", term "理由書" en "statement of reasons"] «銀行法施行規則».«別表第三の三の添付書類».«理由書»
attribute [provision "別表第三の三/9", term "法人の登記事項証明書" en "certificate of registered matters of the juridical person"] «銀行法施行規則».«別表第三の三の添付書類».«法人の登記事項証明書»
attribute [provision "別表第三の三/10", term "業務廃止までの日程を記載した書面（顧客情報管理の取扱い等を含む。）" en "document stating the schedule until discontinuance of the business (including the handling of customer information management, etc.)"] «銀行法施行規則».«別表第三の三の添付書類».«業務廃止までの日程を記載した書面»
attribute [provision "別表第三の三/10", term "業務廃止後の措置を記載した書面（顧客情報管理の取扱い等を含む。）" en "document stating the measures after discontinuance of the business (including the handling of customer information management, etc.)"] «銀行法施行規則».«別表第三の三の添付書類».«業務廃止後の措置を記載した書面»
attribute [provision "別表第三の三/11", term "変更後の電子決済等取扱業の業務の内容及び方法を記載した書面" en "document stating the content and method of electronic payment handling service after the change"] «銀行法施行規則».«別表第三の三の添付書類».«変更後の業務の内容及び方法を記載した書面»
attribute [provision "別表第三の三/11", term "電子決済等取扱業の業務の内容及び方法を記載した書面の変更箇所の新旧対照表" en "comparison table of the changed parts of the document stating the content and method of electronic payment handling service"] «銀行法施行規則».«別表第三の三の添付書類».«変更箇所の新旧対照表»
attribute [provision "別表第三の三/13", term "株主の名簿" en "shareholder register"] «銀行法施行規則».«別表第三の三の添付書類».«株主の名簿»
attribute [provision "別表第三の三/14", term "認定電子決済等取扱事業者協会に加入した事実を確認することができる書面" en "document by which the fact of joining the certified association can be confirmed"] «銀行法施行規則».«別表第三の三の添付書類».«協会に加入した事実を確認することができる書面»
attribute [provision "別表第三の三/15", term "認定電子決済等取扱事業者協会から脱退した事実を確認することができる書面" en "document by which the fact of withdrawal from the certified association can be confirmed"] «銀行法施行規則».«別表第三の三の添付書類».«協会から脱退した事実を確認することができる書面»

/-- 第九行添付書類二イ〜ニ: 就任する役員に係る書面。 -/
@[provision "別表第三の三/9", term "次に掲げる書面" en "the following documents"]
inductive «就任する役員に係る書面» where
  /-- イ: 履歴書。 -/
  | «履歴書»
  /-- イ括弧書: 就任する役員が法人であるときは、当該役員の沿革を記載した書面。 -/
  | «沿革を記載した書面»
  /-- ロ: 住民票の抄本。 -/
  | «住民票の抄本»
  /-- ロ括弧書: 就任する役員が法人であるときは、当該役員の登記事項証明書。 -/
  | «当該役員の登記事項証明書»
  /-- ロ: これ（住民票の抄本又は当該役員の登記事項証明書）に代わる書面。 -/
  | «これに代わる書面»
  /-- ハ: 旧氏及び名を証する書面。 -/
  | «旧氏及び名を証する書面»
  /-- ニ: 法第五十二条の六十の六第一項第九号イからホまでのいずれにも該当しない者であることを
  当該役員が誓約する書面。 -/
  | «欠格事由に該当しないことを誓約する書面»
  deriving Repr, DecidableEq
attribute [provision "別表第三の三/9", term "履歴書" en "curriculum vitae"] «銀行法施行規則».«就任する役員に係る書面».«履歴書»
attribute [provision "別表第三の三/9", term "当該役員の沿革を記載した書面" en "document stating the history of that officer"] «銀行法施行規則».«就任する役員に係る書面».«沿革を記載した書面»
attribute [provision "別表第三の三/9", term "住民票の抄本" en "extract of the certificate of residence"] «銀行法施行規則».«就任する役員に係る書面».«住民票の抄本»
attribute [provision "別表第三の三/9", term "当該役員の登記事項証明書" en "certificate of registered matters of that officer"] «銀行法施行規則».«就任する役員に係る書面».«当該役員の登記事項証明書»
attribute [provision "別表第三の三/9", term "これに代わる書面" en "document in lieu thereof"] «銀行法施行規則».«就任する役員に係る書面».«これに代わる書面»
attribute [provision "別表第三の三/9", term "当該旧氏及び名を証する書面" en "document certifying that former surname and given name"] «銀行法施行規則».«就任する役員に係る書面».«旧氏及び名を証する書面»
attribute [provision "別表第三の三/9", term "法第五十二条の六十の六第一項第九号イからホまでのいずれにも該当しない者であることを当該役員が誓約する書面" en "document by which the officer pledges that the officer falls under none of Article 52-60-6(1)(ix)(a) through (e) of the Act"] «銀行法施行規則».«就任する役員に係る書面».«欠格事由に該当しないことを誓約する書面»

/-- 別表第三の三による一の届出（届出書とその添付書類）。 -/
@[provision "別表第三の三/1", term "届出" en "notification", entity]
structure «別表第三の三の届出» where
  deriving Repr, DecidableEq

/-- 別表第三の三の判断に必要な、届出と届出をした者に関する事実。届出者が電子決済等取扱業者であるかは銀行法
第二条の事実で判断する。 -/
@[provision "別表第三の三", situation]
structure «別表第三の三の届出の事実» extends «銀行法».«電子決済等取扱業の事実» where
  /-- 届出事項（表の第一列のいずれに当たる届出か）。 -/
  «別表第三の三_届出事項» : Ref «別表第三の三の届出» → «別表第三の三の届出事項»
  /-- 届出書に記載した事項（すべてを挙げる。）。 -/
  «別表第三の三_記載した事項» : Ref «別表第三の三の届出» → List «別表第三の三の記載事項»
  /-- 添付した書類（すべてを挙げる。）。 -/
  «別表第三の三_添付した書類» : Ref «別表第三の三の届出» → List «別表第三の三の添付書類»
  /-- 第八行括弧書: その者（外国法人である電子決済等取扱業者）が外国に主たる営業所を有するか。 -/
  «別表第三の三_外国に主たる営業所を有する» : Ref «民法».«人» → Bool
  /-- 第十一行括弧書: 業務の内容及び方法の変更の届出が、顧客からの申込みの受付方法の変更であるか（第十一行の
  届出に限つて問う。）。 -/
  «別表第三の三_顧客からの申込みの受付方法の変更である» : Ref «別表第三の三の届出» → Bool
  /-- 第九行: 役員の変更の届出に係る就任する役員（すべてを挙げる。）。 -/
  «別表第三の三_就任する役員» : Ref «別表第三の三の届出» → List (Ref «民法».«人»)
  /-- 第九行添付書類二: 添付した当該役員に係る書面（すべてを挙げる。）。 -/
  «別表第三の三_添付した役員に係る書面» :
    («届出» : Ref «別表第三の三の届出») → («就任する役員» : Ref «民法».«人») → List «就任する役員に係る書面»
  /-- 第九行添付書類二ハ: 当該役員の旧氏及び名を、氏名に併せて第三十四条の六十三の八第二項の届出書に記載したか。 -/
  «別表第三の三_旧氏及び名を氏名に併せて届出書に記載した» :
    («届出» : Ref «別表第三の三の届出») → («就任する役員» : Ref «民法».«人») → Bool
  /-- 第九行添付書類二ハ: 当該役員に係るロに掲げる書面が当該旧氏及び名を証するものであるか。 -/
  «別表第三の三_ロに掲げる書面が旧氏及び名を証する» :
    («届出» : Ref «別表第三の三の届出») → («就任する役員» : Ref «民法».«人») → Bool
attribute [provision "別表第三の三/1", term "届出事項" en "matter notified"] «銀行法施行規則».«別表第三の三の届出の事実».«別表第三の三_届出事項»
attribute [provision "別表第三の三/1", term "記載事項" en "matters stated"] «銀行法施行規則».«別表第三の三の届出の事実».«別表第三の三_記載した事項»
attribute [provision "別表第三の三/1", term "添付書類" en "attached documents"] «銀行法施行規則».«別表第三の三の届出の事実».«別表第三の三_添付した書類»
attribute [provision "別表第三の三/8", term "外国に主たる営業所を有する" en "has its principal business office in a foreign country"] «銀行法施行規則».«別表第三の三の届出の事実».«別表第三の三_外国に主たる営業所を有する»
attribute [provision "別表第三の三/11", term "顧客からの申込みの受付方法の変更" en "change in the method of accepting applications from customers"] «銀行法施行規則».«別表第三の三の届出の事実».«別表第三の三_顧客からの申込みの受付方法の変更である»
attribute [provision "別表第三の三/9", term "就任する役員" context "就任する役員に係る次に掲げる書面" en "officers assuming office"] «銀行法施行規則».«別表第三の三の届出の事実».«別表第三の三_就任する役員»
attribute [provision "別表第三の三/9", term "就任する役員に係る次に掲げる書面" en "the following documents concerning the officer assuming office (attached)"] «銀行法施行規則».«別表第三の三の届出の事実».«別表第三の三_添付した役員に係る書面»
attribute [provision "別表第三の三/9", term "旧氏及び名を、氏名に併せて第三十四条の六十三の八第二項の届出書に記載した" en "has stated the former surname and given name together with the full name in the notification"] «銀行法施行規則».«別表第三の三の届出の事実».«別表第三の三_旧氏及び名を氏名に併せて届出書に記載した»
attribute [provision "別表第三の三/9", term "ロに掲げる書面が当該旧氏及び名を証するもの" en "the document listed in (b) is one certifying that former surname and given name"] «銀行法施行規則».«別表第三の三の届出の事実».«別表第三の三_ロに掲げる書面が旧氏及び名を証する»

/-! ## 行ごとの内容 -/

/-- 第二行: 商号及び住所の変更 ｜ 一 変更後の商号及び住所 二 変更前の商号及び住所 三 変更年月日 ｜
変更に係る事項を記載した登記事項証明書（これに準ずるものを含む。）。 -/
@[provision "別表第三の三/2", term "商号及び住所の変更 ｜ 一　変更後の商号及び住所　二　変更前の商号及び住所　三　変更年月日 ｜ 変更に係る事項を記載した登記事項証明書（これに準ずるものを含む。以下この表において同じ。）" en "row 2: change of trade name and address | matters to be stated | documents to be attached"]
def «第二行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«変更後の商号及び住所», .«変更前の商号及び住所», .«変更年月日»],
   [.«変更に係る事項を記載した登記事項証明書»])

/-- 第三行: 資本金の額の変更 ｜ 一 変更前の資本金の額 二 変更後の資本金の額 三 変更年月日 ｜ 理由書。 -/
@[provision "別表第三の三/3", term "資本金の額の変更 ｜ 一　変更前の資本金の額　二　変更後の資本金の額　三　変更年月日 ｜ 理由書" en "row 3: change of the amount of stated capital | matters to be stated | documents to be attached"]
def «第三行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«変更前の資本金の額», .«変更後の資本金の額», .«変更年月日»], [.«理由書»])

/-- 第四行: 営業所の名称の変更 ｜ 一 変更前の名称及び所在地 二 変更後の名称 三 変更年月日 ｜（なし）。 -/
@[provision "別表第三の三/4", term "電子決済等取扱業を営む営業所（以下この表において「営業所」という。）の名称の変更 ｜ 一　変更前の名称及び所在地　二　変更後の名称　三　変更年月日 ｜" en "row 4: change of the name of a business office | matters to be stated | (no attachments)"]
def «第四行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«変更前の営業所の名称及び所在地», .«変更後の営業所の名称», .«変更年月日»], [])

/-- 第五行: 営業所の設置 ｜ 一 設置した営業所の名称 二 所在地 三 設置した営業所で営む電子決済等
取扱業に係る業務の内容 四 営業開始年月日 ｜（なし）。 -/
@[provision "別表第三の三/5", term "営業所の設置 ｜ 一　設置した営業所の名称　二　所在地　三　設置した営業所で営む電子決済等取扱業に係る業務の内容　四　営業開始年月日 ｜" en "row 5: establishment of a business office | matters to be stated | (no attachments)"]
def «第五行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«設置した営業所の名称», .«設置した営業所の所在地», .«設置した営業所で営む業務の内容»,
    .«営業開始年月日»], [])

/-- 第六行: 営業所の所在地の変更 ｜ 一 名称及び変更前の所在地 二 変更後の所在地 三 変更年月日 ｜（なし）。 -/
@[provision "別表第三の三/6", term "営業所の所在地の変更 ｜ 一　名称及び変更前の所在地　二　変更後の所在地　三　変更年月日 ｜" en "row 6: change of the location of a business office | matters to be stated | (no attachments)"]
def «第六行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«営業所の名称及び変更前の所在地», .«変更後の営業所の所在地», .«変更年月日»], [])

/-- 第七行: 営業所の廃止 ｜ 一 廃止した営業所の名称及び所在地 二 廃止年月日 ｜（なし）。 -/
@[provision "別表第三の三/7", term "営業所の廃止 ｜ 一　廃止した営業所の名称及び所在地　二　廃止年月日 ｜" en "row 7: abolition of a business office | matters to be stated | (no attachments)"]
def «第七行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«廃止した営業所の名称及び所在地», .«廃止年月日»], [])

/-- 第八行: 主たる営業所の名称又は所在地の変更 ｜ 一 変更前の主たる営業所の名称又は所在地 二 変更後の
主たる営業所の名称又は所在地 三 変更年月日 ｜ 変更に係る事項を記載した登記事項証明書。 -/
@[provision "別表第三の三/8", term "主たる営業所の名称又は所在地の変更（電子決済等取扱業者が外国法人であり、外国に主たる営業所を有する場合に限る。） ｜ 一　変更前の主たる営業所の名称又は所在地　二　変更後の主たる営業所の名称又は所在地　三　変更年月日 ｜ 変更に係る事項を記載した登記事項証明書" en "row 8: change of the name or location of the principal business office (limited case) | matters to be stated | documents to be attached"]
def «第八行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«変更前の主たる営業所の名称又は所在地», .«変更後の主たる営業所の名称又は所在地», .«変更年月日»],
   [.«変更に係る事項を記載した登記事項証明書»])

/-- 第八行括弧書: 電子決済等取扱業者が外国法人であり、外国に主たる営業所を有する場合に限る。 -/
@[provision "別表第三の三/8", term "電子決済等取扱業者が外国法人であり、外国に主たる営業所を有する場合に限る" en "limited to cases where the electronic payment handling service provider is a foreign juridical person and has its principal business office in a foreign country"]
def «第八行の場合» (w : «別表第三の三の届出の事実») («届出者» : Ref «民法».«人») : Prop :=
  «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «届出者» ∧
  «民法».«外国法人» (w.«人としての事実» «届出者») ∧
  w.«別表第三の三_外国に主たる営業所を有する» «届出者» = true

instance (w : «別表第三の三の届出の事実») (p : Ref «民法».«人») : Decidable («第八行の場合» w p) := by
  unfold «第八行の場合»; infer_instance

/-- 第九行: 役員の変更 ｜ 一 変更があつた役員の氏名又は名称及び役職名 二 就任又は退任年月日 ｜
一 法人の登記事項証明書（二の就任する役員に係る書面は `«就任する役員に係る添付すべき書面»`）。 -/
@[provision "別表第三の三/9", term "役員（法第五十二条の六十の四第一項第四号に規定する役員をいい、役員が法人であるときは、その職務を行うべき者を含む。以下この表において同じ。）の変更 ｜ 一　変更があつた役員の氏名又は名称及び役職名　二　就任又は退任年月日 ｜ 一　法人の登記事項証明書　二　就任する役員に係る次に掲げる書面　イ　履歴書（就任する役員が法人であるときは、当該役員の沿革を記載した書面）　ロ　住民票の抄本（就任する役員が法人であるときは、当該役員の登記事項証明書）又はこれに代わる書面　ハ　旧氏及び名を、氏名に併せて第三十四条の六十三の八第二項の届出書に記載した場合において、ロに掲げる書面が当該旧氏及び名を証するものでないときは、当該旧氏及び名を証する書面　ニ　法第五十二条の六十の六第一項第九号イからホまでのいずれにも該当しない者であることを当該役員が誓約する書面" en "row 9: change of officers | matters to be stated | documents to be attached"]
def «第九行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«変更があつた役員の氏名又は名称及び役職名», .«就任又は退任年月日»], [.«法人の登記事項証明書»])

/-- 第九行添付書類二: 就任する役員について添付すべき書面。各組のいずれかを添付すれば足りる。イ 履歴書（法人で
あるときは沿革を記載した書面）、ロ 住民票の抄本（法人であるときは当該役員の登記事項証明書）又はこれに代わる
書面、ハ 旧氏及び名を氏名に併せて届出書に記載した場合においてロの書面がこれを証するものでないときは旧氏及び
名を証する書面、ニ 欠格事由に該当しないことを誓約する書面。 -/
@[provision "別表第三の三/9", term "就任する役員に係る次に掲げる書面　イ　履歴書（就任する役員が法人であるときは、当該役員の沿革を記載した書面）　ロ　住民票の抄本（就任する役員が法人であるときは、当該役員の登記事項証明書）又はこれに代わる書面　ハ　旧氏及び名を、氏名に併せて第三十四条の六十三の八第二項の届出書に記載した場合において、ロに掲げる書面が当該旧氏及び名を証するものでないときは、当該旧氏及び名を証する書面　ニ　法第五十二条の六十の六第一項第九号イからホまでのいずれにも該当しない者であることを当該役員が誓約する書面" en "the following documents concerning the officer assuming office: (a) to (d)"]
def «就任する役員に係る添付すべき書面» (w : «別表第三の三の届出の事実») («届出» : Ref «別表第三の三の届出»)
    («就任する役員» : Ref «民法».«人») : List (List «就任する役員に係る書面») :=
  (if «民法».«法人» (w.«人としての事実» «就任する役員»)
   then [[.«沿革を記載した書面»], [.«当該役員の登記事項証明書», .«これに代わる書面»]]
   else [[.«履歴書»], [.«住民票の抄本», .«これに代わる書面»]]) ++
  (if w.«別表第三の三_旧氏及び名を氏名に併せて届出書に記載した» «届出» «就任する役員» = true ∧
      w.«別表第三の三_ロに掲げる書面が旧氏及び名を証する» «届出» «就任する役員» = false then
     [[.«旧氏及び名を証する書面»]] else []) ++
  [[.«欠格事由に該当しないことを誓約する書面»]]

/-- 第十行: 委託銀行からの委託の廃止 ｜ 一 委託銀行の商号 二 当該委託銀行のために電子決済等取扱業の
業務を行つていた営業所の名称及び所在地 三 業務を廃止した年月日 ｜ 一 理由書 二 業務廃止までの日程を
記載した書面 三 業務廃止後の措置を記載した書面。 -/
@[provision "別表第三の三/10", term "委託銀行からの委託の廃止 ｜ 一　委託銀行の商号　二　当該委託銀行のために電子決済等取扱業の業務を行つていた営業所の名称及び所在地　三　業務を廃止した年月日 ｜ 一　理由書　二　業務廃止までの日程を記載した書面（顧客情報管理の取扱い等を含む。）　三　業務廃止後の措置を記載した書面（顧客情報管理の取扱い等を含む。）" en "row 10: discontinuance of entrustment from an entrusting bank | matters to be stated | documents to be attached"]
def «第十行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«委託銀行の商号», .«委託銀行のために業務を行つていた営業所の名称及び所在地», .«業務を廃止した年月日»],
   [.«理由書», .«業務廃止までの日程を記載した書面», .«業務廃止後の措置を記載した書面»])

/-- 第十一行: 電子決済等取扱業の業務の内容及び方法の変更 ｜ 一 変更の内容 二 変更年月日 ｜ 一 理由書
二 変更後の業務の内容及び方法を記載した書面 三 変更箇所の新旧対照表。 -/
@[provision "別表第三の三/11", term "電子決済等取扱業の業務の内容及び方法の変更（顧客からの申込みの受付方法の変更を除く。） ｜ 一　変更の内容　二　変更年月日 ｜ 一　理由書　二　変更後の電子決済等取扱業の業務の内容及び方法を記載した書面　三　電子決済等取扱業の業務の内容及び方法を記載した書面の変更箇所の新旧対照表" en "row 11: change of the content and method of electronic payment handling service (excluding a change in the method of accepting applications) | matters to be stated | documents to be attached"]
def «第十一行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«変更の内容», .«変更年月日»],
   [.«理由書», .«変更後の業務の内容及び方法を記載した書面», .«変更箇所の新旧対照表»])

/-- 第十一行括弧書: 顧客からの申込みの受付方法の変更を除く。 -/
@[provision "別表第三の三/11", term "顧客からの申込みの受付方法の変更を除く" en "excluding a change in the method of accepting applications from customers"]
def «第十一行の場合» (w : «別表第三の三の届出の事実») («届出» : Ref «別表第三の三の届出») : Prop :=
  w.«別表第三の三_顧客からの申込みの受付方法の変更である» «届出» = false

instance (w : «別表第三の三の届出の事実») (n : Ref «別表第三の三の届出») : Decidable («第十一行の場合» w n) := by
  unfold «第十一行の場合»; infer_instance

/-- 第十二行: 顧客からの苦情又は相談に応ずる営業所の所在地又は連絡先の変更 ｜ 一 変更前の所在地又は
連絡先 二 変更後の所在地又は連絡先 三 変更年月日 ｜（なし）。 -/
@[provision "別表第三の三/12", term "顧客からの苦情又は相談に応ずる営業所の所在地又は連絡先の変更 ｜ 一　変更前の顧客からの苦情又は相談に応ずる営業所の所在地又は連絡先　二　変更後の顧客からの苦情又は相談に応ずる営業所の所在地又は連絡先　三　変更年月日 ｜" en "row 12: change of the location or contact of the business office handling complaints or consultations | matters to be stated | (no attachments)"]
def «第十二行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«変更前の苦情又は相談に応ずる営業所の所在地又は連絡先»,
    .«変更後の苦情又は相談に応ずる営業所の所在地又は連絡先», .«変更年月日»], [])

/-- 第十三行: 主要株主の氏名、商号又は名称の変更 ｜ 一 変更前の主要株主の氏名、商号又は名称 二 変更後
の主要株主の氏名、商号又は名称 三 変更年月日 ｜ 株主の名簿。 -/
@[provision "別表第三の三/13", term "主要株主（第三十四条の六十三の三第一項第二号に規定する主要株主をいう。以下この表において同じ。）の氏名、商号又は名称の変更 ｜ 一　変更前の主要株主の氏名、商号又は名称　二　変更後の主要株主の氏名、商号又は名称　三　変更年月日 ｜ 株主の名簿" en "row 13: change of the full name, trade name or name of a major shareholder | matters to be stated | documents to be attached"]
def «第十三行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«変更前の主要株主の氏名商号又は名称», .«変更後の主要株主の氏名商号又は名称», .«変更年月日»],
   [.«株主の名簿»])

/-- 第十四行: 認定電子決済等取扱事業者協会への加入 ｜ 一 加入した協会の名称 二 加入年月日 ｜ 加入した
事実を確認することができる書面。 -/
@[provision "別表第三の三/14", term "認定電子決済等取扱事業者協会への加入 ｜ 一　加入した認定電子決済等取扱事業者協会の名称　二　加入年月日 ｜ 認定電子決済等取扱事業者協会に加入した事実を確認することができる書面" en "row 14: joining a certified association | matters to be stated | documents to be attached"]
def «第十四行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«加入した協会の名称», .«加入年月日»], [.«協会に加入した事実を確認することができる書面»])

/-- 第十五行: 認定電子決済等取扱事業者協会からの脱退 ｜ 一 脱退した協会の名称 二 脱退年月日 ｜ 脱退した
事実を確認することができる書面。 -/
@[provision "別表第三の三/15", term "認定電子決済等取扱事業者協会からの脱退 ｜ 一　脱退した認定電子決済等取扱事業者協会の名称　二　脱退年月日 ｜ 認定電子決済等取扱事業者協会から脱退した事実を確認することができる書面" en "row 15: withdrawal from a certified association | matters to be stated | documents to be attached"]
def «第十五行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«脱退した協会の名称», .«脱退年月日»], [.«協会から脱退した事実を確認することができる書面»])

/-- 第十六行: 委託に係る業務の内容又は委託先の変更 ｜ 一 変更の内容 二 変更年月日 ｜（なし）。 -/
@[provision "別表第三の三/16", term "委託に係る業務の内容又は委託先の変更 ｜ 一　変更の内容　二　変更年月日 ｜" en "row 16: change of the content of entrusted business or of the entrustee | matters to be stated | (no attachments)"]
def «第十六行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
  ([.«変更の内容», .«変更年月日»], [])

/-! ## 表の適用 -/

/-- 別表第三の三（届出事項 ｜ 記載事項 ｜ 添付書類）: 届出者がした届出について、届出事項が表の行に当たり（第八行・
第十一行の限定を含む。）、その行の記載事項がすべて届出書に記載され、その行の添付書類がすべて添付されている（役員の
変更にあつては、就任する役員ごとに、その役員に係る書面（いずれかを添付すれば足りる組についてはそのいずれか）が
添付されている。）。 -/
@[provision "別表第三の三/1", term "届出事項 ｜ 記載事項 ｜ 添付書類" en "matters notified | matters to be stated | documents to be attached"]
def «別表第三の三に適合する» (w : «別表第三の三の届出の事実») («届出者» : Ref «民法».«人»)
    («届出» : Ref «別表第三の三の届出») : Prop :=
  let «行» : List «別表第三の三の記載事項» × List «別表第三の三の添付書類» :=
    match w.«別表第三の三_届出事項» «届出» with
    | .«商号及び住所の変更» => «第二行»
    | .«資本金の額の変更» => «第三行»
    | .«営業所の名称の変更» => «第四行»
    | .«営業所の設置» => «第五行»
    | .«営業所の所在地の変更» => «第六行»
    | .«営業所の廃止» => «第七行»
    | .«主たる営業所の名称又は所在地の変更» => «第八行»
    | .«役員の変更» => «第九行»
    | .«委託銀行からの委託の廃止» => «第十行»
    | .«業務の内容及び方法の変更» => «第十一行»
    | .«苦情又は相談に応ずる営業所の所在地又は連絡先の変更» => «第十二行»
    | .«主要株主の氏名商号又は名称の変更» => «第十三行»
    | .«認定電子決済等取扱事業者協会への加入» => «第十四行»
    | .«認定電子決済等取扱事業者協会からの脱退» => «第十五行»
    | .«委託に係る業務の内容又は委託先の変更» => «第十六行»
  (w.«別表第三の三_届出事項» «届出» = .«主たる営業所の名称又は所在地の変更» → «第八行の場合» w «届出者») ∧
  (w.«別表第三の三_届出事項» «届出» = .«業務の内容及び方法の変更» → «第十一行の場合» w «届出») ∧
  (∀ i ∈ «行».1, i ∈ w.«別表第三の三_記載した事項» «届出») ∧
  (∀ d ∈ «行».2, d ∈ w.«別表第三の三_添付した書類» «届出») ∧
  (w.«別表第三の三_届出事項» «届出» = .«役員の変更» →
    ∀ r ∈ w.«別表第三の三_就任する役員» «届出»,
      ∀ ds ∈ «就任する役員に係る添付すべき書面» w «届出» r,
        ∃ d ∈ ds, d ∈ w.«別表第三の三_添付した役員に係る書面» «届出» r)

instance (w : «別表第三の三の届出の事実») (p : Ref «民法».«人») (n : Ref «別表第三の三の届出») :
    Decidable («別表第三の三に適合する» w p n) := by
  unfold «別表第三の三に適合する»; infer_instance

end «銀行法施行規則»
