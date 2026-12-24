import Horei
import Law.L129AC0000000089.Art141
import Law.L129AC0000000089.Persons
import Law.L140AC0000000045.Sentences
import Law.L416AC0000000075.Bankruptcy
import Law.L323AC0000000120.Organs
import Law.L411AC0000000093.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59
import Law.L357CO0000000040.Art16_14

/-! # 銀行法 第五十二条の六十二（紛争解決等業務を行う者の指定）

第一項（指定の要件、第一号〜第八号）、第二項（申請者による銀行業関係業者からの意見聴取等の
義務）、第三項（内閣総理大臣の法務大臣への事前協議の義務）、第四項（種別ごとの指定と第八号の
割合の種別ごとの算定）、第五項（指定の官報告示の義務）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 申請者、その役員、銀行業関係業者は人（`Ref «民法».«人»`）である。指定の申請は実体
  （`«第五十二条の六十二第一項の指定の申請»`）であり、申請をした者、申請の日、申請に係る紛争解決等業務の種別
  （第四項）、意見聴取の日、指定の手続（指定の日、法務大臣への協議、官報の告示）はその申請の事実とする。
  「指定申請者」はその申請をした者である（`«指定申請者»`。参照符号化は申請者の記録 `«指定申請者»` に役員・
  意見聴取の結果・刑の記録の一覧を持ち、「申請の日」がないことで申請をしていないことを表していた。）。
* 状況 `«第五十二条の六十二の事実»` は第二条の `«紛争解決等業務の事実»`（銀行・電子決済等取扱業者・人の事実）、
  刑法の `«刑の事実»`、破産法の `«破産の事実»`、第五十九条の `«権限の委任の事実»` を拡張する。
* 第一号の「法人（人格のない社団又は財団で代表者又は管理人の定めのあるものを含み、外国の法令に準拠して
  設立された法人その他の外国の団体を除く。）」は、人の種別（`«民法».«法人»`・`«外国法人»`・
  `«法人でない社団又は財団»`。民法のプレースホルダーの法人でない社団又は財団は代表者又は管理人の定めのある
  ものである。）による。法人でない社団又は財団が外国の団体であるかは共通の事実がないので、本条の状況にその人の
  事実（`«第五十二条の六十二_外国の団体である»`）として置き、その場合に限つて問う（参照符号化は申請者の
  `«申請者の法的地位»` の列挙で問うていた。）。
* 第二号・第四号ニの指定（又はこれに類する行政処分）の取消しは実体（`«第五十二条の六十二の指定の取消し»`）で
  あり、取消しの根拠、取り消された他の法律の規定による指定が政令で定めるものであるか、取消しの日は
  その取消しの事実、受けたことは人の事実である。第五十二条の八十四は本条を import するので同条の処分を呼べず、
  取消しの根拠を入力とする（PLACEHOLDER。同条の移行ではこの実体を用いること。）。「政令で定める」指定であるか（施行令
  第十六条の十四各号に掲げる指定のいずれかであるか）はその取消しの事実（委任事項）とする（「次に掲げる」閉じた列挙の
  外を表す `none` は置かない。）。
* 第三号・第四号ハ・ホの刑は刑法のプレースホルダーの共通の事実（`«処せられた刑»`、`«刑の種類»`、
  `«違反した規定»`、`«規定の属する法令»`、`«刑の執行を終わり又は執行を受けることがなくなつた日»`）による。
  「この法律若しくは弁護士法」は違反した規定の属する法令がこの法律（`named% "銀行法"`）又は弁護士法
  （`named% "弁護士法"`）であること、「これらに相当する外国の法令」は外国の法令による刑で、違反した規定の属する
  法令がこれらに相当する外国の法令であること（法令についての事実）とする。外国の法令による刑の種類は相当する
  刑の種類による。刑の執行を終わつていない者（その日が none）は五年を経過しない者に当たるものとする（割賦販売法
  第十五条と同じ読み方）。参照符号化の `«罰金の根拠法令»`・`«罰金の刑»` の記録と、第五十二条の六十一の五の
  `«自然人»` の記録はなくなつた。
* 第四号ロは破産法のプレースホルダーの `«破産手続開始の決定を受けて復権を得ない者又は外国の法令上これと同様に
  取り扱われている者»`（判断の日において）による。第四号イは委任事項であり、その者の事実とする。
* 第四号の役員は、状況の人（`«この状況の人»`）のうち、申請者において役員の地位（銀行法はこの条の「役員」を定義
  しないので、業務を執行する社員、取締役、執行役、会計参与、監査役、理事、監事、法人でない社団又は財団の代表者
  又は管理人。第五十二条の六十四と同じ。）に就いている者である（`«第五十二条の六十二_役員である»`）。
* 第四号ニの「その取消しの日前一月以内にその法人の役員（外国の法令上これと同様に取り扱われている者を含む。）
  であつた者」は、取消しを受けた法人を状況の人から探し、その者がその法人において役員の地位（外国の法令上これと
  同様に取り扱われている者として `«これらに準ずる者»` を加える。）に現に就いているか、その地位を退いた日
  （共通の事実 `«地位を退いた日»`）の一月後の日が取消しの日以後であることとする（現に就いている者は取消しの日前
  一月以内にも就いていたものとする。参照符号化は役員ごとの真偽の入力であつた。）。
* 第五号〜第七号は申請者の事実（第五号・第六号・第七号の「十分である」は判断を要する事項）とする。
* 第八号・第二項の意見聴取の結果（説明したか、意見を聴取したか、異議を述べたか、異議に合理的な理由が付されて
  いるか、異議が除外される事項以外の業務規程等の内容に係るか）は申請と銀行業関係業者の間の事実とする（参照符号化は銀行業関係
  業者の番号を持つ `«意見聴取の結果»` の一覧であつた。）。銀行業関係業者は状況の人から探す。第四項の種別ごとの
  算定では、銀行業務の種別については銀行、電子決済等取扱業務の種別については電子決済等取扱業者を数える。
  「政令で定める割合」は誰についての事実でもないので規則の引数とし、委任事項の定義
  `«政令で定める割合»` が読む。総数が零のときの割合は零とする。
* 第二項の義務は申請をした者が負い、特定の者に対して負うものではない（あらかじめ: `.inAdvanceOf` 申請の日）。
  第三項の協議の義務と第五項の告示の義務は、第一項の指定の権限（`«第五十二条の六十二第一項の指定の権限»`）・
  第五項の告示の権限（`«第五十二条の六十二第五項の告示の権限»`）を第五十九条により行う行政機関が負う。協議は
  法務大臣（`«法務省設置法».«法務大臣»`）に対して負い、告示は特定の者に対して負うものではない（参照符号化は
  期限のみを返していた。）。

残るプレースホルダー:
* 第五十二条の八十四第一項の規定による指定の取消し（上記）。
* 第五十二条の六十七第二項各号・第三項・第四項各号・第五項第一号の事項（第八号で異議の対象から除かれる業務規程
  の内容）。同条の符号化は異議の対象の事項を分類する定義を持たない。
「政令で定める割合」（第八号）は銀行法施行令第十六条の十五が本条を import するため（循環）`status "delegated"` の
引数のままとし、「内閣府令で定める者」（第四号イ）及び「内閣府令で定めるところにより」（第二項）も同様に施行規則が
本条を import するため入力とする。 -/

-- lint: allow reference 52_62/1/8 第八号括弧書は異議が第五十二条の六十七第二項各号・第三項・第四項各号・第五項第一号の事項「のみに係る」かを問う。同条の定義は業務規程・契約の内容と基準の判定であり、異議の対象の事項を分類する定義を持たないので、異議の対象は入力（«業務規程の内容についての異議»。それらの事項のみに係る異議は当たらない。）とする。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 実体・事実 -/

/-- 第一項: 第一項の規定による指定の一の申請（紛争解決等業務の種別ごと。第四項）。 -/
@[provision "52_62/1", term "申請"
    en "application (for the designation)", entity]
structure «第五十二条の六十二第一項の指定の申請» where
  deriving Repr, DecidableEq

/-- 第一項第二号・第四号ニ: 一の指定（又はこれに類する行政処分）の取消し。 -/
@[provision "52_62/1/2", term "取消し" context "その取消しの日から五年を経過しない者でない" en "revocation (of a designation)", entity]
structure «第五十二条の六十二の指定の取消し» where
  deriving Repr, DecidableEq

/-- 第一項第二号・第四号ニ: 取り消された指定又は行政処分の根拠。 -/
@[provision "52_62/1/2", term "規定" context "第五十二条の八十四第一項の規定により" en "provision (under which the revocation was made)"]
inductive «取消しの根拠» where
  /-- 第五十二条の八十四第一項の規定によるこの項の規定による指定の取消し。 -/
  | «第五十二条の八十四第一項による指定の取消し»
  /-- この法律に相当する外国の法令の規定により当該外国において受けている当該指定に類する
  行政処分の取消し（第四号ニ）。 -/
  | «外国の法令による類する行政処分の取消し»
  /-- 他の法律の規定による指定の取消し。 -/
  | «他の法律の規定による指定の取消し»
  /-- 当該他の法律に相当する外国の法令の規定により当該外国において受けている指定に類する
  行政処分の取消し（第四号ニ）。 -/
  | «他の法律に相当する外国の法令による類する行政処分の取消し»
  deriving Repr, DecidableEq
