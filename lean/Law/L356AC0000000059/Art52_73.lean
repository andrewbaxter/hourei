import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_65

/-! # 銀行法 第五十二条の七十三（指定紛争解決機関による紛争解決手続）

第一項 紛争解決手続の申立て、第二項・第三項 紛争解決委員の選任と資格、第四項 紛争解決
手続への付託・不実施・受託紛争解決機関への委託、第五項 不実施等の通知、第六項 紛争解決
委員の権限、第七項 非公開と傍聴、第八項 開始前の説明義務、第九項 手続実施記録の作成・保存。
罰則は他の条文（第六十三条等）が定めるのでここには置かない。

関係による符号化（`Horei.Relation`）:
* 一の紛争解決手続の申立ては実体（`«第五十二条の七十三第一項の申立て»`）であり、申立てをした者、申立てを
  受けた指定紛争解決機関、紛争の当事者である業者と顧客（いずれも人）、申立てに係る手続（第二条の
  `«苦情処理等の手続»`。その対象の紛争は第二条の `«手続の対象»`）、申立ての日、選任した紛争解決委員（人の
  一覧）、委員の判断、通知、公開と傍聴、開始前の説明及び手続実施記録は、その申立てについての事実である。
  参照版の `«開始前の説明»`・`«手続実施記録»` の記録は申立ての事実に分解した。
* 紛争解決委員（として選任される者）は人であり、その資格の事実（弁護士である、従事した期間 …）はその人
  についての事実である（`«第五十二条の七十三の紛争解決委員の資格の事実»`。第十二条の三が第三項第三号を
  人について用いる。）。「当事者と利害関係を有する」はその人と当事者（人）の間の関係である。
* 「当事者」（第五十二条の六十五第二項: 当事者である加入銀行業関係業者若しくはその顧客）は同項の
  `«第五十二条の六十五第二項の当事者»` を申立先の機関について呼び、その申立ての紛争の当事者（業者又は顧客）
  であることを加える。参照版の申立人の別（列挙）は人の間の関係に置き換えた。
* 第六項の相手方（当事者又は参考人）は人であり、参考人であることはその申立てについての、その人の事実である。
  第七項の傍聴した者も人であり、当事者の同意と紛争解決委員が相当と認めたことはその人についての事実である。
* 「加入銀行業関係業者」は第五十二条の六十五第二項の `«第五十二条の六十五第二項の加入銀行業関係業者»` を
  申立先の機関と当事者である業者について呼ぶ。
* 第五十二条の六十六第一項「受託紛争解決機関」は、委託の判断の文言の中でのみ用いる
  （紛争解決委員の判断が入力である。）。
* 第五十二条の六十七第四項第六号（標準的な手続の進行）、同条第六項（特別調停案）は、
  説明の事項及び紛争解決委員の行為の種類として名を挙げるにとどまる（第五十二条の六十七のモジュールは本
  モジュールを import するので呼べない（循環）。参照版の `lint: allow reference 52_73/6`・`52_73/8/2` は、
  全体の lint で報告されたので戻した。）。
* 弁護士法（弁護士）、司法書士法第三条第一項第七号（紛争）及び同条第二項（司法書士・
  簡裁訴訟代理等関係業務）は未符号化であり、入力を読む定義とする。

「通算して五年以上」「通算して十年以上」は、通算した期間を月数で受け取り、六十月・百二十月
以上かで判定する。第二項・第四項・第五項・第九項の「ものとする」「しなければならない」は
期限の定めがないので `Deadline.continuing` とする。第八項の「開始に先立ち」は開始の日に対する
`Deadline.inAdvanceOf` とする。義務は申立てを受けた指定紛争解決機関が負う（第四項ただし書前段の
不実施は各紛争解決委員が負う。）。第五項の通知は申立てをした者に、第八項の説明は当事者である顧客に対して負う。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 一の紛争解決手続の申立て。 -/
@[provision "52_73/1", term "紛争解決手続の申立て" en "petition for dispute resolution procedure", entity]
structure «第五十二条の七十三第一項の申立て» where
  deriving Repr, DecidableEq

/-- 第八項: 説明の際の書面の交付又は電磁的記録の提供の別。 -/
@[provision "52_73/8", term "これを記載した書面を交付し、又はこれを記録した電磁的記録を提供して"
    en "delivering a document stating them or providing an electronic or magnetic record recording them"]
inductive «説明の方法» where
  /-- 事項を記載した書面を交付した。 -/
  | «書面の交付»
  /-- 事項を記録した電磁的記録を提供した。 -/
  | «電磁的記録の提供»
  deriving Repr, DecidableEq
attribute [provision "52_73/8", term "これを記載した書面を交付し" en "delivering a document stating them"]
  «銀行法».«説明の方法».«書面の交付»
attribute [provision "52_73/8", term "これを記録した電磁的記録を提供して" en "providing an electronic or magnetic record recording them"]
  «銀行法».«説明の方法».«電磁的記録の提供»

/-- 第三項: 紛争解決委員として選任される者（人）の資格に関する事実。 -/
@[provision "52_73/3", situation]
structure «第五十二条の七十三の紛争解決委員の資格の事実» where
  /-- 第三項柱書: その者が人格が高潔で識見の高い者であるか（不確定概念）。 -/
  «人格が高潔で識見の高い» : Ref «民法».«人» → Bool
  /-- 第三項第一号: その者が弁護士であるか（弁護士法。未符号化）。 -/
  «弁護士である» : Ref «民法».«人» → Bool
  /-- 第三項第一号: その者が弁護士の職務に従事した期間の通算（月数）。弁護士である場合に限つて問う。 -/
  «弁護士の職務に従事した期間の月数» : Ref «民法».«人» → Nat
  /-- 第三項第二号: その者が銀行業務に従事した期間の通算（月数）。 -/
  «銀行業務に従事した期間の月数» : Ref «民法».«人» → Nat
  /-- 第三項第二号: その者が電子決済等取扱業務に従事した期間の通算（月数）。 -/
  «電子決済等取扱業務に従事した期間の月数» : Ref «民法».«人» → Nat
  /-- 第三項第三号: その者が消費生活に関する消費者と事業者との間に生じた苦情に係る相談その他の消費生活に
  関する事項について専門的な知識経験を有する者として内閣府令で定める者に該当するか（委任事項）。 -/
  «消費生活に関する専門的な知識経験を有する者として内閣府令で定める者» : Ref «民法».«人» → Bool
  /-- 第三項第四号: その者が司法書士法第三条第二項に規定する司法書士であるか（未符号化）。 -/
  «司法書士法第三条第二項に規定する司法書士である» : Ref «民法».«人» → Bool
  /-- 第三項第四号: その者が同項に規定する簡裁訴訟代理等関係業務に従事した期間の通算（月数）。
  司法書士である場合に限つて問う。 -/
  «簡裁訴訟代理等関係業務に従事した期間の月数» : Ref «民法».«人» → Nat
  /-- 第三項第五号: その者が前各号に掲げる者に準ずる者として内閣府令で定める者に該当するか（委任事項）。 -/
  «前各号に掲げる者に準ずる者として内閣府令で定める者» : Ref «民法».«人» → Bool
attribute [provision "52_73/3/1", term "弁護士であつてその職務に従事した期間" en "number of months engaged in practice as an attorney"] «銀行法».«第五十二条の七十三の紛争解決委員の資格の事実».«弁護士の職務に従事した期間の月数»
attribute [provision "52_73/3", term "人格が高潔で識見の高い者" en "person of high character and insight"] «銀行法».«第五十二条の七十三の紛争解決委員の資格の事実».«人格が高潔で識見の高い»
attribute [provision "52_73/3/1", term "弁護士" en "attorney at law"] «銀行法».«第五十二条の七十三の紛争解決委員の資格の事実».«弁護士である»
attribute [provision "52_73/3/2", term "銀行業務" en "number of months engaged in banking business"] «銀行法».«第五十二条の七十三の紛争解決委員の資格の事実».«銀行業務に従事した期間の月数»
attribute [provision "52_73/3/2", term "電子決済等取扱業務に従事した期間" en "number of months engaged in electronic payment handling services"] «銀行法».«第五十二条の七十三の紛争解決委員の資格の事実».«電子決済等取扱業務に従事した期間の月数»
attribute [provision "52_73/3/3", term "消費生活に関する消費者と事業者との間に生じた苦情に係る相談その他の消費生活に関する事項について専門的な知識経験を有する者として内閣府令で定める者" en "person specified by Cabinet Office Order as having expert knowledge and experience of consumer affairs"] «銀行法».«第五十二条の七十三の紛争解決委員の資格の事実».«消費生活に関する専門的な知識経験を有する者として内閣府令で定める者»
attribute [provision "52_73/3/4", term "同条第二項に規定する司法書士" en "judicial scrivener prescribed in paragraph 2 of that Article"] «銀行法».«第五十二条の七十三の紛争解決委員の資格の事実».«司法書士法第三条第二項に規定する司法書士である»
attribute [provision "52_73/3/5", term "前各号に掲げる者に準ずる者として内閣府令で定める者" en "person equivalent to the foregoing specified by Cabinet Office Order"] «銀行法».«第五十二条の七十三の紛争解決委員の資格の事実».«前各号に掲げる者に準ずる者として内閣府令で定める者»
attribute [provision "52_73/3/4", term "簡裁訴訟代理等関係業務に従事した期間" en "number of months engaged in summary court litigation representation services"] «銀行法».«第五十二条の七十三の紛争解決委員の資格の事実».«簡裁訴訟代理等関係業務に従事した期間の月数»

