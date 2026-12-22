import Horei
import Law.L356AC0000000059.Art52_2_5
import Law.L357M50000040010.Art14_11_23
import Law.L357M50000040010.Art14_11_24
import Law.L357M50000040010.Art34_2_8
import Law.L357M50000040010.Art34_2_23
import Law.L357M50000040010.Art34_2_26
import Law.L357M50000040010.Art34_2_26_2
import Law.L357M50000040010.Art34_2_26_3

/-! # 銀行法施行規則 第三十四条の二の二十四（契約締結前の情報の提供を要しない場合）

法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項ただし書に規定する「内閣府令で定める場合」
（外国銀行代理銀行が特定預金等契約の締結の代理又は媒介を行う場合に契約締結前の情報の提供を要しない場合）を
符号化する。

* 本条は法第十三条の四の委任事項 `«銀行法».«第十三条の四_第三十七条の三第一項ただし書の場合»`（法第五十二条の二の五の
  符号化は読替え後の規定を法第十三条の四の符号化に読み替えて呼ぶ。）の一部に、外国銀行代理銀行の場合について答える
  （`defines part`。銀行自身の場合は未符号化の第十四条の十一の二十四が答える。参照符号化の `defines` の先（法第五十二条の
  二の五の記録の欄）は移行で無くなつた。）。
* 本条は電子決済等取扱業者についての第三十四条の六十三の五十二、銀行についての第十四条の十一の二十四と同じ構成である
  （いずれも未移行）。
* 「前条第一項に規定する方法」は前条第一項第一号・第二号の定義を呼ぶ。「締結前一年以内」の締結の日は、締結の代理又は
  媒介を行う日（法第五十二条の二の五の読替えと同じ。）とする。
* 第一号・第二項: 同一の内容の特定預金等契約は、契約についての事実（他の契約の一覧）とする。「当該顧客に対し」は、その
  契約の相手方たる顧客と締結の代理又は媒介をする外国銀行代理銀行が当該特定預金等契約と同じであることで判断する（参照
  符号化は一覧を当該顧客に対するものに限る入力としていた。）。第二項によるみなしは、同一の内容の契約の締結の日（締結の
  代理又は媒介を行う日）と外貨預金等に係る契約の前条第一項の方法による情報の提供の日を、既にある提供の日（みなされた
  日を含む。）から一年以内にあるものとして順に加える（参照符号化は日付順の事績の一覧を畳み込んでいた。ここでは候補の
  数だけ繰り返して加え、順序を入力としない。）。外貨預金等は第三十四条の二の二十六の二の定義を呼ぶ。
* 第二号: 変更の事実は第十四条の十一の二十三が契約について問う事実（既に成立している特定預金等契約の一部の変更をする
  ことを内容とするか、変更すべきものがあるか）を用いる（同条も本条と同じ「各号（第二号及び第六号を除く。）」の文言で
  問う。）。
* 第三号イ: 閲覧に供する方法は、その契約の情報の提供に用いた記載事項の提供（第三十四条の五十三の十の実体
  `«記載事項の提供»`）とし、電子情報処理組織を使用して閲覧に供する方法（第三十四条の二の八第一項第一号ロ・ハ・ニ）と
  同条第二項第一号の基準は同条の定義を呼ぶ。映像面の表示は記載事項の提供の事実とする。（２）の期間は本文の述べる
  とおり計算する: 取引を最後に行つた日（事実）以後五年間（定数）の終了する日と、その日までに苦情の申出があつた（日。
  事実）ときはその日又は苦情が解決した日（事実）のいずれか遅い日。その期間にわたつて閲覧することができる状態に置く
  措置がとられているかは、起算日と終了する日を与えて問う記載事項の提供の事実とする（参照符号化は措置の終期の日付を
  入力としていた。）。「顧客属性」の定義は実体 `«第三十四条の二の二十四_顧客属性»` とする。
* 第三号ロの説明すべき事項（第三号・第四号・第七号の事項から第三十四条の二の二十六第十一号の事項を除く。）は、
  準用金融商品取引法第三十七条の三第一項の号の番号と、第七号の事項については第三十四条の二の二十六の号の番号で表す。説明をしたかは事項の範囲を
  含めた判断（入力）とする。
* 「顧客属性に照らして…必要な方法及び程度による説明」「適切な方法により確認した」「簡潔に」「主なもの」「準じて」は
  判断（入力）とする。
* 第三項の「電磁的方法」は前条第一項第二号の電磁的方法（第三十四条の二の八第一項に規定する方法）である。

読み方（関係による符号化。`Horei.Relation`）:

* 一の特定預金等契約は法第十三条の四の実体 `«銀行法».«第十三条の四の契約»` であり、規定は状況と契約を受け取る。参照
  符号化は代理又は媒介の記録、事績の一覧、変更・簡潔な重要情報提供等・閲覧・説明の記録を持つ一の記録を受け取つていた。
* 本条の状況 `«第三十四条の二の二十四の事実»` は前条と第三十四条の二の二十六の二の状況を拡張し、同一の内容の契約、請求、
  簡潔な重要情報提供等、閲覧に供する提供、第三号ロの説明を契約の事実として、映像面の表示と閲覧の措置を記載事項の提供
  の事実として問う。 -/

-- lint: allow reference 34_2_24/1/3/1/1 「前条第三項から第五項までに規定する方法に準じて」は書面の記載の規定を映像面の表示に類推して当てはめる判断であり、同項の定義（書面の記載の要件）をそのまま呼ぶことはできない（判断の入力とする）。
-- lint: allow reference 34_2_24/1/3/2 「前条第一項第一号ロに規定する場合にあつては、同号ロの変更に係るものに限る」は説明すべき事項の範囲を限るだけであり、説明をしたか（判断の入力）の問い方に読み込む。

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第三号ロ: 顧客の知識、経験、財産の状況及び当該特定預金等契約を締結しようとする目的（（１）及び第三十四条の二の二十六の三
第二項第一号において「顧客属性」という。）。 -/
@[provision "34_2_24/1/3/2", term "顧客の知識、経験、財産の状況及び当該特定預金等契約を締結しようとする目的（（１）及び第三十四条の二の二十六の三第二項第一号において「顧客属性」という" en "the customer's knowledge, experience, financial situation and purpose in concluding the specified deposit contract (\"customer attributes\")", entity]
structure «第三十四条の二の二十四_顧客属性» where
  deriving Repr, DecidableEq

