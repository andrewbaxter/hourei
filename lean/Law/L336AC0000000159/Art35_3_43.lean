import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art30
import Law.L336AC0000000159.Art30_2
import Law.L336AC0000000159.Art30_2_3
import Law.L336AC0000000159.Art35_3_2
import Law.L336AC0000000159.Art35_3_3
import Law.L336AC0000000159.Art35_3_36
import Law.L336AC0000000159.Art48

/-!
# 割賦販売法 第三十五条の三の四十三（業務規程の認可）

第一項（業務規程を定め経済産業大臣の認可を受ける義務、変更の認可、第一号〜第十号の事項、
「特定信用情報提供契約」「基礎特定信用情報」「加入包括信用購入あつせん業者」「加入個別信用購入あつせん業者」
の定義）、第二項（第一項第二号の事項に関する業務規程の内容）、第三項（第一項第五号の事項（料金）に関する
業務規程の内容）、第四項（業務規程の変更命令）を符号化する。

第三章第三節の後続の条文（第三十五条の三の四十四以下）が再利用する語彙もここで定める。

関係による符号化（`Horei.Relation`）:

* 指定信用情報機関と契約の相手方（包括信用購入あつせん業者又は個別信用購入あつせん業者）は人
  （`Ref «民法».«人»`）である。契約は実体（`«第三十五条の三の四十三の契約»`）であり、機関と相手方の組ごとに
  締結した契約を挙げる事実（`«第三十五条の三の四十三_締結した契約»`）と、内容・締結の日・終了の日はその契約の
  事実とする。契約が終了したかは、各時点においてその相手方がなお契約の相手方である（第七号「締結した相手方である」）
  かの事実（`«提供契約の相手方である»`）とする。参照符号化は契約の記録に機関の記録（`«信用情報機関»`）と相手方の列挙型（包括信用購入あつせんを
  する者・個別信用購入あつせんを行う者の記録）を持つていた。相手方が包括信用購入あつせん業者又は個別信用購入
  あつせん業者であるかは、その人について第三十条第一項・第三十五条の三の二第一項の定義（第三十五条の三の三十六の
  `«包括信用購入あつせん業者又は個別信用購入あつせん業者»`）で判断する。
* `«特定信用情報提供契約»`（第一号括弧書）、`«加入包括信用購入あつせん業者»`・`«加入個別信用購入あつせん業者»`
  （第七号括弧書）はこれらの上の定義で、加入業者は機関と業者の二人についての定義である。基準日に、指定信用情報
  機関である機関との特定信用情報提供契約が存続していることを要する（契約が終了し、又は機関が指定を取り消された
  後は該当しない。第三十五条の三の五十九第二項）。
* 業務規程は実体（`«第三十五条の三の四十三の業務規程»`。制定又は変更ごとに別の業務規程とする。）であり、機関が
  定めた業務規程（効力を生ずる日の順）はその機関の事実、効力を生ずる日・認可を受けた日・各号の事項を定めて
  いるか・第二項・第三項の内容・第四項の不適当となつたと認めるかはその業務規程の事実とする。参照符号化の
  `«指定信用情報機関の業務規程»`・`«業務規程の定め»`・`«業務規程の認可に係る事実»` の記録はなくなつた。
* 状況 `«第三十五条の三の四十三の事実»` は第三十五条の三の三十六の `«第三十五条の三の三十六の事実»`（人の事実、
  指定、信用情報、業者の事実、第四十八条の権限）を拡張する。
* 第一号括弧書の「基礎特定信用情報」は、第三十条の二の `«信用情報»` について、係る受領契約（包括信用購入
  あつせん関係受領契約（第三十条の二の三の実体）、個別信用購入あつせん関係受領契約（第三十五条の三の三の実体）。
  いずれにも係らなければ none）と、第三十五条の三の五十六第一項各号のいずれの事項に係るものかを、その情報の事実とする（状況
  `«基礎特定信用情報の事実»`。第三十条の二・第三十条の二の三・第三十五条の三の三の状況を拡張する。）。参照符号化の
  `«契約に係る信用情報»` の記録はなくなつた。
* 第三十五条の三の五十六第一項各号の事項（`«第三十五条の三の五十六第一項各号の事項»`）は基礎特定信用情報の
  定義に要するので、同項第一号・第四号の委任事項とともにここで定める（同条は本条を import する。）。第一号の
  「氏名及び住所その他の…識別することができる事項として経済産業省令で定めるもの」は一の概念（氏名・住所はその例）で
  あり、その他の識別事項・第四号の事項が経済産業省令によるかは、構成子の引数ではなく情報についての事実（状況
  `«第三十五条の三の五十六第一項各号の事項の事実»`。既定値は該当しない。）で問う。
* 第一項の認可は経済産業大臣の権限（`«第三十五条の三の四十三第一項の認可の権限»`、
  `named% "割賦販売法第三十五条の三の四十三第一項の認可"`。語は「認可」）であり、認可を受ける義務は、第四十八条によりその権限を
  行使する行政機関（`«第四十八条_行使者»`）に対して負う。第四項の命令の権限は
  `«第三十五条の三の四十三第四項の命令の権限»`（`named% "割賦販売法第三十五条の三の四十三第四項の命令"`）。
* 第六号括弧書の手数料を徴収するかは機関の事実（`«基礎特定信用情報の提供に関し手数料を徴収する»`）とする。
  参照符号化の `«基礎特定信用情報の提供に関する手数料»` の記録はなくなつた。その「適正な原価に照らし公正妥当」
  （第三十五条の三の四十七第三項）は本条の規定が用いないので、同条の移行で同条が置く。

読み方:
* 業務規程が各号の事項を定め、又は第二項・第三項の内容とするかは、その業務規程についての入力とする
  （銀行法第五十二条の六十七と同じ扱い）。第三項の「公正妥当」は判断を要する事項（`status "open"`）、
  第十号の事項は委任事項（`status "delegated"`）。
* 第六号: 他の指定信用情報機関（状況の人のうち、基準日に指定信用情報機関である当該機関以外の者）があるときに限り
  連携に関する事項を、第三十五条の三の四十七第二項の規定により手数料を徴収する場合に限り当該手数料に関する事項を
  要する。参照符号化は二の機関が別の者であるかを判断できなかつたが、人の同一性により判断する。
* 第八号は委託する場合の措置を定める事項であり、委託するかにかかわらず定める事項とする。
* 第一項の「業務規程を定め、認可を受けなければならない」は期限の定めのない継続的な義務とし、基準日に効力を
  有する業務規程が認可を受け、各号の事項を定めていることで履行とする。業務規程の制定及び変更（「これを変更
  しようとするときも、同様とする。」）は、それぞれ効力を生じさせる日に先立ち（`.inAdvanceOf`）認可を受ける
  義務とし、その履行は業務規程が `«経済産業大臣の認可を受けた»`（効力を生ずる日以前に認可を受けた）ことによる。
* 第二項・第三項は業務規程の内容の要件（「ものでなければならない」）であり、第一項第二号・第五号の事項を定める
  業務規程についての要件とする。
* 第四項の「不適当となつたと認めるとき」は判断を要する事項（`status "open"`）。命令をするかは裁量である。

第三十五条の三の四十七第二項（手数料の徴収）は本条を import するので、第六号括弧書は
手数料を徴収するかを機関の事実として問う。
-/


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 実体・事実 -/

/-- 第一項第一号: 機関と包括信用購入あつせん業者又は個別信用購入あつせん業者との一の契約。 -/
@[provision "35_3_43/1/1", term "契約" context "内容とする契約（" en "contract", entity]
structure «第三十五条の三の四十三の契約» where
  deriving Repr, DecidableEq