/-- 第五十二条の七十三の判断に必要な、紛争解決手続の申立てとその後の手続に関する事実。第五十二条の六十五の
指定紛争解決機関の業務の事実と、紛争解決委員の資格の事実を拡張する。 -/
@[provision "52_73", situation]
structure «第五十二条の七十三の紛争解決手続の事実» extends «指定紛争解決機関の業務の事実»,
    «第五十二条の七十三の紛争解決委員の資格の事実» where
  /-- 第一項: その申立てをした者。 -/
  «第五十二条の七十三_申立てをした者» : Ref «第五十二条の七十三第一項の申立て» → Ref «民法».«人»
  /-- 第一項: その申立てを受けた指定紛争解決機関。 -/
  «第五十二条の七十三_申立先» : Ref «第五十二条の七十三第一項の申立て» → Ref «民法».«人»
  /-- 第一項: その申立てに係る紛争の当事者である銀行業関係業者（加入銀行業関係業者であるかは契約から
  判定する。）。 -/
  «第五十二条の七十三_紛争の当事者である業者» : Ref «第五十二条の七十三第一項の申立て» → Ref «民法».«人»
  /-- 第一項・第八項: その申立てに係る紛争の当事者である顧客。 -/
  «第五十二条の七十三_紛争の当事者である顧客» : Ref «第五十二条の七十三第一項の申立て» → Ref «民法».«人»
  /-- 第一項: その申立てに係る手続（その対象である紛争は第二条の `«手続の対象»`）。 -/
  «第五十二条の七十三_申立てに係る手続» : Ref «第五十二条の七十三第一項の申立て» → Ref «苦情処理等の手続»
  /-- 第三項・第四号: その紛争が司法書士法第三条第一項第七号に規定する紛争であるか。 -/
  «司法書士法第三条第一項第七号に規定する紛争である» : Ref «苦情又は紛争» → Bool
  /-- 第九項第一号: その申立てをした日。 -/
  «第五十二条の七十三_申立ての日» : Ref «第五十二条の七十三第一項の申立て» → Date
  /-- 第二項: その申立てについて選任された紛争解決委員（すべてを挙げる。）。 -/
  «第五十二条の七十三_選任した紛争解決委員» : Ref «第五十二条の七十三第一項の申立て» → List (Ref «民法».«人»)
  /-- 第三項柱書括弧書: その者がその当事者と利害関係を有するか。 -/
  «当事者と利害関係を有する» : («者» : Ref «民法».«人») → («当事者» : Ref «民法».«人») → Bool
  /-- 第四項ただし書: 紛争解決委員が、当事者である顧客が紛争を適切に解決するに足りる能力を有する者と
  認められることその他の事由により紛争解決手続を行うのに適当でないと認めたか。 -/
  «第五十二条の七十三_紛争解決手続を行うのに適当でないと認めた» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第四項ただし書: 紛争解決委員が、当事者が不当な目的でみだりに第一項の申立てをしたと認めたか。 -/
  «第五十二条の七十三_不当な目的でみだりに申立てをしたと認めた» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第四項ただし書: 紛争解決委員が、当該申立てを受託紛争解決機関（第五十二条の六十六第一項）における
  紛争解決手続に相当する手続に付することが適当と認めたか。 -/
  «第五十二条の七十三_受託紛争解決機関の手続に付することが適当と認めた» :
    Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第五項: 申立てをした者に対し通知をした日。していなければ none。 -/
  «第五十二条の七十三_通知の日» : Ref «第五十二条の七十三第一項の申立て» → Option Date
  /-- 第五項: 通知に理由を付したか。 -/
  «第五十二条の七十三_通知に理由を付した» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第六項: その者がその申立ての紛争解決手続の参考人であるか。 -/
  «第五十二条の七十三_参考人である» :
    («申立て» : Ref «第五十二条の七十三第一項の申立て») → («者» : Ref «民法».«人») → Bool
  /-- 第七項: その紛争解決手続を公開したか。 -/
  «第五十二条の七十三_公開した» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第七項ただし書: その紛争解決手続を傍聴した者（すべてを挙げる。）。 -/
  «第五十二条の七十三_傍聴した者» : Ref «第五十二条の七十三第一項の申立て» → List (Ref «民法».«人»)
  /-- 第七項ただし書: その者の傍聴について当事者の同意を得たか。 -/
  «第五十二条の七十三_傍聴について当事者の同意を得た» :
    («申立て» : Ref «第五十二条の七十三第一項の申立て») → («傍聴した者» : Ref «民法».«人») → Bool
  /-- 第七項ただし書: 紛争解決委員がその者を相当と認めたか（不確定概念）。 -/
  «第五十二条の七十三_紛争解決委員が相当と認めた» :
    («申立て» : Ref «第五十二条の七十三第一項の申立て») → («傍聴した者» : Ref «民法».«人») → Bool
  /-- 第八項: その紛争解決手続を開始した日。開始していなければ none。 -/
  «第五十二条の七十三_紛争解決手続の開始の日» : Ref «第五十二条の七十三第一項の申立て» → Option Date
  /-- 第八項: 開始前の説明をした日。していなければ none。 -/
  «第五十二条の七十三_説明の日» : Ref «第五十二条の七十三第一項の申立て» → Option Date
  /-- 第八項: 書面の交付又は電磁的記録の提供の別。いずれもしていなければ none。 -/
  «第五十二条の七十三_説明の方法» : Ref «第五十二条の七十三第一項の申立て» → Option «説明の方法»
  /-- 第八項: 内閣府令で定めるところにより説明したか（委任事項）。 -/
  «第五十二条の七十三_内閣府令で定めるところにより説明した» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第八項第一号: 当該顧客が支払う料金に関する事項を記載・記録し説明したか。 -/
  «第五十二条の七十三_料金に関する事項を説明した» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第八項第二号: 第五十二条の六十七第四項第六号に規定する紛争解決手続の開始から終了に至るまでの
  標準的な手続の進行を記載・記録し説明したか。 -/
  «第五十二条の七十三_標準的な手続の進行を説明した» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第八項第三号: その他内閣府令で定める事項を記載・記録し説明したか（委任事項）。 -/
  «第五十二条の七十三_その他内閣府令で定める事項を説明した» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第九項: 手続実施記録を作成したか。 -/
  «第五十二条の七十三_手続実施記録を作成した» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第九項: 手続実施記録を保存しているか。 -/
  «第五十二条の七十三_手続実施記録を保存している» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第九項: 内閣府令で定めるところにより作成し、保存しているか（委任事項）。 -/
  «第五十二条の七十三_内閣府令で定めるところにより作成し保存した» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第九項第一号: 手続実施記録に記載された、当事者が紛争解決手続の申立てをした年月日。記載がなければ
  none。 -/
  «第五十二条の七十三_記載された申立ての年月日» : Ref «第五十二条の七十三第一項の申立て» → Option Date
  /-- 第九項第二号: 銀行業務等関連紛争の当事者及びその代理人の氏名、商号又は名称の記載があるか。 -/
  «第五十二条の七十三_当事者及びその代理人の氏名商号又は名称を記載した» :
    Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第九項第三号: 紛争解決委員の氏名の記載があるか。 -/
  «第五十二条の七十三_紛争解決委員の氏名を記載した» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第九項第四号: 紛争解決手続の実施の経緯の記載があるか。 -/
  «第五十二条の七十三_紛争解決手続の実施の経緯を記載した» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第九項第五号: 紛争解決手続の結果（紛争解決手続の終了の理由及びその年月日を含む。）の記載があるか。 -/
  «第五十二条の七十三_紛争解決手続の結果を記載した» : Ref «第五十二条の七十三第一項の申立て» → Bool
  /-- 第九項第六号: 実施した紛争解決手続の内容を明らかにするために必要な事項であつて内閣府令で定める
  ものの記載があるか（委任事項）。 -/
  «第五十二条の七十三_内閣府令で定める事項を記載した» : Ref «第五十二条の七十三第一項の申立て» → Bool