attribute [provision "52_62/1/4/4", term "第五十二条の八十四第一項の規定" en "Article 52-84(1)"] «銀行法».«取消しの根拠».«第五十二条の八十四第一項による指定の取消し»
attribute [provision "52_62/1/4/4", term "この法律に相当する外国の法令の規定" en "provisions of foreign laws equivalent to this Act"] «銀行法».«取消しの根拠».«外国の法令による類する行政処分の取消し»
attribute [provision "52_62/1/4/4", term "他の法律の規定" en "provisions of another law"] «銀行法».«取消しの根拠».«他の法律の規定による指定の取消し»
attribute [provision "52_62/1/4/4", term "当該他の法律に相当する外国の法令の規定" en "provisions of foreign laws equivalent to that other law"] «銀行法».«取消しの根拠».«他の法律に相当する外国の法令による類する行政処分の取消し»

/-- 第五十二条の六十二の判断に必要な、申請、申請者とその役員、取消し、刑、銀行業関係業者の意見聴取、
指定の手続に関する事実。 -/
@[provision "52_62", situation]
structure «第五十二条の六十二の事実» extends «紛争解決等業務の事実», «刑法».«刑の事実», «破産法».«破産の事実»,
    «権限の委任の事実» where
  /-- 第一項: その申請をした者。 -/
  «指定の申請をした者» : Ref «第五十二条の六十二第一項の指定の申請» → Ref «民法».«人»
  /-- 第一項・第二項: その申請の日。 -/
  «指定の申請の日» : Ref «第五十二条の六十二第一項の指定の申請» → Date
  /-- 第四項: その申請に係る紛争解決等業務の種別。 -/
  «申請に係る種別» : Ref «第五十二条の六十二第一項の指定の申請» → «紛争解決等業務の種別»
  /-- 第一号: その者（法人でない社団又は財団）が外国の団体であるか（法人でない社団又は財団である場合に
  限つて問う。）。 -/
  «第五十二条の六十二_外国の団体である» : Ref «民法».«人» → Bool
  /-- 第二号・第四号ニ: その者が受けた指定又はこれに類する行政処分の取消し（すべてを挙げる。）。 -/
  «受けた指定の取消し» : Ref «民法».«人» → List (Ref «第五十二条の六十二の指定の取消し»)
  /-- 第二号・第四号ニ: その取消しの根拠。 -/
  «指定の取消しの根拠» : Ref «第五十二条の六十二の指定の取消し» → «取消しの根拠»
  /-- 第二号・第四号ニ: 他の法律の規定による指定（又はその外国の法令による類する行政処分）の取消しである
  場合に、その指定（外国の行政処分ではそれが類する他の法律の規定による指定）が政令で定めるもの（銀行法施行令
  第十六条の十四各号に掲げる指定）であるか（委任事項）。 -/
  «取り消された他の法律の規定による指定が政令で定めるものである» :
    Ref «第五十二条の六十二の指定の取消し» → Bool
  /-- 第二号・第四号ニ: その取消しの日。 -/
  «指定の取消しの日» : Ref «第五十二条の六十二の指定の取消し» → Date
  /-- 第三号・第四号ホ: その法令がこの法律又は弁護士法に相当する外国の法令であるか。 -/
  «この法律又は弁護士法に相当する外国の法令である» : Ref «刑法».«法令» → Bool
  /-- 第四号イ: その者が心身の故障のため紛争解決等業務に係る職務を適正に執行することができない者として
  内閣府令で定める者に該当するか（委任事項）。 -/
  «紛争解決等業務に係る職務を適正に執行できない者として内閣府令で定める者に該当する» : Ref «民法».«人» → Bool
  /-- 第五号: その者が紛争解決等業務を的確に実施するに足りる経理的及び技術的な基礎を有するか
  （判断を要する事項）。 -/
  «経理的及び技術的な基礎を有する» : Ref «民法».«人» → Bool
  /-- 第六号: その者の役員又は職員の構成が紛争解決等業務の公正な実施に支障を及ぼすおそれがないもので
  あるか（判断を要する事項）。 -/
  «役員又は職員の構成が公正な実施に支障を及ぼすおそれがない» : Ref «民法».«人» → Bool
  /-- 第七号: その者の業務規程が法令に適合するか。 -/
  «業務規程が法令に適合する» : Ref «民法».«人» → Bool
  /-- 第七号: その者の業務規程がこの法律の定めるところにより紛争解決等業務を公正かつ的確に実施するために
  十分であると認められるか（判断を要する事項）。 -/
  «業務規程が公正かつ的確な実施のために十分である» : Ref «民法».«人» → Bool
  /-- 第二項: その申請について、その銀行業関係業者に業務規程の内容を説明したか。 -/
  «業務規程の内容を説明した» :
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») → («銀行業関係業者» : Ref «民法».«人») → Bool
  /-- 第二項: その申請について、その銀行業関係業者から異議がないかどうかの意見（異議がある場合にはその理由を
  含む。）を聴取したか。 -/
  «意見を聴取した» :
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») → («銀行業関係業者» : Ref «民法».«人») → Bool
  /-- 第八号: その銀行業関係業者が異議を述べたか。 -/
  «異議を述べた» :
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») → («銀行業関係業者» : Ref «民法».«人») → Bool
  /-- 第八号: その異議に合理的な理由が付されているか（判断を要する事項）。異議を述べた場合に限り問う。 -/
  «異議に合理的な理由が付されている» :
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») → («銀行業関係業者» : Ref «民法».«人») → Bool
  /-- 第八号括弧書: その異議が、第五十二条の六十七第二項各号に掲げる事項、同条第三項の規定により業務規程の
  内容とするものでなければならないこととされる事項並びに同条第四項各号及び第五項第一号に掲げる基準に適合する
  ために必要な事項以外の手続実施基本契約又は業務規程の内容に係るものであるか（それらの事項のみに係る異議は
  false）。異議を述べた場合に限り問う。 -/
  «異議が業務規程の内容に係る» :
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») → («銀行業関係業者» : Ref «民法».«人») → Bool
  /-- 第二項: その申請について説明及び意見の聴取を終えた日（行つていなければ none）。 -/
  «意見聴取の日» : Ref «第五十二条の六十二第一項の指定の申請» → Option Date
  /-- 第二項: その申請について意見聴取の結果を記載した書類を作成したか。 -/
  «結果を記載した書類を作成した» : Ref «第五十二条の六十二第一項の指定の申請» → Bool
  /-- 第二項: 説明、意見の聴取及び書類の作成が内閣府令で定めるところによるものであるか（委任事項）。 -/
  «内閣府令で定めるところによる» : Ref «第五十二条の六十二第一項の指定の申請» → Bool
  /-- 第三項・第五項: その申請について第一項の規定による指定をし、又はしようとする日（しようとしていなければ
  none）。 -/
  «指定の日» : Ref «第五十二条の六十二第一項の指定の申請» → Option Date
  /-- 第三項: 法務大臣に協議した日（協議していなければ none）。 -/
  «法務大臣に協議した日» : Ref «第五十二条の六十二第一項の指定の申請» → Option Date
  /-- 第三項: 協議が、第一項第五号から第七号までに掲げる要件（紛争解決手続の業務に係る部分に限り、第七号に
  あつては第五十二条の六十七第四項各号及び第五項各号に掲げる基準に係るものに限る。）に該当していることに
  ついてのものであるか。 -/
  «協議が第五号から第七号までの要件に係る» : Ref «第五十二条の六十二第一項の指定の申請» → Bool
  /-- 第五項: 官報で告示した日（告示していなければ none）。 -/
  «官報で告示した日» : Ref «第五十二条の六十二第一項の指定の申請» → Option Date
  /-- 第五項: 告示が指定紛争解決機関の商号又は名称を含むか。 -/
  «告示が商号又は名称を含む» : Ref «第五十二条の六十二第一項の指定の申請» → Bool
  /-- 第五項: 告示が主たる営業所又は事務所の所在地を含むか。 -/
  «告示が主たる営業所又は事務所の所在地を含む» : Ref «第五十二条の六十二第一項の指定の申請» → Bool
  /-- 第五項: 告示が当該指定に係る紛争解決等業務の種別を含むか。 -/
  «告示が種別を含む» : Ref «第五十二条の六十二第一項の指定の申請» → Bool
  /-- 第五項: 告示が当該指定をした日を含むか。 -/
  «告示が指定をした日を含む» : Ref «第五十二条の六十二第一項の指定の申請» → Bool