/-- 第一項: 指定信用情報機関が定めた一の業務規程（変更されたものは別の業務規程とする。）。 -/
@[provision "35_3_43/1", term "業務規程" en "operational rules", entity]
structure «第三十五条の三の四十三の業務規程» where
  deriving Repr, DecidableEq

/-- 第一項〜第四項の判断に必要な、機関と相手方との契約、機関の業務規程とその認可、手数料に関する事実。 -/
@[provision "35_3_43", situation]
structure «第三十五条の三の四十三の事実» extends «第三十五条の三の三十六の事実» where
  /-- 第一項第一号: その機関がその相手方と締結した契約（すべて）。 -/
  «第三十五条の三の四十三_締結した契約» :
    («機関» : Ref «民法».«人») → («相手方» : Ref «民法».«人») → List (Ref «第三十五条の三の四十三の契約»)
  /-- 第一項第一号: その契約が特定信用情報の提供を内容とするか。 -/
  «特定信用情報の提供を内容とする» : Ref «第三十五条の三の四十三の契約» → Bool
  /-- 第一項第七号: その契約を締結した日。 -/
  «提供契約を締結した日» : Ref «第三十五条の三の四十三の契約» → Date
  /-- 第一項第七号: その時点において、契約の相手方がなおその契約の相手方であるか（契約が終了していないか）。 -/
  «提供契約の相手方である» : Ref «第三十五条の三の四十三の契約» → («時点» : Date) → Bool
  /-- 第一項: その者が定め、又は変更した業務規程（効力を生ずる日の順。すべて）。 -/
  «定めた業務規程» : Ref «民法».«人» → List (Ref «第三十五条の三の四十三の業務規程»)
  /-- 第一項: その業務規程を定める日（変更しようとするときは、変更後の業務規程を定める日。その日から効力を
  生ずる。）。 -/
  «効力を生ずる日» : Ref «第三十五条の三の四十三の業務規程» → Date
  /-- 第一項: その業務規程について経済産業大臣の認可を受けた日（受けていなければ none）。 -/
  «業務規程の認可を受けた日» : Ref «第三十五条の三の四十三の業務規程» → Option Date
  /-- 第一項第一号: 特定信用情報提供契約の締結に関する事項を定めているか。 -/
  «特定信用情報提供契約の締結に関する事項» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第一項第二号: 特定信用情報の収集及び提供に関する事項を定めているか。 -/
  «特定信用情報の収集及び提供に関する事項» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第一項第三号: 特定信用情報の漏えい、滅失又はき損の防止その他の特定信用情報の安全管理に関する事項を定めて
  いるか。 -/
  «特定信用情報の安全管理に関する事項» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第一項第四号: 特定信用情報の正確性の確保に関する事項を定めているか。 -/
  «特定信用情報の正確性の確保に関する事項» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第一項第五号: 料金に関する事項を定めているか。 -/
  «料金に関する事項を定めている» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第一項第六号: 他の指定信用情報機関に対する基礎特定信用情報の提供に関する事項その他の他の指定信用情報機関との
  特定信用情報提供等業務の連携に関する事項を定めているか。 -/
  «他の指定信用情報機関との連携に関する事項» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第一項第六号括弧書: 第三十五条の三の四十七第二項の規定により徴収する手数料に関する事項を定めているか。 -/
  «手数料に関する事項» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第一項第七号: 加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者に対する監督に関する事項を定めて
  いるか。 -/
  «加入業者に対する監督に関する事項» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第一項第八号: 特定信用情報提供等業務の一部を他の者に委託する場合におけるその委託した業務の適正かつ確実な遂行
  を確保するための措置に関する事項を定めているか。 -/
  «委託した業務の適正かつ確実な遂行を確保するための措置に関する事項» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第一項第九号: 苦情の処理に関する事項を定めているか。 -/
  «苦情の処理に関する事項を定めている» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第一項第十号: 特定信用情報提供等業務の実施に必要な事項として経済産業省令で定める事項を定めているか（委任
  事項）。 -/
  «経済産業省令で定める事項» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第二項第一号: 加入業者から利用者又は購入者若しくは役務の提供を受ける者に係る特定信用情報の提供を依頼
  された場合には、その者に係るすべての特定信用情報を提供することを内容とするか。 -/
  «すべての特定信用情報を提供すること» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第二項第二号: 加入業者から、その保有する基礎特定信用情報について、購入者又は役務の提供を受ける者ごとに
  その者に係るすべての基礎特定信用情報の提供を受けることを内容とするか。 -/
  «すべての基礎特定信用情報の提供を受けること» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第三項: 特定信用情報提供等業務に関する料金が能率的な業務運営の下における適正な原価に照らし公正妥当な
  ものであることを内容とするか（判断を要する事項）。 -/
  «料金が適正な原価に照らし公正妥当なものであること» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第四項: 認可をした業務規程が特定信用情報提供等業務の適正かつ確実な実施上不適当となつたと経済産業大臣が
  認めるか（判断を要する事項）。 -/
  «業務規程が不適当となつたと認める» : Ref «第三十五条の三の四十三の業務規程» → Bool
  /-- 第一項第六号括弧書: その者が第三十五条の三の四十七第一項の規定による基礎特定信用情報の提供に関し手数料を
  徴収するか。 -/
  «基礎特定信用情報の提供に関し手数料を徴収する» : Ref «民法».«人» → Bool
