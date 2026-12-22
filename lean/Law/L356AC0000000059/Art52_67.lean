import Horei
import Law.L323AC0000000120.Organs
import Law.L411AC0000000093.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_73
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の六十七（業務規程）

第一項（指定紛争解決機関の業務規程の作成義務と記載事項、第一号〜第八号）、第二項（手続実施
基本契約の内容とすべき事項、第一号〜第十一号）、第三項（手続実施基本契約の締結の申込みを拒否
してはならない旨）、第四項（紛争解決等業務の実施に関する業務規程の基準、第一号〜第十四号）、
第五項（負担金及び料金に関する業務規程の基準）、第六項（特別調停案の定義と加入銀行業関係業者の
受諾義務の例外、第一号〜第四号）、第七項（業務規程の変更の認可）、第八項（認可に先立つ法務大臣
への協議の義務）を符号化する。

* 業務規程・手続実施基本契約がある事項を定め、又は内容とするかは、その業務規程についての入力
  （`Bool`）とする。第二項各号の「…しなければならないこと」「拒んではならないこと」は契約の
  内容とすべき事項であり、この条が直接課す義務ではない。
* 第三項は、業務規程に定めるべき内容（申込みを拒否してはならないこと）と、その内容に従えば
  拒否できない場合（`«締結の申込みを拒否してはならない»`）の両方として置く。
* 第六項の「加入銀行業関係業者」は第五十二条の七十三の `«加入銀行業関係業者»`（第五十二条の六十五第二項）を
  和解案が提示された申立てについて呼ぶ。「一月を経過する日」は知つた日から初日不算入で数えた一月の末日
  （`Period.lastDay`）とする。
* 委任事項（第一項第八号、第二項第十一号、第四項第三号の実質的支配者等・子会社等）は
  `status "delegated"`、判断を要する事項（第三項の「確実でないと見込まれる」、第五項第二号の
  「著しく不当」、第二項第五号・第四項第五号の「相当」）は `status "open"` の入力とする。

関係による符号化（`Horei.Relation`）:

* 業務規程は実体（`«第五十二条の六十七の業務規程»`。変更により別の業務規程となる。）であり、各号の事項を
  定めているか、手続実施基本契約の内容、第四項・第五項の基準に係る定めは、その業務規程についての事実である。
  指定紛争解決機関は人であり、その者が定めている業務規程（`«第五十二条の六十七_定めている業務規程»`）と、
  料金を徴収するかはその者についての事実である。参照版の `«業務規程を定める者»`（機関の `«主体»` を含む記録）、
  `«業務規程»`・`«手続実施基本契約の内容»`・`«紛争解決等業務の実施に関する定め»` の記録は、これらの事実に
  分解した。
* 第四項第三号の実質的支配者等・子会社等は、その者と指定紛争解決機関の間の関係（内閣府令への委任事項）とし、
  機関がその者を当事者とする紛争について紛争解決手続の業務を行うこととしているかは機関とその者の間の事実と
  する。該当する者は状況の人（`«この状況の人»`）から探す（参照版の `«関係を有する者»` の一覧は廃した。）。
* 第三項の締結の申込みは実体（申込みをした者、義務を履行することが確実でないと見込まれるか）とし、申込みを受けた指定紛争解決機関は規定の引数
  とする。
* 第六項の和解案は実体であり、提示された申立て（第五十二条の七十三の申立て）、顧客の受諾、受諾を知つた日、
  訴訟の提起・取下げはその和解案の事実である。第四号の当事者間の合意（仲裁合意であるか）と成立した和解又は
  調停は実体であり、当該紛争解決手続が行われている紛争（第二条の `«苦情又は紛争»`）についての一覧が挙げる。
  和解又は調停が当該和解案によるものかは、和解又は調停と和解案の間の関係である。
* 第六項の受諾の義務は、当事者である加入銀行業関係業者が、手続実施基本契約の相手方である指定紛争解決機関
  （申立先）に対して負うものとする（第二項第五号の内容とする手続実施基本契約による。）。期限の定めがないので
  `.continuing` とする。
* 第七項の変更は実体（認可の日、法務大臣に協議した日、協議の対象）とし、変更をする指定紛争解決機関は規定の引数とする。認可は内閣総理大臣の
  権限（`«第五十二条の六十七第七項の認可の権限»`）であり、第八項の協議の義務は、第五十九条によりその権限を行う
  行政機関が法務大臣（`«法務省設置法».«法務大臣»`）に対して負う（あらかじめ: `.inAdvanceOf` 認可の日）。

未符号化の参照先（プレースホルダー）:
* 仲裁法（平成十五年法律第百三十八号）第二条第一項の仲裁合意。
* 司法書士法第三条第一項第七号・同条第二項（第四項第四号）は、業務規程が定める措置の範囲の
  説明としてのみ現れ、措置を定めているかの入力に含めて問う。
-/

-- lint: allow party 52_67/4/3 第三号の「内閣府令で定める者」は指定紛争解決機関の実質的支配者等・子会社等をいう委任語であり、第五十二条の二の外国銀行グループに属する内閣府令で定める者とは別の委任。委任事項として入力に問う。

-- lint: allow reference 52_67/8 協議の対象は業務規程が第四項各号及び第五項各号の基準に適合していることであり、その判断は協議の内容に属する。協議がその事項について行われたかを入力として問う。

-- lint: allow reference 52_67/4/11 第十一号は業務規程が秘密の取扱いの方法を定めているかの基準であり、手続実施記録（第五十二条の七十三第九項）は保持すべき秘密の所在の説明にとどまる。個々の記録の事実は判断に用いない。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

-- lint: allow subject 52_67/5 第五項の「第一項第四号」は規定の参照（第一項第四号及び第五号に掲げる事項）であつて義務を負う者ではない。lint が挙げる «第一項第四号» は各法の号の定義で、人の定義ではない。

/-! ## 事実 -/

/-- 第一項: 指定紛争解決機関が定める一の業務規程（変更されたものは別の業務規程とする。）。 -/
@[provision "52_67/1", term "業務規程" en "operational rules", entity]
structure «第五十二条の六十七の業務規程» where
  deriving Repr, DecidableEq

/-- 第三項: 銀行業関係業者からの一の手続実施基本契約の締結の申込み。 -/
@[provision "52_67/3", term "手続実施基本契約の締結の申込み" en "application to conclude a basic procedure implementation contract", entity]
structure «第五十二条の六十七第三項の締結の申込み» where
  deriving Repr, DecidableEq