attribute [provision "52_62/1", term "その申請" en "the application (the person who filed it)"] «銀行法».«第五十二条の六十二の事実».«指定の申請をした者»
attribute [provision "52_62/2", term "前項の申請" en "the application under the preceding paragraph (its date)"] «銀行法».«第五十二条の六十二の事実».«指定の申請の日»
attribute [provision "52_62/4", term "第一項の規定による指定は、紛争解決等業務の種別ごとに行うものとし" en "the designation under paragraph 1 is made for each type of dispute resolution services (the type applied for)"] «銀行法».«第五十二条の六十二の事実».«申請に係る種別»
attribute [provision "52_62/1/1", term "外国の団体" en "foreign organization"] «銀行法».«第五十二条の六十二の事実».«第五十二条の六十二_外国の団体である»
attribute [provision "52_62/1/2", term "指定を取り消され" en "had the designation revoked (the revocations received)"] «銀行法».«第五十二条の六十二の事実».«受けた指定の取消し»
attribute [provision "52_62/1/4/4", term "第五十二条の八十四第一項の規定" "この法律に相当する外国の法令の規定" "他の法律の規定" "当該他の法律に相当する外国の法令の規定" en "Article 52-84(1), provisions of foreign laws equivalent to this Act, provisions of other laws, or provisions of foreign laws equivalent to those other laws (the basis of the revocation)"] «銀行法».«第五十二条の六十二の事実».«指定の取消しの根拠»
attribute [provision "52_62/1/2", term "他の法律の規定による指定であつて紛争解決等業務に相当する業務に係るものとして政令で定めるもの" en "designation under another law relating to business equivalent to dispute resolution services, as specified by Cabinet Order (whether the revoked designation is one)"] «銀行法».«第五十二条の六十二の事実».«取り消された他の法律の規定による指定が政令で定めるものである»
attribute [provision "52_62/1/2", term "その取消しの日" context "その取消しの日から五年を経過しない者又は" en "the date of the revocation"] «銀行法».«第五十二条の六十二の事実».«指定の取消しの日»
attribute [provision "52_62/1/3", term "これらに相当する外国の法令" en "equivalent foreign laws and regulations"] «銀行法».«第五十二条の六十二の事実».«この法律又は弁護士法に相当する外国の法令である»
attribute [provision "52_62/1/4/1", term "内閣府令で定める者" en "person specified by Cabinet Office Ordinance (whether the person is one)"] «銀行法».«第五十二条の六十二の事実».«紛争解決等業務に係る職務を適正に執行できない者として内閣府令で定める者に該当する»
attribute [provision "52_62/1/5", term "紛争解決等業務を的確に実施するに足りる経理的及び技術的な基礎を有する" en "has a financial and technical basis sufficient to properly carry out dispute resolution services"] «銀行法».«第五十二条の六十二の事実».«経理的及び技術的な基礎を有する»
attribute [provision "52_62/1/6", term "役員又は職員の構成が紛争解決等業務の公正な実施に支障を及ぼすおそれがない" en "the composition of officers or employees poses no risk of hindering the fair implementation of dispute resolution services"] «銀行法».«第五十二条の六十二の事実».«役員又は職員の構成が公正な実施に支障を及ぼすおそれがない»
attribute [provision "52_62/1/7", term "法令に適合し" en "complies with laws and regulations"] «銀行法».«第五十二条の六十二の事実».«業務規程が法令に適合する»
attribute [provision "52_62/1/7", term "この法律の定めるところにより紛争解決等業務を公正かつ的確に実施するために十分である" en "sufficient to carry out dispute resolution services fairly and properly as provided by this Act"] «銀行法».«第五十二条の六十二の事実».«業務規程が公正かつ的確な実施のために十分である»
attribute [provision "52_62/2", term "業務規程の内容を説明し" en "explain the content of the operational rules"] «銀行法».«第五十二条の六十二の事実».«業務規程の内容を説明した»
attribute [provision "52_62/2", term "これについて異議がないかどうかの意見（異議がある場合には、その理由を含む。）を聴取し" en "hear opinions on whether there are objections to them (including the reasons, if any)"] «銀行法».«第五十二条の六十二の事実».«意見を聴取した»
attribute [provision "52_62/1/8", term "手続実施基本契約の解除に関する事項その他の手続実施基本契約の内容（第五十二条の六十七第二項各号に掲げる事項を除く。）その他の業務規程の内容（同条第三項の規定によりその内容とするものでなければならないこととされる事項並びに同条第四項各号及び第五項第一号に掲げる基準に適合するために必要な事項を除く。）について異議（合理的な理由が付されたものに限る。）を述べた" en "raised an objection (with reasonable grounds) to the content of the operational rules"] «銀行法».«第五十二条の六十二の事実».«異議を述べた»
attribute [provision "52_62/1/8", term "合理的な理由が付された" en "with reasonable grounds attached"] «銀行法».«第五十二条の六十二の事実».«異議に合理的な理由が付されている»
attribute [provision "52_62/1/8", term "手続実施基本契約の解除に関する事項その他の手続実施基本契約の内容（第五十二条の六十七第二項各号に掲げる事項を除く。）その他の業務規程の内容（同条第三項の規定によりその内容とするものでなければならないこととされる事項並びに同条第四項各号及び第五項第一号に掲げる基準に適合するために必要な事項を除く。）について" en "concerning matters relating to the termination of the basic procedure implementation contract and other content of that contract (excluding the matters in Article 52-67(2)) and other content of the operational rules (excluding the matters required by paragraph 3 of that Article and those necessary to conform to the standards in paragraph 4 and paragraph 5, item 1)"] «銀行法».«第五十二条の六十二の事実».«異議が業務規程の内容に係る»
attribute [provision "52_62/2", term "業務規程の内容を説明し、これについて異議がないかどうかの意見（異議がある場合には、その理由を含む。）を聴取し" en "explain the content of the operational rules and hear opinions on them (the date this was done)"] «銀行法».«第五十二条の六十二の事実».«意見聴取の日»
attribute [provision "52_62/2", term "その結果を記載した書類を作成し" en "prepare a document stating the results"] «銀行法».«第五十二条の六十二の事実».«結果を記載した書類を作成した»
attribute [provision "52_62/2", term "内閣府令で定めるところにより" en "as prescribed by Cabinet Office Ordinance (whether it was done so)"] «銀行法».«第五十二条の六十二の事実».«内閣府令で定めるところによる»
attribute [provision "52_62/5", term "第一項の規定による指定をした" actor "内閣総理大臣" en "made the designation under paragraph 1 (its date)"] «銀行法».«第五十二条の六十二の事実».«指定の日»
attribute [provision "52_62/3", term "法務大臣に協議し" actor "内閣総理大臣" en "consult the Minister of Justice (the date)"] «銀行法».«第五十二条の六十二の事実».«法務大臣に協議した日»
attribute [provision "52_62/3", term "同項第五号から第七号までに掲げる要件（紛争解決手続の業務に係る部分に限り、同号に掲げる要件にあつては、第五十二条の六十七第四項各号及び第五項各号に掲げる基準に係るものに限る。）に該当していることについて" en "concerning meeting the requirements in items 5 to 7 of that paragraph (limited to the part relating to dispute resolution procedures and, for item 7, to the standards in Article 52-67(4) and (5))"] «銀行法».«第五十二条の六十二の事実».«協議が第五号から第七号までの要件に係る»
attribute [provision "52_62/5", term "官報で告示し" actor "内閣総理大臣" en "give public notice in the Official Gazette (the date)"] «銀行法».«第五十二条の六十二の事実».«官報で告示した日»
attribute [provision "52_62/5", term "指定紛争解決機関の商号又は名称" en "trade name or name of the designated dispute resolution organization (whether the notice includes it)"] «銀行法».«第五十二条の六十二の事実».«告示が商号又は名称を含む»
attribute [provision "52_62/5", term "主たる営業所又は事務所の所在地" en "location of the principal business office or office (whether the notice includes it)"] «銀行法».«第五十二条の六十二の事実».«告示が主たる営業所又は事務所の所在地を含む»
attribute [provision "52_62/5", term "当該指定に係る紛争解決等業務の種別" en "type of dispute resolution services covered by the designation (whether the notice includes it)"] «銀行法».«第五十二条の六十二の事実».«告示が種別を含む»
attribute [provision "52_62/5", term "当該指定をした日" en "date of the designation (whether the notice includes it)"] «銀行法».«第五十二条の六十二の事実».«告示が指定をした日を含む»

/-! ## 権限・法令 -/

/-- 第一項: 紛争解決等業務を行う者として指定する権限（内閣総理大臣の権限。第三項の協議は指定をしようとする
ときにこの権限を行う行政機関がする。）。 -/
@[provision "52_62/1", term "指定することができる" actor "内閣総理大臣"
    en "may designate"]
def «第五十二条の六十二第一項の指定の権限» : Ref «権限» := named% "銀行法第五十二条の六十二第一項の指定"

/-- 第五項: 指定をしたときに官報で告示する権限。 -/
@[provision "52_62/5", term "告示" actor "内閣総理大臣"
    en "public notice (authority to give it)"]
def «第五十二条の六十二第五項の告示の権限» : Ref «権限» := named% "銀行法第五十二条の六十二第五項の告示"

/-- 第三号・第四号ホ: この法律（銀行法）。 -/
@[provision "52_62/1/3", term "この法律" en "this Act"]
def «第五十二条の六十二_この法律» : Ref «刑法».«法令» := named% "銀行法"