attribute [provision "35_3_43/1/1", term "包括信用購入あつせん業者又は個別信用購入あつせん業者との特定信用情報の提供を内容とする契約" en "contract with a comprehensive or individual credit purchase intermediary"] «割賦販売法».«第三十五条の三の四十三の事実».«第三十五条の三の四十三_締結した契約»
attribute [provision "35_3_43/1/1", term "特定信用情報の提供を内容とする" en "provides for the provision of specified credit information"] «割賦販売法».«第三十五条の三の四十三の事実».«特定信用情報の提供を内容とする»
attribute [provision "35_3_43/1/7", term "特定信用情報提供契約を締結し" context "特定信用情報提供契約を締結した相手方である包括" en "concluded the specified credit information provision contract (date)"] «割賦販売法».«第三十五条の三の四十三の事実».«提供契約を締結した日»
attribute [provision "35_3_43/1/7", term "相手方である" context "特定信用情報提供契約を締結した相手方である包括" en "is (at that time) the counterparty of the contract"] «割賦販売法».«第三十五条の三の四十三の事実».«提供契約の相手方である»
attribute [provision "35_3_43/1", term "業務規程を定め" en "operational rules established by the agency"] «割賦販売法».«第三十五条の三の四十三の事実».«定めた業務規程»
attribute [provision "35_3_43/1", term "定め" context "業務規程を定め、" en "establishes the operational rules (date)"] «割賦販売法».«第三十五条の三の四十三の事実».«効力を生ずる日»
attribute [provision "35_3_43/1", term "認可を受け" en "received the approval (date)"] «割賦販売法».«第三十五条の三の四十三の事実».«業務規程の認可を受けた日»
attribute [provision "35_3_43/1/1", term "包括信用購入あつせん業者又は個別信用購入あつせん業者との特定信用情報の提供を内容とする契約（以下「特定信用情報提供契約」という。）の締結に関する事項" en "matters concerning the conclusion of specified credit information provision contracts"] «割賦販売法».«第三十五条の三の四十三の事実».«特定信用情報提供契約の締結に関する事項»
attribute [provision "35_3_43/1/2", term "特定信用情報の収集及び提供に関する事項" en "matters concerning the collection and provision of specified credit information"] «割賦販売法».«第三十五条の三の四十三の事実».«特定信用情報の収集及び提供に関する事項»
attribute [provision "35_3_43/1/3", term "特定信用情報の漏えい、滅失又はき損の防止その他の特定信用情報の安全管理に関する事項" en "matters concerning the prevention of leakage, loss or damage and other security management of specified credit information"] «割賦販売法».«第三十五条の三の四十三の事実».«特定信用情報の安全管理に関する事項»
attribute [provision "35_3_43/1/4", term "特定信用情報の正確性の確保に関する事項" en "matters concerning ensuring the accuracy of specified credit information"] «割賦販売法».«第三十五条の三の四十三の事実».«特定信用情報の正確性の確保に関する事項»
attribute [provision "35_3_43/1/5", term "料金に関する事項" en "matters concerning charges"] «割賦販売法».«第三十五条の三の四十三の事実».«料金に関する事項を定めている»
attribute [provision "35_3_43/1/6", term "当該他の指定信用情報機関に対する基礎特定信用情報（特定信用情報のうち、包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約に係る第三十五条の三の五十六第一項各号に掲げる事項に係る情報をいう。以下同じ。）の提供に関する事項その他の当該他の指定信用情報機関との特定信用情報提供等業務の連携に関する事項" en "matters concerning the provision of basic specified credit information to, and other cooperation in the business with, the other designated credit information agency"] «割賦販売法».«第三十五条の三の四十三の事実».«他の指定信用情報機関との連携に関する事項»
attribute [provision "35_3_43/1/6", term "当該手数料に関する事項" en "matters concerning the fee"] «割賦販売法».«第三十五条の三の四十三の事実».«手数料に関する事項»
attribute [provision "35_3_43/1/7", term "特定信用情報提供契約を締結した相手方である包括信用購入あつせん業者（以下「加入包括信用購入あつせん業者」という。）又は特定信用情報提供契約を締結した相手方である個別信用購入あつせん業者（以下「加入個別信用購入あつせん業者」という。）に対する監督に関する事項" en "matters concerning supervision of member comprehensive or individual credit purchase intermediaries"] «割賦販売法».«第三十五条の三の四十三の事実».«加入業者に対する監督に関する事項»
attribute [provision "35_3_43/1/8", term "特定信用情報提供等業務の一部を他の者に委託する場合におけるその委託した業務の適正かつ確実な遂行を確保するための措置に関する事項" en "matters concerning measures to ensure proper and reliable performance of business entrusted to others"] «割賦販売法».«第三十五条の三の四十三の事実».«委託した業務の適正かつ確実な遂行を確保するための措置に関する事項»
attribute [provision "35_3_43/1/9", term "苦情の処理に関する事項" en "matters concerning the handling of complaints"] «割賦販売法».«第三十五条の三の四十三の事実».«苦情の処理に関する事項を定めている»
attribute [provision "35_3_43/1/10", term "前各号に掲げるもののほか、特定信用情報提供等業務の実施に必要な事項として経済産業省令で定める事項" en "other matters necessary for the business specified by ordinance of the Ministry of Economy, Trade and Industry" status "delegated"] «割賦販売法».«第三十五条の三の四十三の事実».«経済産業省令で定める事項»
attribute [provision "35_3_43/2/1", term "加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者から利用者又は購入者若しくは役務の提供を受ける者に係る特定信用情報の提供を依頼された場合には、当該利用者又は購入者若しくは役務の提供を受ける者に係るすべての特定信用情報を提供すること" en "providing, on request of a member intermediary, all specified credit information on the user, purchaser or service recipient"] «割賦販売法».«第三十五条の三の四十三の事実».«すべての特定信用情報を提供すること»
attribute [provision "35_3_43/2/2", term "加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者から、その保有する基礎特定信用情報について、購入者又は役務の提供を受ける者ごとに当該購入者又は当該役務の提供を受ける者に係るすべての基礎特定信用情報の提供を受けること" en "receiving from member intermediaries, for each purchaser or service recipient, all basic specified credit information they hold"] «割賦販売法».«第三十五条の三の四十三の事実».«すべての基礎特定信用情報の提供を受けること»
attribute [provision "35_3_43/3", term "料金が能率的な業務運営の下における適正な原価に照らし公正妥当なものであることを内容とする" en "provides that the charges are fair and reasonable in light of proper cost under efficient business operation" status "open"] «割賦販売法».«第三十五条の三の四十三の事実».«料金が適正な原価に照らし公正妥当なものであること»
attribute [provision "35_3_43/4", term "第一項の認可をした業務規程が特定信用情報提供等業務の適正かつ確実な実施上不適当となつたと認める" actor "経済産業大臣" en "finds that the operational rules have become inappropriate for the proper and reliable conduct of the business" status "open"] «割賦販売法».«第三十五条の三の四十三の事実».«業務規程が不適当となつたと認める»
attribute [provision "35_3_43/1/6", term "手数料を徴収する" en "collects a fee"] «割賦販売法».«第三十五条の三の四十三の事実».«基礎特定信用情報の提供に関し手数料を徴収する»

/-! ## 権限 -/

/-- 第一項: 業務規程（その変更を含む。）を認可する権限（経済産業大臣の権限）。 -/
@[provision "35_3_43/1", term "認可" en "approval (of the operational rules of a designated credit information agency)"]
def «第三十五条の三の四十三第一項の認可の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の三の四十三第一項の認可"

/-- 第四項: 業務規程を変更すべきことを命ずる権限（経済産業大臣の権限）。 -/
@[provision "35_3_43/4", term "その業務規程を変更すべきことを命ずることができる"
    en "may order the agency to change its operational rules"]
def «第三十五条の三の四十三第四項の命令の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の三の四十三第四項の命令"

/-! ## 特定信用情報提供契約・加入包括信用購入あつせん業者・加入個別信用購入あつせん業者 -/

/-- 第一項第一号: 契約の相手方が包括信用購入あつせん業者又は個別信用購入あつせん業者である（第三十五条の三の
三十六の定義による。）。 -/
@[provision "35_3_43/1/1", term "包括信用購入あつせん業者又は個別信用購入あつせん業者" en "comprehensive credit purchase intermediary or individual credit purchase intermediary"]
def «特定信用情報提供契約の相手方となる者» (w : «第三十五条の三の四十三の事実») («相手方» : Ref «民法».«人») :
    Prop :=
  «包括信用購入あつせん業者又は個別信用購入あつせん業者» w.«to第三十五条の三の三十六の事実» «相手方»

instance (w : «第三十五条の三の四十三の事実») (p : Ref «民法».«人») :
    Decidable («特定信用情報提供契約の相手方となる者» w p) := by
  unfold «特定信用情報提供契約の相手方となる者»; infer_instance

/-- 第一項第一号括弧書: 包括信用購入あつせん業者又は個別信用購入あつせん業者との特定信用情報の提供を内容と
する契約（以下「特定信用情報提供契約」という。）。相手方 `相手方` との契約 `c` について。 -/
@[provision "35_3_43/1/1", term "包括信用購入あつせん業者又は個別信用購入あつせん業者との特定信用情報の提供を内容とする契約（以下「特定信用情報提供契約」という"
    en "contract with a comprehensive or individual credit purchase intermediary providing for the provision of specified credit information (\"specified credit information provision contract\")"]
def «特定信用情報提供契約» (w : «第三十五条の三の四十三の事実») («相手方» : Ref «民法».«人»)
    (c : Ref «第三十五条の三の四十三の契約») : Prop :=
  «特定信用情報提供契約の相手方となる者» w «相手方» ∧
  w.«特定信用情報の提供を内容とする» c = true

instance (w : «第三十五条の三の四十三の事実») (p : Ref «民法».«人») (c : Ref «第三十五条の三の四十三の契約») :
    Decidable («特定信用情報提供契約» w p c) := by
  unfold «特定信用情報提供契約»; infer_instance

/-- 第一項第七号: 基準日に、指定信用情報機関である機関とその相手方との特定信用情報提供契約が締結されており、
その相手方がなお契約の相手方である（特定信用情報提供契約を締結した相手方である）。 -/
@[provision "35_3_43/1/7", term "特定信用情報提供契約を締結した相手方である" context "特定信用情報提供契約を締結した相手方である包括"
    en "is a counterparty having concluded a specified credit information provision contract"]