/-- 本条の判断に必要な、特定預金等契約の締結の代理又は媒介についての事実（前条と第三十四条の二の二十六の二の事実を
拡張する。）。 -/
@[provision "34_2_24", situation]
structure «第三十四条の二の二十四の事実» extends «第三十四条の二の二十三の事実», «第三十四条の二の二十六の二の事実» where
  /-- 第一号・第二項: 当該特定預金等契約と同一の内容の特定預金等契約（他の契約。すべてを挙げる。顧客と外国銀行代理
  銀行が同じであるかは契約の事実で判断する。）。 -/
  «第三十四条の二の二十四_同一の内容の契約に係る事績» : Ref «第十三条の四の契約» → List (Ref «第十三条の四の契約»)
  /-- 第三号括弧書: 当該顧客から前条第一項に規定する方法による同項に規定する情報の提供の請求があつたか。 -/
  «第三十四条の二の二十四_前条第一項の方法による提供の請求があつた» : Ref «第十三条の四の契約» → Bool
  /-- 第三項第一号: 各号（第二号及び第六号を除く。）に掲げる事項のうち特定預金等契約の締結についての顧客の判断に
  資する主なものの概要及びこれに関する質問例を簡潔に記載したか（判断）。 -/
  «第三十四条の二の二十四_主なものの概要及び質問例を簡潔に記載した» : Ref «第十三条の四の契約» → Bool
  /-- 第三項第二号: 各号（第二号及び第六号を除く。）に掲げる事項の提供を受けるために必要な情報及び当該提供を受ける
  事項の内容を十分に確認すべき旨を簡潔に記載したか。 -/
  «第三十四条の二の二十四_提供を受けるために必要な情報及び確認すべき旨を記載した» : Ref «第十三条の四の契約» → Bool
  /-- 第三項第三号: 顧客から請求があるときは前条第一項に規定する方法による同項に規定する情報の提供を行う旨を記載
  したか。 -/
  «第三十四条の二の二十四_請求があるときは提供を行う旨を記載した» : Ref «第十三条の四の契約» → Bool
  /-- 第三項: 当該書面（簡潔に記載した書面）の交付をしたか。 -/
  «第三十四条の二の二十四_簡潔な書面を交付した» : Ref «第十三条の四の契約» → Bool
  /-- 第三項: 当該書面に記載すべき事項の電磁的方法による提供に用いた記載事項の提供（しなければない。）。 -/
  «第三十四条の二の二十四_簡潔な書面の事項の電磁的方法による提供» :
    Ref «第十三条の四の契約» → Option (Ref «記載事項の提供»)
  /-- 第三項: 書面の交付又は電磁的方法による提供のみで当該顧客がこれらの事項の内容を理解したことを適切な方法により
  確認したか（判断）。 -/
  «第三十四条の二の二十四_簡潔な書面のみで理解したことを確認した» : Ref «第十三条の四の契約» → Bool
  /-- 第三項: これらの事項について説明を要しない旨の当該顧客の意思の表明があつたか。 -/
  «第三十四条の二の二十四_簡潔な書面の事項の説明を要しない旨の意思の表明があつた» : Ref «第十三条の四の契約» → Bool
  /-- 第三項: これらの事項について説明をしたか（第一号の質問例に基づく顧客の質問に対して回答をすることを含む。）。 -/
  «第三十四条の二の二十四_簡潔な書面の事項について説明をした» : Ref «第十三条の四の契約» → Bool
  /-- 第三号イ: 各号（第二号及び第六号を除く。）に掲げる事項を閲覧に供した記載事項の提供（閲覧に供していなければ
  ない。）。 -/
  «第三十四条の二の二十四_閲覧に供する提供» : Ref «第十三条の四の契約» → Option (Ref «記載事項の提供»)
  /-- 第三号イ（１）: その記載事項の提供で、事項を顧客の使用に係る電子計算機の映像面において、顧客にとつて見やすい
  箇所に前条第三項から第五項までに規定する方法に準じて表示されるようにしているか（判断）。 -/
  «第三十四条の二の二十四_前条第三項から第五項までに準じて見やすい箇所に表示される» : Ref «記載事項の提供» → Bool
  /-- 第三号イ（２）: その記載事項の提供に係る事項に掲げられた取引を最後に行つた日。 -/
  «第三十四条の二の二十四_取引を最後に行つた日» : Ref «記載事項の提供» → Date
  /-- 第三号イ（２）: その事項に係る苦情の申出があつた日（申出がなければ none）。 -/
  «第三十四条の二の二十四_苦情の申出があつた日» : Ref «記載事項の提供» → Option Date
  /-- 第三号イ（２）: その苦情が解決した日（解決していなければ none）。 -/
  «第三十四条の二の二十四_苦情が解決した日» : Ref «記載事項の提供» → Option Date
  /-- 第三号イ（２）: その記載事項の提供で、取引を最後に行つた日から期間の終了する日（苦情が解決していないため定まつて
  いなければ none: 引き続き）までの間、当該顧客が常に容易に当該事項を閲覧することができる状態に置く措置がとられているか
  （判断）。 -/
  «第三十四条の二の二十四_閲覧することができる状態に置く措置がとられている» :
    Ref «記載事項の提供» → («取引を最後に行つた日» : Date) → («終了する日» : Option Date) → Bool
  /-- 第三号ロ: 第三号、第四号及び第七号に掲げる事項（第三十四条の二の二十六第十一号に掲げる事項を除き、前条第一項
  第一号ロに規定する場合にあつては、同号ロの変更に係るものに限る。）について顧客属性に照らして当該顧客に理解される
  ために必要な方法及び程度による説明をしたか（判断）。 -/
  «第三十四条の二の二十四_顧客属性に照らして必要な方法及び程度による説明をした» : Ref «第十三条の四の契約» → Bool
  /-- 第三号ロ（１）: 顧客属性に照らして、簡潔な重要情報提供等及びイに規定する方法による情報の提供のみで当該顧客が
  準用金融商品取引法第三十七条の三第二項に規定する事項の内容を理解したことを適切な方法により確認したか（判断）。 -/
  «第三十四条の二の二十四_提供のみで第二項に規定する事項を理解したことを確認した» : Ref «第十三条の四の契約» → Bool
  /-- 第三号ロ（２）: 第三号、第四号及び第七号に掲げる事項（第三十四条の二の二十六第十一号に掲げる事項を除く。）に
  ついて説明を要しない旨の当該顧客の意思の表明があつたか。 -/
  «第三十四条の二の二十四_第三号ロの事項の説明を要しない旨の意思の表明があつた» : Ref «第十三条の四の契約» → Bool