/-- 第三号・第四号ホ: 弁護士法（昭和二十四年法律第二百五号）。 -/
@[provision "52_62/1/3", term "弁護士法" en "Attorney Act"]
def «第五十二条の六十二_弁護士法» : Ref «刑法».«法令» := named% "弁護士法"

/-! ## 申請者・役員 -/

/-- 第一項・第二項: 紛争解決等業務を行う者の指定の申請者（その申請をした者）。 -/
@[provision "52_62/1", term "その申請により"
    en "upon the application"]
def «指定申請者» (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  w.«指定の申請をした者» «申請» = «申請者»

instance (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («指定申請者» w p a) := by
  unfold «指定申請者»; infer_instance

/-- 第四号: 役員に当たる地位（銀行法はこの条の「役員」を定義しない。業務を執行する社員、取締役、執行役、会計
参与、監査役、理事、監事と、人格のない社団又は財団の代表者又は管理人）。 -/
@[provision "52_62/1/4", term "役員" context "役員のうちに"
    en "officer (the positions that make one an officer)"]
def «第五十二条の六十二_役員の地位» : List «民法».«法人における地位» :=
  [.«業務を執行する社員», .«取締役», .«執行役», .«会計参与», .«監査役», .«理事», .«監事», .«代表者又は管理人»]

/-- 第四号: その者がその法人の役員である（役員の地位に就いている。）。 -/
@[provision "52_62/1/4", term "役員のうちに"
    en "among the officers (being one of the corporation's officers)"]
def «第五十二条の六十二_役員である» (w : «第五十二条の六十二の事実») («法人» «役員» : Ref «民法».«人») : Prop :=
  (w.«就いている地位» «法人» «役員»).any (fun k => decide (k ∈ «第五十二条の六十二_役員の地位»)) = true

instance (w : «第五十二条の六十二の事実») (c p : Ref «民法».«人») :
    Decidable («第五十二条の六十二_役員である» w c p) := by
  unfold «第五十二条の六十二_役員である»; infer_instance

/-! ## 第一項第一号 -/

/-- 第一号: 法人（人格のない社団又は財団で代表者又は管理人の定めのあるものを含み、外国の法令に
準拠して設立された法人その他の外国の団体を除く。）であること。 -/
@[provision "52_62/1/1", term "法人（人格のない社団又は財団で代表者又は管理人の定めのあるものを含み、外国の法令に準拠して設立された法人その他の外国の団体を除く。第四号ニにおいて同じ。）であること"
    en "being a juridical person (including an unincorporated association or foundation with a representative or administrator, excluding a juridical person established under foreign law and other foreign organizations; the same applies in item 4(d))"]
def «第一号_法人である» (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人») : Prop :=
  («民法».«法人» (w.«人としての事実» «申請者») ∧ ¬ «民法».«外国法人» (w.«人としての事実» «申請者»)) ∨
  («民法».«法人でない社団又は財団» (w.«人としての事実» «申請者») ∧
    w.«第五十二条の六十二_外国の団体である» «申請者» = false)

instance (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») : Decidable («第一号_法人である» w p) := by
  unfold «第一号_法人である»; infer_instance

/-! ## 第一項第二号 -/

-- PLACEHOLDER 356AC0000000059:52_84/1 «第五十二条の八十四第一項による指定の取消し»
-- 再配線しない: Law.L356AC0000000059.Art52_84 が本モジュールを import する（循環）。
/-- 第二号・第四号ニ: 第五十二条の八十四第一項の規定によりこの項の規定による指定を取り消された
（同条が符号化されるまでは取消しの根拠を入力とする。）。 -/
@[provision "52_62/1/2", term "第五十二条の八十四第一項の規定によりこの項の規定による指定を取り消され"
    en "had the designation under this paragraph revoked under Article 52-84(1)"]
def «第五十二条の八十四第一項による指定の取消し» (w : «第五十二条の六十二の事実»)
    («取消し» : Ref «第五十二条の六十二の指定の取消し») : Prop :=
  w.«指定の取消しの根拠» «取消し» = .«第五十二条の八十四第一項による指定の取消し»

instance (w : «第五十二条の六十二の事実») (c : Ref «第五十二条の六十二の指定の取消し») :
    Decidable («第五十二条の八十四第一項による指定の取消し» w c) := by
  unfold «第五十二条の八十四第一項による指定の取消し»; infer_instance

/-- 第二号・第四号ニ: 他の法律の規定による指定であつて紛争解決等業務に相当する業務に係るものと
して政令で定めるもの（銀行法施行令第十六条の十四が定める。）。 -/
@[provision "52_62/1/2", term "他の法律の規定による指定であつて紛争解決等業務に相当する業務に係るものとして政令で定めるもの"
    en "designation under another law relating to business equivalent to dispute resolution services, as specified by Cabinet Order"]
def «政令で定める指定» (w : «第五十二条の六十二の事実») («取消し» : Ref «第五十二条の六十二の指定の取消し») : Prop :=
  w.«取り消された他の法律の規定による指定が政令で定めるものである» «取消し» = true

instance (w : «第五十二条の六十二の事実») (c : Ref «第五十二条の六十二の指定の取消し») :
    Decidable («政令で定める指定» w c) := by
  unfold «政令で定める指定»; infer_instance

/-- 第二号: 第五十二条の八十四第一項による指定の取消し又は政令で定める他の法律の規定による指定の
取消しで、その取消しの日から五年を経過しないもの。 -/
@[provision "52_62/1/2", term "第五十二条の八十四第一項の規定によりこの項の規定による指定を取り消され、その取消しの日から五年を経過しない者又は他の法律の規定による指定であつて紛争解決等業務に相当する業務に係るものとして政令で定めるものを取り消され、その取消しの日から五年を経過しない者"
    en "person whose designation was revoked under Article 52-84(1), or whose designation under another law specified by Cabinet Order was revoked, less than five years after the revocation"]
def «第二号の取消し» («基準日» : Date) (w : «第五十二条の六十二の事実»)
    («取消し» : Ref «第五十二条の六十二の指定の取消し») : Prop :=
  («第五十二条の八十四第一項による指定の取消し» w «取消し» ∨
    (w.«指定の取消しの根拠» «取消し» = .«他の法律の規定による指定の取消し» ∧ «政令で定める指定» w «取消し»)) ∧
  ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := w.«指定の取消しの日» «取消し», «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (c : Ref «第五十二条の六十二の指定の取消し») :
    Decidable («第二号の取消し» «基準日» w c) := by
  unfold «第二号の取消し»; infer_instance

/-- 第二号: 指定を取り消され、その取消しの日から五年を経過しない者でないこと。 -/
@[provision "52_62/1/2", term "第五十二条の八十四第一項の規定によりこの項の規定による指定を取り消され、その取消しの日から五年を経過しない者又は他の法律の規定による指定であつて紛争解決等業務に相当する業務に係るものとして政令で定めるものを取り消され、その取消しの日から五年を経過しない者でないこと"
    en "not being a person whose designation was revoked under Article 52-84(1), or whose designation under another law specified by Cabinet Order was revoked, less than five years after the revocation"]
def «第二号_取消しから五年を経過しない者でない» («基準日» : Date) (w : «第五十二条の六十二の事実»)
    («申請者» : Ref «民法».«人») : Prop :=
  ¬ ∃ c ∈ w.«受けた指定の取消し» «申請者», «第二号の取消し» «基準日» w c

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») :
    Decidable («第二号_取消しから五年を経過しない者でない» «基準日» w p) := by
  unfold «第二号_取消しから五年を経過しない者でない»; infer_instance

/-! ## 第一項第三号 -/

/-- 第三号・第四号ハ・ホ: その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない
（執行を終わつていないときを含む。）。 -/
@[provision "52_62/1/3", term "その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない"
    en "less than five years since the sentence was served or ceased to be enforceable"]
def «第五十二条の六十二_執行を終わつた日から五年を経過しない» («基準日» : Date) (w : «第五十二条の六十二の事実»)
    («刑» : Ref «刑法».«刑») : Prop :=
  match w.«刑の執行を終わり又は執行を受けることがなくなつた日» «刑» with
  | none => True
  | some d => ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := d, «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (k : Ref «刑法».«刑») :
    Decidable («第五十二条の六十二_執行を終わつた日から五年を経過しない» «基準日» w k) := by
  unfold «第五十二条の六十二_執行を終わつた日から五年を経過しない»; split <;> infer_instance

/-- 第三号・第四号ホ: この法律若しくは弁護士法又はこれらに相当する外国の法令の規定に違反し、罰金の刑（これに
相当する外国の法令による刑を含む。）に処せられた（その刑）。 -/
@[provision "52_62/1/3", term "この法律若しくは弁護士法（昭和二十四年法律第二百五号）又はこれらに相当する外国の法令の規定に違反し、罰金の刑（これに相当する外国の法令による刑を含む。）に処せられ"
    en "sentenced to a fine (including an equivalent foreign punishment) for violating this Act, the Attorney Act (Act No. 205 of 1949) or equivalent foreign laws"]
def «この法律又は弁護士法の規定に違反した罰金の刑» (w : «第五十二条の六十二の事実») («刑» : Ref «刑法».«刑») :
    Prop :=
  w.«to刑の事実».«刑の種類» «刑» = «刑法».«刑の種類».«罰金» ∧
  («刑法».«法令の規定に違反した刑である» w.«to刑の事実» «刑»
      [«第五十二条の六十二_この法律», «第五十二条の六十二_弁護士法»] ∨
    (w.«外国の法令による刑である» «刑» = true ∧
      ∃ r ∈ w.«違反した規定» «刑», w.«この法律又は弁護士法に相当する外国の法令である» (w.«規定の属する法令» r) = true))

instance (w : «第五十二条の六十二の事実») (k : Ref «刑法».«刑») :
    Decidable («この法律又は弁護士法の規定に違反した罰金の刑» w k) := by
  unfold «この法律又は弁護士法の規定に違反した罰金の刑»; infer_instance

/-- 第三号・第四号ホ: この法律若しくは弁護士法又はこれらに相当する外国の法令の規定に違反し、
罰金の刑に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から
五年を経過しない者である。 -/
@[provision "52_62/1/3", term "この法律若しくは弁護士法（昭和二十四年法律第二百五号）又はこれらに相当する外国の法令の規定に違反し、罰金の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない者"
    en "person sentenced to a fine for violating this Act, the Attorney Act or equivalent foreign laws, less than five years since it was served or ceased to be enforceable"]
def «罰金の刑から五年を経過しない» («基準日» : Date) (w : «第五十二条の六十二の事実») («者» : Ref «民法».«人») :
    Prop :=
  ∃ k ∈ w.«処せられた刑» «者»,
    «この法律又は弁護士法の規定に違反した罰金の刑» w k ∧
    «第五十二条の六十二_執行を終わつた日から五年を経過しない» «基準日» w k

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») :
    Decidable («罰金の刑から五年を経過しない» «基準日» w p) := by
  unfold «罰金の刑から五年を経過しない»; infer_instance