def «指定信用情報機関と特定信用情報提供契約を締結している» («基準日» : Date) (w : «第三十五条の三の四十三の事実»)
    («指定信用情報機関» «相手方» : Ref «民法».«人») : Prop :=
  «割賦販売法».«指定信用情報機関» «基準日» w.«to指定信用情報機関の事実» «指定信用情報機関» ∧
  ∃ c ∈ w.«第三十五条の三の四十三_締結した契約» «指定信用情報機関» «相手方»,
    «特定信用情報提供契約» w «相手方» c ∧
    w.«提供契約を締結した日» c ≤ «基準日» ∧ w.«提供契約の相手方である» c «基準日» = true

instance («基準日» : Date) (w : «第三十五条の三の四十三の事実») (o p : Ref «民法».«人») :
    Decidable («指定信用情報機関と特定信用情報提供契約を締結している» «基準日» w o p) := by
  unfold «指定信用情報機関と特定信用情報提供契約を締結している»; infer_instance

/-- 第一項第七号括弧書: 特定信用情報提供契約を締結した相手方である包括信用購入あつせん業者（以下「加入包括
信用購入あつせん業者」という。）。その指定信用情報機関の加入包括信用購入あつせん業者。 -/
@[provision "35_3_43/1/7", term "特定信用情報提供契約を締結した相手方である包括信用購入あつせん業者（以下「加入包括信用購入あつせん業者」という"
    en "comprehensive credit purchase intermediary that is a counterparty to a specified credit information provision contract (\"member comprehensive credit purchase intermediary\")"]