attribute [provision "52_73/5", term "第一項の申立てをした者" en "person who filed the petition"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_申立てをした者»
attribute [provision "52_73/1", term "当該加入銀行業関係業者が手続実施基本契約を締結した指定紛争解決機関に対し" en "to the designated dispute resolution organization with which the member operator has concluded a basic contract for procedure implementation (receiving the petition)"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_申立先»
attribute [provision "52_73/1", term "加入銀行業関係業者に係る銀行業務等関連紛争" en "banking-related dispute concerning the member operator (the operator party to it)"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_紛争の当事者である業者»
attribute [provision "52_73/8", term "当事者である加入銀行業関係業者の顧客" en "customer of the member operator who is a party"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_紛争の当事者である顧客»
attribute [provision "52_73/1", term "紛争解決手続" en "dispute resolution procedure (petitioned for)"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_申立てに係る手続»
attribute [provision "52_73/3/4", term "司法書士法第三条第一項第七号に規定する紛争" en "dispute prescribed in Article 3(1)(vii) of the Judicial Scriveners Act"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«司法書士法第三条第一項第七号に規定する紛争である»
attribute [provision "52_73/9/1", term "紛争解決手続の申立てをした年月日" en "date on which the petition for dispute resolution was filed"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_申立ての日»
attribute [provision "52_73/2", term "紛争解決委員を選任" en "appoint dispute resolution commissioners"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_選任した紛争解決委員»
attribute [provision "52_73/3", term "当事者と利害関係を有する" en "has an interest in a party"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«当事者と利害関係を有する»
attribute [provision "52_73/4", term "紛争解決手続を行うのに適当でないと認める" actor "紛争解決委員" en "finds it not appropriate to conduct the dispute resolution procedure"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_紛争解決手続を行うのに適当でないと認めた»
attribute [provision "52_73/4", term "当事者が不当な目的でみだりに第一項の申立てをしたと認める" actor "紛争解決委員" en "finds that the party filed the petition under paragraph 1 wrongfully for an unjust purpose"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_不当な目的でみだりに申立てをしたと認めた»
attribute [provision "52_73/4", term "紛争解決委員が当該申立てを受託紛争解決機関における紛争解決手続に相当する手続に付することが適当と認める" en "the commissioner finds it appropriate to refer the petition to a procedure equivalent to dispute resolution procedure at an entrusted dispute resolution organization"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_受託紛争解決機関の手続に付することが適当と認めた»
attribute [provision "52_73/5", term "その旨を理由を付して通知する" en "notify that effect with reasons (date of the notice)"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_通知の日»
attribute [provision "52_73/5", term "理由を付して" en "with reasons"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_通知に理由を付した»
attribute [provision "52_73/6", term "参考人" en "is a witness"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_参考人である»
attribute [provision "52_73/7", term "公開し" en "opened to the public"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_公開した»
attribute [provision "52_73/7", term "傍聴" en "attendance (persons who attended)"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_傍聴した者»
attribute [provision "52_73/7", term "当事者の同意を得" en "obtaining the consent of the parties"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_傍聴について当事者の同意を得た»
attribute [provision "52_73/7", term "相当と認める" actor "紛争解決委員" en "is found appropriate by the commissioner"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_紛争解決委員が相当と認めた»
attribute [provision "52_73/8", term "紛争解決手続の開始" en "commencement of the dispute resolution procedure (its date)"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_紛争解決手続の開始の日»
attribute [provision "52_73/8", term "説明をし" actor "指定紛争解決機関" en "give the explanation (its date)"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_説明の日»
attribute [provision "52_73/8", term "これを記載した書面を交付し、又はこれを記録した電磁的記録を提供して" en "delivering a document stating them or providing an electronic or magnetic record recording them"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_説明の方法»
attribute [provision "52_73/8", term "内閣府令で定めるところ" en "manner of explanation specified by Cabinet Office Order"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_内閣府令で定めるところにより説明した»
attribute [provision "52_73/8/1", term "当該顧客が支払う料金に関する事項" en "matters concerning the fees payable by the customer"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_料金に関する事項を説明した»
attribute [provision "52_73/8/2", term "第五十二条の六十七第四項第六号に規定する紛争解決手続の開始から終了に至るまでの標準的な手続の進行" en "standard course of the dispute resolution procedure from commencement to termination prescribed in Article 52-67(4)(vi)"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_標準的な手続の進行を説明した»
attribute [provision "52_73/8/3", term "その他内閣府令で定める事項" en "other matters specified by Cabinet Office Order"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_その他内閣府令で定める事項を説明した»
attribute [provision "52_73/9", term "手続実施記録を作成し" en "prepare a procedure implementation record"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_手続実施記録を作成した»
attribute [provision "52_73/9", term "保存し" en "keep it"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_手続実施記録を保存している»
attribute [provision "52_73/9", term "内閣府令で定めるところ" en "manner of preparing and keeping the procedure record specified by Cabinet Office Order"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_内閣府令で定めるところにより作成し保存した»
attribute [provision "52_73/9/1", term "銀行業務等関連紛争の当事者が紛争解決手続の申立てをした年月日" en "recorded date on which the party filed the petition for dispute resolution"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_記載された申立ての年月日»
attribute [provision "52_73/9/2", term "銀行業務等関連紛争の当事者及びその代理人の氏名、商号又は名称" en "names, trade names or names of the parties and their agents"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_当事者及びその代理人の氏名商号又は名称を記載した»
attribute [provision "52_73/9/3", term "紛争解決委員の氏名" en "names of the dispute resolution commissioners"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_紛争解決委員の氏名を記載した»
attribute [provision "52_73/9/4", term "紛争解決手続の実施の経緯" en "course of the dispute resolution procedure"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_紛争解決手続の実施の経緯を記載した»
attribute [provision "52_73/9/5", term "紛争解決手続の結果（紛争解決手続の終了の理由及びその年月日を含む。）" en "result of the procedure, including the reason for and date of its termination"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_紛争解決手続の結果を記載した»
attribute [provision "52_73/9/6", term "前各号に掲げるもののほか、実施した紛争解決手続の内容を明らかにするために必要な事項であつて内閣府令で定めるもの" en "in addition, matters necessary to clarify the content of the procedure specified by Cabinet Office Order"] «銀行法».«第五十二条の七十三の紛争解決手続の事実».«第五十二条の七十三_内閣府令で定める事項を記載した»

/-! ## 参照される規定 -/

/-- 第一項: 申立てに係る手続（銀行業務等関連紛争について訴訟手続によらずに解決を図る手続であるかは第二条
第二十九項の `«紛争解決手続»` による。）。 -/
@[provision "52_73/1", term "紛争解決手続" en "dispute resolution procedure (petitioned for)"]
def «申立てに係る手続» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Ref «苦情処理等の手続» :=
  w.«第五十二条の七十三_申立てに係る手続» «申立て»

/-- 第五十二条の六十五第二項: 当事者である銀行業関係業者が加入銀行業関係業者（申立先の指定紛争解決機関と
手続実施基本契約を締結した相手方である銀行業関係業者）である。 -/
@[provision "52_73/1", term "加入銀行業関係業者" en "member operator"]
def «加入銀行業関係業者» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  «第五十二条の六十五第二項の加入銀行業関係業者» w.«to指定紛争解決機関の業務の事実»
    (w.«第五十二条の七十三_申立先» «申立て») (w.«第五十二条の七十三_紛争の当事者である業者» «申立て»)

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («加入銀行業関係業者» w a) := by
  unfold «加入銀行業関係業者»; infer_instance

-- PLACEHOLDER 324AC0000000205:4 «弁護士»
/-- 第三項第一号: 弁護士（弁護士法。未符号化であり入力とする。）。 -/
@[provision "52_73/3/1", term "弁護士" en "attorney at law" status "external"]
def «弁護士» (w : «第五十二条の七十三の紛争解決委員の資格の事実») («者» : Ref «民法».«人») : Prop :=
  w.«弁護士である» «者» = true

instance (w : «第五十二条の七十三の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («弁護士» w m) := by
  unfold «弁護士»; infer_instance

-- PLACEHOLDER 325AC0000000197:3/1/7 «司法書士法第三条第一項第七号に規定する紛争»
/-- 第三項後段・第四号: 司法書士法第三条第一項第七号に規定する紛争（未符号化であり入力とする。）。 -/
@[provision "52_73/3/4", term "司法書士法第三条第一項第七号に規定する紛争"
    en "dispute prescribed in Article 3(1)(vii) of the Judicial Scriveners Act" status "external"]
def «司法書士法第三条第一項第七号に規定する紛争» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («紛争» : Ref «苦情又は紛争») : Prop :=
  w.«司法書士法第三条第一項第七号に規定する紛争である» «紛争» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (q : Ref «苦情又は紛争») :
    Decidable («司法書士法第三条第一項第七号に規定する紛争» w q) := by
  unfold «司法書士法第三条第一項第七号に規定する紛争»; infer_instance

/-- 第三項・第四号: 当該申立てが司法書士法第三条第一項第七号に規定する紛争に係るものである。 -/
@[provision "52_73/3", term "当該申立てが司法書士法第三条第一項第七号に規定する紛争に係るものである"
    en "the petition concerns a dispute prescribed in Article 3(1)(vii) of the Judicial Scriveners Act"]
def «司法書士法第三条第一項第七号に規定する紛争に係る申立て» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  «司法書士法第三条第一項第七号に規定する紛争» w (w.«手続の対象» («申立てに係る手続» w «申立て»))

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («司法書士法第三条第一項第七号に規定する紛争に係る申立て» w a) := by
  unfold «司法書士法第三条第一項第七号に規定する紛争に係る申立て»; infer_instance

-- PLACEHOLDER 325AC0000000197:3/2 «司法書士法第三条第二項に規定する司法書士»
/-- 第三項第四号: 司法書士法第三条第二項に規定する司法書士（未符号化であり入力とする。）。 -/
@[provision "52_73/3/4", term "司法書士法第三条第二項に規定する司法書士"
    en "judicial scrivener prescribed in Article 3(2) of the Judicial Scriveners Act" status "external"]
def «司法書士法第三条第二項に規定する司法書士» (w : «第五十二条の七十三の紛争解決委員の資格の事実»)
    («者» : Ref «民法».«人») : Prop :=
  w.«司法書士法第三条第二項に規定する司法書士である» «者» = true

instance (w : «第五十二条の七十三の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («司法書士法第三条第二項に規定する司法書士» w m) := by
  unfold «司法書士法第三条第二項に規定する司法書士»; infer_instance

/-! ## 第一項 紛争解決手続の申立て -/

/-- 第一項: 申立先が、当該加入銀行業関係業者が手続実施基本契約を締結した指定紛争解決機関である。 -/
@[provision "52_73/1", term "当該加入銀行業関係業者が手続実施基本契約を締結した指定紛争解決機関"
    en "designated dispute resolution organization with which the member operator has concluded a basic contract for procedure implementation"]
def «手続実施基本契約を締結した指定紛争解決機関» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  «指定紛争解決機関» w.«to紛争解決等業務の事実» (w.«第五十二条の七十三_申立先» «申立て») ∧
  «第五十二条の六十五第二項の加入銀行業関係業者» w.«to指定紛争解決機関の業務の事実»
    (w.«第五十二条の七十三_申立先» «申立て») (w.«第五十二条の七十三_紛争の当事者である業者» «申立て»)

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («手続実施基本契約を締結した指定紛争解決機関» w a) := by
  unfold «手続実施基本契約を締結した指定紛争解決機関»; infer_instance

/-- 第一項（第五十二条の六十五第二項）: その者が、その申立てについて当事者（当事者である加入銀行業関係業者
又はその顧客）である。申立先の機関について同項の当事者であり、その申立ての紛争の当事者である業者又は顧客
である。 -/
@[provision "52_73/1", term "当事者" en "party"]
def «当事者» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («者» : Ref «民法».«人») : Prop :=
  («者» = w.«第五十二条の七十三_紛争の当事者である業者» «申立て» ∨
    «者» = w.«第五十二条の七十三_紛争の当事者である顧客» «申立て») ∧
  «第五十二条の六十五第二項の当事者» w.«to指定紛争解決機関の業務の事実»
    (w.«第五十二条の七十三_申立先» «申立て») «者»

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て»)
    (p : Ref «民法».«人») : Decidable («当事者» w a p) := by
  unfold «当事者»; infer_instance

/-- 第一項: 加入銀行業関係業者に係る銀行業務等関連紛争の解決を図るため、当事者は、当該加入
銀行業関係業者が手続実施基本契約を締結した指定紛争解決機関に対し、紛争解決手続の申立てを
することができる。 -/
@[provision "52_73/1", term "加入銀行業関係業者に係る銀行業務等関連紛争の解決を図るため、当事者は、当該加入銀行業関係業者が手続実施基本契約を締結した指定紛争解決機関に対し、紛争解決手続の申立てをすることができる"
    en "to resolve a banking-related dispute concerning a member operator, a party may file a petition for dispute resolution procedure with the designated dispute resolution organization with which the member operator has concluded a basic contract for procedure implementation"]
def «紛争解決手続の申立てをすることができる» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  «加入銀行業関係業者» w «申立て» ∧
  «銀行業務等関連紛争» w.«to紛争解決等業務の事実» (w.«手続の対象» («申立てに係る手続» w «申立て») ) ∧
  «紛争解決手続» w.«to紛争解決等業務の事実» («申立てに係る手続» w «申立て») ∧
  «手続実施基本契約を締結した指定紛争解決機関» w «申立て» ∧
  «当事者» w «申立て» (w.«第五十二条の七十三_申立てをした者» «申立て»)

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («紛争解決手続の申立てをすることができる» w a) := by
  unfold «紛争解決手続の申立てをすることができる»; infer_instance

/-! ## 第二項 紛争解決委員の選任 -/

/-- 第二項: 指定紛争解決機関は、前項の申立てを受けたときは、紛争解決委員を選任するものとする。
期限の定めはなく、申立てを受けた機関が負い、特定の者に対して負うものではない。 -/
@[provision "52_73/2", term "指定紛争解決機関は、前項の申立てを受けたときは、紛争解決委員を選任するものとする"
    en "upon receiving the petition under the preceding paragraph, the designated dispute resolution organization is to appoint dispute resolution commissioners"]
def «紛争解決委員の選任義務» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «紛争解決手続の申立てをすることができる» w «申立て» then
    some { obligor := .person (w.«第五十二条の七十三_申立先» «申立て»), owedTo := .none
           deadline := .continuing }
  else none

/-! ## 第三項 紛争解決委員の資格 -/

-- lint: allow duty-form 52_73/3 「でなければならない」は選任される委員の構成の要件であり、行為の義務は第二項の «紛争解決委員の選任義務» が表し、要件の充足は «紛争解決委員の選任義務を満たす» が判定する
-- lint: allow reference 52_73/3/5 「前各号に掲げる者に準ずる者」は内閣府令が定める者の範囲の説明であり、前各号の該当性は要件ではない（委任事項）
-- lint: allow reference 52_73/6 第五十二条の六十七第六項（特別調停案）は紛争解決委員の行為の種類として名を挙げるだけであり、同条のモジュールは本モジュールを import するので呼べない（循環）
-- lint: allow reference 52_73/8/2 第五十二条の六十七第四項第六号（標準的な手続の進行）は説明の事項として名を挙げるだけであり、同条のモジュールは本モジュールを import するので呼べない（循環）

/-- 第三項柱書: 人格が高潔で識見の高い者（不確定概念であり入力とする。）。 -/
@[provision "52_73/3", term "人格が高潔で識見の高い者" en "person of high character and insight"
    status "open"]
def «人格が高潔で識見の高い者» (w : «第五十二条の七十三の紛争解決委員の資格の事実») («者» : Ref «民法».«人») :
    Prop :=
  w.«人格が高潔で識見の高い» «者» = true

instance (w : «第五十二条の七十三の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («人格が高潔で識見の高い者» w m) := by
  unfold «人格が高潔で識見の高い者»; infer_instance

/-- 第三項第一号: 弁護士であつてその職務に従事した期間が通算して五年（六十月）以上である者。 -/
@[provision "52_73/3/1", term "弁護士であつてその職務に従事した期間が通算して五年以上である者"
    en "attorney at law who has engaged in that practice for a total of five years or more"]
def «第三項第一号該当» (w : «第五十二条の七十三の紛争解決委員の資格の事実») («者» : Ref «民法».«人») : Prop :=
  «弁護士» w «者» ∧ 60 ≤ w.«弁護士の職務に従事した期間の月数» «者»

instance (w : «第五十二条の七十三の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三項第一号該当» w m) := by
  unfold «第三項第一号該当»; infer_instance

/-- 第三項第二号: 紛争解決等業務の種別が銀行業務である場合にあつては銀行業務、紛争解決等業務の
種別が電子決済等取扱業務である場合にあつては電子決済等取扱業務に従事した期間が通算して十年
（百二十月）以上である者。種別は申立てに係る手続による。 -/
@[provision "52_73/3/2", term "紛争解決等業務の種別が銀行業務である場合にあつては銀行業務、紛争解決等業務の種別が電子決済等取扱業務である場合にあつては電子決済等取扱業務に従事した期間が通算して十年以上である者"
    en "person who has engaged for a total of ten years or more in banking business where the type of dispute resolution services is banking business, or in electronic payment handling services where it is electronic payment handling services"]
def «第三項第二号該当» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («者» : Ref «民法».«人») : Prop :=
  («紛争解決等業務の種別に属する» w.«to紛争解決等業務の事実» («申立てに係る手続» w «申立て») .«銀行業務» ∧
    120 ≤ w.«銀行業務に従事した期間の月数» «者») ∨
  («紛争解決等業務の種別に属する» w.«to紛争解決等業務の事実» («申立てに係る手続» w «申立て»)
      .«電子決済等取扱業務» ∧
    120 ≤ w.«電子決済等取扱業務に従事した期間の月数» «者»)

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て»)
    (m : Ref «民法».«人») : Decidable («第三項第二号該当» w a m) := by
  unfold «第三項第二号該当»; infer_instance

/-- 第三項第三号: 消費生活に関する消費者と事業者との間に生じた苦情に係る相談その他の消費生活に
関する事項について専門的な知識経験を有する者として内閣府令で定める者（委任事項）。 -/
@[provision "52_73/3/3", term "消費生活に関する消費者と事業者との間に生じた苦情に係る相談その他の消費生活に関する事項について専門的な知識経験を有する者として内閣府令で定める者"
    en "person specified by Cabinet Office Order as having expert knowledge and experience of consumer affairs" status "delegated"]
def «第三項第三号該当» (w : «第五十二条の七十三の紛争解決委員の資格の事実») («者» : Ref «民法».«人») : Prop :=
  w.«消費生活に関する専門的な知識経験を有する者として内閣府令で定める者» «者» = true

instance (w : «第五十二条の七十三の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三項第三号該当» w m) := by
  unfold «第三項第三号該当»; infer_instance

/-- 第三項第四号: 当該申立てが司法書士法第三条第一項第七号に規定する紛争に係るものである場合に
あつては、同条第二項に規定する司法書士であつて同項に規定する簡裁訴訟代理等関係業務に従事した
期間が通算して五年（六十月）以上である者。 -/
@[provision "52_73/3/4", term "当該申立てが司法書士法第三条第一項第七号に規定する紛争に係るものである場合にあつては、同条第二項に規定する司法書士であつて同項に規定する簡裁訴訟代理等関係業務に従事した期間が通算して五年以上である者"
    en "where the petition concerns a dispute prescribed in Article 3(1)(vii) of the Judicial Scriveners Act, a judicial scrivener prescribed in paragraph 2 of that Article who has engaged in summary court litigation representation services for a total of five years or more"]
def «第三項第四号該当» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («者» : Ref «民法».«人») : Prop :=
  «司法書士法第三条第一項第七号に規定する紛争に係る申立て» w «申立て» ∧
  «司法書士法第三条第二項に規定する司法書士» w.«to第五十二条の七十三の紛争解決委員の資格の事実» «者» ∧
  60 ≤ w.«簡裁訴訟代理等関係業務に従事した期間の月数» «者»

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て»)
    (m : Ref «民法».«人») : Decidable («第三項第四号該当» w a m) := by
  unfold «第三項第四号該当»; infer_instance

/-- 第三項第五号: 前各号に掲げる者に準ずる者として内閣府令で定める者（委任事項）。 -/
@[provision "52_73/3/5", term "前各号に掲げる者に準ずる者として内閣府令で定める者"
    en "person equivalent to the foregoing specified by Cabinet Office Order" status "delegated"]
def «第三項第五号該当» (w : «第五十二条の七十三の紛争解決委員の資格の事実») («者» : Ref «民法».«人») : Prop :=
  w.«前各号に掲げる者に準ずる者として内閣府令で定める者» «者» = true

instance (w : «第五十二条の七十三の紛争解決委員の資格の事実») (m : Ref «民法».«人») :
    Decidable («第三項第五号該当» w m) := by
  unfold «第三項第五号該当»; infer_instance

/-- 第三項柱書括弧書: 第一項の申立てに係る当事者（紛争の当事者である業者又は顧客）と利害関係を有する者。 -/
@[provision "52_73/3", term "第一項の申立てに係る当事者と利害関係を有する者"
    en "person having an interest in a party to the petition under paragraph 1"]
def «申立てに係る当事者と利害関係を有する者» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («者» : Ref «民法».«人») : Prop :=
  ∃ q ∈ [w.«第五十二条の七十三_紛争の当事者である業者» «申立て», w.«第五十二条の七十三_紛争の当事者である顧客» «申立て»],
    w.«当事者と利害関係を有する» «者» q = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て»)
    (m : Ref «民法».«人») : Decidable («申立てに係る当事者と利害関係を有する者» w a m) := by
  unfold «申立てに係る当事者と利害関係を有する者»; infer_instance

/-- 第三項前段: 人格が高潔で識見の高い者であつて、次の各号のいずれかに該当する者（第一項の
申立てに係る当事者と利害関係を有する者を除く。）。 -/
@[provision "52_73/3", term "人格が高潔で識見の高い者であつて、次の各号のいずれかに該当する者（第一項の申立てに係る当事者と利害関係を有する者を除く。）"
    en "person of high character and insight falling under any of the following items (excluding persons having an interest in a party to the petition under paragraph 1)"]
def «紛争解決委員となる資格» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («者» : Ref «民法».«人») : Prop :=
  unless'
    («人格が高潔で識見の高い者» w.«to第五十二条の七十三の紛争解決委員の資格の事実» «者» ∧
      («第三項第一号該当» w.«to第五十二条の七十三の紛争解決委員の資格の事実» «者» ∨
        «第三項第二号該当» w «申立て» «者» ∨
        «第三項第三号該当» w.«to第五十二条の七十三の紛争解決委員の資格の事実» «者» ∨
        «第三項第四号該当» w «申立て» «者» ∨
        «第三項第五号該当» w.«to第五十二条の七十三の紛争解決委員の資格の事実» «者»))
    («申立てに係る当事者と利害関係を有する者» w «申立て» «者»)

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て»)
    (m : Ref «民法».«人») : Decidable («紛争解決委員となる資格» w a m) := by
  unfold «紛争解決委員となる資格»; infer_instance

/-- 第三項後段: 紛争解決委員のうち少なくとも一人は、第一号又は第三号（当該申立てが司法書士法
第三条第一項第七号に規定する紛争に係るものである場合にあつては、第一号、第三号又は第四号）の
いずれかに該当する者でなければならない。第四号該当は当該紛争に係る場合に限られる。 -/
@[provision "52_73/3", term "紛争解決委員のうち少なくとも一人は、第一号又は第三号（当該申立てが司法書士法第三条第一項第七号に規定する紛争に係るものである場合にあつては、第一号、第三号又は第四号）のいずれかに該当する者でなければならない"
    en "at least one of the commissioners must fall under item 1 or 3 (items 1, 3 or 4 where the petition concerns a dispute prescribed in Article 3(1)(vii) of the Judicial Scriveners Act)"]
def «少なくとも一人の要件» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  ∃ m ∈ w.«第五十二条の七十三_選任した紛争解決委員» «申立て»,
    «第三項第一号該当» w.«to第五十二条の七十三の紛争解決委員の資格の事実» m ∨
    «第三項第三号該当» w.«to第五十二条の七十三の紛争解決委員の資格の事実» m ∨
    («司法書士法第三条第一項第七号に規定する紛争に係る申立て» w «申立て» ∧ «第三項第四号該当» w «申立て» m)

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («少なくとも一人の要件» w a) := by
  unfold «少なくとも一人の要件»; infer_instance

/-- 第二項・第三項: 紛争解決委員の選任が第三項に適合している（選任された者がいずれも資格を有し、少なくとも
一人の要件を満たす。）。 -/
@[provision "52_73/3", term "紛争解決委員は、人格が高潔で識見の高い者であつて、次の各号のいずれかに該当する者（第一項の申立てに係る当事者と利害関係を有する者を除く。）のうちから選任されるものとする。この場合において、紛争解決委員のうち少なくとも一人は、第一号又は第三号（当該申立てが司法書士法第三条第一項第七号に規定する紛争に係るものである場合にあつては、第一号、第三号又は第四号）のいずれかに該当する者でなければならない"
    en "commissioners are to be appointed from persons of high character and insight falling under any of the following items (excluding persons having an interest in a party); in this case at least one of them must fall under item 1 or 3 (items 1, 3 or 4 for a dispute under Article 3(1)(vii) of the Judicial Scriveners Act)"]
def «紛争解決委員の選任が第三項に適合する» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  (∀ m ∈ w.«第五十二条の七十三_選任した紛争解決委員» «申立て», «紛争解決委員となる資格» w «申立て» m) ∧
  «少なくとも一人の要件» w «申立て»

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («紛争解決委員の選任が第三項に適合する» w a) := by
  unfold «紛争解決委員の選任が第三項に適合する»; infer_instance

/-- 第二項: 選任義務が果たされている（第三項に適合する紛争解決委員が選任されている。）。 -/
@[provision "52_73/2"]
def «紛争解決委員の選任義務を満たす» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  ∀ _d ∈ («紛争解決委員の選任義務» w «申立て»).toList, «紛争解決委員の選任が第三項に適合する» w «申立て»

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («紛争解決委員の選任義務を満たす» w a) := by
  unfold «紛争解決委員の選任義務を満たす»; infer_instance

/-! ## 第四項 紛争解決手続への付託・不実施・委託 -/

/-- 第四項: 「紛争解決委員」とは、第二項の規定により選任した紛争解決委員をいう（この条及び
次条第一項において）。その者が、その申立てについて選任された紛争解決委員である。 -/
@[provision "52_73/4", term "第二項の規定により選任した紛争解決委員（以下この条及び次条第一項において単に「紛争解決委員」という"
    en "dispute resolution commissioner appointed under paragraph 2 (simply \"dispute resolution commissioner\" in this Article and paragraph 1 of the following Article)"]
def «紛争解決委員» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («者» : Ref «民法».«人») : Prop :=
  («紛争解決委員の選任義務» w «申立て»).isSome ∧ «者» ∈ w.«第五十二条の七十三_選任した紛争解決委員» «申立て»

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て»)
    (m : Ref «民法».«人») : Decidable («紛争解決委員» w a m) := by
  unfold «紛争解決委員»; infer_instance

/-- 第四項ただし書: 当事者である加入銀行業関係業者の顧客が当該銀行業務等関連紛争を適切に解決する
に足りる能力を有する者と認められることその他の事由により紛争解決手続を行うのに適当でないと
紛争解決委員が認める（不確定概念であり入力とする。）。 -/
@[provision "52_73/4", term "紛争解決手続を行うのに適当でない" actor "紛争解決委員"
    en "not appropriate to conduct dispute resolution procedure" status "open"]
def «紛争解決手続を行うのに適当でない» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_紛争解決手続を行うのに適当でないと認めた» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («紛争解決手続を行うのに適当でない» w a) := by
  unfold «紛争解決手続を行うのに適当でない»; infer_instance

/-- 第四項ただし書: 当事者が不当な目的でみだりに第一項の申立てをしたと紛争解決委員が認める
（不確定概念であり入力とする。）。 -/
@[provision "52_73/4", term "当事者が不当な目的でみだりに第一項の申立てをした" actor "紛争解決委員"
    en "the party filed the petition under paragraph 1 wrongfully for an unjust purpose" status "open"]
def «不当な目的でみだりに申立てをした» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_不当な目的でみだりに申立てをしたと認めた» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («不当な目的でみだりに申立てをした» w a) := by
  unfold «不当な目的でみだりに申立てをした»; infer_instance

/-- 第四項ただし書: 紛争解決委員が当該申立てを受託紛争解決機関における紛争解決手続に相当する
手続に付することが適当と認める（不確定概念であり入力とする。）。 -/
@[provision "52_73/4", term "受託紛争解決機関における紛争解決手続に相当する手続に付することが適当"
    actor "紛争解決委員"
    en "appropriate to refer to an equivalent procedure at an entrusted dispute resolution organization"
    status "open"]
def «受託紛争解決機関の手続に付することが適当» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_受託紛争解決機関の手続に付することが適当と認めた» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («受託紛争解決機関の手続に付することが適当» w a) := by
  unfold «受託紛争解決機関の手続に付することが適当»; infer_instance

/-- 第四項ただし書前段: 紛争解決委員が紛争解決手続を実施しない場合（適当でないと認めるとき、又は
不当な目的でみだりに申立てをしたと認めるとき）。 -/
@[provision "52_73/4", term "当該申立てに係る当事者である加入銀行業関係業者の顧客が当該銀行業務等関連紛争を適切に解決するに足りる能力を有する者と認められることその他の事由により紛争解決手続を行うのに適当でないと認めるとき、又は当事者が不当な目的でみだりに第一項の申立てをしたと認めるとき"
    en "when the commissioner finds it not appropriate to conduct the procedure for reasons such as the customer being found capable of resolving the dispute, or finds that the party filed the petition wrongfully for an unjust purpose"]
def «紛争解決手続を実施しない場合» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  «紛争解決手続の申立てをすることができる» w «申立て» ∧
  («紛争解決手続を行うのに適当でない» w «申立て» ∨ «不当な目的でみだりに申立てをした» w «申立て»)

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («紛争解決手続を実施しない場合» w a) := by
  unfold «紛争解決手続を実施しない場合»; infer_instance

/-- 第四項ただし書前段: 紛争解決委員は、紛争解決手続を実施しないものとする。その申立ての紛争解決委員の
各人が負い、特定の者に対して負うものではない。 -/
@[provision "52_73/4", term "ただし、紛争解決委員は、当該申立てに係る当事者である加入銀行業関係業者の顧客が当該銀行業務等関連紛争を適切に解決するに足りる能力を有する者と認められることその他の事由により紛争解決手続を行うのに適当でないと認めるとき、又は当事者が不当な目的でみだりに第一項の申立てをしたと認めるときは、紛争解決手続を実施しないものとし"
    en "however, the commissioners are not to conduct the procedure when they find it not appropriate, or find that the party filed the petition wrongfully for an unjust purpose"]
def «紛争解決手続を実施しない義務» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («紛争解決委員» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«紛争解決委員» w «申立て» «紛争解決委員» ∧ «紛争解決手続を実施しない場合» w «申立て» then
    some { obligor := .person «紛争解決委員», owedTo := .none, deadline := .continuing }
  else none

/-- 第四項ただし書後段: 紛争解決委員が受託紛争解決機関の手続に付することが適当と認める場合。 -/
@[provision "52_73/4", term "紛争解決委員が当該申立てを受託紛争解決機関における紛争解決手続に相当する手続に付することが適当と認めるとき"
    en "when the commissioner finds it appropriate to refer the petition to an equivalent procedure at an entrusted dispute resolution organization"]
def «受託紛争解決機関に委託する場合» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  «紛争解決手続の申立てをすることができる» w «申立て» ∧ «受託紛争解決機関の手続に付することが適当» w «申立て»

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («受託紛争解決機関に委託する場合» w a) := by
  unfold «受託紛争解決機関に委託する場合»; infer_instance

/-- 第四項ただし書後段: 指定紛争解決機関は、受託紛争解決機関に紛争解決手続の業務を委託する
ものとする（申立てを受けた機関が負う。）。 -/
@[provision "52_73/4", term "紛争解決委員が当該申立てを受託紛争解決機関における紛争解決手続に相当する手続に付することが適当と認めるときは、指定紛争解決機関は、受託紛争解決機関に紛争解決手続の業務を委託するものとする"
    en "when the commissioner finds it appropriate to refer the petition to an equivalent procedure at an entrusted organization, the designated organization is to entrust the dispute resolution services to the entrusted organization"]
def «受託紛争解決機関に委託する義務» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «受託紛争解決機関に委託する場合» w «申立て» then
    some { obligor := .person (w.«第五十二条の七十三_申立先» «申立て»), owedTo := .none
           deadline := .continuing }
  else none

/-- 第四項本文: 指定紛争解決機関が第一項の申立てを紛争解決委員による紛争解決手続に付する場合
（ただし書に該当しない場合）。 -/
@[provision "52_73/4", term "第一項の申立てを第二項の規定により選任した紛争解決委員（以下この条及び次条第一項において単に「紛争解決委員」という。）による紛争解決手続に付する"
    en "refer the petition under paragraph 1 to dispute resolution procedure by the commissioners appointed under paragraph 2"]
def «紛争解決委員による紛争解決手続に付する場合» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  unless' («紛争解決手続の申立てをすることができる» w «申立て»)
    («紛争解決手続を実施しない場合» w «申立て» ∨ «受託紛争解決機関に委託する場合» w «申立て»)

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («紛争解決委員による紛争解決手続に付する場合» w a) := by
  unfold «紛争解決委員による紛争解決手続に付する場合»; infer_instance

/-- 第四項本文: 指定紛争解決機関は、第一項の申立てを紛争解決委員による紛争解決手続に付するものと
する（申立てを受けた機関が負う。）。 -/
@[provision "52_73/4", term "指定紛争解決機関は、第一項の申立てを第二項の規定により選任した紛争解決委員（以下この条及び次条第一項において単に「紛争解決委員」という。）による紛争解決手続に付するものとする"
    en "the designated dispute resolution organization is to refer the petition under paragraph 1 to dispute resolution procedure by the commissioners appointed under paragraph 2"]
def «紛争解決手続に付する義務» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «紛争解決委員による紛争解決手続に付する場合» w «申立て» then
    some { obligor := .person (w.«第五十二条の七十三_申立先» «申立て»), owedTo := .none
           deadline := .continuing }
  else none

/-! ## 第五項 不実施・委託の通知 -/

/-- 第五項: 前項ただし書の規定により紛争解決委員が紛争解決手続を実施しないこととしたとき、又は
受託紛争解決機関に業務を委託することとしたときは、指定紛争解決機関は、第一項の申立てをした者に
対し、その旨を理由を付して通知するものとする（申立てをした者に対して負う。）。 -/
@[provision "52_73/5", term "前項ただし書の規定により紛争解決委員が紛争解決手続を実施しないこととしたとき、又は受託紛争解決機関に業務を委託することとしたときは、指定紛争解決機関は、第一項の申立てをした者に対し、その旨を理由を付して通知するものとする"
    en "when under the proviso of the preceding paragraph the commissioners decide not to conduct the procedure or the services are to be entrusted to an entrusted organization, the designated organization is to notify the petitioner to that effect with reasons"]
def «不実施等の通知義務» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «紛争解決手続を実施しない場合» w «申立て» ∨ «受託紛争解決機関に委託する場合» w «申立て» then
    some { obligor := .person (w.«第五十二条の七十三_申立先» «申立て»)
           owedTo := .person (w.«第五十二条の七十三_申立てをした者» «申立て»), deadline := .continuing }
  else none

/-- 第五項: 通知義務が果たされている（申立てをした者に理由を付して通知した。）。 -/
@[provision "52_73/5"]
def «不実施等の通知義務を満たす» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  ∀ _d ∈ («不実施等の通知義務» w «申立て»).toList,
    (w.«第五十二条の七十三_通知の日» «申立て»).isSome = true ∧
    w.«第五十二条の七十三_通知に理由を付した» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («不実施等の通知義務を満たす» w a) := by
  unfold «不実施等の通知義務を満たす»; infer_instance

/-! ## 第六項 紛争解決委員の権限 -/

/-- 第六項: 紛争解決委員がする行為の種類（意見の聴取等は相手方の人に対してする。）。 -/
@[provision "52_73/6", term "当事者若しくは参考人から意見を聴取し、若しくは報告書の提出を求め、又は当事者から参考となるべき帳簿書類その他の物件の提出を求め、和解案を作成して、その受諾を勧告し、又は特別調停（第五十二条の六十七第六項に規定する特別調停案を提示することをいう。）"
    en "hearing opinions, requesting reports, requesting books and articles, recommending acceptance of a settlement proposal, or special conciliation"]
inductive «紛争解決委員の行為» where
  /-- 意見を聴取する。 -/
  | «意見の聴取»
  /-- 報告書の提出を求める。 -/
  | «報告書の提出の要求»
  /-- 参考となるべき帳簿書類その他の物件の提出を求める。 -/
  | «帳簿書類その他の物件の提出の要求»
  /-- 和解案を作成して、その受諾を勧告する。 -/
  | «和解案の受諾の勧告»
  /-- 特別調停（第五十二条の六十七第六項に規定する特別調停案を提示することをいう。）をする。 -/
  | «特別調停»
  deriving Repr, DecidableEq
attribute [provision "52_73/6", term "意見を聴取し" en "hearing opinions"] «銀行法».«紛争解決委員の行為».«意見の聴取»
attribute [provision "52_73/6", term "報告書の提出を求め" en "requesting reports"] «銀行法».«紛争解決委員の行為».«報告書の提出の要求»
attribute [provision "52_73/6", term "参考となるべき帳簿書類その他の物件の提出を求め" en "requesting useful books, documents and other articles"]
  «銀行法».«紛争解決委員の行為».«帳簿書類その他の物件の提出の要求»
attribute [provision "52_73/6", term "和解案を作成して、その受諾を勧告し" en "preparing a settlement proposal and recommending its acceptance"]
  «銀行法».«紛争解決委員の行為».«和解案の受諾の勧告»
attribute [provision "52_73/6", term "特別調停" en "special conciliation"] «銀行法».«紛争解決委員の行為».«特別調停»

/-- 第六項: 紛争解決委員は、当事者若しくは参考人から意見を聴取し、若しくは報告書の提出を求め、
又は当事者から参考となるべき帳簿書類その他の物件の提出を求め、和解案を作成して、その受諾を
勧告し、又は特別調停をすることができる。相手方は、意見の聴取・報告書の提出・物件の提出の求めについてのみ
読む（和解案の受諾の勧告と特別調停は相手方を問わない。）。 -/
@[provision "52_73/6", term "紛争解決委員は、当事者若しくは参考人から意見を聴取し、若しくは報告書の提出を求め、又は当事者から参考となるべき帳簿書類その他の物件の提出を求め、和解案を作成して、その受諾を勧告し、又は特別調停（第五十二条の六十七第六項に規定する特別調停案を提示することをいう。）をすることができる"
    en "commissioners may hear opinions from or request reports of parties or witnesses, request parties to submit useful books, documents and other articles, prepare a settlement proposal and recommend its acceptance, or conduct special conciliation"]
def «紛争解決委員がすることができる» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («紛争解決委員» : Ref «民法».«人»)
    («行為» : «紛争解決委員の行為») («相手方» : Ref «民法».«人») : Prop :=
  «銀行法».«紛争解決委員» w «申立て» «紛争解決委員» ∧ «紛争解決委員による紛争解決手続に付する場合» w «申立て» ∧
  match «行為» with
  | .«意見の聴取» =>
    «当事者» w «申立て» «相手方» ∨ w.«第五十二条の七十三_参考人である» «申立て» «相手方» = true
  | .«報告書の提出の要求» =>
    «当事者» w «申立て» «相手方» ∨ w.«第五十二条の七十三_参考人である» «申立て» «相手方» = true
  | .«帳簿書類その他の物件の提出の要求» => «当事者» w «申立て» «相手方»
  | .«和解案の受諾の勧告» => True
  | .«特別調停» => True

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て»)
    (m : Ref «民法».«人») (k : «紛争解決委員の行為») (p : Ref «民法».«人») :
    Decidable («紛争解決委員がすることができる» w a m k p) := by
  unfold «紛争解決委員がすることができる»; cases k <;> infer_instance

/-! ## 第七項 非公開 -/

/-- 第七項ただし書: 紛争解決委員は、当事者の同意を得て、相当と認める者の傍聴を許すことができる。
「相当と認める」は不確定概念であり入力とする。 -/
@[provision "52_73/7", term "紛争解決委員は、当事者の同意を得て、相当と認める者の傍聴を許すことができる"
    en "the commissioners may, with the consent of the parties, permit persons they find appropriate to attend"]
def «傍聴を許すことができる» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») («傍聴した者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の七十三_傍聴について当事者の同意を得た» «申立て» «傍聴した者» = true ∧
  w.«第五十二条の七十三_紛争解決委員が相当と認めた» «申立て» «傍聴した者» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て»)
    (h : Ref «民法».«人») : Decidable («傍聴を許すことができる» w a h) := by
  unfold «傍聴を許すことができる»; infer_instance

/-- 第七項: 紛争解決手続は、公開しない。ただし、紛争解決委員は、当事者の同意を得て、相当と認める
者の傍聴を許すことができる。紛争解決委員による紛争解決手続について、公開せず、傍聴した者が
いずれもただし書により許された者である。 -/
@[provision "52_73/7", term "紛争解決手続は、公開しない。ただし、紛争解決委員は、当事者の同意を得て、相当と認める者の傍聴を許すことができる"
    en "dispute resolution procedure is not open to the public; however, the commissioners may, with the consent of the parties, permit persons they find appropriate to attend"]
def «非公開の原則に適合する» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  «紛争解決委員による紛争解決手続に付する場合» w «申立て» →
    w.«第五十二条の七十三_公開した» «申立て» = false ∧
    ∀ h ∈ w.«第五十二条の七十三_傍聴した者» «申立て», «傍聴を許すことができる» w «申立て» h

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («非公開の原則に適合する» w a) := by
  unfold «非公開の原則に適合する»; infer_instance

/-! ## 第八項 開始前の説明 -/

/-- 第八項第三号: その他内閣府令で定める事項（委任事項）。 -/
@[provision "52_73/8/3", term "その他内閣府令で定める事項" en "other matters to be explained specified by Cabinet Office Order" status "delegated"]
def «第八項第三号の事項を説明した» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_その他内閣府令で定める事項を説明した» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («第八項第三号の事項を説明した» w a) := by
  unfold «第八項第三号の事項を説明した»; infer_instance

/-- 第八項柱書: 内閣府令で定めるところにより説明した（委任事項）。 -/
@[provision "52_73/8", term "内閣府令で定めるところ" en "manner of explanation specified by Cabinet Office Order" status "delegated"]
def «内閣府令で定めるところにより説明した» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_内閣府令で定めるところにより説明した» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («内閣府令で定めるところにより説明した» w a) := by
  unfold «内閣府令で定めるところにより説明した»; infer_instance

/-- 第八項第一号: 当該顧客が支払う料金に関する事項を説明した。 -/
@[provision "52_73/8/1", term "当該顧客が支払う料金に関する事項" en "matters concerning the fees payable by the customer"]
def «第八項第一号の事項を説明した» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_料金に関する事項を説明した» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («第八項第一号の事項を説明した» w a) := by
  unfold «第八項第一号の事項を説明した»; infer_instance

/-- 第八項第二号: 第五十二条の六十七第四項第六号に規定する紛争解決手続の開始から終了に至るまでの
標準的な手続の進行を説明した。 -/
@[provision "52_73/8/2", term "第五十二条の六十七第四項第六号に規定する紛争解決手続の開始から終了に至るまでの標準的な手続の進行"
    en "standard course of the dispute resolution procedure from commencement to termination prescribed in Article 52-67(4)(vi)"]
def «第八項第二号の事項を説明した» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_標準的な手続の進行を説明した» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («第八項第二号の事項を説明した» w a) := by
  unfold «第八項第二号の事項を説明した»; infer_instance

/-- 第八項: 指定紛争解決機関は、紛争解決手続の開始に先立ち、当事者である加入銀行業関係業者の
顧客に対し、内閣府令で定めるところにより、次に掲げる事項について、これを記載した書面を交付し、
又はこれを記録した電磁的記録を提供して説明をしなければならない。紛争解決手続を開始する場合に、
開始の日までに（あらかじめ）、当事者である顧客に対して行う。 -/
@[provision "52_73/8", term "指定紛争解決機関は、紛争解決手続の開始に先立ち、当事者である加入銀行業関係業者の顧客に対し、内閣府令で定めるところにより、次に掲げる事項について、これを記載した書面を交付し、又はこれを記録した電磁的記録を提供して説明をしなければならない"
    en "prior to commencing the procedure, the designated organization must explain the following matters to the customer who is a party, as specified by Cabinet Office Order, by delivering a document stating them or providing an electronic or magnetic record recording them"]
def «開始前の説明義務» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «紛争解決委員による紛争解決手続に付する場合» w «申立て» ∧ «加入銀行業関係業者» w «申立て» ∧
      «当事者» w «申立て» (w.«第五十二条の七十三_紛争の当事者である顧客» «申立て») then
    (w.«第五十二条の七十三_紛争解決手続の開始の日» «申立て»).map fun d =>
      { obligor := .person (w.«第五十二条の七十三_申立先» «申立て»)
        owedTo := .person (w.«第五十二条の七十三_紛争の当事者である顧客» «申立て»)
        deadline := .inAdvanceOf d }
  else none

/-- 第八項: 説明義務が果たされている（開始の日までに、書面の交付又は電磁的記録の提供により、
内閣府令で定めるところにより、第一号から第三号までの事項を説明した。）。 -/
@[provision "52_73/8"]
def «開始前の説明義務を満たす» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  ∀ d ∈ («開始前の説明義務» w «申立て»).toList,
    (∃ f ∈ (w.«第五十二条の七十三_説明の日» «申立て»).toList, d.deadline.metBy f false = true) ∧
    (w.«第五十二条の七十三_説明の方法» «申立て»).isSome = true ∧
    «内閣府令で定めるところにより説明した» w «申立て» ∧
    «第八項第一号の事項を説明した» w «申立て» ∧
    «第八項第二号の事項を説明した» w «申立て» ∧
    «第八項第三号の事項を説明した» w «申立て»

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («開始前の説明義務を満たす» w a) := by
  unfold «開始前の説明義務を満たす»; infer_instance

/-! ## 第九項 手続実施記録 -/

/-- 第九項第一号: 銀行業務等関連紛争の当事者が紛争解決手続の申立てをした年月日が記載されている。 -/
@[provision "52_73/9/1", term "銀行業務等関連紛争の当事者が紛争解決手続の申立てをした年月日"
    en "date on which the party to the banking-related dispute filed the petition for dispute resolution"]
def «第九項第一号の記載» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  «当事者» w «申立て» (w.«第五十二条の七十三_申立てをした者» «申立て») ∧
  w.«第五十二条の七十三_記載された申立ての年月日» «申立て» = some (w.«第五十二条の七十三_申立ての日» «申立て»)

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («第九項第一号の記載» w a) := by
  unfold «第九項第一号の記載»; infer_instance

/-- 第九項第二号: 銀行業務等関連紛争の当事者及びその代理人の氏名、商号又は名称が記載されている。 -/
@[provision "52_73/9/2", term "銀行業務等関連紛争の当事者及びその代理人の氏名、商号又は名称"
    en "names, trade names or names of the parties to the dispute and their agents"]
def «第九項第二号の記載» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_当事者及びその代理人の氏名商号又は名称を記載した» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («第九項第二号の記載» w a) := by
  unfold «第九項第二号の記載»; infer_instance

/-- 第九項第三号: 紛争解決委員の氏名が記載されている。 -/
@[provision "52_73/9/3", term "紛争解決委員の氏名" en "names of the dispute resolution commissioners"]
def «第九項第三号の記載» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_紛争解決委員の氏名を記載した» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («第九項第三号の記載» w a) := by
  unfold «第九項第三号の記載»; infer_instance

/-- 第九項第四号: 紛争解決手続の実施の経緯が記載されている。 -/
@[provision "52_73/9/4", term "紛争解決手続の実施の経緯" en "course of the dispute resolution procedure"]
def «第九項第四号の記載» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_紛争解決手続の実施の経緯を記載した» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («第九項第四号の記載» w a) := by
  unfold «第九項第四号の記載»; infer_instance

/-- 第九項第五号: 紛争解決手続の結果（紛争解決手続の終了の理由及びその年月日を含む。）が記載されて
いる。 -/
@[provision "52_73/9/5", term "紛争解決手続の結果（紛争解決手続の終了の理由及びその年月日を含む。）"
    en "result of the procedure, including the reason for and date of its termination"]
def «第九項第五号の記載» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_紛争解決手続の結果を記載した» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («第九項第五号の記載» w a) := by
  unfold «第九項第五号の記載»; infer_instance

/-- 第九項第六号: 前各号に掲げるもののほか、実施した紛争解決手続の内容を明らかにするために必要な
事項であつて内閣府令で定めるもの（委任事項）が記載されている。 -/
@[provision "52_73/9/6", term "前各号に掲げるもののほか、実施した紛争解決手続の内容を明らかにするために必要な事項であつて内閣府令で定めるもの"
    en "in addition to the foregoing, matters necessary to clarify the content of the procedure, specified by Cabinet Office Order" status "delegated"]
def «第九項第六号の記載» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_内閣府令で定める事項を記載した» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («第九項第六号の記載» w a) := by
  unfold «第九項第六号の記載»; infer_instance

/-- 第九項柱書: 内閣府令で定めるところにより作成し、保存している（委任事項）。 -/
@[provision "52_73/9", term "内閣府令で定めるところ" en "manner of preparing and keeping the procedure record specified by Cabinet Office Order" status "delegated"]
def «内閣府令で定めるところにより作成し保存している» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  w.«第五十二条の七十三_内閣府令で定めるところにより作成し保存した» «申立て» = true

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («内閣府令で定めるところにより作成し保存している» w a) := by
  unfold «内閣府令で定めるところにより作成し保存している»; infer_instance

/-- 第九項: 指定紛争解決機関は、内閣府令で定めるところにより、その実施した紛争解決手続に関し、
次に掲げる事項を記載した手続実施記録を作成し、保存しなければならない。紛争解決委員による
紛争解決手続を開始した（実施した）場合に生じ、期限の定めはない。申立てを受けた機関が負い、特定の者に
対して負うものではない。 -/
@[provision "52_73/9", term "指定紛争解決機関は、内閣府令で定めるところにより、その実施した紛争解決手続に関し、次に掲げる事項を記載した手続実施記録を作成し、保存しなければならない"
    en "the designated organization must, as specified by Cabinet Office Order, prepare and keep a procedure implementation record stating the following matters concerning the procedure it conducted"]
def «手続実施記録の作成保存義務» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «紛争解決委員による紛争解決手続に付する場合» w «申立て» ∧
      (w.«第五十二条の七十三_紛争解決手続の開始の日» «申立て»).isSome = true then
    some { obligor := .person (w.«第五十二条の七十三_申立先» «申立て»), owedTo := .none
           deadline := .continuing }
  else none

/-- 第九項: 作成保存義務が果たされている（第一号から第六号までの事項を記載した手続実施記録を、
内閣府令で定めるところにより作成し、保存している。）。 -/
@[provision "52_73/9"]
def «手続実施記録の作成保存義務を満たす» (w : «第五十二条の七十三の紛争解決手続の事実»)
    («申立て» : Ref «第五十二条の七十三第一項の申立て») : Prop :=
  ∀ _d ∈ («手続実施記録の作成保存義務» w «申立て»).toList,
    w.«第五十二条の七十三_手続実施記録を作成した» «申立て» = true ∧
    w.«第五十二条の七十三_手続実施記録を保存している» «申立て» = true ∧
    «内閣府令で定めるところにより作成し保存している» w «申立て» ∧
    «第九項第一号の記載» w «申立て» ∧ «第九項第二号の記載» w «申立て» ∧
    «第九項第三号の記載» w «申立て» ∧ «第九項第四号の記載» w «申立て» ∧
    «第九項第五号の記載» w «申立て» ∧ «第九項第六号の記載» w «申立て»

instance (w : «第五十二条の七十三の紛争解決手続の事実») (a : Ref «第五十二条の七十三第一項の申立て») :
    Decidable («手続実施記録の作成保存義務を満たす» w a) := by
  unfold «手続実施記録の作成保存義務を満たす»; infer_instance

end «銀行法»
