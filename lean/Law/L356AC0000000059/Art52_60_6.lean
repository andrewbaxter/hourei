import Horei
import Law.L129AC0000000089.Art141
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の六十の六（登録の拒否）

第一項（内閣総理大臣が電子決済等取扱業の登録を拒否しなければならない事由: 第一号〜第九号と、登録申請書等の
重要な事項の虚偽記載・重要な事実の記載の欠落）と第二項（拒否の理由を示した通知）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 登録申請者、その役員、役員であつた法人、商号を用いている他の者は、いずれも人（`Ref «民法».«人»`）であり、
  規定は登録申請者を受け取る。事実は人ごとの関数として `«第五十二条の六十の六の登録申請者の事実»`（第二条の
  `«電子決済等取扱業の事実»` を拡張する。）に置く。役員は `«第五十二条の六十の六_役員»` が登録申請者ごとに挙げる人で
  ある。
* 受けた処分（第六号イ〜ヲ）と処せられた刑（第七号、第九号ハ・ヘ）は実体（`«第五十二条の六十の六の処分»`、
  `«第五十二条の六十の六の刑»`）であり、その種類、日付等はその実体の事実である。処分・刑を受けたことは人の事実
  （`«第五十二条の六十の六_受けた処分»`、`«第五十二条の六十の六_処せられた刑»`）であり、登録申請者（第六号・
  第七号）についても役員（第九号ハ・ホ・ヘ）についても同じ事実を問う。受けた処分は第六号イからヲまでに掲げる処分に、
  処せられた刑は拘禁刑以上の刑又は罰金の刑（これに相当する外国の法令による刑を含む。）に限つて挙げる（本条の対象で
  ない処分・刑はこれらの型の値にならない。）。刑がこの法律等の規定に違反したことによるものかは、その刑の事実（Bool）と
  する。
* 第九号ニの「法人が…処分を受けた場合において、その処分の日前三十日以内にその法人の役員であつた者」は、役員が
  役員であつた法人（`«第五十二条の六十の六_役員であつた法人»`）が受けた処分（同じ `«…_受けた処分»`）と、その処分の
  日前三十日以内にその法人の役員であつたか（役員・法人・処分の間の事実）で判断する。
* 法人・外国法人の別は `«民法».«法人»`・`«民法».«外国法人»` で、「株式会社」は第二条の `«株式会社»` で、
  「外国会社」は第二条の `«会社»` である外国法人で判断する。外国電子決済等取扱業者・電子決済等取扱業者は第二条
  第十八項・第十九項による。
* 第五号の商号は文字列を扱えないので、登録申請者と他の者の間の関係（同一の商号を現に用いている、誤認されるおそれの
  ある商号を用いている）として問い、その他の者を状況の人（`«この状況の人»`）の中から探して、それが登録申請者以外の
  電子決済等取扱業者であるかを第二条で判断する。
* 第三号の内閣府令で定める基準、第七号・第九号ヘの「その他政令で定める法律」は委任事項（`status "delegated"`）、
  第四号の体制の整備、第五号の「誤認されるおそれ」、第八号の「公益に反すると認められる」、柱書の「重要な事項」
  「重要な事実」は判断を要する事項（`status "open"`）の入力とする。
* 「五年を経過しない」は、処分の日・刑の執行を終わり又は受けることがなくなつた日を初日とする五年の期間が判断の日に
  まだ満了していないこと（民法第百四十一条 `«民法».«期間が満了した»` の否定）による。
  刑の執行を終わつていない（受けることがなくなつてもいない）者は、まだ五年を経過していない者に当たるとする。
  判断の日は誰の事実でもないので、規定の引数 `«判断の日»` とする。
* 第五十二条の六十の四（登録申請書）は未符号化なので、登録申請書等の記載は本条の入力とする。
* 第一項の拒否と第二項の通知は、第五十九条によりその権限（`«第五十二条の六十の六第一項の登録の拒否の権限»`、
  `«第五十二条の六十の六第二項の通知の権限»`）を行う行政機関の義務である（`Option (Duty …)`）。拒否には期限の定めが
  ないので `.continuing`（特定の者に対して負うものではない。）、通知は登録申請者に対して `.withoutDelay`。拒否と
  通知の事実は `«第五十二条の六十の六の拒否の事実»` に置く。

第五十二条の六十の二十三は第一項各号の該当を本条の `«第五十二条の六十の六第一項各号のいずれかに該当する»` で
判断する。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"


/-! ## 事実 -/

/-- 第一項第六号イ〜ヲ: 五年の欠格期間を生じさせる処分の種類。 -/
@[provision "52_60_6/1/6", term "次に掲げる処分" en "the following dispositions"]
inductive «第五十二条の六十の六の処分の種類» where
  /-- イ: 第五十二条の五十六第一項の規定による第五十二条の三十六第一項の許可（銀行代理業）の取消し。 -/
  | «イ_銀行代理業の許可の取消し»
  /-- ロ: 農業協同組合法第九十二条の四第一項において準用する第五十二条の五十六第一項の規定による同法第九十二条
  の二第一項の許可の取消し。 -/
  | «ロ_農業協同組合法の許可の取消し»
  /-- ハ: 水産業協同組合法第百八条第一項において準用する第五十二条の五十六第一項の規定による同法第百六条第一項の
  許可の取消し。 -/
  | «ハ_水産業協同組合法の許可の取消し»
  /-- ニ: 協同組合による金融事業に関する法律第六条の四の二第一項において準用する第五十二条の五十六第一項の規定に
  よる同法第六条の三第一項の許可の取消し。 -/
  | «ニ_協同組合金融事業法の許可の取消し»
  /-- ホ: 信用金庫法第八十九条第五項において準用する第五十二条の五十六第一項の規定による同法第八十五条の二第一項の
  許可の取消し。 -/
  | «ホ_信用金庫法の許可の取消し»
  /-- ヘ: 長期信用銀行法第十七条において準用する第五十二条の五十六第一項の規定による同法第十六条の五第一項の許可の
  取消し。 -/
  | «ヘ_長期信用銀行法の許可の取消し»
  /-- ト: 労働金庫法第九十四条第三項において準用する第五十二条の五十六第一項の規定による同法第八十九条の三第一項の
  許可の取消し。 -/
  | «ト_労働金庫法の許可の取消し»
  /-- チ: 農林中央金庫法第九十五条の四第一項において準用する第五十二条の五十六第一項の規定による同法第九十五条の
  二第一項の許可の取消し。 -/
  | «チ_農林中央金庫法の許可の取消し»
  /-- リ: 第五十二条の六十の二十三第一項又は第三項の規定による第五十二条の六十の三の登録（電子決済等取扱業）の
  取消し。 -/
  | «リ_電子決済等取扱業の登録の取消し»
  /-- ヌ: 協同組合による金融事業に関する法律第六条の五第一項において準用する第五十二条の六十の二十三第一項又は
  第三項の規定による同法第六条の四の三第一項の登録の取消し。 -/
  | «ヌ_協同組合金融事業法の登録の取消し»
  /-- ル: 信用金庫法第八十九条第七項において準用する第五十二条の六十の二十三第一項又は第三項の規定による同法
  第八十五条の三第一項の登録の取消し。 -/
  | «ル_信用金庫法の登録の取消し»
  /-- ヲ: この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、長期信用
  銀行法、労働金庫法又は農林中央金庫法に相当する外国の法令の規定により当該外国において受けているイからルまでの
  許可又は登録と同種類の許可又は登録（これに類するその他の行政処分を含む。）の取消し。 -/
  | «ヲ_外国の法令による同種類の許可又は登録の取消し»
  deriving Repr, DecidableEq