def «加入包括信用購入あつせん業者» («基準日» : Date) (w : «第三十五条の三の四十三の事実»)
    («指定信用情報機関» «加入包括信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  «包括信用購入あつせん業者» w.«to包括信用購入あつせん業者の事実» «加入包括信用購入あつせん業者» ∧
  «指定信用情報機関と特定信用情報提供契約を締結している» «基準日» w «指定信用情報機関»
    «加入包括信用購入あつせん業者»

instance («基準日» : Date) (w : «第三十五条の三の四十三の事実») (o p : Ref «民法».«人») :
    Decidable («加入包括信用購入あつせん業者» «基準日» w o p) := by
  unfold «加入包括信用購入あつせん業者»; infer_instance

/-- 第一項第七号括弧書: 特定信用情報提供契約を締結した相手方である個別信用購入あつせん業者（以下「加入個別
信用購入あつせん業者」という。）。その指定信用情報機関の加入個別信用購入あつせん業者。 -/
@[provision "35_3_43/1/7", term "特定信用情報提供契約を締結した相手方である個別信用購入あつせん業者（以下「加入個別信用購入あつせん業者」という"
    en "individual credit purchase intermediary that is a counterparty to a specified credit information provision contract (\"member individual credit purchase intermediary\")"]
def «加入個別信用購入あつせん業者» («基準日» : Date) (w : «第三十五条の三の四十三の事実»)
    («指定信用情報機関» «加入個別信用購入あつせん業者» : Ref «民法».«人») : Prop :=
  «個別信用購入あつせん業者» w.«to個別信用購入あつせん業者の事実» «加入個別信用購入あつせん業者» ∧
  «指定信用情報機関と特定信用情報提供契約を締結している» «基準日» w «指定信用情報機関»
    «加入個別信用購入あつせん業者»

instance («基準日» : Date) (w : «第三十五条の三の四十三の事実») (o p : Ref «民法».«人») :
    Decidable («加入個別信用購入あつせん業者» «基準日» w o p) := by
  unfold «加入個別信用購入あつせん業者»; infer_instance

/-- 第一項第七号: 加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者（第三節で多用される。）。 -/
@[provision "35_3_43/1/7", term "特定信用情報提供契約を締結した相手方である包括信用購入あつせん業者（以下「加入包括信用購入あつせん業者」という。）又は特定信用情報提供契約を締結した相手方である個別信用購入あつせん業者（以下「加入個別信用購入あつせん業者」という"
    en "member comprehensive credit purchase intermediary or member individual credit purchase intermediary"]
def «加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者» («基準日» : Date)
    (w : «第三十五条の三の四十三の事実») («指定信用情報機関» «加入業者» : Ref «民法».«人») : Prop :=
  «加入包括信用購入あつせん業者» «基準日» w «指定信用情報機関» «加入業者» ∨
  «加入個別信用購入あつせん業者» «基準日» w «指定信用情報機関» «加入業者»

instance («基準日» : Date) (w : «第三十五条の三の四十三の事実») (o p : Ref «民法».«人») :
    Decidable («加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者» «基準日» w o p) := by
  unfold «加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者»; infer_instance

/-! ## 基礎特定信用情報 -/

/-- 第三十五条の三の五十六第一項各号に掲げる事項（第一項第六号括弧書が引く。）。情報がいずれの事項に係る
ものか。 -/
@[provision "35_3_43/1/6", term "事項" context "第三十五条の三の五十六第一項各号に掲げる事項"
    en "particular"]
inductive «第三十五条の三の五十六第一項各号の事項» where
  /-- 第一号: 購入者又は役務の提供を受ける者の氏名。 -/
  | «氏名»
  /-- 第一号: 購入者又は役務の提供を受ける者の住所。 -/
  | «住所»
  /-- 第一号: 氏名及び住所その他の購入者又は役務の提供を受ける者を識別することができる事項（経済産業省令で定めるものに
  当たるかは情報の事実 `«信用情報が係る事項が識別することができる事項として経済産業省令で定めるものに該当する»`。）。 -/
  | «その他の識別事項»
  /-- 第二号: 契約年月日。 -/
  | «契約年月日»
  /-- 第三号: 支払時期の到来していない又は支払の義務が履行されていない包括信用購入あつせん又は個別信用購入
  あつせんに係る債務の額。 -/
  | «債務の額»
  /-- 第四号: 前三号に掲げるもののほか、経済産業省令で定める事項（経済産業省令で定める事項に当たるかは情報の事実
  `«信用情報が係る事項が経済産業省令で定める事項に該当する»`。）。 -/
  | «経済産業省令で定める事項»
  deriving Repr, DecidableEq
attribute [provision "35_3_56/1/1", term "氏名" en "name"] «割賦販売法».«第三十五条の三の五十六第一項各号の事項».«氏名»
attribute [provision "35_3_56/1/1", term "住所" en "address"] «割賦販売法».«第三十五条の三の五十六第一項各号の事項».«住所»
attribute [provision "35_3_56/1/1", term "その他の当該購入者又は当該役務の提供を受ける者を識別することができる事項" en "other particular by which the purchaser or service recipient can be identified"] «割賦販売法».«第三十五条の三の五十六第一項各号の事項».«その他の識別事項»
attribute [provision "35_3_56/1/2", term "契約年月日" en "date of contract"] «割賦販売法».«第三十五条の三の五十六第一項各号の事項».«契約年月日»
attribute [provision "35_3_56/1/3", term "債務の額" en "amount of the debt"] «割賦販売法».«第三十五条の三の五十六第一項各号の事項».«債務の額»
attribute [provision "35_3_56/1/4", term "前三号に掲げるもののほか、経済産業省令で定める事項" en "beyond the preceding three items, a particular specified by ordinance of the Ministry of Economy, Trade and Industry"] «割賦販売法».«第三十五条の三の五十六第一項各号の事項».«経済産業省令で定める事項»


/-- 第一項第六号括弧書: 情報が係る受領契約（包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約。
いずれにも係らない情報の受領契約は none とする。）。 -/
@[provision "35_3_43/1/6", term "包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約"
    en "comprehensive or individual credit purchase intermediation receipt contract"]
inductive «信用情報に係る契約» where
  /-- 包括信用購入あつせんに係る受領契約（包括信用購入あつせん関係受領契約であるかは第三十条の二の三第一項に
  よる。）。 -/
  | «包括信用購入あつせんに係る受領契約» («契約» : Ref «包括信用購入あつせん関係受領契約»)
  /-- 個別信用購入あつせんに係る受領契約（個別信用購入あつせん関係受領契約であるかは第三十五条の三の三第一項
  による。）。 -/
  | «個別信用購入あつせんに係る受領契約» («契約» : Ref «個別信用購入あつせん関係受領契約»)
  deriving Repr, DecidableEq
attribute [provision "35_3_43/1/6", term "包括信用購入あつせん関係受領契約" en "comprehensive credit purchase intermediation receipt contract"] «割賦販売法».«信用情報に係る契約».«包括信用購入あつせんに係る受領契約»
attribute [provision "35_3_43/1/6", term "個別信用購入あつせん関係受領契約" en "individual credit purchase intermediation receipt contract"] «割賦販売法».«信用情報に係る契約».«個別信用購入あつせんに係る受領契約»

/-- 第三十五条の三の五十六第一項第一号・第四号の委任事項の判断に必要な、信用情報についての事実（経済産業省令が
符号化されるまでの入力。既定値は該当しない。）。 -/
@[provision "35_3_56/1", situation]
structure «第三十五条の三の五十六第一項各号の事項の事実» where
  /-- 第一号: その情報が係る事項（その他の識別事項）が、当該購入者又は当該役務の提供を受ける者を識別することができる
  事項として経済産業省令で定めるものに該当するか（委任事項）。 -/
  «信用情報が係る事項が識別することができる事項として経済産業省令で定めるものに該当する» : Ref «信用情報» → Bool
  /-- 第四号: その情報が係る事項が、前三号に掲げるもののほかの経済産業省令で定める事項に該当するか（委任事項）。 -/
  «信用情報が係る事項が経済産業省令で定める事項に該当する» : Ref «信用情報» → Bool
attribute [provision "35_3_56/1/1", term "経済産業省令で定めるもの" en "is one specified by ordinance of the Ministry of Economy, Trade and Industry"] «割賦販売法».«第三十五条の三の五十六第一項各号の事項の事実».«信用情報が係る事項が識別することができる事項として経済産業省令で定めるものに該当する»
attribute [provision "35_3_56/1/4", term "経済産業省令で定める事項" en "is a particular specified by ordinance of the Ministry of Economy, Trade and Industry"] «割賦販売法».«第三十五条の三の五十六第一項各号の事項の事実».«信用情報が係る事項が経済産業省令で定める事項に該当する»

/-- 第一項第六号括弧書の判断に必要な、信用情報が係る受領契約と事項に関する事実。 -/
@[provision "35_3_43/1/6", situation]
structure «基礎特定信用情報の事実» extends «特定信用情報の事実», «包括信用購入あつせんに係る購入等の事実»,
    «個別信用購入あつせん関係受領契約の事実», «第三十五条の三の五十六第一項各号の事項の事実» where
  /-- その情報が係る受領契約（いずれの受領契約にも係らなければ none）。 -/
  «信用情報が係る受領契約» : Ref «信用情報» → Option «信用情報に係る契約»
  /-- その情報が係る事項（第三十五条の三の五十六第一項各号）。 -/
  «信用情報が係る事項» : Ref «信用情報» → «第三十五条の三の五十六第一項各号の事項»
attribute [provision "35_3_43/1/6", term "包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約に係る" en "relates to a comprehensive or individual credit purchase intermediation receipt contract"] «割賦販売法».«基礎特定信用情報の事実».«信用情報が係る受領契約»
attribute [provision "35_3_43/1/6", term "第三十五条の三の五十六第一項各号に掲げる事項に係る" en "relates to a particular listed in the items of Article 35-3-56(1)"] «割賦販売法».«基礎特定信用情報の事実».«信用情報が係る事項»

/-- 第三十五条の三の五十六第一項第一号: 当該購入者又は当該役務の提供を受ける者を識別することができる事項として
経済産業省令で定めるもの（委任事項。情報の事実の一の入力を読む。氏名・住所がその例として常に当たることは
第一号の定義が定める。）。 -/
@[provision "35_3_56/1/1", term "その他の当該購入者又は当該役務の提供を受ける者を識別することができる事項として経済産業省令で定めるもの" en "other particulars by which the purchaser or service recipient can be identified, specified by ordinance (name and address being cases of them)" status "delegated"]
def «経済産業省令で定める識別事項» (w : «基礎特定信用情報の事実») (i : Ref «信用情報») : Prop :=
  w.«信用情報が係る事項が識別することができる事項として経済産業省令で定めるものに該当する» i = true

instance (w : «基礎特定信用情報の事実») (i : Ref «信用情報») : Decidable («経済産業省令で定める識別事項» w i) := by
  unfold «経済産業省令で定める識別事項»; infer_instance

/-- 第三十五条の三の五十六第一項第一号: 当該購入者又は当該役務の提供を受ける者の氏名及び住所その他の識別する
ことができる事項として経済産業省令で定めるもの（「氏名及び住所その他の…」: 氏名・住所はその例であり常に当たる。その他の
識別事項は経済産業省令で定めるものに該当するか（`«経済産業省令で定める識別事項»`）による。）。 -/
@[provision "35_3_56/1/1", term "当該購入者又は当該役務の提供を受ける者の氏名及び住所その他の当該購入者又は当該役務の提供を受ける者を識別することができる事項として経済産業省令で定めるもの"
    en "name, address and other identifying particulars of the purchaser or service recipient specified by ordinance"]
def «第三十五条の三の五十六第一項第一号の事項» (w : «基礎特定信用情報の事実») (i : Ref «信用情報») : Prop :=
  w.«信用情報が係る事項» i = .«氏名» ∨ w.«信用情報が係る事項» i = .«住所» ∨
    (w.«信用情報が係る事項» i = .«その他の識別事項» ∧ «経済産業省令で定める識別事項» w i)

instance (w : «基礎特定信用情報の事実») (i : Ref «信用情報») :
    Decidable («第三十五条の三の五十六第一項第一号の事項» w i) := by
  unfold «第三十五条の三の五十六第一項第一号の事項»; infer_instance

/-- 第三十五条の三の五十六第一項第四号: 経済産業省令で定める事項（委任事項。情報の事実の一の入力を読む。情報が係る事項が
前三号に掲げるもののほかの事項であることは呼ぶ側が確かめる。）。 -/
@[provision "35_3_56/1/4", term "経済産業省令で定める事項" en "a particular specified by ordinance of the Ministry of Economy, Trade and Industry" status "delegated"]
def «第三十五条の三の五十六第一項第四号の事項» (w : «基礎特定信用情報の事実») (i : Ref «信用情報») : Prop :=
  w.«信用情報が係る事項が経済産業省令で定める事項に該当する» i = true

instance (w : «基礎特定信用情報の事実») (i : Ref «信用情報») :
    Decidable («第三十五条の三の五十六第一項第四号の事項» w i) := by
  unfold «第三十五条の三の五十六第一項第四号の事項»; infer_instance

/-- 第三十五条の三の五十六第一項各号に掲げる事項（第一号〜第四号のいずれか）に係る情報。 -/
@[provision "35_3_43/1/6", term "第三十五条の三の五十六第一項各号に掲げる事項"
    en "particulars listed in the items of Article 35-3-56(1)"]
def «第三十五条の三の五十六第一項各号に掲げる事項» (w : «基礎特定信用情報の事実») (i : Ref «信用情報») : Prop :=
  «第三十五条の三の五十六第一項第一号の事項» w i ∨ w.«信用情報が係る事項» i = .«契約年月日» ∨
    w.«信用情報が係る事項» i = .«債務の額» ∨
    (w.«信用情報が係る事項» i = .«経済産業省令で定める事項» ∧ «第三十五条の三の五十六第一項第四号の事項» w i)

instance (w : «基礎特定信用情報の事実») (i : Ref «信用情報») :
    Decidable («第三十五条の三の五十六第一項各号に掲げる事項» w i) := by
  unfold «第三十五条の三の五十六第一項各号に掲げる事項»; infer_instance

/-- 第三十五条の三の五十六第一項: 包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約である
（第一項第六号括弧書の基礎特定信用情報もこれによる。）。 -/
@[provision "35_3_56/1", term "包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約"
    en "is a comprehensive or individual credit purchase intermediation receipt contract"]
def «包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約» (w : «基礎特定信用情報の事実»)
    (k : «信用情報に係る契約») : Prop :=
  match k with
  | .«包括信用購入あつせんに係る受領契約» c =>
    «包括信用購入あつせん関係受領契約である» w.«to包括信用購入あつせんに係る購入等の事実» c
  | .«個別信用購入あつせんに係る受領契約» c =>
    «個別信用購入あつせん関係受領契約である» w.«to個別信用購入あつせん関係受領契約の事実» c

instance (w : «基礎特定信用情報の事実») (k : «信用情報に係る契約») :
    Decidable («包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約» w k) := by
  unfold «包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約»; split <;> infer_instance

/-- 第一項第六号括弧書: 基礎特定信用情報（特定信用情報のうち、包括信用購入あつせん関係受領契約又は個別信用
購入あつせん関係受領契約に係る第三十五条の三の五十六第一項各号に掲げる事項に係る情報をいう。以下同じ。）。 -/
@[provision "35_3_43/1/6", term "基礎特定信用情報（特定信用情報のうち、包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約に係る第三十五条の三の五十六第一項各号に掲げる事項に係る情報をいう。以下同じ"
    en "basic specified credit information (specified credit information on the particulars listed in Article 35-3-56(1) relating to receipt contracts)"]
def «基礎特定信用情報» (w : «基礎特定信用情報の事実») (i : Ref «信用情報») : Prop :=
  «特定信用情報» w.«to特定信用情報の事実» i ∧
  (∃ k ∈ (w.«信用情報が係る受領契約» i).toList,
    «包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約» w k) ∧
  «第三十五条の三の五十六第一項各号に掲げる事項» w i

instance (w : «基礎特定信用情報の事実») (i : Ref «信用情報») : Decidable («基礎特定信用情報» w i) := by
  unfold «基礎特定信用情報»; infer_instance

/-! ## 業務規程 -/

/-- 第一項: 業務規程が、効力を生ずる日以前に経済産業大臣の認可を受けている（業務規程の定め又は変更の認可を
受ける義務を満たす。）。 -/
@[provision "35_3_43/1", term "経済産業大臣の認可を受け" en "has received the approval of the Minister of Economy, Trade and Industry"]
def «経済産業大臣の認可を受けた» (w : «第三十五条の三の四十三の事実») (v : Ref «第三十五条の三の四十三の業務規程») :
    Prop :=
  ∃ d ∈ (w.«業務規程の認可を受けた日» v).toList, d ≤ w.«効力を生ずる日» v

instance (w : «第三十五条の三の四十三の事実») (v : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («経済産業大臣の認可を受けた» w v) := by
  unfold «経済産業大臣の認可を受けた»; infer_instance

/-- 第一項: 基準日に、指定信用情報機関が経済産業大臣の認可を受けた業務規程（第三十五条の三の四十の
「業務規程」）。基準日に効力を有する業務規程（効力を生ずる日が基準日以前である最後のもの）が認可を受けて
いなければ none。 -/
@[provision "35_3_43/4", term "第一項の認可をした業務規程" en "operational rules approved under paragraph (1)"]
def «認可を受けた業務規程» («基準日» : Date) (w : «第三十五条の三の四十三の事実»)
    («指定信用情報機関» : Ref «民法».«人») : Option (Ref «第三十五条の三の四十三の業務規程») :=
  match ((w.«定めた業務規程» «指定信用情報機関»).filter
      fun v => decide (w.«効力を生ずる日» v ≤ «基準日»)).getLast? with
  | some v => if «経済産業大臣の認可を受けた» w v then some v else none
  | none => none

namespace «第三十五条の三の四十三»

/-! ## 第一項各号 -/

/-- 第一項第一号: 特定信用情報提供契約の締結に関する事項。 -/
@[provision "35_3_43/1/1", term "包括信用購入あつせん業者又は個別信用購入あつせん業者との特定信用情報の提供を内容とする契約（以下「特定信用情報提供契約」という。）の締結に関する事項"
    en "matters concerning the conclusion of specified credit information provision contracts"]
def «第一項第一号の事項» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«特定信用情報提供契約の締結に関する事項» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第一項第一号の事項» w b) := by
  unfold «第一項第一号の事項»; infer_instance

/-- 第一項第二号: 特定信用情報の収集及び提供に関する事項。 -/
@[provision "35_3_43/1/2", term "特定信用情報の収集及び提供に関する事項"
    en "matters concerning the collection and provision of specified credit information"]
def «第一項第二号の事項» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«特定信用情報の収集及び提供に関する事項» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第一項第二号の事項» w b) := by
  unfold «第一項第二号の事項»; infer_instance