/-- 第一項〜第五項の判断に必要な、指定紛争解決機関とその業務規程、関係を有する者及び締結の申込みに関する事実。 -/
@[provision "52_67", situation]
structure «第五十二条の六十七の業務規程の事実» extends «指定紛争解決機関の業務の事実» where
  /-- 第一項: その者が定めている業務規程（定めていなければ none）。 -/
  «第五十二条の六十七_定めている業務規程» :
    («指定紛争解決機関» : Ref «民法».«人») → Option (Ref «第五十二条の六十七の業務規程»)
  /-- 第一項第五号: その者が当事者から紛争解決等業務の実施に関する料金を徴収するか。 -/
  «第五十二条の六十七_当事者から料金を徴収する» : Ref «民法».«人» → Bool
  /-- 第一項第一号: 手続実施基本契約の内容に関する事項を定めているか。 -/
  «第五十二条の六十七_手続実施基本契約の内容に関する事項» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第一項第二号: 手続実施基本契約の締結に関する事項を定めているか。 -/
  «第五十二条の六十七_手続実施基本契約の締結に関する事項» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第一項第三号: 紛争解決等業務の実施に関する事項を定めているか。 -/
  «第五十二条の六十七_紛争解決等業務の実施に関する事項» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第一項第四号: 紛争解決等業務に要する費用について加入銀行業関係業者が負担する負担金に関する
  事項を定めているか。 -/
  «第五十二条の六十七_負担金に関する事項» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第一項第五号: 当事者から徴収する紛争解決等業務の実施に関する料金に関する事項を定めているか。
  料金を徴収する場合に限つて問う。 -/
  «第五十二条の六十七_当事者から徴収する料金に関する事項» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第一項第六号: 他の指定紛争解決機関その他相談、苦情の処理又は紛争の解決を実施する国の機関、
  地方公共団体、民間事業者その他の者との連携に関する事項を定めているか。 -/
  «第五十二条の六十七_連携に関する事項» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第一項第七号: 紛争解決等業務に関する苦情の処理に関する事項を定めているか。 -/
  «第五十二条の六十七_苦情の処理に関する事項» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第一項第八号: 紛争解決等業務の実施に必要な事項として内閣府令で定めるものを定めているか
  （委任事項）。 -/
  «第五十二条の六十七_紛争解決等業務の実施に必要な事項として内閣府令で定めるもの» :
    Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第二項第一号: 業務規程が定める手続実施基本契約が、指定紛争解決機関は、加入銀行業関係業者の顧客からの
  銀行業務等関連苦情の解決の申立て又は当事者からの紛争解決手続の申立てに基づき苦情処理手続又は紛争解決手続を
  開始することを内容とするか。 -/
  «第五十二条の六十七_契約第一号_手続を開始すること» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第二項第二号: 指定紛争解決機関又は紛争解決委員は、手続を開始した場合に加入銀行業関係業者にこれらの
  手続に応じるよう求めることができ、当該加入銀行業関係業者は正当な理由なくこれを拒んではならないことを
  内容とするか。 -/
  «第五十二条の六十七_契約第二号_手続に応じるよう求めることができること» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第二項第三号: 指定紛争解決機関又は紛争解決委員は、加入銀行業関係業者に対し報告又は帳簿書類その他の
  物件の提出を求めることができ、当該加入銀行業関係業者は正当な理由なくこれを拒んではならないことを内容と
  するか。 -/
  «第五十二条の六十七_契約第三号_報告又は物件の提出を求めることができること» :
    Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第二項第四号: 紛争解決委員は、和解案を作成し、当事者に対しその受諾を勧告することができることを
  内容とするか。 -/
  «第五十二条の六十七_契約第四号_和解案の受諾を勧告することができること» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第二項第五号: 紛争解決委員は、和解が成立する見込みがない場合において、相当であると認めるときは、
  特別調停案を作成し、理由を付して当事者に提示することができることを内容とするか。 -/
  «第五十二条の六十七_契約第五号_特別調停案を提示することができること» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第二項第六号: 加入銀行業関係業者は、訴訟が係属している請求を目的とする紛争解決手続が開始された
  場合には、訴訟が係属している旨、請求の理由及び訴訟の程度を報告しなければならないことを内容とするか。 -/
  «第五十二条の六十七_契約第六号_係属している訴訟の報告» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第二項第七号: 加入銀行業関係業者は、紛争解決手続の目的となつた請求に係る訴訟が提起された場合には、
  提起された旨及び請求の理由を報告しなければならないことを内容とするか。 -/
  «第五十二条の六十七_契約第七号_提起された訴訟の報告» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第二項第八号: 加入銀行業関係業者は、訴訟の程度その他の事項の報告を求められた場合には、当該事項を
  報告しなければならないことを内容とするか。 -/
  «第五十二条の六十七_契約第八号_求められた事項の報告» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第二項第九号: 加入銀行業関係業者は、第六号若しくは第七号の訴訟が裁判所に係属しなくなつた場合又は
  その訴訟について裁判が確定した場合には、その旨及びその内容を報告しなければならないことを内容とするか。 -/
  «第五十二条の六十七_契約第九号_訴訟の終了の報告» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第二項第十号: 加入銀行業関係業者は、その顧客に対し紛争解決等業務の実施について周知するため、必要な
  情報の提供その他の措置を講じなければならないことを内容とするか。 -/
  «第五十二条の六十七_契約第十号_顧客への周知の措置» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第二項第十一号: 銀行業務等関連苦情の処理又は銀行業務等関連紛争の解決の促進のために必要であるもの
  として内閣府令で定める事項を内容とするか（委任事項）。 -/
  «第五十二条の六十七_契約第十一号_内閣府令で定める事項» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第三項: 銀行業関係業者から手続実施基本契約の締結の申込みがあつた場合には、義務を履行することが
  確実でないと見込まれるときを除き、これを拒否してはならないことを内容とするか。 -/
  «第五十二条の六十七_申込みを拒否してはならないことを内容とする» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第一号: 苦情処理手続と紛争解決手続との連携を確保するための措置が講じられているか。 -/
  «第五十二条の六十七_実施第一号_連携を確保する措置» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第二号: 紛争解決委員の選任の方法及び公正な実施を妨げるおそれがある事由がある場合に当該
  紛争解決委員を排除するための方法を定めているか。 -/
  «第五十二条の六十七_実施第二号_選任及び排除の方法» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第三号: 実質的支配者等若しくは子会社等又は指定紛争解決機関が紛争解決委員に対して不当な影響を
  及ぼすことを排除するための措置が講じられているか。 -/
  «第五十二条の六十七_実施第三号_不当な影響を排除する措置» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第四号: 紛争解決委員が弁護士でない場合（司法書士法第三条第一項第七号に規定する紛争について
  同条第二項に規定する司法書士である場合を除く。）において、法令の解釈適用に関し専門的知識を必要と
  するときに、弁護士の助言を受けることができるようにするための措置を定めているか。 -/
  «第五十二条の六十七_実施第四号_弁護士の助言を受ける措置» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第五号: 紛争解決手続の実施に際して行う通知について方法を定めているか。 -/
  «第五十二条の六十七_実施第五号_通知の方法を定めている» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第五号: 定めている通知の方法が相当であるか（判断を要する事項）。 -/
  «第五十二条の六十七_実施第五号_通知の方法が相当» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第六号: 紛争解決手続の開始から終了に至るまでの標準的な手続の進行について定めているか。 -/
  «第五十二条の六十七_実施第六号_標準的な手続の進行» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第七号: 銀行業務等関連苦情の解決の申立て又は紛争解決手続の申立てをする場合の要件及び方式を
  定めているか。 -/
  «第五十二条の六十七_実施第七号_申立ての要件及び方式» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第八号: 加入銀行業関係業者から申立てを受けた場合に顧客に速やかに通知し、紛争解決手続の実施を
  依頼するか否かを確認するための手続を定めているか。 -/
  «第五十二条の六十七_実施第八号_業者からの申立ての通知及び確認» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第九号: 顧客から申立てを受けた場合に加入銀行業関係業者に速やかに通知する手続を定めているか。 -/
  «第五十二条の六十七_実施第九号_顧客からの申立ての通知» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第十号: 提出された帳簿書類その他の物件の保管、返還その他の取扱いの方法を定めているか。 -/
  «第五十二条の六十七_実施第十号_物件の取扱い» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第十一号: 陳述される意見又は提出され若しくは提示される物件に含まれる当事者又は第三者の秘密
  （第五十二条の七十三第九項に規定する手続実施記録に記載されているこれらの秘密を含む。）を、
  その性質に応じて適切に保持するための取扱いの方法を定めているか。 -/
  «第五十二条の六十七_実施第十一号_秘密の取扱い» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第十二号: 当事者が紛争解決手続を終了させるための要件及び方式を定めているか。 -/
  «第五十二条の六十七_実施第十二号_当事者による終了» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第十三号: 和解が成立する見込みがないと判断したときは速やかに手続を終了し、当事者に通知する
  ことを定めているか。 -/
  «第五十二条の六十七_実施第十三号_見込みがない場合の終了» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第十四号: 紛争解決委員、役員及び職員が知り得た秘密を確実に保持するための措置を定めているか。 -/
  «第五十二条の六十七_実施第十四号_役職員の秘密保持» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第五項第一号: 第一項第四号に規定する負担金の額又は算定方法及び支払方法を定めているか。 -/
  «第五十二条の六十七_負担金の額又は算定方法及び支払方法» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第五項第一号: 第一項第五号に規定する料金の額又は算定方法及び支払方法を定めているか。料金を
  徴収する場合に限つて問う。 -/
  «第五十二条の六十七_料金の額又は算定方法及び支払方法» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第五項第二号: 負担金額等が著しく不当なものであるか（判断を要する事項）。 -/
  «第五十二条の六十七_負担金額等が著しく不当» : Ref «第五十二条の六十七の業務規程» → Bool
  /-- 第四項第三号: その者が、その指定紛争解決機関の事業を実質的に支配し、又はその事業に重要な影響を与える
  関係にあるものとして内閣府令で定める者に該当するか（委任事項）。 -/
  «第五十二条の六十七_内閣府令で定める実質的支配者等に該当する» :
    («者» : Ref «民法».«人») → («指定紛争解決機関» : Ref «民法».«人») → Bool
  /-- 第四項第三号: その者が、その指定紛争解決機関がその事業を実質的に支配する関係にあるものとして内閣府令で
  定める者に該当するか（委任事項）。 -/
  «第五十二条の六十七_内閣府令で定める子会社等に該当する» :
    («者» : Ref «民法».«人») → («指定紛争解決機関» : Ref «民法».«人») → Bool
  /-- 第四項第三号: その指定紛争解決機関が、その者を当事者とする銀行業務等関連紛争について紛争解決手続の業務を
  行うこととしているか。 -/
  «第五十二条の六十七_当事者とする紛争について紛争解決手続の業務を行うこととしている» :
    («指定紛争解決機関» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第三項: その申込みをした者。 -/
  «第五十二条の六十七_申込者» : Ref «第五十二条の六十七第三項の締結の申込み» → Ref «民法».«人»
  /-- 第三項: 申込者が手続実施基本契約に係る債務その他の紛争解決等業務の実施に関する義務を履行することが
  確実でないと見込まれるか（判断を要する事項）。 -/
  «第五十二条の六十七_義務を履行することが確実でないと見込まれる» :
    Ref «第五十二条の六十七第三項の締結の申込み» → Bool
attribute [provision "52_67/1", term "業務規程を定め" en "the operational rules the organization has established"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_定めている業務規程»
attribute [provision "52_67/1/5", term "当事者から紛争解決等業務の実施に関する料金を徴収する" en "collects fees for the implementation of dispute resolution services from the parties"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_当事者から料金を徴収する»
attribute [provision "52_67/1/1", term "手続実施基本契約の内容に関する事項" en "matters concerning the content of the basic procedure implementation contract"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_手続実施基本契約の内容に関する事項»
attribute [provision "52_67/1/2", term "手続実施基本契約の締結に関する事項" en "matters concerning the conclusion of the basic procedure implementation contract"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_手続実施基本契約の締結に関する事項»
attribute [provision "52_67/1/3", term "紛争解決等業務の実施に関する事項" en "matters concerning the implementation of dispute resolution services"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_紛争解決等業務の実施に関する事項»
attribute [provision "52_67/1/4", term "紛争解決等業務に要する費用について加入銀行業関係業者が負担する負担金に関する事項" en "matters concerning the contributions borne by member operators for the costs of dispute resolution services"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_負担金に関する事項»
attribute [provision "52_67/1/5", term "当該料金に関する事項" en "matters concerning those fees"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_当事者から徴収する料金に関する事項»
attribute [provision "52_67/1/6", term "他の指定紛争解決機関その他相談、苦情の処理又は紛争の解決を実施する国の機関、地方公共団体、民間事業者その他の者との連携に関する事項" en "matters concerning cooperation with other designated dispute resolution organizations, national agencies, local governments, private businesses and others that provide consultation, complaint handling or dispute resolution"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_連携に関する事項»
attribute [provision "52_67/1/7", term "紛争解決等業務に関する苦情の処理に関する事項" en "matters concerning the handling of complaints about dispute resolution services"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_苦情の処理に関する事項»
attribute [provision "52_67/1/8", term "前各号に掲げるもののほか、紛争解決等業務の実施に必要な事項として内閣府令で定めるもの" en "beyond the preceding items, matters specified by Cabinet Office Order as necessary for the implementation of dispute resolution services" status "delegated"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_紛争解決等業務の実施に必要な事項として内閣府令で定めるもの»
attribute [provision "52_67/2/1", term "指定紛争解決機関は、加入銀行業関係業者の顧客からの銀行業務等関連苦情の解決の申立て又は当事者からの紛争解決手続の申立てに基づき苦情処理手続又は紛争解決手続を開始すること" en "that the organization commences complaint handling or dispute resolution procedures upon a petition from a customer or a party"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_契約第一号_手続を開始すること»
attribute [provision "52_67/2/2", term "指定紛争解決機関又は紛争解決委員は、苦情処理手続を開始し、又は加入銀行業関係業者の顧客からの申立てに基づき紛争解決手続を開始した場合において、加入銀行業関係業者にこれらの手続に応じるよう求めることができ、当該加入銀行業関係業者は、その求めがあつたときは、正当な理由なくこれを拒んではならないこと" en "that the organization or commissioner may request the member operator to respond to the procedures and the operator may not refuse without justifiable grounds"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_契約第二号_手続に応じるよう求めることができること»
attribute [provision "52_67/2/3", term "指定紛争解決機関又は紛争解決委員は、苦情処理手続又は紛争解決手続において、加入銀行業関係業者に対し、報告又は帳簿書類その他の物件の提出を求めることができ、当該加入銀行業関係業者は、その求めがあつたときは、正当な理由なくこれを拒んではならないこと" en "that the organization or commissioner may request reports or submission of books, documents and other articles and the operator may not refuse without justifiable grounds"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_契約第三号_報告又は物件の提出を求めることができること»
attribute [provision "52_67/2/4", term "紛争解決委員は、紛争解決手続において、銀行業務等関連紛争の解決に必要な和解案を作成し、当事者に対し、その受諾を勧告することができること" en "that the commissioner may prepare a settlement proposal and recommend its acceptance to the parties"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_契約第四号_和解案の受諾を勧告することができること»
attribute [provision "52_67/2/5", term "銀行業務等関連紛争の解決のために必要な特別調停案を作成し、理由を付して当事者に提示することができる" en "may prepare a special conciliation proposal necessary for resolving the dispute and present it to the parties with reasons"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_契約第五号_特別調停案を提示することができること»
attribute [provision "52_67/2/6", term "加入銀行業関係業者は、訴訟が係属している請求を目的とする紛争解決手続が開始された場合には、当該訴訟が係属している旨、当該訴訟における請求の理由及び当該訴訟の程度を指定紛争解決機関に報告しなければならないこと" en "that the member operator must report pending litigation, the grounds of the claim and the stage of the litigation"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_契約第六号_係属している訴訟の報告»
attribute [provision "52_67/2/7", term "加入銀行業関係業者は、紛争解決手続の目的となつた請求に係る訴訟が提起された場合には、当該訴訟が提起された旨及び当該訴訟における請求の理由を指定紛争解決機関に報告しなければならないこと" en "that the member operator must report the filing of a lawsuit and the grounds of the claim"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_契約第七号_提起された訴訟の報告»
attribute [provision "52_67/2/8", term "前二号に規定する場合のほか、加入銀行業関係業者は、紛争解決手続の目的となつた請求に係る訴訟に関し、当該訴訟の程度その他の事項の報告を求められた場合には、当該事項を指定紛争解決機関に報告しなければならないこと" en "that the member operator must report the stage of the litigation and other matters when requested"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_契約第八号_求められた事項の報告»
attribute [provision "52_67/2/9", term "その旨及びその内容を指定紛争解決機関に報告しなければならない" en "must report that fact and its content to the designated dispute resolution organization"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_契約第九号_訴訟の終了の報告»
attribute [provision "52_67/2/10", term "加入銀行業関係業者は、その顧客に対し指定紛争解決機関による紛争解決等業務の実施について周知するため、必要な情報の提供その他の措置を講じなければならないこと" en "that the member operator must provide necessary information and take other measures to inform its customers of the dispute resolution services"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_契約第十号_顧客への周知の措置»
attribute [provision "52_67/2/11", term "前各号に掲げるもののほか、銀行業務等関連苦情の処理又は銀行業務等関連紛争の解決の促進のために必要であるものとして内閣府令で定める事項" en "beyond the preceding items, matters specified by Cabinet Office Order as necessary for promoting complaint handling or dispute resolution" status "delegated"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_契約第十一号_内閣府令で定める事項»
attribute [provision "52_67/3", term "銀行業関係業者から手続実施基本契約の締結の申込みがあつた場合には、当該銀行業関係業者が手続実施基本契約に係る債務その他の紛争解決等業務の実施に関する義務を履行することが確実でないと見込まれるときを除き、これを拒否してはならないことを内容とする" en "provides that, when a bank-related operator applies to conclude a basic procedure implementation contract, the application may not be refused unless the operator is expected not to perform its obligations with certainty"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_申込みを拒否してはならないことを内容とする»
attribute [provision "52_67/3", term "銀行業関係業者から手続実施基本契約の締結の申込みがあつた" en "a bank-related operator has applied to conclude a basic procedure implementation contract (the applicant)"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_申込者»
attribute [provision "52_67/3", term "当該銀行業関係業者が手続実施基本契約に係る債務その他の紛争解決等業務の実施に関する義務を履行することが確実でないと見込まれる" en "the operator is expected not to perform with certainty its obligations under the contract and other obligations concerning dispute resolution services" status "open"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_義務を履行することが確実でないと見込まれる»
attribute [provision "52_67/4/1", term "苦情処理手続と紛争解決手続との連携を確保するための措置が講じられていること" en "that measures are in place to ensure coordination between complaint handling and dispute resolution procedures"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第一号_連携を確保する措置»
attribute [provision "52_67/4/2", term "紛争解決委員の選任の方法及び紛争解決委員が銀行業務等関連紛争の当事者と利害関係を有することその他の紛争解決手続の公正な実施を妨げるおそれがある事由がある場合において、当該紛争解決委員を排除するための方法を定めていること" en "that it provides for the method of appointing commissioners and of excluding a commissioner where there are grounds that may impair a fair procedure"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第二号_選任及び排除の方法»
attribute [provision "52_67/4/4", term "紛争解決委員が弁護士でない場合（司法書士法（昭和二十五年法律第百九十七号）第三条第一項第七号に規定する紛争について行う紛争解決手続において、紛争解決委員が同条第二項に規定する司法書士である場合を除く。）において、紛争解決手続の実施に当たり法令の解釈適用に関し専門的知識を必要とするときに、弁護士の助言を受けることができるようにするための措置を定めていること" en "that it provides for measures enabling a commissioner who is not an attorney to receive advice from an attorney when specialized legal knowledge is needed"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第四号_弁護士の助言を受ける措置»
attribute [provision "52_67/4/6", term "紛争解決手続の開始から終了に至るまでの標準的な手続の進行について定めていること" en "that it provides for the standard progress of the procedure from commencement to termination"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第六号_標準的な手続の進行»
attribute [provision "52_67/4/7", term "加入銀行業関係業者の顧客が指定紛争解決機関に対し銀行業務等関連苦情の解決の申立てをする場合又は銀行業務等関連紛争の当事者が指定紛争解決機関に対し紛争解決手続の申立てをする場合の要件及び方式を定めていること" en "that it provides for the requirements and formalities for filing a complaint or a petition for dispute resolution"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第七号_申立ての要件及び方式»
attribute [provision "52_67/4/8", term "指定紛争解決機関が加入銀行業関係業者から紛争解決手続の申立てを受けた場合において、銀行業務等関連紛争の他方の当事者となる当該加入銀行業関係業者の顧客に対し、速やかにその旨を通知するとともに、当該顧客がこれに応じて紛争解決手続の実施を依頼するか否かを確認するための手続を定めていること" en "that it provides for procedures to promptly notify the customer and confirm whether the customer requests dispute resolution when a member operator files a petition"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第八号_業者からの申立ての通知及び確認»
attribute [provision "52_67/4/10", term "紛争解決手続において提出された帳簿書類その他の物件の保管、返還その他の取扱いの方法を定めていること" en "that it provides for the custody, return and other handling of submitted books, documents and other articles"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第十号_物件の取扱い»
attribute [provision "52_67/4/12", term "銀行業務等関連紛争の当事者が紛争解決手続を終了させるための要件及び方式を定めていること" en "that it provides for the requirements and formalities for the parties to terminate the dispute resolution procedure"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第十二号_当事者による終了»
attribute [provision "52_67/4/13", term "紛争解決委員が紛争解決手続によつては銀行業務等関連紛争の当事者間に和解が成立する見込みがないと判断したときは、速やかに当該紛争解決手続を終了し、その旨を銀行業務等関連紛争の当事者に通知することを定めていること" en "that it provides that the procedure is promptly terminated and the parties notified when a settlement is judged unlikely"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第十三号_見込みがない場合の終了»
attribute [provision "52_67/4/14", term "指定紛争解決機関の紛争解決委員、役員及び職員について、これらの者が紛争解決等業務に関して知り得た秘密を確実に保持するための措置を定めていること" en "that it provides for measures to ensure that commissioners, officers and employees keep secrets learned in dispute resolution services"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第十四号_役職員の秘密保持»
attribute [provision "52_67/4/3", term "当該実質的支配者等若しくは当該子会社等又は指定紛争解決機関が紛争解決委員に対して不当な影響を及ぼすことを排除するための措置が講じられている" en "measures are in place to prevent the substantial controller, subsidiary or organization from exerting undue influence on commissioners"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第三号_不当な影響を排除する措置»
attribute [provision "52_67/4/5", term "紛争解決手続の実施に際して行う通知について相当な方法を定めている" en "provides for appropriate methods of notice in dispute resolution procedures"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第五号_通知の方法を定めている»
attribute [provision "52_67/4/5", term "相当な方法" en "appropriate method" status "open"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第五号_通知の方法が相当»
attribute [provision "52_67/4/9", term "速やかにその旨を通知する手続を定めている" en "provides for procedures to promptly notify the member operator"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第九号_顧客からの申立ての通知»
attribute [provision "52_67/4/11", term "当該秘密の性質に応じてこれを適切に保持するための取扱いの方法を定めている" en "provides for methods of handling that appropriately keep the secrets according to their nature"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_実施第十一号_秘密の取扱い»
attribute [provision "52_67/5/1", term "第一項第四号に規定する負担金" "の額又は算定方法及び支払方法" en "the amount or calculation method and the payment method of the contributions under paragraph 1, item 4"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_負担金の額又は算定方法及び支払方法»
attribute [provision "52_67/5/1", term "同項第五号に規定する料金の額又は算定方法及び支払方法" en "the amount or calculation method and the payment method of the fees under item 5 of that paragraph"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_料金の額又は算定方法及び支払方法»
attribute [provision "52_67/5/2", term "負担金額等が著しく不当" en "the contribution amounts, etc. are grossly unreasonable" status "open"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_負担金額等が著しく不当»
attribute [provision "52_67/4/3", term "指定紛争解決機関の実質的支配者等（指定紛争解決機関の株式の所有、指定紛争解決機関に対する融資その他の事由を通じて指定紛争解決機関の事業を実質的に支配し、又はその事業に重要な影響を与える関係にあるものとして内閣府令で定める者をいう" en "is a substantial controller, etc. of the organization (a person specified by Cabinet Office Order as substantially controlling or materially influencing its business)" status "delegated"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_内閣府令で定める実質的支配者等に該当する»
attribute [provision "52_67/4/3", term "指定紛争解決機関の子会社等（指定紛争解決機関が株式の所有その他の事由を通じてその事業を実質的に支配する関係にあるものとして内閣府令で定める者をいう" en "is a subsidiary, etc. of the organization (a person whose business the organization substantially controls, as specified by Cabinet Office Order)" status "delegated"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_内閣府令で定める子会社等に該当する»
attribute [provision "52_67/4/3", term "銀行業務等関連紛争の当事者とする銀行業務等関連紛争について紛争解決手続の業務を行うこととしている" en "conducts dispute resolution procedures for banking-related disputes to which the person is a party"] «銀行法».«第五十二条の六十七の業務規程の事実».«第五十二条の六十七_当事者とする紛争について紛争解決手続の業務を行うこととしている»

/-! ## 第一項 業務規程の作成義務 -/

/-- 第一項第一号: 手続実施基本契約の内容に関する事項。 -/
@[provision "52_67/1/1", term "手続実施基本契約の内容に関する事項" en "matters concerning the content of the basic procedure implementation contract"]
def «第一項第一号の事項» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_手続実施基本契約の内容に関する事項» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第一項第一号の事項» w k) := by
  unfold «第一項第一号の事項»; infer_instance

/-- 第一項第二号: 手続実施基本契約の締結に関する事項。 -/
@[provision "52_67/1/2", term "手続実施基本契約の締結に関する事項" en "matters concerning the conclusion of the basic procedure implementation contract"]
def «第一項第二号の事項» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_手続実施基本契約の締結に関する事項» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第一項第二号の事項» w k) := by
  unfold «第一項第二号の事項»; infer_instance

/-- 第一項第三号: 紛争解決等業務の実施に関する事項。 -/
@[provision "52_67/1/3", term "紛争解決等業務の実施に関する事項" en "matters concerning the implementation of dispute resolution services"]
def «第一項第三号の事項» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_紛争解決等業務の実施に関する事項» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第一項第三号の事項» w k) := by
  unfold «第一項第三号の事項»; infer_instance

/-- 第一項第四号: 紛争解決等業務に要する費用について加入銀行業関係業者が負担する負担金に関する
事項。 -/
@[provision "52_67/1/4", term "紛争解決等業務に要する費用について加入銀行業関係業者が負担する負担金に関する事項" en "matters concerning the contributions borne by member operators for the costs of dispute resolution services"]
def «第一項第四号の事項» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_負担金に関する事項» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第一項第四号の事項» w k) := by
  unfold «第一項第四号の事項»; infer_instance

/-- 第一項第五号: 当事者から紛争解決等業務の実施に関する料金を徴収する場合にあつては、当該料金に
関する事項。徴収しない場合は定めることを要しない。 -/
@[provision "52_67/1/5", term "当事者から紛争解決等業務の実施に関する料金を徴収する場合にあつては、当該料金に関する事項" en "where fees for dispute resolution services are collected from the parties, matters concerning those fees"]
def «第一項第五号の事項» (w : «第五十二条の六十七の業務規程の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_当事者から料金を徴収する» «指定紛争解決機関» = true →
    w.«第五十二条の六十七_当事者から徴収する料金に関する事項» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (a : Ref «民法».«人»)
    (k : Ref «第五十二条の六十七の業務規程») : Decidable («第一項第五号の事項» w a k) := by
  unfold «第一項第五号の事項»; infer_instance

/-- 第一項第六号: 他の指定紛争解決機関その他相談、苦情の処理又は紛争の解決を実施する国の機関、
地方公共団体、民間事業者その他の者との連携に関する事項。 -/
@[provision "52_67/1/6", term "他の指定紛争解決機関その他相談、苦情の処理又は紛争の解決を実施する国の機関、地方公共団体、民間事業者その他の者との連携に関する事項" en "matters concerning cooperation with other designated dispute resolution organizations and other bodies"]
def «第一項第六号の事項» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_連携に関する事項» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第一項第六号の事項» w k) := by
  unfold «第一項第六号の事項»; infer_instance

/-- 第一項第七号: 紛争解決等業務に関する苦情の処理に関する事項。 -/
@[provision "52_67/1/7", term "紛争解決等業務に関する苦情の処理に関する事項" en "matters concerning the handling of complaints about dispute resolution services"]
def «第一項第七号の事項» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_苦情の処理に関する事項» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第一項第七号の事項» w k) := by
  unfold «第一項第七号の事項»; infer_instance

/-- 第一項第八号: 前各号に掲げるもののほか、紛争解決等業務の実施に必要な事項として内閣府令で定める
もの（委任事項。内閣府令が符号化されるまでは入力とする。）。 -/
@[provision "52_67/1/8", term "前各号に掲げるもののほか、紛争解決等業務の実施に必要な事項として内閣府令で定めるもの" en "beyond the preceding items, matters specified by Cabinet Office Order as necessary for dispute resolution services" status "delegated"]
def «第一項第八号の事項» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_紛争解決等業務の実施に必要な事項として内閣府令で定めるもの» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第一項第八号の事項» w k) := by
  unfold «第一項第八号の事項»; infer_instance

/-- 第一項: 業務規程が次に掲げる事項（第一号〜第八号）をすべて定めている。 -/
@[provision "52_67/1", term "次に掲げる事項に関する業務規程を定め" en "establishes operational rules on the following matters"]
def «第一項各号の事項を定めている» (w : «第五十二条の六十七の業務規程の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  «第一項第一号の事項» w «業務規程» ∧ «第一項第二号の事項» w «業務規程» ∧
  «第一項第三号の事項» w «業務規程» ∧ «第一項第四号の事項» w «業務規程» ∧
  «第一項第五号の事項» w «指定紛争解決機関» «業務規程» ∧ «第一項第六号の事項» w «業務規程» ∧
  «第一項第七号の事項» w «業務規程» ∧ «第一項第八号の事項» w «業務規程»

instance (w : «第五十二条の六十七の業務規程の事実») (a : Ref «民法».«人»)
    (k : Ref «第五十二条の六十七の業務規程») : Decidable («第一項各号の事項を定めている» w a k) := by
  unfold «第一項各号の事項を定めている»; infer_instance

/-- 第一項: 指定紛争解決機関は、次に掲げる事項に関する業務規程を定めなければならない。期限の定めは
ないので `.continuing` とし、当該機関が負い、特定の者に対して負うものではない。 -/
@[provision "52_67/1", term "指定紛争解決機関は、次に掲げる事項に関する業務規程を定めなければならない" en "a designated dispute resolution organization must establish operational rules on the following matters"]
def «業務規程の作成義務» (w : «第五十二条の六十七の業務規程の事実») («指定紛争解決機関» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» then
    some { obligor := .person «指定紛争解決機関», owedTo := .none, deadline := .continuing }
  else none

/-! ## 第二項 手続実施基本契約の内容 -/

/-- 第二項第一号: 申立てに基づき苦情処理手続又は紛争解決手続を開始すること。 -/
@[provision "52_67/2/1", term "指定紛争解決機関は、加入銀行業関係業者の顧客からの銀行業務等関連苦情の解決の申立て又は当事者からの紛争解決手続の申立てに基づき苦情処理手続又は紛争解決手続を開始すること" en "that the organization commences complaint handling or dispute resolution procedures upon a petition"]
def «第二項第一号の内容» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_契約第一号_手続を開始すること» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第二項第一号の内容» w k) := by
  unfold «第二項第一号の内容»; infer_instance

/-- 第二項第二号: 手続に応じるよう求めることができ、加入銀行業関係業者は正当な理由なくこれを
拒んではならないこと。 -/
@[provision "52_67/2/2", term "指定紛争解決機関又は紛争解決委員は、苦情処理手続を開始し、又は加入銀行業関係業者の顧客からの申立てに基づき紛争解決手続を開始した場合において、加入銀行業関係業者にこれらの手続に応じるよう求めることができ、当該加入銀行業関係業者は、その求めがあつたときは、正当な理由なくこれを拒んではならないこと" en "that the member operator may be requested to respond to the procedures and may not refuse without justifiable grounds"]
def «第二項第二号の内容» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_契約第二号_手続に応じるよう求めることができること» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第二項第二号の内容» w k) := by
  unfold «第二項第二号の内容»; infer_instance

/-- 第二項第三号: 報告又は帳簿書類その他の物件の提出を求めることができ、加入銀行業関係業者は
正当な理由なくこれを拒んではならないこと。 -/
@[provision "52_67/2/3", term "指定紛争解決機関又は紛争解決委員は、苦情処理手続又は紛争解決手続において、加入銀行業関係業者に対し、報告又は帳簿書類その他の物件の提出を求めることができ、当該加入銀行業関係業者は、その求めがあつたときは、正当な理由なくこれを拒んではならないこと" en "that the member operator may be requested to report or submit articles and may not refuse without justifiable grounds"]
def «第二項第三号の内容» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_契約第三号_報告又は物件の提出を求めることができること» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第二項第三号の内容» w k) := by
  unfold «第二項第三号の内容»; infer_instance

/-- 第二項第四号: 紛争解決委員は、和解案を作成し、その受諾を勧告することができること。 -/
@[provision "52_67/2/4", term "紛争解決委員は、紛争解決手続において、銀行業務等関連紛争の解決に必要な和解案を作成し、当事者に対し、その受諾を勧告することができること" en "that the commissioner may prepare a settlement proposal and recommend its acceptance"]
def «第二項第四号の内容» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_契約第四号_和解案の受諾を勧告することができること» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第二項第四号の内容» w k) := by
  unfold «第二項第四号の内容»; infer_instance

/-- 第二項第五号: 紛争解決委員は、前号の和解案の受諾の勧告によつては和解が成立する見込みがない
場合において、事案の性質、当事者の意向、当事者の手続追行の状況その他の事情に照らして相当である
と認めるときは、特別調停案を作成し、理由を付して当事者に提示することができること。 -/
@[provision "52_67/2/5", term "紛争解決委員は、紛争解決手続において、前号の和解案の受諾の勧告によつては当事者間に和解が成立する見込みがない場合において、事案の性質、当事者の意向、当事者の手続追行の状況その他の事情に照らして相当であると認めるときは、銀行業務等関連紛争の解決のために必要な特別調停案を作成し、理由を付して当事者に提示することができること" en "that the commissioner may, where settlement through the proposal is unlikely and it is found appropriate, prepare a special conciliation proposal and present it with reasons"]
def «第二項第五号の内容» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  «第二項第四号の内容» w «業務規程» ∧
    w.«第五十二条の六十七_契約第五号_特別調停案を提示することができること» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第二項第五号の内容» w k) := by
  unfold «第二項第五号の内容»; infer_instance

/-- 第二項第六号: 訴訟が係属している請求を目的とする紛争解決手続が開始された場合の報告。 -/
@[provision "52_67/2/6", term "加入銀行業関係業者は、訴訟が係属している請求を目的とする紛争解決手続が開始された場合には、当該訴訟が係属している旨、当該訴訟における請求の理由及び当該訴訟の程度を指定紛争解決機関に報告しなければならないこと" en "that the member operator must report pending litigation"]
def «第二項第六号の内容» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_契約第六号_係属している訴訟の報告» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第二項第六号の内容» w k) := by
  unfold «第二項第六号の内容»; infer_instance

/-- 第二項第七号: 紛争解決手続の目的となつた請求に係る訴訟が提起された場合の報告。 -/
@[provision "52_67/2/7", term "加入銀行業関係業者は、紛争解決手続の目的となつた請求に係る訴訟が提起された場合には、当該訴訟が提起された旨及び当該訴訟における請求の理由を指定紛争解決機関に報告しなければならないこと" en "that the member operator must report a lawsuit filed"]
def «第二項第七号の内容» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_契約第七号_提起された訴訟の報告» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第二項第七号の内容» w k) := by
  unfold «第二項第七号の内容»; infer_instance

/-- 第二項第八号: 前二号に規定する場合のほか、訴訟の程度その他の事項の報告を求められた場合の報告。 -/
@[provision "52_67/2/8", term "前二号に規定する場合のほか、加入銀行業関係業者は、紛争解決手続の目的となつた請求に係る訴訟に関し、当該訴訟の程度その他の事項の報告を求められた場合には、当該事項を指定紛争解決機関に報告しなければならないこと" en "that the member operator must report matters on request"]
def «第二項第八号の内容» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_契約第八号_求められた事項の報告» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第二項第八号の内容» w k) := by
  unfold «第二項第八号の内容»; infer_instance

/-- 第二項第九号: 第六号若しくは第七号の訴訟が係属しなくなつた場合又は裁判が確定した場合の報告。
第六号・第七号の訴訟についての報告であり、それらの内容を前提とする。 -/
@[provision "52_67/2/9", term "加入銀行業関係業者は、第六号若しくは第七号の訴訟が裁判所に係属しなくなつた場合又はその訴訟について裁判が確定した場合には、その旨及びその内容を指定紛争解決機関に報告しなければならないこと" en "that the member operator must report when the litigation ceases to be pending or a judgment becomes final"]
def «第二項第九号の内容» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  «第二項第六号の内容» w «業務規程» ∧ «第二項第七号の内容» w «業務規程» ∧
    w.«第五十二条の六十七_契約第九号_訴訟の終了の報告» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第二項第九号の内容» w k) := by
  unfold «第二項第九号の内容»; infer_instance

/-- 第二項第十号: 顧客に対し紛争解決等業務の実施について周知するための措置を講ずること。 -/
@[provision "52_67/2/10", term "加入銀行業関係業者は、その顧客に対し指定紛争解決機関による紛争解決等業務の実施について周知するため、必要な情報の提供その他の措置を講じなければならないこと" en "that the member operator must take measures to inform its customers"]
def «第二項第十号の内容» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_契約第十号_顧客への周知の措置» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第二項第十号の内容» w k) := by
  unfold «第二項第十号の内容»; infer_instance

/-- 第二項第十一号: 銀行業務等関連苦情の処理又は銀行業務等関連紛争の解決の促進のために必要である
ものとして内閣府令で定める事項（委任事項。内閣府令が符号化されるまでは入力とする。）。 -/
@[provision "52_67/2/11", term "前各号に掲げるもののほか、銀行業務等関連苦情の処理又は銀行業務等関連紛争の解決の促進のために必要であるものとして内閣府令で定める事項" en "beyond the preceding items, matters specified by Cabinet Office Order as necessary for promoting complaint handling or dispute resolution" status "delegated"]
def «第二項第十一号の内容» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_契約第十一号_内閣府令で定める事項» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第二項第十一号の内容» w k) := by
  unfold «第二項第十一号の内容»; infer_instance

/-- 第二項: 前項第一号の手続実施基本契約（業務規程が定めるもの）は、次に掲げる事項（第一号〜第十一号）を
内容とするものでなければならない。 -/
@[provision "52_67/2", term "前項第一号の手続実施基本契約は、次に掲げる事項を内容とするものでなければならない" en "the basic procedure implementation contract under item 1 of the preceding paragraph must include the following matters"]
def «手続実施基本契約が第二項に適合する» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  «第二項第一号の内容» w «業務規程» ∧ «第二項第二号の内容» w «業務規程» ∧
  «第二項第三号の内容» w «業務規程» ∧ «第二項第四号の内容» w «業務規程» ∧
  «第二項第五号の内容» w «業務規程» ∧ «第二項第六号の内容» w «業務規程» ∧
  «第二項第七号の内容» w «業務規程» ∧ «第二項第八号の内容» w «業務規程» ∧
  «第二項第九号の内容» w «業務規程» ∧ «第二項第十号の内容» w «業務規程» ∧
  «第二項第十一号の内容» w «業務規程»

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («手続実施基本契約が第二項に適合する» w k) := by
  unfold «手続実施基本契約が第二項に適合する»; infer_instance

/-! ## 第三項 手続実施基本契約の締結 -/

/-- 第三項: 当該銀行業関係業者が手続実施基本契約に係る債務その他の紛争解決等業務の実施に関する
義務を履行することが確実でないと見込まれる（判断を要する事項であり入力とする。）。 -/
@[provision "52_67/3", term "当該銀行業関係業者が手続実施基本契約に係る債務その他の紛争解決等業務の実施に関する義務を履行することが確実でないと見込まれる" en "the operator is expected not to perform its obligations with certainty" status "open"]
def «義務を履行することが確実でないと見込まれる» (w : «第五十二条の六十七の業務規程の事実»)
    («申込み» : Ref «第五十二条の六十七第三項の締結の申込み») : Prop :=
  w.«第五十二条の六十七_義務を履行することが確実でないと見込まれる» «申込み» = true

instance (w : «第五十二条の六十七の業務規程の事実») (a : Ref «第五十二条の六十七第三項の締結の申込み») :
    Decidable («義務を履行することが確実でないと見込まれる» w a) := by
  unfold «義務を履行することが確実でないと見込まれる»; infer_instance

/-- 第三項: 業務規程に従い、指定紛争解決機関は、銀行業関係業者から手続実施基本契約の締結の申込み
があつた場合には、義務を履行することが確実でないと見込まれるときを除き、これを拒否してはならない。
申込みを受ける指定紛争解決機関は文言が名を挙げない当事者であり、引数とする。 -/
@[provision "52_67/3", term "銀行業関係業者から手続実施基本契約の締結の申込みがあつた場合には、当該銀行業関係業者が手続実施基本契約に係る債務その他の紛争解決等業務の実施に関する義務を履行することが確実でないと見込まれるときを除き、これを拒否してはならない" en "when a bank-related operator applies to conclude a basic procedure implementation contract, the application may not be refused unless the operator is expected not to perform its obligations with certainty"]
def «締結の申込みを拒否してはならない» (w : «第五十二条の六十七の業務規程の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («申込み» : Ref «第五十二条の六十七第三項の締結の申込み») : Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
  «銀行業関係業者» w.«to電子決済等取扱業の事実» (w.«第五十二条の六十七_申込者» «申込み») ∧
  ¬ «義務を履行することが確実でないと見込まれる» w «申込み»

instance (w : «第五十二条の六十七の業務規程の事実») (p : Ref «民法».«人»)
    (a : Ref «第五十二条の六十七第三項の締結の申込み») :
    Decidable («締結の申込みを拒否してはならない» w p a) := by
  unfold «締結の申込みを拒否してはならない»; infer_instance

/-- 第三項: 第一項第二号の手続実施基本契約の締結に関する事項に関する業務規程は、申込みを拒否しては
ならないことを内容とするものでなければならない。 -/
@[provision "52_67/3", term "第一項第二号の手続実施基本契約の締結に関する事項に関する業務規程は、銀行業関係業者から手続実施基本契約の締結の申込みがあつた場合には、当該銀行業関係業者が手続実施基本契約に係る債務その他の紛争解決等業務の実施に関する義務を履行することが確実でないと見込まれるときを除き、これを拒否してはならないことを内容とするものでなければならない" en "operational rules on the conclusion of the contract must provide that an application may not be refused except as stated"]
def «業務規程が第三項に適合する» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  «第一項第二号の事項» w «業務規程» →
    w.«第五十二条の六十七_申込みを拒否してはならないことを内容とする» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («業務規程が第三項に適合する» w k) := by
  unfold «業務規程が第三項に適合する»; infer_instance

/-! ## 第四項 紛争解決等業務の実施に関する基準 -/

/-- 第四項第三号: 指定紛争解決機関の実質的支配者等（株式の所有、融資その他の事由を通じて事業を
実質的に支配し、又は事業に重要な影響を与える関係にあるものとして内閣府令で定める者）。 -/
@[provision "52_67/4/3", term "指定紛争解決機関の実質的支配者等（指定紛争解決機関の株式の所有、指定紛争解決機関に対する融資その他の事由を通じて指定紛争解決機関の事業を実質的に支配し、又はその事業に重要な影響を与える関係にあるものとして内閣府令で定める者をいう" en "substantial controller, etc. of the designated dispute resolution organization" status "delegated"]
def «実質的支配者等» (w : «第五十二条の六十七の業務規程の事実») («者» «指定紛争解決機関» : Ref «民法».«人») :
    Prop :=
  w.«第五十二条の六十七_内閣府令で定める実質的支配者等に該当する» «者» «指定紛争解決機関» = true

instance (w : «第五十二条の六十七の業務規程の事実») (r a : Ref «民法».«人») :
    Decidable («実質的支配者等» w r a) := by
  unfold «実質的支配者等»; infer_instance

/-- 第四項第三号: 指定紛争解決機関の子会社等（指定紛争解決機関が株式の所有その他の事由を通じて
その事業を実質的に支配する関係にあるものとして内閣府令で定める者）。 -/
@[provision "52_67/4/3", term "指定紛争解決機関の子会社等（指定紛争解決機関が株式の所有その他の事由を通じてその事業を実質的に支配する関係にあるものとして内閣府令で定める者をいう" en "subsidiary, etc. of the designated dispute resolution organization" status "delegated"]
def «子会社等» (w : «第五十二条の六十七の業務規程の事実») («者» «指定紛争解決機関» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十七_内閣府令で定める子会社等に該当する» «者» «指定紛争解決機関» = true

instance (w : «第五十二条の六十七の業務規程の事実») (r a : Ref «民法».«人») : Decidable («子会社等» w r a) := by
  unfold «子会社等»; infer_instance

/-- 第四項第一号: 苦情処理手続と紛争解決手続との連携を確保するための措置が講じられていること。 -/
@[provision "52_67/4/1", term "苦情処理手続と紛争解決手続との連携を確保するための措置が講じられていること" en "standard of paragraph 4, item 1"]
def «第四項第一号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第一号_連携を確保する措置» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第一号の基準» w k) := by
  unfold «第四項第一号の基準»; infer_instance

/-- 第四項第二号: 紛争解決委員の選任の方法及び利害関係その他の公正な実施を妨げるおそれがある事由が
ある場合に当該紛争解決委員を排除するための方法を定めていること。 -/
@[provision "52_67/4/2", term "紛争解決委員の選任の方法及び紛争解決委員が銀行業務等関連紛争の当事者と利害関係を有することその他の紛争解決手続の公正な実施を妨げるおそれがある事由がある場合において、当該紛争解決委員を排除するための方法を定めていること" en "standard of paragraph 4, item 2"]
def «第四項第二号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第二号_選任及び排除の方法» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第二号の基準» w k) := by
  unfold «第四項第二号の基準»; infer_instance

/-- 第四項第三号: 実質的支配者等又は子会社等を当事者とする銀行業務等関連紛争について紛争解決手続の
業務を行うこととしている指定紛争解決機関にあつては、不当な影響を排除するための措置が講じられている
こと。そのような業務を行うこととしていない機関には適用がない（該当する者は状況の人から探す。）。 -/
@[provision "52_67/4/3", term "指定紛争解決機関の実質的支配者等（指定紛争解決機関の株式の所有、指定紛争解決機関に対する融資その他の事由を通じて指定紛争解決機関の事業を実質的に支配し、又はその事業に重要な影響を与える関係にあるものとして内閣府令で定める者をいう。）又は指定紛争解決機関の子会社等（指定紛争解決機関が株式の所有その他の事由を通じてその事業を実質的に支配する関係にあるものとして内閣府令で定める者をいう。）を銀行業務等関連紛争の当事者とする銀行業務等関連紛争について紛争解決手続の業務を行うこととしている指定紛争解決機関にあつては、当該実質的支配者等若しくは当該子会社等又は指定紛争解決機関が紛争解決委員に対して不当な影響を及ぼすことを排除するための措置が講じられていること" en "standard of paragraph 4, item 3"]
def «第四項第三号の基準» (w : «第五十二条の六十七の業務規程の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  (∃ r ∈ w.«この状況の人»,
    («実質的支配者等» w r «指定紛争解決機関» ∨ «子会社等» w r «指定紛争解決機関») ∧
    w.«第五十二条の六十七_当事者とする紛争について紛争解決手続の業務を行うこととしている»
      «指定紛争解決機関» r = true) →
  w.«第五十二条の六十七_実施第三号_不当な影響を排除する措置» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (a : Ref «民法».«人»)
    (k : Ref «第五十二条の六十七の業務規程») : Decidable («第四項第三号の基準» w a k) := by
  unfold «第四項第三号の基準»; infer_instance

/-- 第四項第四号: 紛争解決委員が弁護士でない場合（司法書士である場合の例外を除く。）において、
専門的知識を必要とするときに弁護士の助言を受けることができるようにするための措置を定めていること。 -/
@[provision "52_67/4/4", term "紛争解決委員が弁護士でない場合（司法書士法（昭和二十五年法律第百九十七号）第三条第一項第七号に規定する紛争について行う紛争解決手続において、紛争解決委員が同条第二項に規定する司法書士である場合を除く。）において、紛争解決手続の実施に当たり法令の解釈適用に関し専門的知識を必要とするときに、弁護士の助言を受けることができるようにするための措置を定めていること" en "standard of paragraph 4, item 4"]
def «第四項第四号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第四号_弁護士の助言を受ける措置» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第四号の基準» w k) := by
  unfold «第四項第四号の基準»; infer_instance

/-- 第四項第五号: 通知について定めた方法が相当である（判断を要する事項であり入力とする。）。 -/
@[provision "52_67/4/5", term "相当な方法" en "appropriate method" status "open"]
def «通知の方法が相当» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第五号_通知の方法が相当» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («通知の方法が相当» w k) := by
  unfold «通知の方法が相当»; infer_instance

/-- 第四項第五号: 紛争解決手続の実施に際して行う通知について相当な方法を定めていること。 -/
@[provision "52_67/4/5", term "紛争解決手続の実施に際して行う通知について相当な方法を定めていること" en "standard of paragraph 4, item 5"]
def «第四項第五号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第五号_通知の方法を定めている» «業務規程» = true ∧
    «通知の方法が相当» w «業務規程»

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第五号の基準» w k) := by
  unfold «第四項第五号の基準»; infer_instance

/-- 第四項第六号: 紛争解決手続の開始から終了に至るまでの標準的な手続の進行について定めていること。 -/
@[provision "52_67/4/6", term "紛争解決手続の開始から終了に至るまでの標準的な手続の進行について定めていること" en "standard of paragraph 4, item 6"]
def «第四項第六号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第六号_標準的な手続の進行» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第六号の基準» w k) := by
  unfold «第四項第六号の基準»; infer_instance

/-- 第四項第七号: 顧客が銀行業務等関連苦情の解決の申立てをする場合又は当事者が紛争解決手続の申立て
をする場合の要件及び方式を定めていること。 -/
@[provision "52_67/4/7", term "加入銀行業関係業者の顧客が指定紛争解決機関に対し銀行業務等関連苦情の解決の申立てをする場合又は銀行業務等関連紛争の当事者が指定紛争解決機関に対し紛争解決手続の申立てをする場合の要件及び方式を定めていること" en "standard of paragraph 4, item 7"]
def «第四項第七号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第七号_申立ての要件及び方式» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第七号の基準» w k) := by
  unfold «第四項第七号の基準»; infer_instance

/-- 第四項第八号: 加入銀行業関係業者から紛争解決手続の申立てを受けた場合に、顧客に速やかにその旨を
通知するとともに、紛争解決手続の実施を依頼するか否かを確認するための手続を定めていること。 -/
@[provision "52_67/4/8", term "指定紛争解決機関が加入銀行業関係業者から紛争解決手続の申立てを受けた場合において、銀行業務等関連紛争の他方の当事者となる当該加入銀行業関係業者の顧客に対し、速やかにその旨を通知するとともに、当該顧客がこれに応じて紛争解決手続の実施を依頼するか否かを確認するための手続を定めていること" en "standard of paragraph 4, item 8"]
def «第四項第八号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第八号_業者からの申立ての通知及び確認» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第八号の基準» w k) := by
  unfold «第四項第八号の基準»; infer_instance

/-- 第四項第九号: 顧客から第七号の紛争解決手続の申立てを受けた場合に、加入銀行業関係業者に速やかに
その旨を通知する手続を定めていること。第七号の申立ての要件及び方式を前提とする。 -/
@[provision "52_67/4/9", term "指定紛争解決機関が加入銀行業関係業者の顧客から第七号の紛争解決手続の申立てを受けた場合において、銀行業務等関連紛争の他方の当事者となる当該加入銀行業関係業者に対し、速やかにその旨を通知する手続を定めていること" en "standard of paragraph 4, item 9"]
def «第四項第九号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  «第四項第七号の基準» w «業務規程» ∧
    w.«第五十二条の六十七_実施第九号_顧客からの申立ての通知» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第九号の基準» w k) := by
  unfold «第四項第九号の基準»; infer_instance

/-- 第四項第十号: 提出された帳簿書類その他の物件の保管、返還その他の取扱いの方法を定めていること。 -/
@[provision "52_67/4/10", term "紛争解決手続において提出された帳簿書類その他の物件の保管、返還その他の取扱いの方法を定めていること" en "standard of paragraph 4, item 10"]
def «第四項第十号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第十号_物件の取扱い» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第十号の基準» w k) := by
  unfold «第四項第十号の基準»; infer_instance

/-- 第四項第十一号: 当事者又は第三者の秘密（第五十二条の七十三第九項に規定する手続実施記録に記載
されているこれらの秘密を含む。）を適切に保持するための取扱いの方法を定めていること。 -/
@[provision "52_67/4/11", term "紛争解決手続において陳述される意見又は提出され、若しくは提示される帳簿書類その他の物件に含まれる銀行業務等関連紛争の当事者又は第三者の秘密について、当該秘密の性質に応じてこれを適切に保持するための取扱いの方法を定めていること。第五十二条の七十三第九項に規定する手続実施記録に記載されているこれらの秘密についても、同様とする" en "standard of paragraph 4, item 11"]
def «第四項第十一号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第十一号_秘密の取扱い» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第十一号の基準» w k) := by
  unfold «第四項第十一号の基準»; infer_instance

/-- 第四項第十二号: 当事者が紛争解決手続を終了させるための要件及び方式を定めていること。 -/
@[provision "52_67/4/12", term "銀行業務等関連紛争の当事者が紛争解決手続を終了させるための要件及び方式を定めていること" en "standard of paragraph 4, item 12"]
def «第四項第十二号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第十二号_当事者による終了» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第十二号の基準» w k) := by
  unfold «第四項第十二号の基準»; infer_instance

/-- 第四項第十三号: 和解が成立する見込みがないと判断したときは、速やかに手続を終了し、その旨を当事者
に通知することを定めていること。 -/
@[provision "52_67/4/13", term "紛争解決委員が紛争解決手続によつては銀行業務等関連紛争の当事者間に和解が成立する見込みがないと判断したときは、速やかに当該紛争解決手続を終了し、その旨を銀行業務等関連紛争の当事者に通知することを定めていること" en "standard of paragraph 4, item 13"]
def «第四項第十三号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第十三号_見込みがない場合の終了» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第十三号の基準» w k) := by
  unfold «第四項第十三号の基準»; infer_instance

/-- 第四項第十四号: 紛争解決委員、役員及び職員が紛争解決等業務に関して知り得た秘密を確実に保持する
ための措置を定めていること。 -/
@[provision "52_67/4/14", term "指定紛争解決機関の紛争解決委員、役員及び職員について、これらの者が紛争解決等業務に関して知り得た秘密を確実に保持するための措置を定めていること" en "standard of paragraph 4, item 14"]
def «第四項第十四号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_実施第十四号_役職員の秘密保持» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第四項第十四号の基準» w k) := by
  unfold «第四項第十四号の基準»; infer_instance

/-- 第四項: 第一項第三号に掲げる事項に関する業務規程は、次に掲げる基準（第一号〜第十四号）に適合
するものでなければならない。 -/
@[provision "52_67/4", term "第一項第三号に掲げる事項に関する業務規程は、次に掲げる基準に適合するものでなければならない" en "operational rules on the matters in paragraph 1, item 3 must conform to the following standards"]
def «業務規程が第四項に適合する» (w : «第五十二条の六十七の業務規程の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  «第一項第三号の事項» w «業務規程» →
  («第四項第一号の基準» w «業務規程» ∧ «第四項第二号の基準» w «業務規程» ∧
    «第四項第三号の基準» w «指定紛争解決機関» «業務規程» ∧
    «第四項第四号の基準» w «業務規程» ∧ «第四項第五号の基準» w «業務規程» ∧
    «第四項第六号の基準» w «業務規程» ∧ «第四項第七号の基準» w «業務規程» ∧
    «第四項第八号の基準» w «業務規程» ∧ «第四項第九号の基準» w «業務規程» ∧
    «第四項第十号の基準» w «業務規程» ∧ «第四項第十一号の基準» w «業務規程» ∧
    «第四項第十二号の基準» w «業務規程» ∧ «第四項第十三号の基準» w «業務規程» ∧
    «第四項第十四号の基準» w «業務規程»)

instance (w : «第五十二条の六十七の業務規程の事実») (a : Ref «民法».«人»)
    (k : Ref «第五十二条の六十七の業務規程») : Decidable («業務規程が第四項に適合する» w a k) := by
  unfold «業務規程が第四項に適合する»; infer_instance

/-! ## 第五項 負担金及び料金に関する基準 -/

/-- 第五項第一号: 第一項第四号に規定する負担金及び同項第五号に規定する料金（当事者から徴収する場合に限る。）の
額又は算定方法及び支払方法（負担金額等）を定めていること。 -/
@[provision "52_67/5/1", term "第一項第四号に規定する負担金及び同項第五号に規定する料金の額又は算定方法及び支払方法（次号において「負担金額等」という。）を定めていること" en "provides for the amount or calculation method and payment method of the contributions and fees (contribution amounts, etc.)"]
def «第五項第一号の基準» (w : «第五十二条の六十七の業務規程の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  («第一項第四号の事項» w «業務規程» →
    w.«第五十二条の六十七_負担金の額又は算定方法及び支払方法» «業務規程» = true) ∧
  ((w.«第五十二条の六十七_当事者から料金を徴収する» «指定紛争解決機関» = true ∧
      «第一項第五号の事項» w «指定紛争解決機関» «業務規程») →
    w.«第五十二条の六十七_料金の額又は算定方法及び支払方法» «業務規程» = true)

instance (w : «第五十二条の六十七の業務規程の事実») (a : Ref «民法».«人»)
    (k : Ref «第五十二条の六十七の業務規程») : Decidable («第五項第一号の基準» w a k) := by
  unfold «第五項第一号の基準»; infer_instance

/-- 第五項第二号: 負担金額等が著しく不当なもの（判断を要する事項であり入力とする。）。 -/
@[provision "52_67/5/2", term "負担金額等が著しく不当" en "the contribution amounts, etc. are grossly unreasonable" status "open"]
def «負担金額等が著しく不当» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  w.«第五十二条の六十七_負担金額等が著しく不当» «業務規程» = true

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («負担金額等が著しく不当» w k) := by
  unfold «負担金額等が著しく不当»; infer_instance

/-- 第五項第二号: 負担金額等が著しく不当なものでないこと。 -/
@[provision "52_67/5/2", term "負担金額等が著しく不当なものでないこと" en "the contribution amounts, etc. are not grossly unreasonable"]
def «第五項第二号の基準» (w : «第五十二条の六十七の業務規程の事実»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  ¬ «負担金額等が著しく不当» w «業務規程»

instance (w : «第五十二条の六十七の業務規程の事実») (k : Ref «第五十二条の六十七の業務規程») :
    Decidable («第五項第二号の基準» w k) := by
  unfold «第五項第二号の基準»; infer_instance

/-- 第五項: 第一項第四号及び第五号に掲げる事項に関する業務規程は、次に掲げる基準に適合するもので
なければならない。 -/
@[provision "52_67/5", term "第一項第四号及び第五号に掲げる事項に関する業務規程は、次に掲げる基準に適合するものでなければならない" en "operational rules on the matters in paragraph 1, items 4 and 5 must conform to the following standards"]
def «業務規程が第五項に適合する» (w : «第五十二条の六十七の業務規程の事実») («指定紛争解決機関» : Ref «民法».«人»)
    («業務規程» : Ref «第五十二条の六十七の業務規程») : Prop :=
  «第五項第一号の基準» w «指定紛争解決機関» «業務規程» ∧
  ((«第一項第四号の事項» w «業務規程» ∨
      (w.«第五十二条の六十七_当事者から料金を徴収する» «指定紛争解決機関» = true ∧
        «第一項第五号の事項» w «指定紛争解決機関» «業務規程»)) →
    «第五項第二号の基準» w «業務規程»)

instance (w : «第五十二条の六十七の業務規程の事実») (a : Ref «民法».«人»)
    (k : Ref «第五十二条の六十七の業務規程») : Decidable («業務規程が第五項に適合する» w a k) := by
  unfold «業務規程が第五項に適合する»; infer_instance

/-- 第一項〜第五項の義務を満たす: 機関が業務規程を定めており、それが第一項各号の事項を定め、その
手続実施基本契約が第二項の事項を内容とし、第三項から第五項までに適合する。 -/
@[provision "52_67/1"]
def «業務規程の作成義務を満たす» (w : «第五十二条の六十七の業務規程の事実»)
    («指定紛争解決機関» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («業務規程の作成義務» w «指定紛争解決機関»).toList,
    ∃ k ∈ (w.«第五十二条の六十七_定めている業務規程» «指定紛争解決機関»).toList,
      «第一項各号の事項を定めている» w «指定紛争解決機関» k ∧
      «手続実施基本契約が第二項に適合する» w k ∧
      «業務規程が第三項に適合する» w k ∧ «業務規程が第四項に適合する» w «指定紛争解決機関» k ∧
      «業務規程が第五項に適合する» w «指定紛争解決機関» k

instance (w : «第五十二条の六十七の業務規程の事実») (a : Ref «民法».«人») :
    Decidable («業務規程の作成義務を満たす» w a) := by
  unfold «業務規程の作成義務を満たす»; infer_instance

/-! ## 第六項 特別調停案 -/

/-- 第六項: 紛争解決委員が作成し提示した一の和解案。 -/
@[provision "52_67/6", term "和解案" en "settlement proposal", entity]
structure «第五十二条の六十七第六項の和解案» where
  deriving Repr, DecidableEq

/-- 第六項第四号: 当事者間でされた一の合意。 -/
@[provision "52_67/6/4", term "合意" en "agreement", entity]
structure «第五十二条の六十七第六項の合意» where
  deriving Repr, DecidableEq

/-- 第六項第四号: 当事者間で成立した一の和解又は調停。 -/
@[provision "52_67/6/4", term "和解若しくは調停" en "settlement or conciliation", entity]
structure «第五十二条の六十七第六項の和解又は調停» where
  deriving Repr, DecidableEq

/-- 第六項の判断に必要な、提示された和解案と、その後の訴訟・合意・和解又は調停に関する事実。 -/
@[provision "52_67", situation]
structure «第五十二条の六十七第六項の和解案の事実» extends «第五十二条の七十三の紛争解決手続の事実» where
  /-- その和解案が提示された紛争解決手続の申立て（第五十二条の七十三）。 -/
  «第五十二条の六十七_和解案が提示された申立て» :
    Ref «第五十二条の六十七第六項の和解案» → Ref «第五十二条の七十三第一項の申立て»
  /-- 第二項第五号: 紛争解決委員が、和解案の受諾の勧告によつては和解が成立する見込みがない場合に
  おいて相当であると認めて、銀行業務等関連紛争の解決のために必要な和解案として作成し、理由を付して
  当事者に提示したものか。 -/
  «第五十二条の六十七_第二項第五号により理由を付して提示された» : Ref «第五十二条の六十七第六項の和解案» → Bool
  /-- 第一号: 当事者である顧客が当該和解案を受諾したか。 -/
  «第五十二条の六十七_顧客が受諾した» : Ref «第五十二条の六十七第六項の和解案» → Bool
  /-- 第二号〜第四号: 顧客が当該和解案を受諾したことを加入銀行業関係業者が知つた日。顧客が受諾した
  場合に限つて問う。 -/
  «第五十二条の六十七_受諾を知つた日» : Ref «第五十二条の六十七第六項の和解案» → Date
  /-- 第二号・第三号: 和解案の提示の時において当該紛争解決手続の目的となつた請求に係る訴訟が提起
  されていたか。 -/
  «第五十二条の六十七_提示の時に訴訟が提起されている» : Ref «第五十二条の六十七第六項の和解案» → Bool
  /-- 第二号: 提示の後に当該請求に係る訴訟が提起された日。提起されていなければ none。 -/
  «第五十二条の六十七_提示の後に訴訟が提起された日» : Ref «第五十二条の六十七第六項の和解案» → Option Date
  /-- 第二号・第三号: 当該訴訟が取り下げられた日。取り下げられていなければ none。 -/
  «第五十二条の六十七_訴訟が取り下げられた日» : Ref «第五十二条の六十七第六項の和解案» → Option Date
  /-- 第四号: その紛争について当事者間でされた合意（すべてを挙げる。）。 -/
  «第五十二条の六十七_紛争について当事者間でされた合意» :
    Ref «苦情又は紛争» → List (Ref «第五十二条の六十七第六項の合意»)
  /-- 第四号: その合意がされた日。 -/
  «第五十二条の六十七_合意がされた日» : Ref «第五十二条の六十七第六項の合意» → Date
  /-- 第四号: その合意が仲裁法第二条第一項に規定する仲裁合意であるか（仲裁法は未符号化）。 -/
  «第五十二条の六十七_仲裁法第二条第一項に規定する仲裁合意である» : Ref «第五十二条の六十七第六項の合意» → Bool
  /-- 第四号: その紛争について当事者間で成立した和解又は調停（すべてを挙げる。）。 -/
  «第五十二条の六十七_紛争について成立した和解又は調停» :
    Ref «苦情又は紛争» → List (Ref «第五十二条の六十七第六項の和解又は調停»)
  /-- 第四号: その和解又は調停が成立した日。 -/
  «第五十二条の六十七_和解又は調停が成立した日» : Ref «第五十二条の六十七第六項の和解又は調停» → Date
  /-- 第四号: その和解又は調停がその和解案によるものであるか。 -/
  «第五十二条の六十七_和解案によるもの» :
    («和解又は調停» : Ref «第五十二条の六十七第六項の和解又は調停») →
      («和解案» : Ref «第五十二条の六十七第六項の和解案») → Bool
attribute [provision "52_67/6/4", term "当該紛争解決手続" en "the dispute resolution procedure (on whose petition) the proposal was presented"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_和解案が提示された申立て»
attribute [provision "52_67/2/5", term "特別調停案を作成し、理由を付して当事者に提示" actor "紛争解決委員" en "was prepared as a special conciliation proposal and presented to the parties with reasons"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_第二項第五号により理由を付して提示された»
attribute [provision "52_67/6/2", term "顧客が当該和解案を受諾した" en "the customer accepted the proposal"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_顧客が受諾した»
attribute [provision "52_67/6/2", term "顧客が当該和解案を受諾したことを加入銀行業関係業者が知つた日" en "date on which the member operator learned that the customer accepted the proposal"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_受諾を知つた日»
attribute [provision "52_67/6/3", term "当該和解案の提示の時において当該紛争解決手続の目的となつた請求に係る訴訟が提起されている" en "a lawsuit on the claim had been filed at the time the proposal was presented"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_提示の時に訴訟が提起されている»
attribute [provision "52_67/6/2", term "当該請求に係る訴訟が提起され" en "a lawsuit on the claim was filed (date)"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_提示の後に訴訟が提起された日»
attribute [provision "52_67/6/2", term "当該訴訟が取り下げられ" en "the lawsuit was withdrawn (date)"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_訴訟が取り下げられた日»
attribute [provision "52_67/6/4", term "当該紛争解決手続が行われている銀行業務等関連紛争について、当事者間において仲裁法（平成十五年法律第百三十八号）第二条第一項に規定する仲裁合意がされ" en "an arbitration agreement was made between the parties on the dispute (the agreements made on the dispute)"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_紛争について当事者間でされた合意»
attribute [provision "52_67/6/4", term "当事者間において仲裁法（平成十五年法律第百三十八号）第二条第一項に規定する仲裁合意がされ" en "an arbitration agreement was made between the parties (date)"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_合意がされた日»
attribute [provision "52_67/6/4", term "仲裁法（平成十五年法律第百三十八号）第二条第一項に規定する仲裁合意" en "arbitration agreement under Article 2(1) of the Arbitration Act"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_仲裁法第二条第一項に規定する仲裁合意である»
attribute [provision "52_67/6/4", term "当該紛争解決手続が行われている銀行業務等関連紛争について、当事者間において仲裁法（平成十五年法律第百三十八号）第二条第一項に規定する仲裁合意がされ、又は当該和解案によらずに和解若しくは調停が成立し" en "a settlement or conciliation was reached on the dispute (those reached on the dispute)"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_紛争について成立した和解又は調停»
attribute [provision "52_67/6/4", term "和解若しくは調停が成立し" en "a settlement or conciliation was reached (date)"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_和解又は調停が成立した日»
attribute [provision "52_67/6/4", term "当該和解案によら" en "is based on the settlement proposal"] «銀行法».«第五十二条の六十七第六項の和解案の事実».«第五十二条の六十七_和解案によるもの»
-- PLACEHOLDER 415AC0000000138:2/1 «仲裁合意»
/-- 第六項第四号: 仲裁法（平成十五年法律第百三十八号）第二条第一項に規定する仲裁合意（仲裁法は
未符号化であり入力とする。）。 -/
@[provision "52_67/6/4", term "仲裁合意" en "arbitration agreement" status "external"]
def «仲裁合意» (w : «第五十二条の六十七第六項の和解案の事実») («合意» : Ref «第五十二条の六十七第六項の合意») :
    Prop :=
  w.«第五十二条の六十七_仲裁法第二条第一項に規定する仲裁合意である» «合意» = true

instance (w : «第五十二条の六十七第六項の和解案の事実») (a : Ref «第五十二条の六十七第六項の合意») :
    Decidable («仲裁合意» w a) := by
  unfold «仲裁合意»; infer_instance

/-- 第六項: 当該紛争解決手続が行われている銀行業務等関連紛争（和解案が提示された申立てに係る手続の対象）。 -/
@[provision "52_67/6/4", term "当該紛争解決手続が行われている銀行業務等関連紛争" en "the banking-related dispute in which the dispute resolution procedure is conducted"]
def «和解案に係る紛争» (w : «第五十二条の六十七第六項の和解案の事実»)
    («和解案» : Ref «第五十二条の六十七第六項の和解案») : Ref «苦情又は紛争» :=
  w.«手続の対象» («申立てに係る手続» w.«to第五十二条の七十三の紛争解決手続の事実»
    (w.«第五十二条の六十七_和解案が提示された申立て» «和解案»))

/-- 第六項: 当事者である業者が加入銀行業関係業者である（和解案が提示された申立てについて、第五十二条の
七十三の `«加入銀行業関係業者»`）。 -/
@[provision "52_67/6", term "加入銀行業関係業者" en "member bank-related operator"]
def «和解案の当事者が加入銀行業関係業者» (w : «第五十二条の六十七第六項の和解案の事実»)
    («和解案» : Ref «第五十二条の六十七第六項の和解案») : Prop :=
  «加入銀行業関係業者» w.«to第五十二条の七十三の紛争解決手続の事実»
    (w.«第五十二条の六十七_和解案が提示された申立て» «和解案»)

instance (w : «第五十二条の六十七第六項の和解案の事実») (x : Ref «第五十二条の六十七第六項の和解案») :
    Decidable («和解案の当事者が加入銀行業関係業者» w x) := by
  unfold «和解案の当事者が加入銀行業関係業者»; infer_instance

/-- 第六項第二号〜第四号: 顧客が当該和解案を受諾したことを加入銀行業関係業者が知つた日から一月を
経過する日（初日不算入）。 -/
@[provision "52_67/6/2", term "顧客が当該和解案を受諾したことを加入銀行業関係業者が知つた日から一月を経過する日" en "the day on which one month elapses from the day the member operator learned of the customer's acceptance"]
def «一月を経過する日» (w : «第五十二条の六十七第六項の和解案の事実»)
    («和解案» : Ref «第五十二条の六十七第六項の和解案») : Date :=
  Period.lastDay (w.«第五十二条の六十七_受諾を知つた日» «和解案») (.months 1)

/-- 第六項第二号・第三号: 一月を経過する日までに当該訴訟が取り下げられない。 -/
@[provision "52_67/6/2", term "同日までに当該訴訟が取り下げられない" en "the lawsuit is not withdrawn by that day"]
def «一月を経過する日までに取り下げられない» (w : «第五十二条の六十七第六項の和解案の事実»)
    («和解案» : Ref «第五十二条の六十七第六項の和解案») : Prop :=
  ∀ d ∈ (w.«第五十二条の六十七_訴訟が取り下げられた日» «和解案»).toList, «一月を経過する日» w «和解案» < d

instance (w : «第五十二条の六十七第六項の和解案の事実») (x : Ref «第五十二条の六十七第六項の和解案») :
    Decidable («一月を経過する日までに取り下げられない» w x) := by
  unfold «一月を経過する日までに取り下げられない»; infer_instance

/-- 第六項第一号: 当事者である加入銀行業関係業者の顧客が当該和解案を受諾しないとき。 -/
@[provision "52_67/6/1", term "当事者である加入銀行業関係業者の顧客（以下この項において単に「顧客」という。）が当該和解案を受諾しないとき" en "the customer does not accept the proposal"]
def «第六項第一号の場合» (w : «第五十二条の六十七第六項の和解案の事実»)
    («和解案» : Ref «第五十二条の六十七第六項の和解案») : Prop :=
  w.«第五十二条の六十七_顧客が受諾した» «和解案» = false

instance (w : «第五十二条の六十七第六項の和解案の事実») (x : Ref «第五十二条の六十七第六項の和解案») :
    Decidable («第六項第一号の場合» w x) := by
  unfold «第六項第一号の場合»; infer_instance

/-- 第六項第二号: 提示の時において訴訟が提起されていない場合において、顧客が受諾したことを
加入銀行業関係業者が知つた日から一月を経過する日までに当該請求に係る訴訟が提起され、かつ、同日
までに当該訴訟が取り下げられないとき。 -/
@[provision "52_67/6/2", term "当該和解案の提示の時において当該紛争解決手続の目的となつた請求に係る訴訟が提起されていない場合において、顧客が当該和解案を受諾したことを加入銀行業関係業者が知つた日から一月を経過する日までに当該請求に係る訴訟が提起され、かつ、同日までに当該訴訟が取り下げられないとき" en "case of item 2"]
def «第六項第二号の場合» (w : «第五十二条の六十七第六項の和解案の事実»)
    («和解案» : Ref «第五十二条の六十七第六項の和解案») : Prop :=
  «和解案の当事者が加入銀行業関係業者» w «和解案» ∧
  w.«第五十二条の六十七_提示の時に訴訟が提起されている» «和解案» = false ∧
  w.«第五十二条の六十七_顧客が受諾した» «和解案» = true ∧
  (∃ d ∈ (w.«第五十二条の六十七_提示の後に訴訟が提起された日» «和解案»).toList,
    d ≤ «一月を経過する日» w «和解案») ∧
  «一月を経過する日までに取り下げられない» w «和解案»

instance (w : «第五十二条の六十七第六項の和解案の事実») (x : Ref «第五十二条の六十七第六項の和解案») :
    Decidable («第六項第二号の場合» w x) := by
  unfold «第六項第二号の場合»; infer_instance

/-- 第六項第三号: 提示の時において訴訟が提起されている場合において、顧客が受諾したことを加入銀行業
関係業者が知つた日から一月を経過する日までに当該訴訟が取り下げられないとき。 -/
@[provision "52_67/6/3", term "当該和解案の提示の時において当該紛争解決手続の目的となつた請求に係る訴訟が提起されている場合において、顧客が当該和解案を受諾したことを加入銀行業関係業者が知つた日から一月を経過する日までに当該訴訟が取り下げられないとき" en "case of item 3"]
def «第六項第三号の場合» (w : «第五十二条の六十七第六項の和解案の事実»)
    («和解案» : Ref «第五十二条の六十七第六項の和解案») : Prop :=
  «和解案の当事者が加入銀行業関係業者» w «和解案» ∧
  w.«第五十二条の六十七_提示の時に訴訟が提起されている» «和解案» = true ∧
  w.«第五十二条の六十七_顧客が受諾した» «和解案» = true ∧
  «一月を経過する日までに取り下げられない» w «和解案»

instance (w : «第五十二条の六十七第六項の和解案の事実») (x : Ref «第五十二条の六十七第六項の和解案») :
    Decidable («第六項第三号の場合» w x) := by
  unfold «第六項第三号の場合»; infer_instance

/-- 第六項第四号: 一月を経過する日までに、当該紛争解決手続が行われている銀行業務等関連紛争について、
当事者間において仲裁合意がされ、又は当該和解案によらずに和解若しくは調停が成立したとき。 -/
@[provision "52_67/6/4", term "顧客が当該和解案を受諾したことを加入銀行業関係業者が知つた日から一月を経過する日までに、当該紛争解決手続が行われている銀行業務等関連紛争について、当事者間において仲裁法（平成十五年法律第百三十八号）第二条第一項に規定する仲裁合意がされ、又は当該和解案によらずに和解若しくは調停が成立したとき" en "case of item 4"]
def «第六項第四号の場合» (w : «第五十二条の六十七第六項の和解案の事実»)
    («和解案» : Ref «第五十二条の六十七第六項の和解案») : Prop :=
  «和解案の当事者が加入銀行業関係業者» w «和解案» ∧
  w.«第五十二条の六十七_顧客が受諾した» «和解案» = true ∧
  ((∃ a ∈ w.«第五十二条の六十七_紛争について当事者間でされた合意» («和解案に係る紛争» w «和解案»),
      «仲裁合意» w a ∧ w.«第五十二条の六十七_合意がされた日» a ≤ «一月を経過する日» w «和解案») ∨
    (∃ s ∈ w.«第五十二条の六十七_紛争について成立した和解又は調停» («和解案に係る紛争» w «和解案»),
      w.«第五十二条の六十七_和解案によるもの» s «和解案» = false ∧
      w.«第五十二条の六十七_和解又は調停が成立した日» s ≤ «一月を経過する日» w «和解案»))

instance (w : «第五十二条の六十七第六項の和解案の事実») (x : Ref «第五十二条の六十七第六項の和解案») :
    Decidable («第六項第四号の場合» w x) := by
  unfold «第六項第四号の場合»; infer_instance

/-- 第六項各号: 加入銀行業関係業者が受諾しなければならないものから除かれる場合。 -/
@[provision "52_67/6", term "次に掲げる場合" en "the following cases"]
def «受諾を要しない場合» (w : «第五十二条の六十七第六項の和解案の事実»)
    («和解案» : Ref «第五十二条の六十七第六項の和解案») : Prop :=
  «第六項第一号の場合» w «和解案» ∨ «第六項第二号の場合» w «和解案» ∨
    «第六項第三号の場合» w «和解案» ∨ «第六項第四号の場合» w «和解案»

instance (w : «第五十二条の六十七第六項の和解案の事実») (x : Ref «第五十二条の六十七第六項の和解案») :
    Decidable («受諾を要しない場合» w x) := by
  unfold «受諾を要しない場合»; infer_instance

/-- 第六項: 第二項第五号の「特別調停案」とは、和解案であつて、次に掲げる場合を除き、加入銀行業関係
業者が受諾しなければならないものをいう。当事者である業者が加入銀行業関係業者であり、和解案が第二項
第五号により提示されたものである。 -/
@[provision "52_67/6", term "第二項第五号の「特別調停案」とは、和解案であつて、次に掲げる場合を除き、加入銀行業関係業者が受諾しなければならないものをいう" en "a \"special conciliation proposal\" under paragraph 2, item 5 means a settlement proposal that the member operator must accept except in the following cases"]
def «特別調停案» (w : «第五十二条の六十七第六項の和解案の事実»)
    («和解案» : Ref «第五十二条の六十七第六項の和解案») : Prop :=
  «和解案の当事者が加入銀行業関係業者» w «和解案» ∧
    w.«第五十二条の六十七_第二項第五号により理由を付して提示された» «和解案» = true

instance (w : «第五十二条の六十七第六項の和解案の事実») (x : Ref «第五十二条の六十七第六項の和解案») :
    Decidable («特別調停案» w x) := by
  unfold «特別調停案»; infer_instance

/-- 第六項: 加入銀行業関係業者は、特別調停案を、第一号から第四号までに掲げる場合を除き、受諾しな
ければならない。当事者である加入銀行業関係業者が、手続実施基本契約の相手方である指定紛争解決機関（申立先）
に対して負う。期限の定めはないので `.continuing` とする。 -/
@[provision "52_67/6", term "次に掲げる場合を除き、加入銀行業関係業者が受諾しなければならない" en "except in the following cases, the member operator must accept"]
def «特別調停案の受諾義務» (w : «第五十二条の六十七第六項の和解案の事実»)
    («和解案» : Ref «第五十二条の六十七第六項の和解案») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «特別調停案» w «和解案» ∧ ¬ «受諾を要しない場合» w «和解案» then
    some { obligor := .person (w.«第五十二条の七十三_紛争の当事者である業者»
                                  (w.«第五十二条の六十七_和解案が提示された申立て» «和解案»))
           owedTo := .person (w.«第五十二条の七十三_申立先»
                                  (w.«第五十二条の六十七_和解案が提示された申立て» «和解案»))
           deadline := .continuing }
  else none

/-! ## 第七項・第八項 業務規程の変更 -/

/-- 第七項: 一の業務規程の変更。 -/
@[provision "52_67/7", term "業務規程の変更" en "change to the operational rules", entity]
structure «第五十二条の六十七第七項の業務規程の変更» where
  deriving Repr, DecidableEq

/-- 第七項: 業務規程の変更を認可する権限（第五十九条により、権限を行う行政機関が認可する。）。 -/
@[provision "52_67/7", term "認可" en "approval (of changes to the operational rules of a designated dispute resolution organization)"]
def «第五十二条の六十七第七項の認可の権限» : Ref «権限» := named% "銀行法第五十二条の六十七第七項の認可"

/-- 第七項・第八項の判断に必要な、業務規程の変更とその認可及び協議に関する事実。 -/
@[provision "52_67", situation]
structure «第五十二条の六十七第七項の業務規程の変更の事実» extends «第五十二条の六十七の業務規程の事実»,
    «権限の委任の事実» where
  /-- 内閣総理大臣が変更の認可をし、又はしようとする日。認可をしていなければ none。 -/
  «第五十二条の六十七_認可の日» : Ref «第五十二条の六十七第七項の業務規程の変更» → Option Date
  /-- 第八項: 法務大臣に協議した日。協議していなければ none。 -/
  «第五十二条の六十七_変更の認可について法務大臣に協議した日» :
    Ref «第五十二条の六十七第七項の業務規程の変更» → Option Date
  /-- 第八項: 協議が、変更に係る業務規程が第四項各号及び第五項各号に掲げる基準（紛争解決手続の
  業務に係る部分に限る。）に適合していることについてのものであるか。 -/
  «第五十二条の六十七_協議が第四項各号及び第五項各号の基準に係る» :
    Ref «第五十二条の六十七第七項の業務規程の変更» → Bool
attribute [provision "52_67/7", term "内閣総理大臣の認可を受け" actor "内閣総理大臣" en "received the approval of the Prime Minister (date)"] «銀行法».«第五十二条の六十七第七項の業務規程の変更の事実».«第五十二条の六十七_認可の日»
attribute [provision "52_67/8", term "法務大臣に協議し" actor "内閣総理大臣" en "consulted the Minister of Justice (date)"] «銀行法».«第五十二条の六十七第七項の業務規程の変更の事実».«第五十二条の六十七_変更の認可について法務大臣に協議した日»
attribute [provision "52_67/8", term "当該認可に係る業務規程が第四項各号及び第五項各号に掲げる基準（紛争解決手続の業務に係る部分に限る。）に適合していることについて" en "on the conformity of the operational rules subject to the approval with the standards in the items of paragraphs 4 and 5 (limited to the part concerning dispute resolution procedures)"] «銀行法».«第五十二条の六十七第七項の業務規程の変更の事実».«第五十二条の六十七_協議が第四項各号及び第五項各号の基準に係る»

/-- 第七項: 業務規程の変更は、内閣総理大臣の認可を受けなければ、その効力を生じない。指定紛争解決機関の
業務規程の変更が、基準日までに認可を受けておらず、その効力を生じない。変更をする機関は文言が名を挙げない
当事者であり、引数とする。 -/
@[provision "52_67/7", term "業務規程の変更は、内閣総理大臣の認可を受けなければ、その効力を生じない" en "a change to the operational rules does not take effect unless approved by the Prime Minister"]
def «業務規程の変更がその効力を生じない» («基準日» : Date) (w : «第五十二条の六十七第七項の業務規程の変更の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («変更» : Ref «第五十二条の六十七第七項の業務規程の変更») : Prop :=
  «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» ∧
    ¬ ∃ d ∈ (w.«第五十二条の六十七_認可の日» «変更»).toList, d ≤ «基準日»

instance («基準日» : Date) (w : «第五十二条の六十七第七項の業務規程の変更の事実») (a : Ref «民法».«人»)
    (c : Ref «第五十二条の六十七第七項の業務規程の変更») :
    Decidable («業務規程の変更がその効力を生じない» «基準日» w a c) := by
  unfold «業務規程の変更がその効力を生じない»; infer_instance

/-- 第八項: 内閣総理大臣は、前項の規定による認可をしようとするときは、当該認可に係る業務規程が
第四項各号及び第五項各号に掲げる基準（紛争解決手続の業務に係る部分に限る。）に適合していることに
ついて、あらかじめ、法務大臣に協議しなければならない。義務を負うのは第五十九条により認可の権限を行う
行政機関であり、法務大臣に対して負う。変更をする指定紛争解決機関は引数とする。 -/
@[provision "52_67/8", term "内閣総理大臣は、前項の規定による認可をしようとするときは、当該認可に係る業務規程が第四項各号及び第五項各号に掲げる基準（紛争解決手続の業務に係る部分に限る。）に適合していることについて、あらかじめ、法務大臣に協議しなければならない" en "the Prime Minister, when about to grant the approval under the preceding paragraph, must consult the Minister of Justice in advance on the conformity of the operational rules with the standards"]
def «変更の認可に係る法務大臣への協議義務» (w : «第五十二条の六十七第七項の業務規程の変更の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («変更» : Ref «第五十二条の六十七第七項の業務規程の変更») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«指定紛争解決機関» w.«to紛争解決等業務の事実» «指定紛争解決機関» then
    (w.«第五十二条の六十七_認可の日» «変更»).map fun d =>
      { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の六十七第七項の認可の権限»
                            «指定紛争解決機関»)
        owedTo := .organ «法務省設置法».«法務大臣»
        deadline := .inAdvanceOf d }
  else none

/-- 第八項の義務を満たす: 認可に先立ち、所定の基準について法務大臣に協議した。 -/
@[provision "52_67/8"]
def «変更の認可に係る法務大臣への協議義務を満たす» (w : «第五十二条の六十七第七項の業務規程の変更の事実»)
    («指定紛争解決機関» : Ref «民法».«人») («変更» : Ref «第五十二条の六十七第七項の業務規程の変更») : Prop :=
  ∀ d ∈ («変更の認可に係る法務大臣への協議義務» w «指定紛争解決機関» «変更»).toList,
    (∃ f ∈ (w.«第五十二条の六十七_変更の認可について法務大臣に協議した日» «変更»).toList,
      d.deadline.metBy f false = true) ∧
    w.«第五十二条の六十七_協議が第四項各号及び第五項各号の基準に係る» «変更» = true

instance (w : «第五十二条の六十七第七項の業務規程の変更の事実») (a : Ref «民法».«人»)
    (c : Ref «第五十二条の六十七第七項の業務規程の変更») :
    Decidable («変更の認可に係る法務大臣への協議義務を満たす» w a c) := by
  unfold «変更の認可に係る法務大臣への協議義務を満たす»; infer_instance

end «銀行法»