attribute [provision "52_60_6/1/6/1", term "第五十二条の五十六第一項の規定による第五十二条の三十六第一項の許可の取消し" en "revocation of the permission under Article 52-36(1) pursuant to Article 52-56(1)"] «銀行法».«第五十二条の六十の六の処分の種類».«イ_銀行代理業の許可の取消し»
attribute [provision "52_60_6/1/6/2", term "農業協同組合法（昭和二十二年法律第百三十二号）第九十二条の四第一項において準用する第五十二条の五十六第一項の規定による同法第九十二条の二第一項の許可の取消し" en "revocation of the permission under Article 92-2(1) of the Agricultural Cooperatives Act (Act No. 132 of 1947) pursuant to Article 52-56(1) as applied mutatis mutandis under Article 92-4(1) of that Act"] «銀行法».«第五十二条の六十の六の処分の種類».«ロ_農業協同組合法の許可の取消し»
attribute [provision "52_60_6/1/6/3", term "水産業協同組合法（昭和二十三年法律第二百四十二号）第百八条第一項（特定信用事業代理業に関する銀行法の準用）において準用する第五十二条の五十六第一項の規定による同法第百六条第一項（許可）の許可の取消し" en "revocation of the permission under Article 106(1) (Permission) of the Fishery Cooperatives Act (Act No. 242 of 1948) pursuant to Article 52-56(1) as applied mutatis mutandis under Article 108(1) of that Act (Mutatis Mutandis Application of the Banking Act to Specified Credit Business Agency)"] «銀行法».«第五十二条の六十の六の処分の種類».«ハ_水産業協同組合法の許可の取消し»
attribute [provision "52_60_6/1/6/4", term "協同組合による金融事業に関する法律（昭和二十四年法律第百八十三号）第六条の四の二第一項（信用協同組合代理業者等についての銀行法の準用）において準用する第五十二条の五十六第一項の規定による同法第六条の三第一項（信用協同組合代理業の許可）の許可の取消し" en "revocation of the permission under Article 6-3(1) (Permission for Credit Cooperative Agency Business) of the Act on Financial Businesses by Cooperatives (Act No. 183 of 1949) pursuant to Article 52-56(1) as applied mutatis mutandis under Article 6-4-2(1) of that Act"] «銀行法».«第五十二条の六十の六の処分の種類».«ニ_協同組合金融事業法の許可の取消し»
attribute [provision "52_60_6/1/6/5", term "信用金庫法第八十九条第五項（銀行法の準用）において準用する第五十二条の五十六第一項の規定による同法第八十五条の二第一項（許可）の許可の取消し" en "revocation of the permission under Article 85-2(1) (Permission) of the Shinkin Bank Act pursuant to Article 52-56(1) as applied mutatis mutandis under Article 89(5) of that Act (Mutatis Mutandis Application of the Banking Act)"] «銀行法».«第五十二条の六十の六の処分の種類».«ホ_信用金庫法の許可の取消し»
attribute [provision "52_60_6/1/6/6", term "長期信用銀行法第十七条（銀行法の準用）において準用する第五十二条の五十六第一項の規定による同法第十六条の五第一項（長期信用銀行代理業の許可）の許可の取消し" en "revocation of the permission under Article 16-5(1) (Permission for Long-Term Credit Bank Agency Business) of the Long-Term Credit Bank Act pursuant to Article 52-56(1) as applied mutatis mutandis under Article 17 of that Act"] «銀行法».«第五十二条の六十の六の処分の種類».«ヘ_長期信用銀行法の許可の取消し»
attribute [provision "52_60_6/1/6/7", term "労働金庫法（昭和二十八年法律第二百二十七号）第九十四条第三項（銀行法の準用）において準用する第五十二条の五十六第一項の規定による同法第八十九条の三第一項（許可）の許可の取消し" en "revocation of the permission under Article 89-3(1) (Permission) of the Labor Bank Act (Act No. 227 of 1953) pursuant to Article 52-56(1) as applied mutatis mutandis under Article 94(3) of that Act"] «銀行法».«第五十二条の六十の六の処分の種類».«ト_労働金庫法の許可の取消し»
attribute [provision "52_60_6/1/6/8", term "農林中央金庫法第九十五条の四第一項（農林中央金庫代理業に関する銀行法の準用）において準用する第五十二条の五十六第一項の規定による同法第九十五条の二第一項（許可）の許可の取消し" en "revocation of the permission under Article 95-2(1) (Permission) of the Norinchukin Bank Act pursuant to Article 52-56(1) as applied mutatis mutandis under Article 95-4(1) of that Act"] «銀行法».«第五十二条の六十の六の処分の種類».«チ_農林中央金庫法の許可の取消し»
attribute [provision "52_60_6/1/6/9", term "第五十二条の六十の二十三第一項又は第三項の規定による第五十二条の六十の三の登録の取消し" en "revocation of the registration under Article 52-60-3 pursuant to Article 52-60-23(1) or (3)"] «銀行法».«第五十二条の六十の六の処分の種類».«リ_電子決済等取扱業の登録の取消し»
attribute [provision "52_60_6/1/6/10", term "協同組合による金融事業に関する法律第六条の五第一項（信用協同組合電子決済等取扱業者等についての銀行法の準用）において準用する第五十二条の六十の二十三第一項又は第三項の規定による同法第六条の四の三第一項（信用協同組合電子決済等取扱業の登録）の登録の取消し" en "revocation of the registration under Article 6-4-3(1) of the Act on Financial Businesses by Cooperatives pursuant to Article 52-60-23(1) or (3) as applied mutatis mutandis under Article 6-5(1) of that Act"] «銀行法».«第五十二条の六十の六の処分の種類».«ヌ_協同組合金融事業法の登録の取消し»
attribute [provision "52_60_6/1/6/11", term "信用金庫法第八十九条第七項において準用する第五十二条の六十の二十三第一項又は第三項の規定による同法第八十五条の三第一項（登録）の登録の取消し" en "revocation of the registration under Article 85-3(1) (Registration) of the Shinkin Bank Act pursuant to Article 52-60-23(1) or (3) as applied mutatis mutandis under Article 89(7) of that Act"] «銀行法».«第五十二条の六十の六の処分の種類».«ル_信用金庫法の登録の取消し»
attribute [provision "52_60_6/1/6/12", term "この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、長期信用銀行法、労働金庫法又は農林中央金庫法に相当する外国の法令の規定により当該外国において受けているイからルまでの許可又は登録と同種類の許可又は登録（当該許可又は登録に類するその他の行政処分を含む。）の取消し" en "revocation of a permission or registration of the same kind as those in (a) through (k), received in a foreign state under provisions of its laws equivalent to this Act and the other listed Acts (including other administrative dispositions similar to such permission or registration)"] «銀行法».«第五十二条の六十の六の処分の種類».«ヲ_外国の法令による同種類の許可又は登録の取消し»

/-- 第一項第六号・第九号ニ・ホ: ある者が受けた一の処分。 -/
@[provision "52_60_6/1/6", term "処分" context "次に掲げる処分" en "disposition", entity]
structure «第五十二条の六十の六の処分» where
  deriving Repr, DecidableEq

/-- 第一項第七号・第九号ハ・ヘ: 処せられた刑の種類（これに相当する外国の法令による刑を含む。）。 -/
@[provision "52_60_6/1/7", term "刑（これに相当する外国の法令による刑を含む。）" en "punishment (including a punishment under foreign laws and regulations equivalent thereto)"]
inductive «第五十二条の六十の六の刑の種類» where
  /-- 拘禁刑以上の刑（死刑・拘禁刑）。 -/
  | «拘禁刑以上の刑»
  /-- 罰金の刑。 -/
  | «罰金の刑»
  deriving Repr, DecidableEq
attribute [provision "52_60_6/1/9/3", term "拘禁刑以上の刑（これに相当する外国の法令による刑を含む。）" en "imprisonment or a heavier punishment (including a punishment under foreign laws and regulations equivalent thereto)"] «銀行法».«第五十二条の六十の六の刑の種類».«拘禁刑以上の刑»
attribute [provision "52_60_6/1/7", term "罰金の刑（これに相当する外国の法令による刑を含む。）" en "a fine (including a punishment under foreign laws and regulations equivalent thereto)"] «銀行法».«第五十二条の六十の六の刑の種類».«罰金の刑»