/-- 第一項第三号: 特定信用情報の漏えい、滅失又はき損の防止その他の特定信用情報の安全管理に関する事項。 -/
@[provision "35_3_43/1/3", term "特定信用情報の漏えい、滅失又はき損の防止その他の特定信用情報の安全管理に関する事項"
    en "matters concerning the prevention of leakage, loss or damage and other security management of specified credit information"]
def «第一項第三号の事項» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«特定信用情報の安全管理に関する事項» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第一項第三号の事項» w b) := by
  unfold «第一項第三号の事項»; infer_instance

/-- 第一項第四号: 特定信用情報の正確性の確保に関する事項。 -/
@[provision "35_3_43/1/4", term "特定信用情報の正確性の確保に関する事項"
    en "matters concerning ensuring the accuracy of specified credit information"]
def «第一項第四号の事項» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«特定信用情報の正確性の確保に関する事項» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第一項第四号の事項» w b) := by
  unfold «第一項第四号の事項»; infer_instance

/-- 第一項第五号: 料金に関する事項。 -/
@[provision "35_3_43/1/5", term "料金に関する事項"
    en "matters concerning charges"]
def «第一項第五号の事項» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«料金に関する事項を定めている» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第一項第五号の事項» w b) := by
  unfold «第一項第五号の事項»; infer_instance

/-- 第一項第六号: 基準日に他の指定信用情報機関がある（状況の人のうち、当該機関以外の者で基準日に指定信用情報
機関であるもの）。 -/
@[provision "35_3_43/1/6", term "他の指定信用情報機関がある"
    en "there is another designated credit information agency"]
def «他の指定信用情報機関がある» («基準日» : Date) (w : «第三十五条の三の四十三の事実»)
    («指定信用情報機関» : Ref «民法».«人») : Prop :=
  ∃ o ∈ w.«この状況の人», o ≠ «指定信用情報機関» ∧
    «割賦販売法».«指定信用情報機関» «基準日» w.«to指定信用情報機関の事実» o

instance («基準日» : Date) (w : «第三十五条の三の四十三の事実») (p : Ref «民法».«人») :
    Decidable («他の指定信用情報機関がある» «基準日» w p) := by
  unfold «他の指定信用情報機関がある»; infer_instance