/-- 第三号: 申請者がこの法律若しくは弁護士法等の違反による罰金の刑から五年を経過しない者で
ないこと。 -/
@[provision "52_62/1/3", term "この法律若しくは弁護士法（昭和二十四年法律第二百五号）又はこれらに相当する外国の法令の規定に違反し、罰金の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない者でないこと"
    en "not being a person sentenced to a fine for violating this Act, the Attorney Act or equivalent foreign laws, less than five years since it was served or ceased to be enforceable"]
def «第三号_罰金の刑から五年を経過しない者でない» («基準日» : Date) (w : «第五十二条の六十二の事実»)
    («申請者» : Ref «民法».«人») : Prop :=
  ¬ «罰金の刑から五年を経過しない» «基準日» w «申請者»

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») :
    Decidable («第三号_罰金の刑から五年を経過しない者でない» «基準日» w p) := by
  unfold «第三号_罰金の刑から五年を経過しない者でない»; infer_instance

/-! ## 第一項第四号 -/

/-- 第四号イ: 心身の故障のため紛争解決等業務に係る職務を適正に執行することができない者として
内閣府令で定める者。内閣府令への委任事項であり、府令が符号化されるまでは入力とする。 -/
@[provision "52_62/1/4/1",
  term "心身の故障のため紛争解決等業務に係る職務を適正に執行することができない者として内閣府令で定める者"
    en "person specified by Cabinet Office Ordinance as unable to properly perform duties relating to dispute resolution services due to a mental or physical disorder"
    status "delegated"]
def «第四号イ_職務を適正に執行できない» (w : «第五十二条の六十二の事実») («役員» : Ref «民法».«人») : Prop :=
  w.«紛争解決等業務に係る職務を適正に執行できない者として内閣府令で定める者に該当する» «役員» = true

instance (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») : Decidable («第四号イ_職務を適正に執行できない» w p) := by
  unfold «第四号イ_職務を適正に執行できない»; infer_instance

/-- 第四号ロ: 破産手続開始の決定を受けて復権を得ない者又は外国の法令上これと同様に取り扱われて
いる者。 -/
@[provision "52_62/1/4/2", term "破産手続開始の決定を受けて復権を得ない者又は外国の法令上これと同様に取り扱われている者"
    en "person subject to an order commencing bankruptcy proceedings who has not been restored to rights, or a person treated likewise under foreign law"]
def «第四号ロ_復権を得ない» («基準日» : Date) (w : «第五十二条の六十二の事実») («役員» : Ref «民法».«人») : Prop :=
  «破産法».«破産手続開始の決定を受けて復権を得ない者» w.«to破産の事実» «基準日» «役員» ∨
    w.«外国の法令上破産者と同様に取り扱われている» «役員» = true

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») :
    Decidable («第四号ロ_復権を得ない» «基準日» w p) := by
  unfold «第四号ロ_復権を得ない»; infer_instance

/-- 第四号ハ: 拘禁刑以上の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を
終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない者。 -/
@[provision "52_62/1/4/3", term "拘禁刑以上の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない者"
    en "person sentenced to imprisonment or a heavier punishment (including an equivalent foreign punishment), less than five years since it was served or ceased to be enforceable"]
def «第四号ハ_拘禁刑以上の刑» («基準日» : Date) (w : «第五十二条の六十二の事実») («役員» : Ref «民法».«人») : Prop :=
  ∃ k ∈ w.«処せられた刑» «役員»,
    «刑法».«拘禁刑以上の刑である» w.«to刑の事実» k ∧
    «第五十二条の六十二_執行を終わつた日から五年を経過しない» «基準日» w k

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») :
    Decidable («第四号ハ_拘禁刑以上の刑» «基準日» w p) := by
  unfold «第四号ハ_拘禁刑以上の刑»; infer_instance

/-- 第四号ニ前段: 第五十二条の八十四第一項の規定によりこの項の規定による指定を取り消された場合若しくはこの法律に
相当する外国の法令の規定により当該外国において受けている当該指定に類する行政処分を取り消された場合（その
取消し）。 -/
@[provision "52_62/1/4/4", term "第五十二条の八十四第一項の規定によりこの項の規定による指定を取り消された場合若しくはこの法律に相当する外国の法令の規定により当該外国において受けている当該指定に類する行政処分を取り消された場合"
    en "where the designation under this paragraph was revoked under Article 52-84(1), or a similar administrative disposition received in a foreign state was revoked under foreign law equivalent to this Act"]
def «第四号ニ前段の取消し» (w : «第五十二条の六十二の事実») («取消し» : Ref «第五十二条の六十二の指定の取消し») :
    Prop :=
  «第五十二条の八十四第一項による指定の取消し» w «取消し» ∨
  w.«指定の取消しの根拠» «取消し» = .«外国の法令による類する行政処分の取消し»

instance (w : «第五十二条の六十二の事実») (c : Ref «第五十二条の六十二の指定の取消し») :
    Decidable («第四号ニ前段の取消し» w c) := by
  unfold «第四号ニ前段の取消し»; infer_instance

/-- 第四号ニ後段: 他の法律の規定による指定であつて紛争解決等業務に相当する業務に係るものとして政令で定めるもの
若しくは当該他の法律に相当する外国の法令の規定により当該外国において受けている当該政令で定める指定に類する
行政処分を取り消された場合（その取消し）。 -/
@[provision "52_62/1/4/4", term "他の法律の規定による指定であつて紛争解決等業務に相当する業務に係るものとして政令で定めるもの若しくは当該他の法律に相当する外国の法令の規定により当該外国において受けている当該政令で定める指定に類する行政処分を取り消された場合"
    en "where a designation under another law specified by Cabinet Order, or a similar administrative disposition received in a foreign state under foreign law equivalent to that other law, was revoked"]
def «第四号ニ後段の取消し» (w : «第五十二条の六十二の事実») («取消し» : Ref «第五十二条の六十二の指定の取消し») :
    Prop :=
  (w.«指定の取消しの根拠» «取消し» = .«他の法律の規定による指定の取消し» ∨
      w.«指定の取消しの根拠» «取消し» = .«他の法律に相当する外国の法令による類する行政処分の取消し») ∧
    «政令で定める指定» w «取消し»

instance (w : «第五十二条の六十二の事実») (c : Ref «第五十二条の六十二の指定の取消し») :
    Decidable («第四号ニ後段の取消し» w c) := by
  unfold «第四号ニ後段の取消し»; infer_instance

/-- 第四号ニ: その法人の役員（外国の法令上これと同様に取り扱われている者を含む。）に当たる地位。 -/
@[provision "52_62/1/4/4", term "役員（外国の法令上これと同様に取り扱われている者を含む。ニにおいて同じ。）"
    en "officer (including a person treated likewise under foreign law; the same applies in (d))"]
def «第四号ニの役員の地位» : List «民法».«法人における地位» :=
  «第五十二条の六十二_役員の地位» ++ [.«これらに準ずる者»]

/-- 第四号ニ: その者がその取消しの日前一月以内にその法人の役員（外国の法令上これと同様に取り扱われている者を
含む。）であつた（現にその地位に就いているか、その地位を退いた日の一月後の日が取消しの日以後である。）。 -/
@[provision "52_62/1/4/4", term "その取消しの日前一月以内にその法人の役員（外国の法令上これと同様に取り扱われている者を含む。ニにおいて同じ。）であつた"
    en "was an officer of the corporation (including a person treated likewise under foreign law) within one month before the date of revocation"]