/-- 第一項第七号・第九号ハ・ヘ: ある者が処せられた一の刑。 -/
@[provision "52_60_6/1/7", term "刑" context "罰金の刑" en "punishment", entity]
structure «第五十二条の六十の六の刑» where
  deriving Repr, DecidableEq

/-- 第五十二条の六十の六第一項の判断に必要な、電子決済等取扱業の登録申請者とその役員等に関する事実（人ごと）。 -/
@[provision "52_60_6/1", situation]
structure «第五十二条の六十の六の登録申請者の事実» extends «電子決済等取扱業の事実» where
  /-- 第一号: その者が国内に営業所を有するか（外国会社である場合に限つて問う。）。 -/
  «第五十二条の六十の六_国内に営業所を有する» : Ref «民法».«人» → Bool
  /-- 第二号: その者が日本における代表者（国内に住所を有するものに限る。）を定めているか（外国電子決済等取扱業者
  である場合に限つて問う。）。 -/
  «第五十二条の六十の六_国内に住所を有する日本における代表者を定めている» : Ref «民法».«人» → Bool
  /-- 第三号: その者が内閣府令で定める基準に適合する財産的基礎を有するか（委任事項）。 -/
  «第五十二条の六十の六_内閣府令で定める基準に適合する財産的基礎を有する» : Ref «民法».«人» → Bool
  /-- 第四号: その者において電子決済等取扱業を適正かつ確実に遂行する体制の整備が行われているか（判断を要する
  事項）。 -/
  «第五十二条の六十の六_適正かつ確実に遂行する体制の整備が行われている» : Ref «民法».«人» → Bool
  /-- 第五号: 登録申請者が用いようとする商号と同一の商号を、他の者が現に用いているか。 -/
  «第五十二条の六十の六_同一の商号を現に用いている» :
    («登録申請者» : Ref «民法».«人») → («他の者» : Ref «民法».«人») → Bool
  /-- 第五号: 登録申請者が用いようとする商号が、他の者と誤認されるおそれのある商号であるか（判断を要する事項）。 -/
  «第五十二条の六十の六_誤認されるおそれのある商号である» :
    («登録申請者» : Ref «民法».«人») → («他の者» : Ref «民法».«人») → Bool
  /-- 第六号・第九号ニ・ホ: その者が受けた第六号イからヲまでに掲げる処分（すべてを挙げる。）。 -/
  «第五十二条の六十の六_受けた処分» : Ref «民法».«人» → List (Ref «第五十二条の六十の六の処分»)
  /-- 第六号: 処分の種類。 -/
  «第五十二条の六十の六_処分の種類» : Ref «第五十二条の六十の六の処分» → «第五十二条の六十の六の処分の種類»
  /-- 第六号: 処分の日。 -/
  «第五十二条の六十の六_処分の日» : Ref «第五十二条の六十の六の処分» → Date
  /-- 第七号・第九号ハ・ヘ: その者が処せられた拘禁刑以上の刑又は罰金の刑（すべてを挙げる。）。 -/
  «第五十二条の六十の六_処せられた刑» : Ref «民法».«人» → List (Ref «第五十二条の六十の六の刑»)
  /-- 刑の種類（相当する外国の法令による刑を含む。）。 -/
  «第五十二条の六十の六_刑の種類» : Ref «第五十二条の六十の六の刑» → «第五十二条の六十の六の刑の種類»
  /-- 第七号・第九号ヘ: その刑に係る違反した規定が、この法律、農業協同組合法、…農林中央金庫法の規定であるか。 -/
  «第五十二条の六十の六_列挙された法律の規定に違反した» : Ref «第五十二条の六十の六の刑» → Bool
  /-- 第七号・第九号ヘ: 違反した規定が、その他政令で定める法律の規定であるか（委任事項）。 -/
  «第五十二条の六十の六_違反した法律が政令で定める法律に該当する» : Ref «第五十二条の六十の六の刑» → Bool
  /-- 第七号・第九号ヘ: 違反した規定が、これらに相当する外国の法令の規定であるか。 -/
  «第五十二条の六十の六_相当する外国の法令の規定に違反した» : Ref «第五十二条の六十の六の刑» → Bool
  /-- その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日（まだであれば none）。 -/
  «第五十二条の六十の六_刑の執行を終わり又は受けることがなくなつた日» : Ref «第五十二条の六十の六の刑» → Option Date
  /-- 第八号: その者の他に営む業務が公益に反すると認められるか（判断を要する事項）。 -/
  «第五十二条の六十の六_他に営む業務が公益に反すると認められる» : Ref «民法».«人» → Bool
  /-- 第九号: その法人の役員（すべてを挙げる。）。 -/
  «第五十二条の六十の六_役員» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- 第九号イ: その者が心身の故障のため電子決済等取扱業に係る職務を適正に執行することができない者として
  内閣府令で定める者に該当するか（委任事項）。 -/
  «第五十二条の六十の六_心身の故障のため職務を適正に執行することができない者として内閣府令で定める者に該当する» :
    Ref «民法».«人» → Bool
  /-- 第九号ロ: その者が破産手続開始の決定を受けて復権を得ない者又は外国の法令上これに相当する者であるか。 -/
  «第五十二条の六十の六_破産手続開始の決定を受けて復権を得ない者又は外国の法令上これに相当する者である» :
    Ref «民法».«人» → Bool
  /-- 第九号ニ: その者が役員であつた（又は現に役員である）法人（すべてを挙げる。）。 -/
  «第五十二条の六十の六_役員であつた法人» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- 第九号ニ: その者が、その法人の受けた処分の日前三十日以内にその法人の役員であつたか。 -/
  «第五十二条の六十の六_処分の日前三十日以内にその法人の役員であつた» :
    («役員であつた者» : Ref «民法».«人») → («法人» : Ref «民法».«人») → Ref «第五十二条の六十の六の処分» → Bool
  /-- 柱書: その者の第五十二条の六十の四第一項の登録申請書若しくはその添付書類のうちに重要な事項について虚偽の
  記載があり、若しくは重要な事実の記載が欠けているか（判断を要する事項）。 -/
  «第五十二条の六十の六_登録申請書等に重要な事項の虚偽記載又は重要な事実の記載の欠落がある» :
    Ref «民法».«人» → Bool