/-- 第一項第六号括弧書: 第三十五条の三の四十七第二項の規定により手数料を徴収する場合（基準日に指定信用情報
機関であるその機関が、同条第一項の規定による基礎特定信用情報の提供に関し手数料を徴収する。）。 -/
@[provision "35_3_43/1/6", term "第三十五条の三の四十七第二項の規定により手数料を徴収する場合"
    en "where a fee is collected under Article 35-3-47(2)"]
def «手数料を徴収する場合» («基準日» : Date) (w : «第三十五条の三の四十三の事実»)
    («指定信用情報機関» : Ref «民法».«人») : Prop :=
  «割賦販売法».«指定信用情報機関» «基準日» w.«to指定信用情報機関の事実» «指定信用情報機関» ∧
  w.«基礎特定信用情報の提供に関し手数料を徴収する» «指定信用情報機関» = true

instance («基準日» : Date) (w : «第三十五条の三の四十三の事実») (p : Ref «民法».«人») :
    Decidable («手数料を徴収する場合» «基準日» w p) := by
  unfold «手数料を徴収する場合»; infer_instance

/-- 第一項第六号: 他の指定信用情報機関があるときは、当該他の指定信用情報機関に対する基礎特定信用情報の提供に
関する事項その他の連携に関する事項（手数料を徴収する場合にあつては、当該手数料に関する事項を含む。）。 -/
@[provision "35_3_43/1/6", term "他の指定信用情報機関があるときは、当該他の指定信用情報機関に対する基礎特定信用情報（特定信用情報のうち、包括信用購入あつせん関係受領契約又は個別信用購入あつせん関係受領契約に係る第三十五条の三の五十六第一項各号に掲げる事項に係る情報をいう。以下同じ。）の提供に関する事項その他の当該他の指定信用情報機関との特定信用情報提供等業務の連携に関する事項（第三十五条の三の四十七第二項の規定により手数料を徴収する場合にあつては、当該手数料に関する事項を含む。）"
    en "where there is another designated credit information agency, matters concerning cooperation with it (including the fee, where one is collected)"]
def «第一項第六号の事項» («基準日» : Date) (w : «第三十五条の三の四十三の事実»)
    («指定信用情報機関» : Ref «民法».«人») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  «他の指定信用情報機関がある» «基準日» w «指定信用情報機関» →
    w.«他の指定信用情報機関との連携に関する事項» b = true ∧
    («手数料を徴収する場合» «基準日» w «指定信用情報機関» → w.«手数料に関する事項» b = true)

instance («基準日» : Date) (w : «第三十五条の三の四十三の事実») (p : Ref «民法».«人»)
    (b : Ref «第三十五条の三の四十三の業務規程») : Decidable («第一項第六号の事項» «基準日» w p b) := by
  unfold «第一項第六号の事項»; infer_instance

/-- 第一項第七号: 加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者に対する監督に関する事項。 -/
@[provision "35_3_43/1/7", term "特定信用情報提供契約を締結した相手方である包括信用購入あつせん業者（以下「加入包括信用購入あつせん業者」という。）又は特定信用情報提供契約を締結した相手方である個別信用購入あつせん業者（以下「加入個別信用購入あつせん業者」という。）に対する監督に関する事項"
    en "matters concerning supervision of member comprehensive or individual credit purchase intermediaries"]
def «第一項第七号の事項» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«加入業者に対する監督に関する事項» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第一項第七号の事項» w b) := by
  unfold «第一項第七号の事項»; infer_instance

/-- 第一項第八号: 特定信用情報提供等業務の一部を他の者に委託する場合におけるその委託した業務の適正かつ確実な
遂行を確保するための措置に関する事項。 -/
@[provision "35_3_43/1/8", term "特定信用情報提供等業務の一部を他の者に委託する場合におけるその委託した業務の適正かつ確実な遂行を確保するための措置に関する事項"
    en "matters concerning measures to ensure proper and reliable performance of business entrusted to others"]
def «第一項第八号の事項» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«委託した業務の適正かつ確実な遂行を確保するための措置に関する事項» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第一項第八号の事項» w b) := by
  unfold «第一項第八号の事項»; infer_instance

/-- 第一項第九号: 苦情の処理に関する事項。 -/
@[provision "35_3_43/1/9", term "苦情の処理に関する事項"
    en "matters concerning the handling of complaints"]
def «第一項第九号の事項» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«苦情の処理に関する事項を定めている» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第一項第九号の事項» w b) := by
  unfold «第一項第九号の事項»; infer_instance

/-- 第一項第十号: 前各号に掲げるもののほか、特定信用情報提供等業務の実施に必要な事項として経済産業省令で
定める事項（委任事項）。 -/
@[provision "35_3_43/1/10", term "前各号に掲げるもののほか、特定信用情報提供等業務の実施に必要な事項として経済産業省令で定める事項"
    en "beyond the preceding items, matters necessary for the business specified by ordinance of the Ministry of Economy, Trade and Industry"
    status "delegated"]
def «第一項第十号の事項» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«経済産業省令で定める事項» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第一項第十号の事項» w b) := by
  unfold «第一項第十号の事項»; infer_instance

/-- 第一項: 業務規程が次に掲げる事項（第一号〜第十号）をすべて定めている。 -/
@[provision "35_3_43/1", term "特定信用情報提供等業務に係る次に掲げる事項に関する"
    en "concerning the matters listed below relating to the specified credit information provision business"]
def «第一項各号の事項を定めている» («基準日» : Date) (w : «第三十五条の三の四十三の事実»)
    («指定信用情報機関» : Ref «民法».«人») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  «第一項第一号の事項» w b ∧ «第一項第二号の事項» w b ∧ «第一項第三号の事項» w b ∧
  «第一項第四号の事項» w b ∧ «第一項第五号の事項» w b ∧ «第一項第六号の事項» «基準日» w «指定信用情報機関» b ∧
  «第一項第七号の事項» w b ∧ «第一項第八号の事項» w b ∧ «第一項第九号の事項» w b ∧
  «第一項第十号の事項» w b

instance («基準日» : Date) (w : «第三十五条の三の四十三の事実») (p : Ref «民法».«人»)
    (b : Ref «第三十五条の三の四十三の業務規程») : Decidable («第一項各号の事項を定めている» «基準日» w p b) := by
  unfold «第一項各号の事項を定めている»; infer_instance

/-! ## 第一項 認可を受ける義務 -/

/-- 第一項: 指定信用情報機関は、特定信用情報提供等業務に係る次に掲げる事項に関する業務規程を定め、経済産業
大臣の認可を受けなければならない。期限の定めのない継続的な義務であり、第一項の認可の権限を第四十八条により
行使する行政機関に対して負う。 -/
@[provision "35_3_43/1", term "指定信用情報機関は、特定信用情報提供等業務に係る次に掲げる事項に関する業務規程を定め、経済産業大臣の認可を受けなければならない"
    en "a designated credit information agency must establish operational rules on the matters listed below and obtain the approval of the Minister"]