attribute [provision "34_2_24/1/1", term "同一の内容の特定預金等契約" en "specified deposit contracts with the same content"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_同一の内容の契約に係る事績»
attribute [provision "34_2_24/1/3", term "当該顧客から前条第一項に規定する方法による同項に規定する情報の提供の請求があつた" actor "顧客" en "has received a request from the customer for the information to be provided by the method in paragraph 1 of the preceding article"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_前条第一項の方法による提供の請求があつた»
attribute [provision "34_2_24/3/1", term "法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項各号（第二号及び第六号を除く。）に掲げる事項のうち特定預金等契約の締結についての顧客の判断に資する主なものの概要及びこれに関する質問例" en "an outline of the main matters among those listed in the items of Article 37-3(1) of the FIEA as applied under Article 52-2-5 of the Act (excluding items 2 and 6) that inform the customer's decision to conclude a specified deposit contract, and example questions about them"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_主なものの概要及び質問例を簡潔に記載した»
attribute [provision "34_2_24/3/2", term "法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項各号（第二号及び第六号を除く。）に掲げる事項の提供を受けるために必要な情報及び当該提供を受ける事項の内容を十分に確認すべき旨" en "the information needed to receive the matters listed in the items of Article 37-3(1) of the FIEA as applied under Article 52-2-5 of the Act (excluding items 2 and 6), and a statement that the content of the matters received should be checked thoroughly"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_提供を受けるために必要な情報及び確認すべき旨を記載した»
attribute [provision "34_2_24/3/3", term "顧客から請求があるときは前条第一項に規定する方法による同項に規定する情報の提供を行う旨" en "a statement that the information under paragraph 1 of the preceding article will be provided by the method in that paragraph if the customer requests it"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_請求があるときは提供を行う旨を記載した»
attribute [provision "34_2_24/3", term "次に掲げる事項を簡潔に記載した書面の交付" en "delivery of a document concisely stating the following matters"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_簡潔な書面を交付した»
attribute [provision "34_2_24/3", term "当該書面に記載すべき事項の電磁的方法による提供" en "provision by electromagnetic means of the matters to be stated in that document"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_簡潔な書面の事項の電磁的方法による提供»
attribute [provision "34_2_24/3", term "当該書面の交付又は電磁的方法による提供のみで当該顧客がこれらの事項の内容を理解したことを適切な方法により確認した" en "has confirmed by an appropriate method that the customer understood the content of these matters from the delivery of the document or the electromagnetic provision alone"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_簡潔な書面のみで理解したことを確認した»
attribute [provision "34_2_24/3", term "これらの事項について説明を要しない旨の当該顧客の意思の表明があつた" actor "顧客" en "the customer has expressed the intention that no explanation of these matters is required"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_簡潔な書面の事項の説明を要しない旨の意思の表明があつた»
attribute [provision "34_2_24/3", term "これらの事項について説明をすること（第一号の質問例に基づく顧客の質問に対して回答をすることを含む。）" en "explaining these matters (including answering the customer's questions based on the example questions in item 1)"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_簡潔な書面の事項について説明をした»
attribute [provision "34_2_24/1/3/1", term "当該顧客に対し、当該特定預金等契約に係る法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項各号（第二号及び第六号を除く。）に掲げる事項（前条第一項第一号ロに規定する場合にあつては、同号ロの変更に係るものに限る。以下この号及び第三項において同じ。）を、電子情報処理組織を使用して顧客の閲覧に供する方法により提供して" en "providing that customer with the matters listed in the items of Article 37-3(1) of the FIEA as applied under Article 52-2-5 of the Act (excluding items 2 and 6) for the specified deposit contract by making them available for the customer's inspection using an electronic data processing system"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_閲覧に供する提供»
attribute [provision "34_2_24/1/3/1/1", term "当該顧客にとつて見やすい箇所に前条第三項から第五項までに規定する方法に準じて表示されるようにしている" en "displays the matters in a place easy for the customer to see, in a manner following paragraphs 3 to 5 of the preceding article"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_前条第三項から第五項までに準じて見やすい箇所に表示される»
attribute [provision "34_2_24/1/3/1/2", term "事項に掲げられた取引を最後に行つた日" en "the day of the last transaction listed in the matters"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_取引を最後に行つた日»
attribute [provision "34_2_24/1/3/1/2", term "当該事項に係る苦情の申出があつた" en "a complaint about the matters was filed (date)"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_苦情の申出があつた日»
attribute [provision "34_2_24/1/3/1/2", term "当該苦情が解決した日" en "the day the complaint was resolved"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_苦情が解決した日»
attribute [provision "34_2_24/1/3/1/2", term "当該顧客が常に容易に当該事項を閲覧することができる状態に置く措置がとられている" en "measures are taken (throughout that period) so that the customer can always easily inspect the matters"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_閲覧することができる状態に置く措置がとられている»
attribute [provision "34_2_24/1/3/2", term "顧客の知識、経験、財産の状況及び当該特定預金等契約を締結しようとする目的（（１）及び第三十四条の二の二十六の三第二項第一号において「顧客属性」という。）に照らして当該顧客に理解されるために必要な方法及び程度による説明をしている" en "has given an explanation by the method and to the extent necessary for the customer to understand, in light of the customer's knowledge, experience, financial situation and purpose in concluding the specified deposit contract (referred to as 'customer attributes' in (1) and Article 34-2-26-3(2)(i))"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_顧客属性に照らして必要な方法及び程度による説明をした»
attribute [provision "34_2_24/1/3/2/1", term "顧客属性に照らして、簡潔な重要情報提供等及びイに規定する方法による情報の提供のみで当該顧客が法第五十二条の二の五において準用する金融商品取引法第三十七条の三第二項に規定する事項の内容を理解したことを適切な方法により確認した" en "has confirmed by an appropriate method, in light of the customer attributes, that the customer understood the content of the matters in Article 37-3(2) of the FIEA as applied under Article 52-2-5 of the Act from the concise provision of key information, etc. and the information provided by the method in (a) alone"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_提供のみで第二項に規定する事項を理解したことを確認した»
attribute [provision "34_2_24/1/3/2/2", term "法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項第三号、第四号及び第七号に掲げる事項（第三十四条の二の二十六第十一号に掲げる事項を除く。）について説明を要しない旨の当該顧客の意思の表明があつた" actor "顧客" en "the customer has expressed the intention that no explanation is required of the matters in items 3, 4 and 7 of Article 37-3(1) of the FIEA as applied under Article 52-2-5 of the Act (excluding the matters in Article 34-2-26(xi))"] «銀行法施行規則».«第三十四条の二の二十四の事実».«第三十四条の二の二十四_第三号ロの事項の説明を要しない旨の意思の表明があつた»

/-! ## 第一号・第二項 -/

/-- 前条第一項に規定する方法（同項第一号の書面の交付又は同項第二号の電磁的方法による提供）による提供である。 -/
@[provision "34_2_24/1/1", term "前条第一項に規定する方法による" en "by the method in paragraph 1 of the preceding article"]
def «第三十四条の二の二十四_前条第一項に規定する方法による» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  «第三十四条の二の二十三第一項第一号の方法» w.«to第三十四条の二の二十三の事実» «特定預金等契約» ∨
    «第三十四条の二の二十三第一項第二号の方法» w.«to第三十四条の二の二十三の事実» «特定預金等契約»

instance (w : «第三十四条の二の二十四の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十四_前条第一項に規定する方法による» w c) := by
  unfold «第三十四条の二の二十四_前条第一項に規定する方法による»; infer_instance

/-- 一年（第一号・第二項）。 -/
@[provision "34_2_24/1/1", term "一年" en "one year"]
def «第三十四条の二の二十四_一年» : Period := .years 1

/-- 第一号・第二項: 当該顧客に対する同一の内容の特定預金等契約。同一の内容の特定預金等契約のうち、契約の相手方たる
顧客と締結の代理又は媒介をする外国銀行代理銀行が当該特定預金等契約と同じであるもの。 -/
@[provision "34_2_24/1/1", term "当該特定預金等契約と同一の内容の特定預金等契約" en "specified deposit contracts with the same content as that specified deposit contract"]
def «第三十四条の二の二十四_当該顧客に対する同一の内容の特定預金等契約» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : List (Ref «第十三条の四の契約») :=
  (w.«第三十四条の二の二十四_同一の内容の契約に係る事績» «特定預金等契約»).filter (fun c =>
    decide (w.«取引の相手方たる顧客» c = w.«取引の相手方たる顧客» «特定預金等契約» ∧
      «第五十二条の二の五_代理又は媒介をする銀行» w.«to第五十二条の二の五の代理又は媒介の事実» c =
        «第五十二条の二の五_代理又は媒介をする銀行» w.«to第五十二条の二の五の代理又は媒介の事実» «特定預金等契約»))

/-- 第一号: 同一の内容の特定預金等契約 c について、準用金融商品取引法第三十七条の三第一項の規定により前条第一項に規定
する方法による契約締結前交付書面に記載すべき事項に係る情報の提供を行つた日（行つていなければない。）。 -/
@[provision "34_2_24/2", term "法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項の規定により前条第一項に規定する方法による契約締結前交付書面に記載すべき事項に係る情報の提供を行つた日" en "the date on which information on the matters to be stated in the pre-contract document was provided by the method in paragraph 1 of the preceding article under Article 37-3(1) of the FIEA as applied under Article 52-2-5 of the Act"]
def «第三十四条の二の二十四_第三十七条の三第一項の規定による提供の日» (w : «第三十四条の二の二十四の事実»)
    (c : Ref «第十三条の四の契約») : List Date :=
  if «第三十四条の二の二十三_第三十七条の三第一項の規定による情報の提供» w.«to第三十四条の二の二十三の事実» c ∧
      «第三十四条の二の二十四_前条第一項に規定する方法による» w c then
    (w.«第十三条の四_第三十七条の三第一項の情報を提供した日» c).toList
  else []

/-- 第二項: 同一の内容の特定預金等契約 c について、みなしの対象となる日: その契約の締結の日（締結の代理又は媒介を
行う日）と、その契約が外貨預金等に係るものであるときの前条第一項に規定する方法による情報の提供の日。 -/
@[provision "34_2_24/2", term "当該締結の日又は当該提供の日" en "the date of that conclusion or that provision"]
def «第三十四条の二の二十四第二項_締結又は外貨預金等に係る提供の日» (w : «第三十四条の二の二十四の事実»)
    (c : Ref «第十三条の四の契約») : List Date :=
  (w.«第五十二条の二の五_特定預金等契約の締結の代理又は媒介を行う日» c).toList ++
    (if «第三十四条の二の二十六の二_外貨預金等に係る» w.«to第三十四条の二の二十六の二の事実» c ∧
        «第三十四条の二の二十四_前条第一項に規定する方法による» w c then
      (w.«第十三条の四_第三十七条の三第一項の情報を提供した日» c).toList
    else [])

/-- 第二項: 情報の提供を行つた日（この項の規定により当該情報の提供を行つたものとみなされた日を含む。）の一覧。現実の
提供の日から始めて、当該顧客に対する同一の内容の特定預金等契約の締結又は外貨預金等に係る提供であつて、既にある日の
いずれかから一年以内にあるものの日を加えることを、みなしの対象となる日の数だけ繰り返す（みなされた日からさらに一年
以内の締結等もみなされる。）。 -/
@[provision "34_2_24/2", term "法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項の規定により前条第一項に規定する方法による契約締結前交付書面に記載すべき事項に係る情報の提供を行つた日（この項の規定により当該情報の提供を行つたものとみなされた日を含む。）から一年以内に当該情報の提供に係る特定預金等契約と同一の内容の特定預金等契約の締結を行つた場合又は当該情報の提供に係る特定預金等契約と同一の内容の特定預金等契約（外貨預金等に係る特定預金等契約に係るものに限る。）に係る前条第一項に規定する方法による契約締結前交付書面に記載すべき事項に係る情報の提供を行つた場合には、当該締結の日又は当該提供の日において法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項の規定により当該同一の内容の特定預金等契約に係る前条第一項に規定する方法による契約締結前交付書面に記載すべき事項に係る情報の提供を行つたものとみなして、前項第一号の規定を適用する" en "Where, within one year from the date on which information on the matters to be stated in the pre-contract document was provided by the method in paragraph 1 of the preceding article under Article 37-3(1) of the FIEA as applied under Article 52-2-5 of the Act (including a date on which it is deemed provided under this paragraph), a specified deposit contract with the same content is concluded, or such information is provided for a specified deposit contract with the same content relating to foreign currency deposits, etc., the information is deemed provided for that same-content contract on the date of that conclusion or provision, and item 1 of the preceding paragraph applies"]
def «第三十四条の二の二十四第二項_情報の提供を行つた日» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : List Date :=
  let cs := «第三十四条の二の二十四_当該顧客に対する同一の内容の特定預金等契約» w «特定預金等契約»
  let actual := cs.flatMap («第三十四条の二の二十四_第三十七条の三第一項の規定による提供の日» w)
  let candidates := cs.flatMap («第三十四条の二の二十四第二項_締結又は外貨預金等に係る提供の日» w)
  let step := fun (ds : List Date) =>
    actual ++ candidates.filter (fun d =>
      ds.any (fun g => decide (withinPeriod g «第三十四条の二の二十四_一年» d)))
  (List.range candidates.length).foldl (fun ds _ => step ds) (step [])

/-- 第一項第一号: 特定預金等契約の締結（締結の代理又は媒介を行う日）前一年以内に当該顧客に対し準用金融商品取引法
第三十七条の三第一項の規定により当該特定預金等契約と同一の内容の特定預金等契約に係る前条第一項に規定する方法による
契約締結前交付書面に記載すべき事項に係る情報の提供を行つている（第二項によりみなされる提供を含む。）場合。 -/
@[provision "34_2_24/1/1", term "特定預金等契約の締結前一年以内に当該顧客に対し法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項の規定により当該特定預金等契約と同一の内容の特定預金等契約に係る前条第一項に規定する方法による契約締結前交付書面に記載すべき事項に係る情報の提供を行つている場合" en "case where, within one year before the conclusion of the specified deposit contract, information on the matters to be stated in the pre-contract document for a specified deposit contract with the same content has been provided to that customer by the method in paragraph 1 of the preceding article under Article 37-3(1) of the FIEA as applied under Article 52-2-5 of the Act"]
def «第三十四条の二の二十四第一項第一号の場合» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  ∃ d, w.«第五十二条の二の五_特定預金等契約の締結の代理又は媒介を行う日» «特定預金等契約» = some d ∧
    ∃ g ∈ «第三十四条の二の二十四第二項_情報の提供を行つた日» w «特定預金等契約»,
      withinPeriod g «第三十四条の二の二十四_一年» d

instance (w : «第三十四条の二の二十四の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十四第一項第一号の場合» w c) := by
  unfold «第三十四条の二の二十四第一項第一号の場合»; infer_instance

/-! ## 第二号 -/

/-- 第一項第二号: 既に成立している特定預金等契約の一部の変更をすることを内容とする特定預金等契約の締結の代理又は
媒介を行う場合において、当該変更に伴い既に成立している特定預金等契約に係る準用金融商品取引法第三十七条の三第一項
各号（第二号及び第六号を除く。）に掲げる事項に変更すべきものがないとき。 -/
@[provision "34_2_24/1/2", term "既に成立している特定預金等契約の一部の変更をすることを内容とする特定預金等契約の締結の代理又は媒介を行う場合において、当該変更に伴い既に成立している特定預金等契約に係る法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項各号（第二号及び第六号を除く。）に掲げる事項に変更すべきものがないとき" en "case of acting as agent or intermediary for a specified deposit contract that partially changes an existing one, where the change entails no change to the matters in the items of Article 37-3(1) of the FIEA as applied under Article 52-2-5 of the Act (excluding items 2 and 6)"]
def «第三十四条の二の二十四第一項第二号の場合» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第十四条の十一の二十三_既に成立している特定預金等契約の一部の変更をすることを内容とする» «特定預金等契約» = true ∧
  w.«第十四条の十一の二十三_変更に伴い変更すべき事項がある» «特定預金等契約» = false

instance (w : «第三十四条の二の二十四の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十四第一項第二号の場合» w c) := by
  unfold «第三十四条の二の二十四第一項第二号の場合»; infer_instance

/-! ## 第三項 簡潔な重要情報提供等 -/

/-- 第三項: 第一号から第三号までに掲げる事項を簡潔に記載した書面の交付又は当該書面に記載すべき事項の電磁的方法
（前条第一項第二号。第三十四条の二の八第一項に規定する方法）による提供をした。 -/
@[provision "34_2_24/3", term "次に掲げる事項を簡潔に記載した書面の交付又は当該書面に記載すべき事項の電磁的方法による提供をし" en "delivering a document concisely stating the following matters or providing the matters to be stated in it by electromagnetic means"]
def «第三十四条の二の二十四第三項_簡潔な書面の交付又は電磁的方法による提供» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十四_主なものの概要及び質問例を簡潔に記載した» «特定預金等契約» = true ∧
  w.«第三十四条の二の二十四_提供を受けるために必要な情報及び確認すべき旨を記載した» «特定預金等契約» = true ∧
  w.«第三十四条の二の二十四_請求があるときは提供を行う旨を記載した» «特定預金等契約» = true ∧
  (w.«第三十四条の二の二十四_簡潔な書面を交付した» «特定預金等契約» = true ∨
    ∃ p ∈ (w.«第三十四条の二の二十四_簡潔な書面の事項の電磁的方法による提供» «特定預金等契約»).toList,
      «第三十四条の二の八第一項の方法» w.«to記載事項の提供の事実» p)

instance (w : «第三十四条の二の二十四の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十四第三項_簡潔な書面の交付又は電磁的方法による提供» w c) := by
  unfold «第三十四条の二の二十四第三項_簡潔な書面の交付又は電磁的方法による提供»; infer_instance

/-- 第三項: 第一項第三号の「簡潔な重要情報提供等」とは、簡潔な書面の交付又は電磁的方法による提供をし、当該書面の
交付又は電磁的方法による提供のみで当該顧客がこれらの事項の内容を理解したことを適切な方法により確認した場合又は
これらの事項について説明を要しない旨の当該顧客の意思の表明があつた場合を除き、これらの事項について説明をすること
（第一号の質問例に基づく顧客の質問に対して回答をすることを含む。）をいう。 -/
@[provision "34_2_24/3", term "第一項第三号の「簡潔な重要情報提供等」とは、次に掲げる事項を簡潔に記載した書面の交付又は当該書面に記載すべき事項の電磁的方法による提供をし、当該書面の交付又は電磁的方法による提供のみで当該顧客がこれらの事項の内容を理解したことを適切な方法により確認した場合又はこれらの事項について説明を要しない旨の当該顧客の意思の表明があつた場合を除き、これらの事項について説明をすること（第一号の質問例に基づく顧客の質問に対して回答をすることを含む。）をいう" en "'Concise provision of key information, etc.' in paragraph 1, item 3 means delivering a document concisely stating the following matters or providing them by electromagnetic means, and explaining these matters (including answering the customer's questions based on the example questions in item 1), except where it is confirmed by an appropriate method that the customer understood them from the document or electromagnetic provision alone or the customer has expressed the intention that no explanation is required"]
def «第三十四条の二の二十四_簡潔な重要情報提供等» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  «第三十四条の二の二十四第三項_簡潔な書面の交付又は電磁的方法による提供» w «特定預金等契約» ∧
  (w.«第三十四条の二の二十四_簡潔な書面のみで理解したことを確認した» «特定預金等契約» = true ∨
    w.«第三十四条の二の二十四_簡潔な書面の事項の説明を要しない旨の意思の表明があつた» «特定預金等契約» = true ∨
    w.«第三十四条の二の二十四_簡潔な書面の事項について説明をした» «特定預金等契約» = true)

instance (w : «第三十四条の二の二十四の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十四_簡潔な重要情報提供等» w c) := by
  unfold «第三十四条の二の二十四_簡潔な重要情報提供等»; infer_instance

/-! ## 第三号 -/

/-- 第三号イ: 電子情報処理組織を使用して顧客の閲覧に供する方法（第三十四条の二の八第一項第一号ロ・ハ・ニ）である。 -/
@[provision "34_2_24/1/3/1", term "電子情報処理組織を使用して顧客の閲覧に供する方法" en "method of making available for the customer's inspection using an electronic data processing system"]
def «第三十四条の二の二十四第一項第三号イ_電子情報処理組織を使用して閲覧に供する方法»
    (w : «記載事項の提供の事実») («提供» : Ref «記載事項の提供») : Prop :=
  «第三十四条の二の八_電子情報処理組織を使用する» w «提供» ∧
  («第三十四条の二の八第一項第一号ロの方法» (w.«方法» «提供») ∨
    «第三十四条の二の八第一項第一号ハの方法» (w.«方法» «提供») ∨
    «第三十四条の二の八第一項第一号ニの方法» (w.«方法» «提供»))

instance (w : «記載事項の提供の事実») (p : Ref «記載事項の提供») :
    Decidable («第三十四条の二の二十四第一項第三号イ_電子情報処理組織を使用して閲覧に供する方法» w p) := by
  unfold «第三十四条の二の二十四第一項第三号イ_電子情報処理組織を使用して閲覧に供する方法»; infer_instance

/-- 第三号イ（１）: 各号（第二号及び第六号を除く。）に掲げる事項を、顧客の使用に係る電子計算機の映像面において、
顧客にとつて見やすい箇所に前条第三項から第五項までに規定する方法に準じて表示されるようにしていること（当該閲覧に
供する方法が第三十四条の二の八第二項第一号に掲げる基準に適合するものである場合を除く。）。 -/
@[provision "34_2_24/1/3/1/1", term "当該特定預金等契約に係る法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項各号（第二号及び第六号を除く。）に掲げる事項を、当該顧客の使用に係る電子計算機の映像面において、当該顧客にとつて見やすい箇所に前条第三項から第五項までに規定する方法に準じて表示されるようにしていること（当該閲覧に供する方法が第三十四条の二の八第二項第一号に掲げる基準に適合するものである場合を除く。）" en "the matters are displayed on the screen of the customer's computer in a place easy for the customer to see, in a manner following paragraphs 3 to 5 of the preceding article (except where the inspection method meets the standard in Article 34-2-8(2)(i))"]
def «第三十四条の二の二十四第一項第三号イ（１）の要件» (w : «第三十四条の二の二十四の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  «第三十四条の二の八第二項第一号の基準» w.«to記載事項の提供の事実» «提供» ∨
    w.«第三十四条の二の二十四_前条第三項から第五項までに準じて見やすい箇所に表示される» «提供» = true

instance (w : «第三十四条の二の二十四の事実») (p : Ref «記載事項の提供») :
    Decidable («第三十四条の二の二十四第一項第三号イ（１）の要件» w p) := by
  unfold «第三十四条の二の二十四第一項第三号イ（１）の要件»; infer_instance

/-- 第三号イ（２）: 五年間。 -/
@[provision "34_2_24/1/3/1/2", term "五年間" en "five years"]
def «第三十四条の二の二十四_五年間» : Period := .years 5

/-- 第三号イ（２）: 措置をとるべき期間の終了する日。取引を最後に行つた日以後五年間の終了する日（民法の期間計算により
初日を算入する。）とし、その日までの間に苦情の申出があつたときは、その日又は苦情が解決した日のいずれか遅い日（苦情が
解決していなければ定まらない: none）。 -/
@[provision "34_2_24/1/3/1/2", term "当該期間が終了する日までの間に当該事項に係る苦情の申出があつたときは、当該期間が終了する日又は当該苦情が解決した日のいずれか遅い日までの間" en "if a complaint about the matters is filed before the period ends, until the later of the end of the period or the day the complaint was resolved"]
def «第三十四条の二の二十四第一項第三号イ（２）の終了する日» (w : «第三十四条の二の二十四の事実»)
    («提供» : Ref «記載事項の提供») : Option Date :=
  let «五年間の終了する日» := Period.endFrom (w.«第三十四条の二の二十四_取引を最後に行つた日» «提供») «第三十四条の二の二十四_五年間»
  match w.«第三十四条の二の二十四_苦情の申出があつた日» «提供» with
  | some c =>
    if c ≤ «五年間の終了する日» then
      match w.«第三十四条の二の二十四_苦情が解決した日» «提供» with
      | some r => some (if «五年間の終了する日» ≤ r then r else «五年間の終了する日»)
      | none => none
    else some «五年間の終了する日»
  | none => some «五年間の終了する日»

/-- 第三号イ（２）: 当該事項に掲げられた取引を最後に行つた日以後五年間（当該期間が終了する日までの間に当該事項に
係る苦情の申出があつたときは、当該期間が終了する日又は当該苦情が解決した日のいずれか遅い日までの間）、当該顧客が
常に容易に当該事項を閲覧することができる状態に置く措置がとられていること（その期間にわたつて措置がとられているかは
判断とする。）。 -/
@[provision "34_2_24/1/3/1/2", term "当該特定預金等契約に係る法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項各号（第二号及び第六号を除く。）に掲げる事項に掲げられた取引を最後に行つた日以後五年間（当該期間が終了する日までの間に当該事項に係る苦情の申出があつたときは、当該期間が終了する日又は当該苦情が解決した日のいずれか遅い日までの間）、当該顧客が常に容易に当該事項を閲覧することができる状態に置く措置がとられていること" en "measures are taken so that the customer can always easily inspect the matters for five years from the last transaction listed in them (or, if a complaint about them is filed before that period ends, until the later of the end of the period or the resolution of the complaint)"]
def «第三十四条の二の二十四第一項第三号イ（２）の要件» (w : «第三十四条の二の二十四の事実»)
    («提供» : Ref «記載事項の提供») : Prop :=
  w.«第三十四条の二の二十四_閲覧することができる状態に置く措置がとられている» «提供»
    (w.«第三十四条の二の二十四_取引を最後に行つた日» «提供») («第三十四条の二の二十四第一項第三号イ（２）の終了する日» w «提供») = true

instance (w : «第三十四条の二の二十四の事実») (p : Ref «記載事項の提供») :
    Decidable («第三十四条の二の二十四第一項第三号イ（２）の要件» w p) := by
  unfold «第三十四条の二の二十四第一項第三号イ（２）の要件»; infer_instance

/-- 第三号イ: 当該顧客に対し、当該特定預金等契約に係る準用金融商品取引法第三十七条の三第一項各号（第二号及び第六号を
除く。）に掲げる事項（前条第一項第一号ロに規定する場合にあつては、同号ロの変更に係るものに限る。）を、電子情報処理
組織を使用して顧客の閲覧に供する方法により提供していること（（１）・（２）の要件の全てを満たす場合に限る。）。 -/
@[provision "34_2_24/1/3/1", term "当該顧客に対し、当該特定預金等契約に係る法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項各号（第二号及び第六号を除く。）に掲げる事項（前条第一項第一号ロに規定する場合にあつては、同号ロの変更に係るものに限る。以下この号及び第三項において同じ。）を、電子情報処理組織を使用して顧客の閲覧に供する方法により提供していること（次に掲げる要件の全てを満たす場合に限る。）" en "the matters are provided to that customer by making them available for inspection using an electronic data processing system (limited to where all the following requirements are met)"]
def «第三十四条の二の二十四第一項第三号イの要件» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  ∃ p ∈ (w.«第三十四条の二の二十四_閲覧に供する提供» «特定預金等契約»).toList,
    «第三十四条の二の二十三_第三十七条の三第一項各号に掲げる事項を記載した» w.«to第三十四条の二の二十三の事実»
      «特定預金等契約» ∧
    «第三十四条の二の二十四第一項第三号イ_電子情報処理組織を使用して閲覧に供する方法» w.«to記載事項の提供の事実» p ∧
    «第三十四条の二の二十四第一項第三号イ（１）の要件» w p ∧
    «第三十四条の二の二十四第一項第三号イ（２）の要件» w p

instance (w : «第三十四条の二の二十四の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十四第一項第三号イの要件» w c) := by
  unfold «第三十四条の二の二十四第一項第三号イの要件»; infer_instance

/-- 第三号ロ: 説明の対象となる事項。準用金融商品取引法第三十七条の三第一項第三号、第四号及び第七号に掲げる事項のうち、
第三十四条の二の二十六第十一号に掲げる事項を除いたもの（事項は準用金融商品取引法第三十七条の三第一項の号の番号と、第七号の事項については第三十四条の二の二十六の号の番号で表す。）。
第十四条の十一の二十四第一項第四号ロの定義（同じ号の番号の読み方）を呼ぶ。 -/
@[provision "34_2_24/1/3/2", term "当該特定預金等契約に係る法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項第三号、第四号及び第七号に掲げる事項（第三十四条の二の二十六第十一号に掲げる事項を除き、前条第一項第一号ロに規定する場合にあつては、同号ロの変更に係るものに限る。）" en "the matters in items 3, 4 and 7 of Article 37-3(1) of the FIEA as applied under Article 52-2-5 of the Act for the specified deposit contract (excluding the matters in Article 34-2-26(xi); in the case under item 1(b) of paragraph 1 of the preceding article, limited to those relating to the change in (b))"]
def «第三十四条の二の二十四第一項第三号ロ_説明の対象となる事項»
    («第三十七条の三第一項の号» «第三十四条の二の二十六の号» : Nat) : Prop :=
  «第十四条の十一の二十四第一項第四号ロ_説明の対象となる事項» «第三十七条の三第一項の号» «第三十四条の二の二十六の号»

instance (k n : Nat) : Decidable («第三十四条の二の二十四第一項第三号ロ_説明の対象となる事項» k n) := by
  unfold «第三十四条の二の二十四第一項第三号ロ_説明の対象となる事項»; infer_instance

/-- 第三号ロ（１）: 顧客属性に照らして、簡潔な重要情報提供等及びイに規定する方法による情報の提供のみで当該顧客が
準用金融商品取引法第三十七条の三第二項に規定する事項の内容を理解したことを適切な方法により確認した場合。 -/
@[provision "34_2_24/1/3/2/1", term "顧客属性に照らして、簡潔な重要情報提供等及びイに規定する方法による情報の提供のみで当該顧客が法第五十二条の二の五において準用する金融商品取引法第三十七条の三第二項に規定する事項の内容を理解したことを適切な方法により確認した場合" en "case where it is confirmed by an appropriate method, in light of the customer attributes, that the customer understood the content of the matters in Article 37-3(2) from the concise provision of key information, etc. and the information provided by the method in (a) alone"]
def «第三十四条の二の二十四第一項第三号ロ（１）の場合» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  «第三十四条の二の二十四_簡潔な重要情報提供等» w «特定預金等契約» ∧
  «第三十四条の二の二十四第一項第三号イの要件» w «特定預金等契約» ∧
  w.«第三十四条の二の二十四_提供のみで第二項に規定する事項を理解したことを確認した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十四の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十四第一項第三号ロ（１）の場合» w c) := by
  unfold «第三十四条の二の二十四第一項第三号ロ（１）の場合»; infer_instance

/-- 第三号ロ（２）: 準用金融商品取引法第三十七条の三第一項第三号、第四号及び第七号に掲げる事項（第三十四条の二の
二十六第十一号に掲げる事項を除く。）について説明を要しない旨の当該顧客の意思の表明があつた場合。 -/
@[provision "34_2_24/1/3/2/2", term "法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項第三号、第四号及び第七号に掲げる事項（第三十四条の二の二十六第十一号に掲げる事項を除く。）について説明を要しない旨の当該顧客の意思の表明があつた場合" en "case where the customer has expressed the intention that no explanation of the matters in items 3, 4 and 7 (excluding the matters in Article 34-2-26(xi)) is required"]
def «第三十四条の二の二十四第一項第三号ロ（２）の場合» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十四_第三号ロの事項の説明を要しない旨の意思の表明があつた» «特定預金等契約» = true

instance (w : «第三十四条の二の二十四の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十四第一項第三号ロ（２）の場合» w c) := by
  unfold «第三十四条の二の二十四第一項第三号ロ（２）の場合»; infer_instance

/-- 第三号ロ: 当該顧客に対し、準用金融商品取引法第三十七条の三第一項第三号、第四号及び第七号に掲げる事項（第三十四条
の二の二十六第十一号に掲げる事項を除き、前条第一項第一号ロに規定する場合にあつては、同号ロの変更に係るものに限る。）に
ついて顧客属性に照らして当該顧客に理解されるために必要な方法及び程度による説明をしていること（（１）又は（２）に
該当する場合を除く。）。 -/
@[provision "34_2_24/1/3/2", term "当該顧客に対し、当該特定預金等契約に係る法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項第三号、第四号及び第七号に掲げる事項（第三十四条の二の二十六第十一号に掲げる事項を除き、前条第一項第一号ロに規定する場合にあつては、同号ロの変更に係るものに限る。）について顧客の知識、経験、財産の状況及び当該特定預金等契約を締結しようとする目的（（１）及び第三十四条の二の二十六の三第二項第一号において「顧客属性」という。）に照らして当該顧客に理解されるために必要な方法及び程度による説明をしていること（次のいずれかに該当する場合を除く。）" en "an explanation of the matters is given to that customer by the method and to the extent necessary for the customer to understand in light of the customer attributes (except in either of the following cases)"]
def «第三十四条の二の二十四第一項第三号ロの要件» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  «第三十四条の二の二十四第一項第三号ロ（１）の場合» w «特定預金等契約» ∨
  «第三十四条の二の二十四第一項第三号ロ（２）の場合» w «特定預金等契約» ∨
  w.«第三十四条の二の二十四_顧客属性に照らして必要な方法及び程度による説明をした» «特定預金等契約» = true

instance (w : «第三十四条の二の二十四の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十四第一項第三号ロの要件» w c) := by
  unfold «第三十四条の二の二十四第一項第三号ロの要件»; infer_instance

/-- 第一項第三号: 当該顧客に対し、簡潔な重要情報提供等を行い、かつ、イ及びロの要件の全てを満たす場合（当該顧客から
前条第一項に規定する方法による同項に規定する情報の提供の請求があつた場合を除く。）。 -/
@[provision "34_2_24/1/3", term "当該顧客に対し、簡潔な重要情報提供等を行い、かつ、次に掲げる要件の全てを満たす場合（当該顧客から前条第一項に規定する方法による同項に規定する情報の提供の請求があつた場合を除く。）" en "case where the concise provision of key information, etc. is made to that customer and all the following requirements are met (except where that customer requested the information by the method in paragraph 1 of the preceding article)"]
def «第三十四条の二の二十四第一項第三号の場合» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十四_前条第一項の方法による提供の請求があつた» «特定預金等契約» = false ∧
  «第三十四条の二の二十四_簡潔な重要情報提供等» w «特定預金等契約» ∧
  «第三十四条の二の二十四第一項第三号イの要件» w «特定預金等契約» ∧
  «第三十四条の二の二十四第一項第三号ロの要件» w «特定預金等契約»

instance (w : «第三十四条の二の二十四の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十四第一項第三号の場合» w c) := by
  unfold «第三十四条の二の二十四第一項第三号の場合»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項ただし書に規定する内閣府令で定める
場合は、次に掲げる場合（第一号から第三号まで）とする。 -/
@[provision "34_2_24/1", term "法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項ただし書に規定する内閣府令で定める場合は、次に掲げる場合とする" en "The cases specified by Cabinet Office Order under the proviso to Article 37-3(1) of the FIEA as applied under Article 52-2-5 of the Act are the following cases", defines part «銀行法».«第十三条の四_第三十七条の三第一項ただし書の場合»]
def «第三十四条の二の二十四_第三十七条の三第一項ただし書の場合» (w : «第三十四条の二の二十四の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  «第三十四条の二の二十四第一項第一号の場合» w «特定預金等契約» ∨
  «第三十四条の二の二十四第一項第二号の場合» w «特定預金等契約» ∨
  «第三十四条の二の二十四第一項第三号の場合» w «特定預金等契約»

instance (w : «第三十四条の二の二十四の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十四_第三十七条の三第一項ただし書の場合» w c) := by
  unfold «第三十四条の二の二十四_第三十七条の三第一項ただし書の場合»; infer_instance

end «銀行法施行規則»