def «取消しの日前一月以内に役員であつた» (w : «第五十二条の六十二の事実») («法人» «者» : Ref «民法».«人»)
    («取消し» : Ref «第五十二条の六十二の指定の取消し») : Prop :=
  (w.«就いている地位» «法人» «者»).any (fun k => decide (k ∈ «第四号ニの役員の地位»)) = true ∨
  ∃ k ∈ «第四号ニの役員の地位», ∃ d ∈ (w.«地位を退いた日» «法人» «者» k).toList,
    w.«指定の取消しの日» «取消し» ≤ d.addMonths 1

instance (w : «第五十二条の六十二の事実») (c p : Ref «民法».«人») (r : Ref «第五十二条の六十二の指定の取消し») :
    Decidable («取消しの日前一月以内に役員であつた» w c p r) := by
  unfold «取消しの日前一月以内に役員であつた»; infer_instance

/-- 第四号ニ: ニに掲げる取消しを受けた法人（状況の人から探す。）について、その取消しの日前一月以内にその法人の
役員であつた者でその取消しの日から五年を経過しない者。 -/
@[provision "52_62/1/4/4", term "第五十二条の八十四第一項の規定によりこの項の規定による指定を取り消された場合若しくはこの法律に相当する外国の法令の規定により当該外国において受けている当該指定に類する行政処分を取り消された場合において、その取消しの日前一月以内にその法人の役員（外国の法令上これと同様に取り扱われている者を含む。ニにおいて同じ。）であつた者でその取消しの日から五年を経過しない者又は他の法律の規定による指定であつて紛争解決等業務に相当する業務に係るものとして政令で定めるもの若しくは当該他の法律に相当する外国の法令の規定により当該外国において受けている当該政令で定める指定に類する行政処分を取り消された場合において、その取消しの日前一月以内にその法人の役員であつた者でその取消しの日から五年を経過しない者"
    en "a person who, where such a designation or similar disposition was revoked, was an officer of the corporation within one month before the revocation, less than five years after it"]
def «第四号ニ_取消しを受けた法人の役員であつた» («基準日» : Date) (w : «第五十二条の六十二の事実»)
    («役員» : Ref «民法».«人») : Prop :=
  ∃ q ∈ w.«この状況の人», ∃ c ∈ w.«受けた指定の取消し» q,
    («第四号ニ前段の取消し» w c ∨ «第四号ニ後段の取消し» w c) ∧ «取消しの日前一月以内に役員であつた» w q «役員» c ∧
    ¬ «民法».«期間が満了した» { «期間» := .years 5, «期間の初日» := w.«指定の取消しの日» c, «午前零時から始まる» := false } «基準日»

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») :
    Decidable («第四号ニ_取消しを受けた法人の役員であつた» «基準日» w p) := by
  unfold «第四号ニ_取消しを受けた法人の役員であつた»; infer_instance

/-- 第四号ホ: この法律若しくは弁護士法又はこれらに相当する外国の法令の規定に違反し、罰金の刑に
処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない者。 -/
@[provision "52_62/1/4/5", term "この法律若しくは弁護士法又はこれらに相当する外国の法令の規定に違反し、罰金の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない者"
    en "person sentenced to a fine for violating this Act, the Attorney Act or equivalent foreign laws, less than five years since it was served or ceased to be enforceable"]
def «第四号ホ_罰金の刑» («基準日» : Date) (w : «第五十二条の六十二の事実») («役員» : Ref «民法».«人») : Prop :=
  «罰金の刑から五年を経過しない» «基準日» w «役員»

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») :
    Decidable («第四号ホ_罰金の刑» «基準日» w p) := by
  unfold «第四号ホ_罰金の刑»; infer_instance

/-- 第四号: その者がイからホまでのいずれかに該当する。 -/
@[provision "52_62/1/4", term "次のいずれかに該当する者"
    en "person falling under any of the following"]
def «欠格役員» («基準日» : Date) (w : «第五十二条の六十二の事実») («役員» : Ref «民法».«人») : Prop :=
  «第四号イ_職務を適正に執行できない» w «役員» ∨
  «第四号ロ_復権を得ない» «基準日» w «役員» ∨
  «第四号ハ_拘禁刑以上の刑» «基準日» w «役員» ∨
  «第四号ニ_取消しを受けた法人の役員であつた» «基準日» w «役員» ∨
  «第四号ホ_罰金の刑» «基準日» w «役員»

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») :
    Decidable («欠格役員» «基準日» w p) := by
  unfold «欠格役員»; infer_instance

/-- 第四号: 役員のうちに、イからホまでのいずれかに該当する者がないこと。 -/
@[provision "52_62/1/4", term "役員のうちに、次のいずれかに該当する者がないこと"
    en "no officer falls under any of the following"]
def «第四号_欠格役員がない» («基準日» : Date) (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人») :
    Prop :=
  ¬ ∃ r ∈ w.«この状況の人», «第五十二条の六十二_役員である» w «申請者» r ∧ «欠格役員» «基準日» w r

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») :
    Decidable («第四号_欠格役員がない» «基準日» w p) := by
  unfold «第四号_欠格役員がない»; infer_instance

/-! ## 第一項第五号〜第七号 -/

/-- 第五号: 紛争解決等業務を的確に実施するに足りる経理的及び技術的な基礎を有すること
（判断を要する事項）。 -/
@[provision "52_62/1/5", term "紛争解決等業務を的確に実施するに足りる経理的及び技術的な基礎を有すること"
    en "having a financial and technical basis sufficient to properly carry out dispute resolution services" status "open"]