def «業務規程を定め認可を受ける義務» («基準日» : Date) (w : «第三十五条の三の四十三の事実»)
    («指定信用情報機関» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «割賦販売法».«指定信用情報機関» «基準日» w.«to指定信用情報機関の事実» «指定信用情報機関» then
    some { obligor := .person «指定信用情報機関»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の三の四十三第一項の認可の権限» «指定信用情報機関»)
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 基準日に効力を有する業務規程が認可を受けており、各号の事項を定めている。 -/
@[provision "35_3_43/1"]
def «業務規程を定め認可を受ける義務を満たす» («基準日» : Date) (w : «第三十五条の三の四十三の事実»)
    («指定信用情報機関» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («業務規程を定め認可を受ける義務» «基準日» w «指定信用情報機関»).toList,
    ∃ b ∈ («認可を受けた業務規程» «基準日» w «指定信用情報機関»).toList,
      «第一項各号の事項を定めている» «基準日» w «指定信用情報機関» b

instance («基準日» : Date) (w : «第三十五条の三の四十三の事実») (p : Ref «民法».«人») :
    Decidable («業務規程を定め認可を受ける義務を満たす» «基準日» w p) := by
  unfold «業務規程を定め認可を受ける義務を満たす»; infer_instance

/-- 第一項: 業務規程を定め、又は変更しようとするとき（これを変更しようとするときも、同様とする。）は、その
効力を生ずる日に先立ち、経済産業大臣の認可を受けなければならない。その機関が定めた業務規程について、効力を
生ずる日に指定信用情報機関であるときに生ずる。 -/
@[provision "35_3_43/1", term "指定信用情報機関は、特定信用情報提供等業務に係る次に掲げる事項に関する業務規程を定め、経済産業大臣の認可を受けなければならない。これを変更しようとするときも、同様とする"
    en "duty to obtain approval of the operational rules, and likewise of a change to them"]
def «定め又は変更の認可を受ける義務» (w : «第三十五条の三の四十三の事実») («指定信用情報機関» : Ref «民法».«人»)
    (v : Ref «第三十五条の三の四十三の業務規程») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if v ∈ w.«定めた業務規程» «指定信用情報機関» ∧
      «割賦販売法».«指定信用情報機関» (w.«効力を生ずる日» v) w.«to指定信用情報機関の事実» «指定信用情報機関» then
    some { obligor := .person «指定信用情報機関»
           owedTo := .organ («第四十八条_行使者» w.«to第四十八条の権限の事実»
             «第三十五条の三の四十三第一項の認可の権限» «指定信用情報機関»)
           deadline := .inAdvanceOf (w.«効力を生ずる日» v) }
  else none

/-! ## 第二項・第三項 -/

/-- 第二項第一号: 加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者から利用者又は購入者若しくは
役務の提供を受ける者に係る特定信用情報の提供を依頼された場合には、その者に係るすべての特定信用情報を提供する
こと。 -/
@[provision "35_3_43/2/1", term "加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者から利用者又は購入者若しくは役務の提供を受ける者に係る特定信用情報の提供を依頼された場合には、当該利用者又は購入者若しくは役務の提供を受ける者に係るすべての特定信用情報を提供すること"
    en "providing, on request of a member intermediary, all specified credit information on the user, purchaser or service recipient"]
def «第二項第一号の内容» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«すべての特定信用情報を提供すること» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第二項第一号の内容» w b) := by
  unfold «第二項第一号の内容»; infer_instance

/-- 第二項第二号: 加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者から、その保有する基礎特定信用
情報について、購入者又は役務の提供を受ける者ごとにその者に係るすべての基礎特定信用情報の提供を受けること。 -/
@[provision "35_3_43/2/2", term "加入包括信用購入あつせん業者又は加入個別信用購入あつせん業者から、その保有する基礎特定信用情報について、購入者又は役務の提供を受ける者ごとに当該購入者又は当該役務の提供を受ける者に係るすべての基礎特定信用情報の提供を受けること"
    en "receiving from member intermediaries, for each purchaser or service recipient, all basic specified credit information they hold"]
def «第二項第二号の内容» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«すべての基礎特定信用情報の提供を受けること» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第二項第二号の内容» w b) := by
  unfold «第二項第二号の内容»; infer_instance

/-- 第二項: 前項第二号に掲げる事項に関する業務規程は、次に掲げる事項を内容とするものでなければならない。 -/
@[provision "35_3_43/2", term "前項第二号に掲げる事項に関する業務規程は、次に掲げる事項を内容とするものでなければならない"
    en "the operational rules on the matters in item (ii) of the preceding paragraph must provide for the matters listed below"]
def «第二項に適合する» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  «第一項第二号の事項» w b → «第二項第一号の内容» w b ∧ «第二項第二号の内容» w b

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第二項に適合する» w b) := by
  unfold «第二項に適合する»; infer_instance

/-- 第三項: 料金が能率的な業務運営の下における適正な原価に照らし公正妥当なものであることを内容とする（判断を
要する事項）。 -/
@[provision "35_3_43/3", term "料金が能率的な業務運営の下における適正な原価に照らし公正妥当なものであることを内容とする" en "provides that the charges are fair and reasonable in light of proper cost under efficient business operation" status "open"]
def «料金が公正妥当なものであることを内容とする» (w : «第三十五条の三の四十三の事実»)
    (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  w.«料金が適正な原価に照らし公正妥当なものであること» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («料金が公正妥当なものであることを内容とする» w b) := by
  unfold «料金が公正妥当なものであることを内容とする»; infer_instance

/-- 第三項: 第一項第五号に掲げる事項に関する業務規程は、特定信用情報提供等業務に関する料金が能率的な業務運営
の下における適正な原価に照らし公正妥当なものであることを内容とするものでなければならない。 -/
@[provision "35_3_43/3", term "第一項第五号に掲げる事項に関する業務規程は、特定信用情報提供等業務に関する料金が能率的な業務運営の下における適正な原価に照らし公正妥当なものであることを内容とするものでなければならない"
    en "the operational rules on charges must provide that the charges are fair and reasonable in light of proper cost under efficient business operation"]
def «第三項に適合する» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») : Prop :=
  «第一項第五号の事項» w b → «料金が公正妥当なものであることを内容とする» w b

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («第三項に適合する» w b) := by
  unfold «第三項に適合する»; infer_instance

/-! ## 第四項 -/

/-- 第四項: 認可をした業務規程が特定信用情報提供等業務の適正かつ確実な実施上不適当となつたと認めるとき（判断
を要する事項）。 -/
@[provision "35_3_43/4", term "第一項の認可をした業務規程が特定信用情報提供等業務の適正かつ確実な実施上不適当となつたと認める"
    en "finds that the operational rules have become inappropriate for the proper and reliable conduct of the business" status "open"]
def «業務規程が不適当となつた» (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Prop :=
  w.«業務規程が不適当となつたと認める» b = true

instance (w : «第三十五条の三の四十三の事実») (b : Ref «第三十五条の三の四十三の業務規程») :
    Decidable («業務規程が不適当となつた» w b) := by
  unfold «業務規程が不適当となつた»; infer_instance

/-- 第四項: 経済産業大臣は、第一項の認可をした業務規程が特定信用情報提供等業務の適正かつ確実な実施上不適当と
なつたと認めるときは、指定信用情報機関に対し、その業務規程を変更すべきことを命ずることができる。基準日に
効力を有する認可を受けた業務規程について判断する。命令をするのは第四項の命令の権限を第四十八条により行使する
行政機関である。 -/
@[provision "35_3_43/4", term "経済産業大臣は、第一項の認可をした業務規程が特定信用情報提供等業務の適正かつ確実な実施上不適当となつたと認めるときは、指定信用情報機関に対し、その業務規程を変更すべきことを命ずることができる"
    actor "経済産業大臣" en "the Minister may order the agency to change operational rules that have become inappropriate"]
def «変更を命ずることができる» («基準日» : Date) (w : «第三十五条の三の四十三の事実»)
    («指定信用情報機関» : Ref «民法».«人») : Prop :=
  «割賦販売法».«指定信用情報機関» «基準日» w.«to指定信用情報機関の事実» «指定信用情報機関» ∧
  ∃ b ∈ («認可を受けた業務規程» «基準日» w «指定信用情報機関»).toList, «業務規程が不適当となつた» w b

instance («基準日» : Date) (w : «第三十五条の三の四十三の事実») (p : Ref «民法».«人») :
    Decidable («変更を命ずることができる» «基準日» w p) := by
  unfold «変更を命ずることができる»; infer_instance

end «第三十五条の三の四十三»

end «割賦販売法»