attribute [provision "52_60_6/1/1", term "国内に営業所を有する" en "has a business office in Japan"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_国内に営業所を有する»
attribute [provision "52_60_6/1/2", term "日本における代表者（国内に住所を有するものに限る。）を定め" en "has appointed a representative in Japan (limited to one who has an address in Japan)"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_国内に住所を有する日本における代表者を定めている»
attribute [provision "52_60_6/1/3", term "電子決済等取扱業を適正かつ確実に遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有し" en "has a financial basis conforming to the standards specified by Cabinet Office Order as necessary for the proper and reliable conduct of electronic payment handling services" status "delegated"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_内閣府令で定める基準に適合する財産的基礎を有する»
attribute [provision "52_60_6/1/4", term "電子決済等取扱業を適正かつ確実に遂行する体制の整備が行われて" en "a system for the proper and reliable conduct of electronic payment handling services has been established" status "open"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_適正かつ確実に遂行する体制の整備が行われている»
attribute [provision "52_60_6/1/5", term "他の電子決済等取扱業者が現に用いている商号と同一の商号" en "a trade name identical to that currently used by another electronic payment handling service provider"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_同一の商号を現に用いている»
attribute [provision "52_60_6/1/5", term "他の電子決済等取扱業者と誤認されるおそれのある商号" en "a trade name likely to be mistaken for another electronic payment handling service provider" status "open"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_誤認されるおそれのある商号である»
attribute [provision "52_60_6/1/6", term "次に掲げる処分を受け" en "received any of the following dispositions"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_受けた処分»
attribute [provision "52_60_6/1/6", term "次に掲げる処分" en "the following dispositions (which of them)"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_処分の種類»
attribute [provision "52_60_6/1/6", term "その処分の日" en "the date of the disposition"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_処分の日»
attribute [provision "52_60_6/1/7", term "罰金の刑（これに相当する外国の法令による刑を含む。）に処せられ" en "was sentenced to a fine (including a punishment under foreign laws and regulations equivalent thereto)"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_処せられた刑»
attribute [provision "52_60_6/1/7", term "刑（これに相当する外国の法令による刑を含む。）" en "punishment (including a punishment under foreign laws and regulations equivalent thereto)"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_刑の種類»
attribute [provision "52_60_6/1/7", term "この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、長期信用銀行法、労働金庫法、農林中央金庫法" en "this Act, the Agricultural Cooperatives Act, the Fishery Cooperatives Act, the Act on Financial Businesses by Cooperatives, the Shinkin Bank Act, the Long-Term Credit Bank Act, the Labor Bank Act, the Norinchukin Bank Act (whether the provision violated is theirs)"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_列挙された法律の規定に違反した»
attribute [provision "52_60_6/1/7", term "その他政令で定める法律" en "other Acts specified by Cabinet Order (whether the provision violated is theirs)" status "delegated"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_違反した法律が政令で定める法律に該当する»
attribute [provision "52_60_6/1/7", term "これらに相当する外国の法令" en "equivalent foreign laws and regulations (whether the provision violated is theirs)"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_相当する外国の法令の規定に違反した»
attribute [provision "52_60_6/1/7", term "その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日" en "date on which execution of the sentence was completed or ceased to apply"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_刑の執行を終わり又は受けることがなくなつた日»
attribute [provision "52_60_6/1/8", term "他に営む業務が公益に反すると認められる" en "other business conducted is found to be contrary to the public interest" status "open"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_他に営む業務が公益に反すると認められる»
attribute [provision "52_60_6/1/9", term "役員" context "役員のうちに" en "officers"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_役員»
attribute [provision "52_60_6/1/9/1", term "心身の故障のため電子決済等取扱業に係る職務を適正に執行することができない者として内閣府令で定める者" en "person specified by Cabinet Office Order as unable to properly perform duties of electronic payment handling services due to a mental or physical disorder" status "delegated"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_心身の故障のため職務を適正に執行することができない者として内閣府令で定める者に該当する»
attribute [provision "52_60_6/1/9/2", term "破産手続開始の決定を受けて復権を得ない者又は外国の法令上これに相当する者" en "a person subject to an order commencing bankruptcy proceedings who has not had their rights restored, or an equivalent person under foreign laws and regulations"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_破産手続開始の決定を受けて復権を得ない者又は外国の法令上これに相当する者である»
attribute [provision "52_60_6/1/9/4", term "その法人の役員であつた" en "was an officer of that corporation"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_役員であつた法人»
attribute [provision "52_60_6/1/9/4", term "その処分の日前三十日以内にその法人の役員であつた" en "was an officer of that corporation within thirty days before the date of the disposition"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_処分の日前三十日以内にその法人の役員であつた»
attribute [provision "52_60_6/1", term "第五十二条の六十の四第一項の登録申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けている" en "the written application for registration under Article 52-60-4(1) or its attached documents contain a false statement on a material matter or lack a statement of a material fact" status "open"] «銀行法».«第五十二条の六十の六の登録申請者の事実».«第五十二条の六十の六_登録申請書等に重要な事項の虚偽記載又は重要な事実の記載の欠落がある»

/-- 第五十二条の六十の六: 内閣総理大臣による登録の拒否と通知に関する事実（登録申請者ごと）。 -/
@[provision "52_60_6", situation]
structure «第五十二条の六十の六の拒否の事実» extends «第五十二条の六十の六の登録申請者の事実», «権限の委任の事実» where
  /-- 第一項: 内閣総理大臣がその者の登録を拒否したか。 -/
  «第五十二条の六十の六_登録を拒否した» : Ref «民法».«人» → Bool
  /-- 第二項: 拒否した旨をその者に通知した日（通知していなければ none）。 -/
  «第五十二条の六十の六_拒否の旨を通知した日» : Ref «民法».«人» → Option Date
  /-- 第二項: 通知が遅滞なく行われたか（判断を要する事項）。 -/
  «第五十二条の六十の六_拒否の旨を遅滞なく通知した» : Ref «民法».«人» → Bool
  /-- 第二項: 通知に拒否の理由を示したか。 -/
  «第五十二条の六十の六_拒否の理由を示した» : Ref «民法».«人» → Bool
attribute [provision "52_60_6/1", term "その登録を拒否し" actor "内閣総理大臣" en "refused the registration"] «銀行法».«第五十二条の六十の六の拒否の事実».«第五十二条の六十の六_登録を拒否した»
attribute [provision "52_60_6/2", term "その旨を登録申請者に通知し" actor "内閣総理大臣" en "notified the applicant thereof"] «銀行法».«第五十二条の六十の六の拒否の事実».«第五十二条の六十の六_拒否の旨を通知した日»
attribute [provision "52_60_6/2", term "遅滞なく" actor "内閣総理大臣" en "without delay" status "open"] «銀行法».«第五十二条の六十の六の拒否の事実».«第五十二条の六十の六_拒否の旨を遅滞なく通知した»
attribute [provision "52_60_6/2", term "その理由を示し" actor "内閣総理大臣" en "stated the reasons"] «銀行法».«第五十二条の六十の六の拒否の事実».«第五十二条の六十の六_拒否の理由を示した»

/-! ## 権限 -/

/-- 第一項: 電子決済等取扱業の登録を拒否する権限。 -/
@[provision "52_60_6/1", term "その登録を拒否" en "refuse the registration"]
def «第五十二条の六十の六第一項の登録の拒否の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十の六第一項の登録の拒否"

/-- 第二項: 拒否の旨を登録申請者に通知する権限。 -/
@[provision "52_60_6/2", term "その旨を登録申請者に通知" en "notify the applicant thereof"]
def «第五十二条の六十の六第二項の通知の権限» : Ref «権限» := named% "銀行法第五十二条の六十の六第二項の通知"

/-! ## 用語 -/

/-- 刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない（まだ執行を終わつて
いない場合を含む。）。 -/
@[provision "52_60_6/1/7", term "その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない"
    en "five years have not passed since the date on which execution of the sentence was completed or ceased to apply"]
def «第五十二条の六十の六_刑の執行を終わつた日等から五年を経過しない» («判断の日» : Date)
    (w : «第五十二条の六十の六の登録申請者の事実») (k : Ref «第五十二条の六十の六の刑») : Prop :=
  match w.«第五十二条の六十の六_刑の執行を終わり又は受けることがなくなつた日» k with
  | none => True
  | some d => ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := d, «午前零時から始まる» := false } «判断の日»

instance («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実») (k : Ref «第五十二条の六十の六の刑») :
    Decidable («第五十二条の六十の六_刑の執行を終わつた日等から五年を経過しない» «判断の日» w k) := by
  unfold «第五十二条の六十の六_刑の執行を終わつた日等から五年を経過しない»; split <;> infer_instance

/-! ## 第一号・第二号 -/

/-- 第一号: 外国電子決済等取扱業者（国内に営業所を有する外国会社に限る。）である。 -/
@[provision "52_60_6/1/1", term "外国電子決済等取扱業者（国内に営業所を有する外国会社に限る。）"
    en "foreign electronic payment handling service provider (limited to a foreign company with a business office in Japan)"]
def «第五十二条の六十の六_国内に営業所を有する外国会社である外国電子決済等取扱業者»
    (w : «第五十二条の六十の六の登録申請者の事実») («登録申請者» : Ref «民法».«人») : Prop :=
  «外国電子決済等取扱業者» w.«to電子決済等取扱業の事実» «登録申請者» ∧
  «会社» w.«to人及び法人の事実» «登録申請者» ∧ «民法».«外国法人» (w.«人としての事実» «登録申請者») ∧
  w.«第五十二条の六十の六_国内に営業所を有する» «登録申請者» = true

instance (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六_国内に営業所を有する外国会社である外国電子決済等取扱業者» w p) := by
  unfold «第五十二条の六十の六_国内に営業所を有する外国会社である外国電子決済等取扱業者»; infer_instance

/-- 第一号: 株式会社又は外国電子決済等取扱業者（国内に営業所を有する外国会社に限る。）でないもの。 -/
@[provision "52_60_6/1/1", term "株式会社又は外国電子決済等取扱業者（国内に営業所を有する外国会社に限る。）でないもの"
    en "a person that is neither a stock company nor a foreign electronic payment handling service provider (limited to a foreign company with a business office in Japan)"]
def «第五十二条の六十の六第一項第一号» (w : «第五十二条の六十の六の登録申請者の事実») («登録申請者» : Ref «民法».«人») :
    Prop :=
  ¬ («株式会社» w.«to人及び法人の事実» «登録申請者» ∨
    «第五十二条の六十の六_国内に営業所を有する外国会社である外国電子決済等取扱業者» w «登録申請者»)

instance (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第一号» w p) := by
  unfold «第五十二条の六十の六第一項第一号»; infer_instance

/-- 第二号: 外国電子決済等取扱業者にあつては、日本における代表者（国内に住所を有するものに限る。）を定めていない
法人。 -/
@[provision "52_60_6/1/2", term "外国電子決済等取扱業者にあつては、日本における代表者（国内に住所を有するものに限る。）を定めていない法人"
    en "in the case of a foreign electronic payment handling service provider, a corporation that has not appointed a representative in Japan (limited to one who has an address in Japan)"]
def «第五十二条の六十の六第一項第二号» (w : «第五十二条の六十の六の登録申請者の事実») («登録申請者» : Ref «民法».«人») :
    Prop :=
  «民法».«法人» (w.«人としての事実» «登録申請者») ∧
  «外国電子決済等取扱業者» w.«to電子決済等取扱業の事実» «登録申請者» ∧
  w.«第五十二条の六十の六_国内に住所を有する日本における代表者を定めている» «登録申請者» = false

instance (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第二号» w p) := by
  unfold «第五十二条の六十の六第一項第二号»; infer_instance

/-! ## 第三号〜第五号 -/

/-- 第三号: 電子決済等取扱業を適正かつ確実に遂行するために必要と認められる内閣府令で定める基準に適合する財産的
基礎を有する（委任事項）。 -/
@[provision "52_60_6/1/3", term "電子決済等取扱業を適正かつ確実に遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有し" en "has a financial basis conforming to the standards specified by Cabinet Office Order as necessary for the proper and reliable conduct of electronic payment handling services" status "delegated"]
def «第五十二条の六十の六_内閣府令で定める基準に適合する財産的基礎を有する»
    (w : «第五十二条の六十の六の登録申請者の事実») («登録申請者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の六_内閣府令で定める基準に適合する財産的基礎を有する» «登録申請者» = true

instance (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六_内閣府令で定める基準に適合する財産的基礎を有する» w p) := by
  unfold «第五十二条の六十の六_内閣府令で定める基準に適合する財産的基礎を有する»; infer_instance

/-- 第三号: 内閣府令で定める基準に適合する財産的基礎を有しない法人。 -/
@[provision "52_60_6/1/3", term "電子決済等取扱業を適正かつ確実に遂行するために必要と認められる内閣府令で定める基準に適合する財産的基礎を有しない法人"
    en "a corporation that does not have a financial basis conforming to the standards specified by Cabinet Office Order as necessary for the proper and reliable conduct of electronic payment handling services"]
def «第五十二条の六十の六第一項第三号» (w : «第五十二条の六十の六の登録申請者の事実») («登録申請者» : Ref «民法».«人») :
    Prop :=
  «民法».«法人» (w.«人としての事実» «登録申請者») ∧
  ¬ «第五十二条の六十の六_内閣府令で定める基準に適合する財産的基礎を有する» w «登録申請者»

instance (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第三号» w p) := by
  unfold «第五十二条の六十の六第一項第三号»; infer_instance

/-- 第四号: 電子決済等取扱業を適正かつ確実に遂行する体制の整備が行われている（判断を要する事項）。 -/
@[provision "52_60_6/1/4", term "電子決済等取扱業を適正かつ確実に遂行する体制の整備が行われて"
    en "a system for the proper and reliable conduct of electronic payment handling services has been established" status "open"]
def «第五十二条の六十の六_体制の整備が行われている» (w : «第五十二条の六十の六の登録申請者の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の六_適正かつ確実に遂行する体制の整備が行われている» «登録申請者» = true

instance (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六_体制の整備が行われている» w p) := by
  unfold «第五十二条の六十の六_体制の整備が行われている»; infer_instance

/-- 第四号: 電子決済等取扱業を適正かつ確実に遂行する体制の整備が行われていない法人。 -/
@[provision "52_60_6/1/4", term "電子決済等取扱業を適正かつ確実に遂行する体制の整備が行われていない法人"
    en "a corporation that has not established a system for the proper and reliable conduct of electronic payment handling services"]
def «第五十二条の六十の六第一項第四号» (w : «第五十二条の六十の六の登録申請者の事実») («登録申請者» : Ref «民法».«人») :
    Prop :=
  «民法».«法人» (w.«人としての事実» «登録申請者») ∧ ¬ «第五十二条の六十の六_体制の整備が行われている» w «登録申請者»

instance (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第四号» w p) := by
  unfold «第五十二条の六十の六第一項第四号»; infer_instance

/-- 第五号: その者が、登録申請者以外の電子決済等取扱業者（他の電子決済等取扱業者）である。 -/
@[provision "52_60_6/1/5", term "他の電子決済等取扱業者" context "他の電子決済等取扱業者が現に用いている" en "another electronic payment handling service provider"]
def «第五十二条の六十の六_他の電子決済等取扱業者» (w : «第五十二条の六十の六の登録申請者の事実»)
    («登録申請者» «他の者» : Ref «民法».«人») : Prop :=
  «他の者» ≠ «登録申請者» ∧ «電子決済等取扱業者» w.«to電子決済等取扱業の事実» «他の者»

instance (w : «第五十二条の六十の六の登録申請者の事実») (p q : Ref «民法».«人») :
    Decidable («第五十二条の六十の六_他の電子決済等取扱業者» w p q) := by
  unfold «第五十二条の六十の六_他の電子決済等取扱業者»; infer_instance

/-- 第五号: 他の電子決済等取扱業者と誤認されるおそれのある商号（判断を要する事項）。登録申請者の用いようとする商号が
その者と誤認されるおそれがある。 -/
@[provision "52_60_6/1/5", term "他の電子決済等取扱業者と誤認されるおそれのある商号"
    en "a trade name likely to be mistaken for another electronic payment handling service provider" status "open"]
def «第五十二条の六十の六_誤認されるおそれのある商号» (w : «第五十二条の六十の六の登録申請者の事実»)
    («登録申請者» «他の者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の六_誤認されるおそれのある商号である» «登録申請者» «他の者» = true

instance (w : «第五十二条の六十の六の登録申請者の事実») (p q : Ref «民法».«人») :
    Decidable («第五十二条の六十の六_誤認されるおそれのある商号» w p q) := by
  unfold «第五十二条の六十の六_誤認されるおそれのある商号»; infer_instance

/-- 第五号: 他の電子決済等取扱業者が現に用いている商号と同一の商号又は他の電子決済等取扱業者と誤認されるおそれの
ある商号を用いようとする法人。他の電子決済等取扱業者は状況の人の中から探す。 -/
@[provision "52_60_6/1/5", term "他の電子決済等取扱業者が現に用いている商号と同一の商号又は他の電子決済等取扱業者と誤認されるおそれのある商号を用いようとする法人"
    en "a corporation intending to use a trade name identical to that currently used by another electronic payment handling service provider or likely to be mistaken for another electronic payment handling service provider"]
def «第五十二条の六十の六第一項第五号» (w : «第五十二条の六十の六の登録申請者の事実») («登録申請者» : Ref «民法».«人») :
    Prop :=
  «民法».«法人» (w.«人としての事実» «登録申請者») ∧
  ∃ q ∈ w.«この状況の人», «第五十二条の六十の六_他の電子決済等取扱業者» w «登録申請者» q ∧
    (w.«第五十二条の六十の六_同一の商号を現に用いている» «登録申請者» q = true ∨
      «第五十二条の六十の六_誤認されるおそれのある商号» w «登録申請者» q)

instance (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第五号» w p) := by
  unfold «第五十二条の六十の六第一項第五号»; infer_instance

/-! ## 第六号・第七号 -/

/-- 第九号ホ: 処分が第六号イからチまで又はヲに掲げる処分である（リからルまでの登録の取消しを除く。）。 -/
@[provision "52_60_6/1/9/5", term "第六号イからチまで又はヲに掲げる処分"
    en "a disposition listed in item (vi)(a) through (h) or (l)"]
def «第五十二条の六十の六_第六号イからチまで又はヲに掲げる処分» (w : «第五十二条の六十の六の登録申請者の事実»)
    (s : Ref «第五十二条の六十の六の処分») : Prop :=
  w.«第五十二条の六十の六_処分の種類» s ∉
    [.«リ_電子決済等取扱業の登録の取消し», .«ヌ_協同組合金融事業法の登録の取消し», .«ル_信用金庫法の登録の取消し»]

instance (w : «第五十二条の六十の六の登録申請者の事実») (s : Ref «第五十二条の六十の六の処分») :
    Decidable («第五十二条の六十の六_第六号イからチまで又はヲに掲げる処分» w s) := by
  unfold «第五十二条の六十の六_第六号イからチまで又はヲに掲げる処分»; infer_instance

/-- 第六号: 次に掲げる処分を受け、その処分の日から五年を経過しない法人。 -/
@[provision "52_60_6/1/6", term "次に掲げる処分を受け、その処分の日から五年を経過しない法人"
    en "a corporation that received any of the following dispositions and for which five years have not passed since the date of the disposition"]
def «第五十二条の六十の六第一項第六号» («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «登録申請者») ∧
  ∃ s ∈ w.«第五十二条の六十の六_受けた処分» «登録申請者»,
    ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := w.«第五十二条の六十の六_処分の日» s, «午前零時から始まる» := false } «判断の日»

instance («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第六号» «判断の日» w p) := by
  unfold «第五十二条の六十の六第一項第六号»; infer_instance

/-- 第七号・第九号ヘ: その他政令で定める法律（委任事項。政令が符号化されるまでは入力とする。）。 -/
@[provision "52_60_6/1/7", term "その他政令で定める法律"
    en "other Acts specified by Cabinet Order (refusal of registration, electronic payment handling service)"
    status "delegated"]
def «第五十二条の六十の六_その他政令で定める法律» (w : «第五十二条の六十の六の登録申請者の事実»)
    (k : Ref «第五十二条の六十の六の刑») : Prop :=
  w.«第五十二条の六十の六_違反した法律が政令で定める法律に該当する» k = true

instance (w : «第五十二条の六十の六の登録申請者の事実») (k : Ref «第五十二条の六十の六の刑») :
    Decidable («第五十二条の六十の六_その他政令で定める法律» w k) := by
  unfold «第五十二条の六十の六_その他政令で定める法律»; infer_instance

/-- 第七号・第九号ヘ: その刑が、この法律、…農林中央金庫法その他政令で定める法律又はこれらに相当する外国の法令の
規定に違反したことによる。 -/
@[provision "52_60_6/1/7", term "この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、長期信用銀行法、労働金庫法、農林中央金庫法その他政令で定める法律又はこれらに相当する外国の法令の規定に違反し"
    en "violated provisions of this Act, the listed Acts, other Acts specified by Cabinet Order, or equivalent foreign laws and regulations"]
def «第五十二条の六十の六_所定の法令の規定に違反し» (w : «第五十二条の六十の六の登録申請者の事実»)
    (k : Ref «第五十二条の六十の六の刑») : Prop :=
  w.«第五十二条の六十の六_列挙された法律の規定に違反した» k = true ∨
  «第五十二条の六十の六_その他政令で定める法律» w k ∨
  w.«第五十二条の六十の六_相当する外国の法令の規定に違反した» k = true

instance (w : «第五十二条の六十の六の登録申請者の事実») (k : Ref «第五十二条の六十の六の刑») :
    Decidable («第五十二条の六十の六_所定の法令の規定に違反し» w k) := by
  unfold «第五十二条の六十の六_所定の法令の規定に違反し»; infer_instance

/-- 第七号・第九号ヘ: この法律、農業協同組合法、…農林中央金庫法その他政令で定める法律又はこれらに相当する外国の
法令の規定に違反し、罰金の刑（これに相当する外国の法令による刑を含む。）に処せられたもの。 -/
@[provision "52_60_6/1/7", term "この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、長期信用銀行法、労働金庫法、農林中央金庫法その他政令で定める法律又はこれらに相当する外国の法令の規定に違反し、罰金の刑（これに相当する外国の法令による刑を含む。）に処せられ"
    en "was sentenced to a fine (including an equivalent foreign punishment) for violating provisions of this Act, the listed Acts, other Acts specified by Cabinet Order, or equivalent foreign laws and regulations"]
def «第五十二条の六十の六_所定の法令の規定に違反し罰金の刑に処せられた» (w : «第五十二条の六十の六の登録申請者の事実»)
    (k : Ref «第五十二条の六十の六の刑») : Prop :=
  w.«第五十二条の六十の六_刑の種類» k = .«罰金の刑» ∧
  «第五十二条の六十の六_所定の法令の規定に違反し» w k

instance (w : «第五十二条の六十の六の登録申請者の事実») (k : Ref «第五十二条の六十の六の刑») :
    Decidable («第五十二条の六十の六_所定の法令の規定に違反し罰金の刑に処せられた» w k) := by
  unfold «第五十二条の六十の六_所定の法令の規定に違反し罰金の刑に処せられた»; infer_instance

/-- 第七号: 所定の法令の規定に違反し、罰金の刑に処せられ、その刑の執行を終わり、又はその刑の執行を受けることが
なくなつた日から五年を経過しない法人。 -/
@[provision "52_60_6/1/7", term "この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、長期信用銀行法、労働金庫法、農林中央金庫法その他政令で定める法律又はこれらに相当する外国の法令の規定に違反し、罰金の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない法人"
    en "a corporation sentenced to a fine for violating the listed laws, for which five years have not passed since execution of the sentence was completed or ceased to apply"]
def «第五十二条の六十の六第一項第七号» («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «登録申請者») ∧
  ∃ k ∈ w.«第五十二条の六十の六_処せられた刑» «登録申請者»,
    «第五十二条の六十の六_所定の法令の規定に違反し罰金の刑に処せられた» w k ∧
    «第五十二条の六十の六_刑の執行を終わつた日等から五年を経過しない» «判断の日» w k

instance («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第七号» «判断の日» w p) := by
  unfold «第五十二条の六十の六第一項第七号»; infer_instance

/-! ## 第八号 -/

/-- 第八号: 他に営む業務が公益に反すると認められる（判断を要する事項）。 -/
@[provision "52_60_6/1/8", term "他に営む業務が公益に反すると認められる"
    en "other business conducted is found to be contrary to the public interest" status "open"]
def «第五十二条の六十の六_他に営む業務が公益に反する» (w : «第五十二条の六十の六の登録申請者の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の六_他に営む業務が公益に反すると認められる» «登録申請者» = true

instance (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六_他に営む業務が公益に反する» w p) := by
  unfold «第五十二条の六十の六_他に営む業務が公益に反する»; infer_instance

/-- 第八号: 他に営む業務が公益に反すると認められる法人。 -/
@[provision "52_60_6/1/8", term "他に営む業務が公益に反すると認められる法人"
    en "a corporation whose other business is found to be contrary to the public interest"]
def «第五十二条の六十の六第一項第八号» (w : «第五十二条の六十の六の登録申請者の事実») («登録申請者» : Ref «民法».«人») :
    Prop :=
  «民法».«法人» (w.«人としての事実» «登録申請者») ∧ «第五十二条の六十の六_他に営む業務が公益に反する» w «登録申請者»

instance (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第八号» w p) := by
  unfold «第五十二条の六十の六第一項第八号»; infer_instance

/-! ## 第九号 役員 -/

/-- 第九号イ: 心身の故障のため電子決済等取扱業に係る職務を適正に執行することができない者として内閣府令で定める者
（委任事項）。 -/
@[provision "52_60_6/1/9/1",
  term "心身の故障のため電子決済等取扱業に係る職務を適正に執行することができない者として内閣府令で定める者"
    en "person specified by Cabinet Office Order as unable to properly perform duties of electronic payment handling services due to a mental or physical disorder"
    status "delegated"]
def «第五十二条の六十の六第一項第九号イ» (w : «第五十二条の六十の六の登録申請者の事実») («役員» : Ref «民法».«人») :
    Prop :=
  w.«第五十二条の六十の六_心身の故障のため職務を適正に執行することができない者として内閣府令で定める者に該当する»
    «役員» = true

instance (w : «第五十二条の六十の六の登録申請者の事実») (r : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第九号イ» w r) := by
  unfold «第五十二条の六十の六第一項第九号イ»; infer_instance

/-- 第九号ロ: 破産手続開始の決定を受けて復権を得ない者又は外国の法令上これに相当する者。 -/
@[provision "52_60_6/1/9/2", term "破産手続開始の決定を受けて復権を得ない者又は外国の法令上これに相当する者"
    en "a person subject to an order commencing bankruptcy proceedings who has not had their rights restored, or an equivalent person under foreign laws and regulations"]
def «第五十二条の六十の六第一項第九号ロ» (w : «第五十二条の六十の六の登録申請者の事実») («役員» : Ref «民法».«人») :
    Prop :=
  w.«第五十二条の六十の六_破産手続開始の決定を受けて復権を得ない者又は外国の法令上これに相当する者である» «役員» =
    true

instance (w : «第五十二条の六十の六の登録申請者の事実») (r : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第九号ロ» w r) := by
  unfold «第五十二条の六十の六第一項第九号ロ»; infer_instance

/-- 第九号ハ: 拘禁刑以上の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を終わり、又は
その刑の執行を受けることがなくなつた日から五年を経過しない者。 -/
@[provision "52_60_6/1/9/3", term "拘禁刑以上の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない者"
    en "a person sentenced to imprisonment or a heavier punishment (including an equivalent foreign punishment), for whom five years have not passed since execution of the sentence was completed or ceased to apply"]
def «第五十二条の六十の六第一項第九号ハ» («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実»)
    («役員» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«第五十二条の六十の六_処せられた刑» «役員»,
    w.«第五十二条の六十の六_刑の種類» k = .«拘禁刑以上の刑» ∧
    «第五十二条の六十の六_刑の執行を終わつた日等から五年を経過しない» «判断の日» w k

instance («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実») (r : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第九号ハ» «判断の日» w r) := by
  unfold «第五十二条の六十の六第一項第九号ハ»; infer_instance

/-- 第九号ニ: 法人が第六号イからヲまでに掲げる処分を受けた場合において、その処分の日前三十日以内にその法人の役員
であつた者で、その処分の日から五年を経過しない者。 -/
@[provision "52_60_6/1/9/4", term "法人が第六号イからヲまでに掲げる処分を受けた場合において、その処分の日前三十日以内にその法人の役員であつた者で、その処分の日から五年を経過しない者"
    en "where a corporation received a disposition listed in item (vi)(a) through (l), a person who was an officer of that corporation within thirty days before the date of the disposition and for whom five years have not passed since that date"]
def «第五十二条の六十の六第一項第九号ニ» («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実»)
    («役員» : Ref «民法».«人») : Prop :=
  ∃ c ∈ w.«第五十二条の六十の六_役員であつた法人» «役員»,
    «民法».«法人» (w.«人としての事実» c) ∧
    ∃ s ∈ w.«第五十二条の六十の六_受けた処分» c,
      w.«第五十二条の六十の六_処分の日前三十日以内にその法人の役員であつた» «役員» c s = true ∧
      ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := w.«第五十二条の六十の六_処分の日» s, «午前零時から始まる» := false } «判断の日»

instance («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実») (r : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第九号ニ» «判断の日» w r) := by
  unfold «第五十二条の六十の六第一項第九号ニ»; infer_instance

/-- 第九号ホ: 第六号イからチまで又はヲに掲げる処分を受けた場合において、その処分の日から五年を経過しない者。 -/
@[provision "52_60_6/1/9/5", term "第六号イからチまで又はヲに掲げる処分を受けた場合において、その処分の日から五年を経過しない者"
    en "a person who received a disposition listed in item (vi)(a) through (h) or (l), for whom five years have not passed since the date of the disposition"]
def «第五十二条の六十の六第一項第九号ホ» («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実»)
    («役員» : Ref «民法».«人») : Prop :=
  ∃ s ∈ w.«第五十二条の六十の六_受けた処分» «役員»,
    «第五十二条の六十の六_第六号イからチまで又はヲに掲げる処分» w s ∧
    ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := w.«第五十二条の六十の六_処分の日» s, «午前零時から始まる» := false } «判断の日»

instance («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実») (r : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第九号ホ» «判断の日» w r) := by
  unfold «第五十二条の六十の六第一項第九号ホ»; infer_instance

/-- 第九号ヘ: 所定の法令の規定に違反し、罰金の刑に処せられ、その刑の執行を終わり、又はその刑の執行を受けることが
なくなつた日から五年を経過しない者。 -/
@[provision "52_60_6/1/9/6", term "この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、長期信用銀行法、労働金庫法、農林中央金庫法その他政令で定める法律又はこれらに相当する外国の法令の規定に違反し、罰金の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない者"
    en "a person sentenced to a fine for violating the listed laws, for whom five years have not passed since execution of the sentence was completed or ceased to apply"]
def «第五十二条の六十の六第一項第九号ヘ» («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実»)
    («役員» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«第五十二条の六十の六_処せられた刑» «役員»,
    «第五十二条の六十の六_所定の法令の規定に違反し罰金の刑に処せられた» w k ∧
    «第五十二条の六十の六_刑の執行を終わつた日等から五年を経過しない» «判断の日» w k

instance («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実») (r : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第九号ヘ» «判断の日» w r) := by
  unfold «第五十二条の六十の六第一項第九号ヘ»; infer_instance

/-- 第九号: 役員がイからヘまでのいずれかに該当する。 -/
@[provision "52_60_6/1/9", term "次のいずれかに該当する" en "falls under any of the following"]
def «第五十二条の六十の六_役員がイからヘまでのいずれかに該当する» («判断の日» : Date)
    (w : «第五十二条の六十の六の登録申請者の事実») («役員» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の六第一項第九号イ» w «役員» ∨ «第五十二条の六十の六第一項第九号ロ» w «役員» ∨
  «第五十二条の六十の六第一項第九号ハ» «判断の日» w «役員» ∨ «第五十二条の六十の六第一項第九号ニ» «判断の日» w «役員» ∨
  «第五十二条の六十の六第一項第九号ホ» «判断の日» w «役員» ∨ «第五十二条の六十の六第一項第九号ヘ» «判断の日» w «役員»

instance («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実») (r : Ref «民法».«人») :
    Decidable («第五十二条の六十の六_役員がイからヘまでのいずれかに該当する» «判断の日» w r) := by
  unfold «第五十二条の六十の六_役員がイからヘまでのいずれかに該当する»; infer_instance

/-- 第九号: 役員のうちに次のいずれかに該当する者のある法人。 -/
@[provision "52_60_6/1/9", term "役員のうちに次のいずれかに該当する者のある法人"
    en "a corporation with an officer who falls under any of the following"]
def «第五十二条の六十の六第一項第九号» («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  «民法».«法人» (w.«人としての事実» «登録申請者») ∧
  ∃ r ∈ w.«第五十二条の六十の六_役員» «登録申請者»,
    «第五十二条の六十の六_役員がイからヘまでのいずれかに該当する» «判断の日» w r

instance («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項第九号» «判断の日» w p) := by
  unfold «第五十二条の六十の六第一項第九号»; infer_instance

/-! ## 第一項 柱書 -/

/-- 第一項: 登録申請者が次の各号のいずれかに該当する。 -/
@[provision "52_60_6/1", term "次の各号のいずれかに該当する" en "falls under any of the following items"]
def «第五十二条の六十の六第一項各号のいずれかに該当する» («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の六第一項第一号» w «登録申請者» ∨ «第五十二条の六十の六第一項第二号» w «登録申請者» ∨
  «第五十二条の六十の六第一項第三号» w «登録申請者» ∨ «第五十二条の六十の六第一項第四号» w «登録申請者» ∨
  «第五十二条の六十の六第一項第五号» w «登録申請者» ∨ «第五十二条の六十の六第一項第六号» «判断の日» w «登録申請者» ∨
  «第五十二条の六十の六第一項第七号» «判断の日» w «登録申請者» ∨ «第五十二条の六十の六第一項第八号» w «登録申請者» ∨
  «第五十二条の六十の六第一項第九号» «判断の日» w «登録申請者»

instance («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項各号のいずれかに該当する» «判断の日» w p) := by
  unfold «第五十二条の六十の六第一項各号のいずれかに該当する»; infer_instance

/-- 第一項: 第五十二条の六十の四第一項の登録申請書若しくはその添付書類のうちに重要な事項について虚偽の記載が
あり、若しくは重要な事実の記載が欠けている（判断を要する事項）。 -/
@[provision "52_60_6/1", term "第五十二条の六十の四第一項の登録申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けている" en "the written application for registration under Article 52-60-4(1) or its attached documents contain a false statement on a material matter or lack a statement of a material fact" status "open"]
def «第五十二条の六十の六_登録申請書等の重要な虚偽記載等» (w : «第五十二条の六十の六の登録申請者の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の六_登録申請書等に重要な事項の虚偽記載又は重要な事実の記載の欠落がある» «登録申請者» = true

instance (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六_登録申請書等の重要な虚偽記載等» w p) := by
  unfold «第五十二条の六十の六_登録申請書等の重要な虚偽記載等»; infer_instance

/-- 第一項: 登録の拒否の事由（各号のいずれかに該当するとき、又は登録申請書等に重要な虚偽記載等があるとき）。 -/
@[provision "52_60_6/1", term "登録申請者が次の各号のいずれかに該当するとき、又は第五十二条の六十の四第一項の登録申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けているとき" en "when the applicant for registration falls under any of the following items, or the written application for registration under Article 52-60-4(1) or its attached documents contain a false statement on a material matter or lack a statement of a material fact"]
def «第五十二条の六十の六第一項の登録拒否事由» («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の六第一項各号のいずれかに該当する» «判断の日» w «登録申請者» ∨
  «第五十二条の六十の六_登録申請書等の重要な虚偽記載等» w «登録申請者»

instance («判断の日» : Date) (w : «第五十二条の六十の六の登録申請者の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項の登録拒否事由» «判断の日» w p) := by
  unfold «第五十二条の六十の六第一項の登録拒否事由»; infer_instance

/-- 第一項: 内閣総理大臣は、拒否の事由があるときは、その登録を拒否しなければならない。期限の定めはなく、特定の者に
対して負う義務ではない。義務を負うのは、第五十九条によりこの権限を行う行政機関である。 -/
@[provision "52_60_6/1", term "内閣総理大臣は、登録申請者が次の各号のいずれかに該当するとき、又は第五十二条の六十の四第一項の登録申請書若しくはその添付書類のうちに重要な事項について虚偽の記載があり、若しくは重要な事実の記載が欠けているときは、その登録を拒否しなければならない"
    en "the Prime Minister shall refuse the registration when the applicant falls under any of the following items or the written application or its attached documents contain a false statement on a material matter or lack a statement of a material fact"]
def «第五十二条の六十の六第一項の登録を拒否する義務» («判断の日» : Date) (w : «第五十二条の六十の六の拒否の事実»)
    («登録申請者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の六十の六第一項の登録拒否事由» «判断の日» w.«to第五十二条の六十の六の登録申請者の事実» «登録申請者» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の六十の六第一項の登録の拒否の権限» «登録申請者»)
           owedTo := .none, deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 拒否の義務が生じていれば、登録を拒否した。 -/
@[provision "52_60_6/1"]
def «第五十二条の六十の六第一項の義務を満たす» («判断の日» : Date) (w : «第五十二条の六十の六の拒否の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第五十二条の六十の六第一項の登録を拒否する義務» «判断の日» w «登録申請者»).toList,
    w.«第五十二条の六十の六_登録を拒否した» «登録申請者» = true

instance («判断の日» : Date) (w : «第五十二条の六十の六の拒否の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第一項の義務を満たす» «判断の日» w p) := by
  unfold «第五十二条の六十の六第一項の義務を満たす»; infer_instance

/-! ## 第二項 通知 -/

/-- 第二項: 内閣総理大臣は、前項の規定により登録を拒否したときは、遅滞なく、その理由を示して、その旨を登録申請者に
通知しなければならない（登録申請者に対して負う。）。 -/
@[provision "52_60_6/2", term "内閣総理大臣は、前項の規定により登録を拒否したときは、遅滞なく、その理由を示して、その旨を登録申請者に通知しなければならない"
    en "when the Prime Minister has refused registration under the preceding paragraph, the Prime Minister shall notify the applicant to that effect without delay, stating the reasons"]
def «第五十二条の六十の六第二項の通知義務» («判断の日» : Date) (w : «第五十二条の六十の六の拒否の事実»)
    («登録申請者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十二条の六十の六第一項の登録拒否事由» «判断の日» w.«to第五十二条の六十の六の登録申請者の事実» «登録申請者» ∧
      w.«第五十二条の六十の六_登録を拒否した» «登録申請者» = true then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実»
             «第五十二条の六十の六第二項の通知の権限» «登録申請者»)
           owedTo := .person «登録申請者», deadline := .withoutDelay }
  else none

/-- 第二項の義務を満たす: 義務が生じていれば、理由を示して、遅滞なく、拒否の旨を通知した。 -/
@[provision "52_60_6/2"]
def «第五十二条の六十の六第二項の義務を満たす» («判断の日» : Date) (w : «第五十二条の六十の六の拒否の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  ∀ d ∈ («第五十二条の六十の六第二項の通知義務» «判断の日» w «登録申請者»).toList,
    w.«第五十二条の六十の六_拒否の理由を示した» «登録申請者» = true ∧
    ∃ f ∈ (w.«第五十二条の六十の六_拒否の旨を通知した日» «登録申請者»).toList,
      d.deadline.metBy f (w.«第五十二条の六十の六_拒否の旨を遅滞なく通知した» «登録申請者») = true

instance («判断の日» : Date) (w : «第五十二条の六十の六の拒否の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の六第二項の義務を満たす» «判断の日» w p) := by
  unfold «第五十二条の六十の六第二項の義務を満たす»; infer_instance

end «銀行法»