def «第五号_経理的及び技術的な基礎» (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«経理的及び技術的な基礎を有する» «申請者» = true

instance (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») : Decidable («第五号_経理的及び技術的な基礎» w p) := by
  unfold «第五号_経理的及び技術的な基礎»; infer_instance

/-- 第六号: 役員又は職員の構成が紛争解決等業務の公正な実施に支障を及ぼすおそれがないもので
あること（判断を要する事項）。 -/
@[provision "52_62/1/6", term "役員又は職員の構成が紛争解決等業務の公正な実施に支障を及ぼすおそれがないものであること"
    en "the composition of officers or employees poses no risk of hindering the fair implementation of dispute resolution services" status "open"]
def «第六号_構成が公正な実施に支障を及ぼすおそれがない» (w : «第五十二条の六十二の事実»)
    («申請者» : Ref «民法».«人») : Prop :=
  w.«役員又は職員の構成が公正な実施に支障を及ぼすおそれがない» «申請者» = true

instance (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») :
    Decidable («第六号_構成が公正な実施に支障を及ぼすおそれがない» w p) := by
  unfold «第六号_構成が公正な実施に支障を及ぼすおそれがない»; infer_instance

/-- 第七号: 業務規程がこの法律の定めるところにより紛争解決等業務を公正かつ的確に実施するために
十分であると認められる（判断を要する事項）。 -/
@[provision "52_62/1/7", term "この法律の定めるところにより紛争解決等業務を公正かつ的確に実施するために十分であると認められる"
    en "found sufficient to carry out dispute resolution services fairly and properly as provided by this Act" status "open"]
def «業務規程が十分である» (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«業務規程が公正かつ的確な実施のために十分である» «申請者» = true

instance (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») : Decidable («業務規程が十分である» w p) := by
  unfold «業務規程が十分である»; infer_instance

/-- 第七号: 紛争解決等業務の実施に関する規程（業務規程）が法令に適合し、かつ、この法律の定める
ところにより紛争解決等業務を公正かつ的確に実施するために十分であると認められること。 -/
@[provision "52_62/1/7", term "紛争解決等業務の実施に関する規程（以下「業務規程」という。）が法令に適合し、かつ、この法律の定めるところにより紛争解決等業務を公正かつ的確に実施するために十分であると認められること"
    en "the rules on the implementation of dispute resolution services (\"operational rules\") comply with laws and regulations and are found sufficient to carry out those services fairly and properly as provided by this Act"]
def «第七号_業務規程» (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人») : Prop :=
  w.«業務規程が法令に適合する» «申請者» = true ∧ «業務規程が十分である» w «申請者»

instance (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») : Decidable («第七号_業務規程» w p) := by
  unfold «第七号_業務規程»; infer_instance

/-! ## 第一項第八号・第四項 -/

/-- 第四項: 紛争解決等業務の種別に係る銀行業関係業者。銀行業務の種別については銀行、
電子決済等取扱業務の種別については電子決済等取扱業者。 -/
@[provision "52_62/4", term "同項第八号の割合は、当該紛争解決等業務の種別ごとに算定するものとする"
    en "the ratio in item 8 of that paragraph is calculated for each type of dispute resolution services"]
def «種別に係る銀行業関係業者» (w : «第五十二条の六十二の事実») («種別» : «紛争解決等業務の種別»)
    («銀行業関係業者» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行業関係業者» w.«to電子決済等取扱業の事実» «銀行業関係業者» ∧
  ((«種別» = .«銀行業務» ∧ «銀行» w.«to銀行の事実» «銀行業関係業者») ∨
    («種別» = .«電子決済等取扱業務» ∧ «電子決済等取扱業者» w.«to電子決済等取扱業の事実» «銀行業関係業者»))

instance (w : «第五十二条の六十二の事実») (k : «紛争解決等業務の種別») (p : Ref «民法».«人») :
    Decidable («種別に係る銀行業関係業者» w k p) := by
  unfold «種別に係る銀行業関係業者»; infer_instance

/-- 第八号: 異議に合理的な理由が付されている（判断を要する事項）。 -/
@[provision "52_62/1/8", term "合理的な理由が付されたものに限る"
    en "limited to those with reasonable grounds attached" status "open"]
def «合理的な理由が付された異議» (w : «第五十二条の六十二の事実») («申請» : Ref «第五十二条の六十二第一項の指定の申請»)
    («銀行業関係業者» : Ref «民法».«人») : Prop :=
  w.«異議に合理的な理由が付されている» «申請» «銀行業関係業者» = true

instance (w : «第五十二条の六十二の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») (p : Ref «民法».«人») :
    Decidable («合理的な理由が付された異議» w a p) := by
  unfold «合理的な理由が付された異議»; infer_instance

-- PLACEHOLDER 356AC0000000059:52_67 «業務規程の内容についての異議»
-- 再配線しない: 第五十二条の六十七（Art52_67）は業務規程・手続実施基本契約の内容と基準を符号化するが、
-- 異議がどの事項に係るかを分類する定義を持たない（呼ぶべき定義がない。）。異議の対象は入力のままとする。
/-- 第八号括弧書: 異議が、手続実施基本契約の解除に関する事項その他の手続実施基本契約の内容（第五十二条の六十七
第二項各号に掲げる事項を除く。）その他の業務規程の内容（同条第三項の規定によりその内容とするものでなければ
ならないこととされる事項並びに同条第四項各号及び第五項第一号に掲げる基準に適合するために必要な事項を除く。）に
ついてのものである（除かれる事項のみに係る異議は当たらない。同条が符号化されるまでは入力とする。）。 -/
@[provision "52_62/1/8", term "手続実施基本契約の解除に関する事項その他の手続実施基本契約の内容（第五十二条の六十七第二項各号に掲げる事項を除く。）その他の業務規程の内容（同条第三項の規定によりその内容とするものでなければならないこととされる事項並びに同条第四項各号及び第五項第一号に掲げる基準に適合するために必要な事項を除く。）について"
    en "concerning the content of the basic procedure implementation contract and operational rules, other than the excluded matters"]
def «業務規程の内容についての異議» (w : «第五十二条の六十二の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») («銀行業関係業者» : Ref «民法».«人») : Prop :=
  w.«異議が業務規程の内容に係る» «申請» «銀行業関係業者» = true

instance (w : «第五十二条の六十二の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») (p : Ref «民法».«人») :
    Decidable («業務規程の内容についての異議» w a p) := by
  unfold «業務規程の内容についての異議»; infer_instance

/-- 第八号: 割合の算定に算入される異議（合理的な理由が付されたものに限り、第五十二条の六十七に
掲げる事項のみに係るものを除く。）をその銀行業関係業者が述べた。 -/
@[provision "52_62/1/8", term "手続実施基本契約の解除に関する事項その他の手続実施基本契約の内容（第五十二条の六十七第二項各号に掲げる事項を除く。）その他の業務規程の内容（同条第三項の規定によりその内容とするものでなければならないこととされる事項並びに同条第四項各号及び第五項第一号に掲げる基準に適合するために必要な事項を除く。）について異議（合理的な理由が付されたものに限る。）を述べた"
    en "raised an objection (with reasonable grounds) to the content of the operational rules (other than the excluded matters)"]
def «算入される異議» (w : «第五十二条の六十二の事実») («申請» : Ref «第五十二条の六十二第一項の指定の申請»)
    («銀行業関係業者» : Ref «民法».«人») : Prop :=
  w.«異議を述べた» «申請» «銀行業関係業者» = true ∧ «合理的な理由が付された異議» w «申請» «銀行業関係業者» ∧
  «業務規程の内容についての異議» w «申請» «銀行業関係業者»

instance (w : «第五十二条の六十二の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») (p : Ref «民法».«人») :
    Decidable («算入される異議» w a p) := by
  unfold «算入される異議»; infer_instance

/-- 第八号・第四項: 申請に係る種別の銀行業関係業者の総数（状況の人のうち）。 -/
@[provision "52_62/1/8", term "銀行業関係業者の総数"
    en "total number of bank-related business operators"]
def «銀行業関係業者の総数» (w : «第五十二条の六十二の事実») («申請» : Ref «第五十二条の六十二第一項の指定の申請») :
    Nat :=
  w.«この状況の人».countP (fun p => decide («種別に係る銀行業関係業者» w (w.«申請に係る種別» «申請») p))

/-- 第八号・第四項: 申請に係る種別の銀行業関係業者のうち、算入される異議を述べたものの数。 -/
@[provision "52_62/1/8", term "手続実施基本契約の解除に関する事項その他の手続実施基本契約の内容（第五十二条の六十七第二項各号に掲げる事項を除く。）その他の業務規程の内容（同条第三項の規定によりその内容とするものでなければならないこととされる事項並びに同条第四項各号及び第五項第一号に掲げる基準に適合するために必要な事項を除く。）について異議（合理的な理由が付されたものに限る。）を述べた銀行業関係業者の数"
    en "number of bank-related business operators that raised such an objection"]
def «異議を述べた銀行業関係業者の数» (w : «第五十二条の六十二の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Nat :=
  w.«この状況の人».countP (fun p =>
    decide («種別に係る銀行業関係業者» w (w.«申請に係る種別» «申請») p ∧ «算入される異議» w «申請» p))

/-- 第八号: 政令で定める割合。政令への委任事項であり、誰についての事実でもないので規則の引数を読む。 -/
@[provision "52_62/1/8", term "政令で定める割合" en "ratio specified by Cabinet Order"
    status "delegated"]
def «政令で定める割合» («第八号の政令で定める割合» : Rat) : Rat := «第八号の政令で定める割合»

/-- 第八号・第四項: 異議を述べた銀行業関係業者の数の銀行業関係業者の総数に占める割合
（種別ごとに算定する。総数が零のときは零）。 -/
@[provision "52_62/1/8", term "手続実施基本契約の解除に関する事項その他の手続実施基本契約の内容（第五十二条の六十七第二項各号に掲げる事項を除く。）その他の業務規程の内容（同条第三項の規定によりその内容とするものでなければならないこととされる事項並びに同条第四項各号及び第五項第一号に掲げる基準に適合するために必要な事項を除く。）について異議（合理的な理由が付されたものに限る。）を述べた銀行業関係業者の数の銀行業関係業者の総数に占める割合"
    en "ratio of the number of bank-related business operators that raised such an objection to their total number"]
def «異議を述べた銀行業関係業者の割合» (w : «第五十二条の六十二の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Rat :=
  («異議を述べた銀行業関係業者の数» w «申請» : Rat) / («銀行業関係業者の総数» w «申請» : Rat)

/-- 第八号: 次項の規定により意見を聴取した結果、異議（合理的な理由が付されたものに限る。）を
述べた銀行業関係業者の数の銀行業関係業者の総数に占める割合が政令で定める割合以下の割合と
なつたこと。 -/
@[provision "52_62/1/8", term "次項の規定により意見を聴取した結果、手続実施基本契約の解除に関する事項その他の手続実施基本契約の内容（第五十二条の六十七第二項各号に掲げる事項を除く。）その他の業務規程の内容（同条第三項の規定によりその内容とするものでなければならないこととされる事項並びに同条第四項各号及び第五項第一号に掲げる基準に適合するために必要な事項を除く。）について異議（合理的な理由が付されたものに限る。）を述べた銀行業関係業者の数の銀行業関係業者の総数に占める割合が政令で定める割合以下の割合となつたこと"
    en "as a result of hearing opinions under the next paragraph, the ratio of bank-related business operators that raised an objection (with reasonable grounds) to the content of the operational rules, to their total number, is at or below the ratio specified by Cabinet Order"]
def «第八号_異議の割合が政令で定める割合以下» («第八号の政令で定める割合» : Rat) (w : «第五十二条の六十二の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  «異議を述べた銀行業関係業者の割合» w «申請» ≤ «政令で定める割合» «第八号の政令で定める割合»

instance (r : Rat) (w : «第五十二条の六十二の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («第八号_異議の割合が政令で定める割合以下» r w a) := by
  unfold «第八号_異議の割合が政令で定める割合以下»; infer_instance

/-! ## 第一項 -/

/-- 第一項各号: 次に掲げる要件をすべて備える。 -/
@[provision "52_62/1", term "次に掲げる要件を備える"
    en "meets the following requirements"]
def «指定の要件を備える» («基準日» : Date) («第八号の政令で定める割合» : Rat) (w : «第五十二条の六十二の事実»)
    («申請者» : Ref «民法».«人») («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  «第一号_法人である» w «申請者» ∧
  «第二号_取消しから五年を経過しない者でない» «基準日» w «申請者» ∧
  «第三号_罰金の刑から五年を経過しない者でない» «基準日» w «申請者» ∧
  «第四号_欠格役員がない» «基準日» w «申請者» ∧
  «第五号_経理的及び技術的な基礎» w «申請者» ∧
  «第六号_構成が公正な実施に支障を及ぼすおそれがない» w «申請者» ∧
  «第七号_業務規程» w «申請者» ∧
  «第八号_異議の割合が政令で定める割合以下» «第八号の政令で定める割合» w «申請»

instance («基準日» : Date) (r : Rat) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人»)
    (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («指定の要件を備える» «基準日» r w p a) := by
  unfold «指定の要件を備える»; infer_instance

/-- 第一項・第四項: 内閣総理大臣は、次に掲げる要件を備える者を、その申請により、紛争解決等業務を
行う者として、紛争解決等業務の種別ごとに指定することができる。 -/
@[provision "52_62/1", term "内閣総理大臣は、次に掲げる要件を備える者を、その申請により、紛争解決等業務を行う者として、指定することができる" actor "内閣総理大臣"
    en "the Prime Minister may, upon application, designate a person meeting the following requirements as a person conducting dispute resolution services"]
def «指定することができる» («基準日» : Date) («第八号の政令で定める割合» : Rat) (w : «第五十二条の六十二の事実»)
    («申請者» : Ref «民法».«人») («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  «指定申請者» w «申請者» «申請» ∧ «指定の要件を備える» «基準日» «第八号の政令で定める割合» w «申請者» «申請»

instance («基準日» : Date) (r : Rat) (w : «第五十二条の六十二の事実») (p : Ref «民法».«人»)
    (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («指定することができる» «基準日» r w p a) := by
  unfold «指定することができる»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 前項の申請をしようとする者は、あらかじめ、内閣府令で定めるところにより、銀行業関係
業者に対し、業務規程の内容を説明し、異議がないかどうかの意見（異議がある場合には、その理由を
含む。）を聴取し、及びその結果を記載した書類を作成しなければならない。申請をした者が負い、申請の日に先立つて
行う（特定の者に対して負うものではない。）。 -/
@[provision "52_62/2", term "前項の申請をしようとする者は、あらかじめ、内閣府令で定めるところにより、銀行業関係業者に対し、業務規程の内容を説明し、これについて異議がないかどうかの意見（異議がある場合には、その理由を含む。）を聴取し、及びその結果を記載した書類を作成しなければならない"
    en "a person intending to file the application must in advance, as prescribed by Cabinet Office Ordinance, explain the content of the operational rules to bank-related business operators, hear their opinions on whether there are objections (including reasons), and prepare a document stating the results"]
def «意見聴取義務» (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «指定申請者» w «申請者» «申請» then
    some { obligor := .person «申請者», owedTo := .none, deadline := .inAdvanceOf (w.«指定の申請の日» «申請») }
  else none

/-- 第二項: 内閣府令で定めるところによる。府令への委任事項であり、府令が符号化されるまでは入力とする。 -/
@[provision "52_62/2", term "内閣府令で定めるところにより"
    en "as prescribed by Cabinet Office Ordinance" status "delegated"]
def «内閣府令で定めるところによる意見聴取» (w : «第五十二条の六十二の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  w.«内閣府令で定めるところによる» «申請» = true

instance (w : «第五十二条の六十二の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («内閣府令で定めるところによる意見聴取» w a) := by
  unfold «内閣府令で定めるところによる意見聴取»; infer_instance

/-- 第二項: すべての銀行業関係業者（状況の人のうち）に対し、業務規程の内容を説明し、意見を聴取した。 -/
@[provision "52_62/2", term "銀行業関係業者に対し、業務規程の内容を説明し、これについて異議がないかどうかの意見（異議がある場合には、その理由を含む。）を聴取し"
    en "explained the content of the operational rules to bank-related business operators and heard their opinions"]
def «銀行業関係業者に説明し意見を聴取した» (w : «第五十二条の六十二の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  ∀ p ∈ w.«この状況の人», «銀行法».«銀行業関係業者» w.«to電子決済等取扱業の事実» p →
    w.«業務規程の内容を説明した» «申請» p = true ∧ w.«意見を聴取した» «申請» p = true

instance (w : «第五十二条の六十二の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («銀行業関係業者に説明し意見を聴取した» w a) := by
  unfold «銀行業関係業者に説明し意見を聴取した»; infer_instance

/-- 第二項の義務を満たす: 申請に先立ち、内閣府令で定めるところにより、銀行業関係業者に説明し
意見を聴取し、その結果を記載した書類を作成した。 -/
@[provision "52_62/2"]
def «意見聴取義務を満たす» (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  ∀ d ∈ («意見聴取義務» w «申請者» «申請»).toList,
    (∃ f ∈ (w.«意見聴取の日» «申請»).toList, d.deadline.metBy f false = true) ∧
    «銀行業関係業者に説明し意見を聴取した» w «申請» ∧
    w.«結果を記載した書類を作成した» «申請» = true ∧
    «内閣府令で定めるところによる意見聴取» w «申請»

instance (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («意見聴取義務を満たす» w p a) := by
  unfold «意見聴取義務を満たす»; infer_instance

/-! ## 第三項・第五項 -/

/-- 第三項: 内閣総理大臣は、第一項の規定による指定をしようとするときは、同項第五号から第七号までに
掲げる要件（紛争解決手続の業務に係る部分に限る。）に該当していることについて、あらかじめ、
法務大臣に協議しなければならない。指定の権限を第五十九条により行う行政機関が法務大臣に対して負う。 -/
@[provision "52_62/3", term "内閣総理大臣は、第一項の規定による指定をしようとするときは、同項第五号から第七号までに掲げる要件（紛争解決手続の業務に係る部分に限り、同号に掲げる要件にあつては、第五十二条の六十七第四項各号及び第五項各号に掲げる基準に係るものに限る。）に該当していることについて、あらかじめ、法務大臣に協議しなければならない" actor "内閣総理大臣"
    en "when intending to make the designation under paragraph 1, the Prime Minister must consult the Minister of Justice in advance on whether the requirements in items 5 to 7 of that paragraph are met (limited as stated)"]
def «法務大臣への協議義務» (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «指定申請者» w «申請者» «申請» then
    (w.«指定の日» «申請»).map fun d =>
      { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の六十二第一項の指定の権限» «申請者»)
        owedTo := .organ «法務省設置法».«法務大臣», deadline := .inAdvanceOf d }
  else none

/-- 第三項の義務を満たす: 指定に先立ち、所定の要件について法務大臣に協議した。 -/
@[provision "52_62/3"]
def «法務大臣への協議義務を満たす» (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  ∀ d ∈ («法務大臣への協議義務» w «申請者» «申請»).toList,
    (∃ f ∈ (w.«法務大臣に協議した日» «申請»).toList, d.deadline.metBy f false = true) ∧
    w.«協議が第五号から第七号までの要件に係る» «申請» = true

instance (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («法務大臣への協議義務を満たす» w p a) := by
  unfold «法務大臣への協議義務を満たす»; infer_instance

/-- 第五項: 内閣総理大臣は、第一項の規定による指定をしたときは、指定紛争解決機関の商号又は名称
及び主たる営業所又は事務所の所在地、当該指定に係る紛争解決等業務の種別並びに当該指定をした日を
官報で告示しなければならない。告示の権限を第五十九条により行う行政機関が負い、特定の者に対して負うものでは
ない。期限の定めはないので `.continuing` とする。 -/
@[provision "52_62/5", term "内閣総理大臣は、第一項の規定による指定をしたときは、指定紛争解決機関の商号又は名称及び主たる営業所又は事務所の所在地、当該指定に係る紛争解決等業務の種別並びに当該指定をした日を官報で告示しなければならない" actor "内閣総理大臣"
    en "when the Prime Minister has made the designation under paragraph 1, the Prime Minister must give public notice in the Official Gazette of the trade name or name and the location of the principal office of the designated dispute resolution organization, the type of services covered and the date of designation"]
def «指定の告示義務» (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «指定申請者» w «申請者» «申請» then
    (w.«指定の日» «申請»).map fun _ =>
      { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の六十二第五項の告示の権限» «申請者»)
        owedTo := .none, deadline := .continuing }
  else none

/-- 第五項の義務を満たす: 所定の事項をすべて官報で告示した。 -/
@[provision "52_62/5"]
def «指定の告示義務を満たす» (w : «第五十二条の六十二の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  ∀ d ∈ («指定の告示義務» w «申請者» «申請»).toList,
    (∃ f ∈ (w.«官報で告示した日» «申請»).toList, d.deadline.metBy f (w.«官報で告示した日» «申請»).isSome = true) ∧
    w.«告示が商号又は名称を含む» «申請» = true ∧ w.«告示が主たる営業所又は事務所の所在地を含む» «申請» = true ∧
    w.«告示が種別を含む» «申請» = true ∧ w.«告示が指定をした日を含む» «申請» = true

instance (w : «第五十二条の六十二の事実») (p : Ref «民法».«人») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («指定の告示義務を満たす» w p a) := by
  unfold «指定の告示義務を満たす»; infer_instance

end «銀行法»
