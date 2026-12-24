import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art15
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art30
import Law.L356AC0000000059.Art52_17
import Law.L356AC0000000059.Art52_23
import Law.L356AC0000000059.Art52_23_2
import Law.L356AC0000000059.Art52_35
import Law.L356AC0000000059.Art52_61_10
import Law.L356AC0000000059.Art52_60_14
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十三条（届出事項）

第一項（銀行）、第二項（銀行主要株主）、第三項（銀行持株会社）、第四項（銀行代理業者）、第五項
（電子決済等取扱業者）及び第六項（電子決済等代行業者）の届出義務と、第七項（第二条第十一項の準用）を
符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 届出を要する一の事由は実体（`«第五十三条の届出事由»`）であり、その者に生じた事由のすべてを挙げる事実
  （`«第五十三条_生じた事由»`）が導く。事由の種類（項ごとの列挙を項で包んだもの）、事由の日、届出の日、内閣府令で
  定めるところにより届け出たかは事由についての事実である（`«第五十三条の届出事由の事実»`）。旧符号化では事由を
  一の記録とし、種類の型を項ごとの引数としていた。
* 事由に係る会社（第一項第二号・第三号、第三項第三号・第四号の会社）は事由についての事実
  （`«第五十三条_事由に係る会社»`）であり、旧符号化の会社の番号に代わる。子会社でなくなつた原因となつた会社分割
  又は事業の譲渡（第三十条・第五十二条の三十五の `«銀行法施行令».«会社分割等»`）も事由についての事実である。
  第五項・第六項の契約は、第五十二条の六十の十四・第五十二条の六十一の十の契約の実体を事由が指す。契約の相手方の
  銀行は、この状況の人（`«この状況の人»`）のうちから求める。
* 「…になつたとき」「…でなくなつたとき」は、事由の前の状況（`«事由の前»`）と事由の後の状況（`w`。「しよう
  とするとき」にあつては、しようとする時点）を比べる。同じ `Ref` は両方の状況で同じ者である（旧符号化の
  `«第五十三条_事由の前の主体»`（番号による対応）はなくなつた。）。旧符号化で種類の構成子が持つていた事由の前の
  関係者・子会社の範囲に関する事実・会社の事実は、この二つの状況から読む。
* 状況は項ごとに置く（`«第五十三条第一項の事実»` 〜 `«第五十三条第六項の事実»`）。いずれも事由の事実を拡張し、
  `«第五十三条の事実»` はそのすべてを拡張する。
* 届出は内閣総理大臣に対してするもので、その受理は第五十九条により委任される内閣総理大臣の権限である。項ごとに
  受理の権限を定数（`named% "銀行法第五十三条第一項の届出の受理"` 等）とし、義務は届出をする者が、その権限を
  行う行政機関（`«権限を行う行政機関»`）に対して負う。
* 「しようとするとき」の届出（第一項第二号・第四号・第六号、第三項第三号・第六号）は、事由の日（その行為を
  しようとする日）に対する `Deadline.inAdvanceOf` とする。その他の届出には法律に期限の定めがない（内閣府令で
  定めるところによる）ので `.continuing` とし、内閣府令で定めるところにより届け出たかを入力とする。
  第一項第二号の事由の日は第十六条の二の `«子会社としようとする日»` と同じ日であるが、届出は事由ごとに問うので
  事由の日として問う。
* 「その他内閣府令（金融破綻処理制度及び金融危機管理に係るものについては、内閣府令・財務省令）で定める場合」
  は `status "delegated"` の入力とする。
* 第一項第二号の会社は第十六条の二、第三項第三号・第四号の会社は第五十二条の二十三・第五十二条の二十三の二の
  定義を用いる。第一項第二号の「第三十条第一項から第三項まで又は金融機関の合併及び転換に関する法律第五条
  第一項の認可」は第十六条の二第四項の `«合併等の認可を受ける場合»` による。
* 第七項は、準用の文全体を実体 `«第五十三条第七項の準用»` とし、第一項第七号・第二項第六号・第三項第八号の一の
  株主の議決権の数を第二条第十一項により数えることを、同項の符号化（`«保有する議決権の数の合計»`）を呼ぶ定義として
  表す。総株主の議決権は第二条第六項の
  `«総株主等の議決権»` による。一の株主は、この状況の人のうちから求める。
* 第五項の旧 `«第五十三条_委託銀行との間で締結した契約»`（第五十二条の六十の十四の事実を包む記録）はなくなり、
  事由が契約（`«電子決済等取扱業に係る契約»`）を指す。
* 事由の種類は号（第四項〜第六項にあつては「…したとき」）ごとの構成子とし、各構成子はその号の文言を term とする。
  第二項第五号・第三項第五号の解散と、設立、株式移転、合併又は新設分割を無効とする判決の確定は、それぞれ別の
  構成子とする。構成子は事由の別だけを持ち、判断を要する事柄（「合併により…を設立する」、「第五号の場合」、
  「第一号に規定する認可」に係ること、内閣府令で定める場合に該当すること）はそれぞれ事由の事実とする。
  第二項第四号の「前号の場合を除く」、第三項第四号の「第二号の場合を除く」は、その号の事実（議決権の保有者でなく
  なつた、銀行を子会社とする持株会社でなくなつた）を同じ事由の前後の状況で判断する。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 共通 -/

/-- 第五十三条: 届出の対象となる一の事由（ある者に生じた事由）。 -/
@[provision "53/1", term "次の各号のいずれかに該当するとき" en "an occasion of falling under any of the following items (one occurrence)", entity]
structure «第五十三条の届出事由» where
  deriving Repr, DecidableEq

/-- 第一項各号: 銀行に生じた事由の種類。 -/
@[provision "53/1", term "次の各号" en "the following items (which one)"]
inductive «第五十三条第一項の事由の種類» where
  /-- 第一号: 営業を開始した。 -/
  | «営業の開始»
  /-- 第二号: 事由に係る会社を子会社としようとする。 -/
  | «会社を子会社としようとする»
  /-- 第三号前段: 事由に係る会社（子会社）が子会社でなくなつた。 -/
  | «子会社が子会社でなくなつた»
  /-- 第三号後段: 子会社対象銀行等に該当する子会社（事由に係る会社）が子会社対象銀行等に該当しない子会社になつた。
  第五号の場合であるかは事由の事実（`«第五十三条_第一項第五号の場合である»`）として問う。 -/
  | «子会社対象銀行等に該当しない子会社になつた»
  /-- 第四号: 資本金の額を増加しようとする。 -/
  | «資本金の額の増加»
  /-- 第五号: この法律の規定による認可を受けた事項を実行した。 -/
  | «認可を受けた事項の実行»
  /-- 第六号: 外国において駐在員事務所を設置しようとする。 -/
  | «外国における駐在員事務所の設置»
  /-- 第七号: 議決権が一の株主により取得され、又は保有されることとなつた。 -/
  | «議決権の取得又は保有»
  /-- 第八号: その他の事由。内閣府令（金融破綻処理制度及び金融危機管理に係るものについては、内閣府令・財務省令）
  で定める場合に該当するかは事由の事実（`«第五十三条_第一項第八号の内閣府令で定める場合に該当する»`）として問う。 -/
  | «その他»
  deriving Repr, DecidableEq
attribute [provision "53/1/1", term "営業を開始したとき" en "when it has commenced business"] «銀行法».«第五十三条第一項の事由の種類».«営業の開始»
attribute [provision "53/1/2", term "子会社としようとする" en "intends to make it a subsidiary"] «銀行法».«第五十三条第一項の事由の種類».«会社を子会社としようとする»
attribute [provision "53/1/3", term "その子会社が子会社でなくなつた" en "its subsidiary has ceased to be a subsidiary"] «銀行法».«第五十三条第一項の事由の種類».«子会社が子会社でなくなつた»
attribute [provision "53/1/3", term "子会社対象銀行等に該当する子会社が当該子会社対象銀行等に該当しない子会社になつた" en "a subsidiary that is a bank etc. eligible as a subsidiary has become a subsidiary that is not"] «銀行法».«第五十三条第一項の事由の種類».«子会社対象銀行等に該当しない子会社になつた»
attribute [provision "53/1/4", term "資本金の額を増加しようとするとき" en "when it intends to increase the amount of its stated capital"] «銀行法».«第五十三条第一項の事由の種類».«資本金の額の増加»
attribute [provision "53/1/5", term "この法律の規定による認可を受けた事項を実行したとき" en "when it has carried out a matter authorised under this Act"] «銀行法».«第五十三条第一項の事由の種類».«認可を受けた事項の実行»
attribute [provision "53/1/6", term "外国において駐在員事務所を設置しようとするとき" en "when it intends to establish a representative office in a foreign state"] «銀行法».«第五十三条第一項の事由の種類».«外国における駐在員事務所の設置»
attribute [provision "53/1/7", term "取得され、又は保有されることとなつた" en "have come to be acquired or held"] «銀行法».«第五十三条第一項の事由の種類».«議決権の取得又は保有»
attribute [provision "53/1/8", term "その他内閣府令（金融破綻処理制度及び金融危機管理に係るものについては、内閣府令・財務省令）で定める場合" en "other cases specified by Cabinet Office Order (or Cabinet Office Order and Order of the Ministry of Finance)"] «銀行法».«第五十三条第一項の事由の種類».«その他»

/-- 第二項各号: 銀行主要株主（であつた者）に生じた事由の種類。第五号の解散には、設立、株式移転、合併又は新設分割を
無効とする判決の確定を含む。 -/
@[provision "53/2", term "次の各号" en "the following items (which one)"]
inductive «第五十三条第二項の事由の種類» where
  /-- 第一号: 第五十二条の九第一項の認可に係る銀行主要株主になつた、又は当該認可に係る銀行主要株主として設立された。 -/
  | «銀行主要株主になつた»
  /-- 第二号: 銀行の総株主の議決権の百分の五十を超える議決権の保有者となつた。 -/
  | «百分の五十を超える議決権の保有者となつた»
  /-- 第三号: 銀行の主要株主基準値以上の数の議決権の保有者でなくなつた。 -/
  | «主要株主基準値以上の数の議決権の保有者でなくなつた»
  /-- 第四号: 銀行の総株主の議決権の百分の五十を超える議決権の保有者でなくなつた。 -/
  | «百分の五十を超える議決権の保有者でなくなつた»
  /-- 第五号: 解散した。 -/
  | «解散»
  /-- 第五号: 設立を無効とする判決が確定した。 -/
  | «設立を無効とする判決の確定»
  /-- 第五号: 株式移転を無効とする判決が確定した。 -/
  | «株式移転を無効とする判決の確定»
  /-- 第五号: 合併を無効とする判決が確定した。当該合併により当該届出をする者（銀行の主要株主基準値以上の数の議決権
  の保有者となる会社その他の法人）を設立したかは事由の事実（`«第五十三条_当該合併により主要株主基準値以上の議決権の保有者となる法人を設立した»`）として問う。 -/
  | «合併を無効とする判決の確定»
  /-- 第五号: 新設分割を無効とする判決が確定した。 -/
  | «新設分割を無効とする判決の確定»
  /-- 第六号: その総株主の議決権の百分の五十を超える議決権が一の株主により取得され、又は保有されることとなつた。 -/
  | «議決権の取得又は保有»
  /-- 第七号: その他の事由。内閣府令で定める場合に該当するかは事由の事実として問う。 -/
  | «その他»
  deriving Repr, DecidableEq
attribute [provision "53/2/1", term "第五十二条の九第一項の認可に係る銀行主要株主になつたとき、又は当該認可に係る銀行主要株主として設立された" en "has become, or has been incorporated as, a bank major shareholder pertaining to the authorisation under Article 52-9(1)"] «銀行法».«第五十三条第二項の事由の種類».«銀行主要株主になつた»
attribute [provision "53/2/2", term "銀行の総株主の議決権の百分の五十を超える議決権の保有者となつた" en "has become a holder of voting rights exceeding 50/100 of all shareholders' voting rights of a bank"] «銀行法».«第五十三条第二項の事由の種類».«百分の五十を超える議決権の保有者となつた»
attribute [provision "53/2/3", term "銀行の主要株主基準値以上の数の議決権の保有者でなくなつた" en "has ceased to be a holder of voting rights at or above the major shareholder threshold of a bank"] «銀行法».«第五十三条第二項の事由の種類».«主要株主基準値以上の数の議決権の保有者でなくなつた»
attribute [provision "53/2/4", term "銀行の総株主の議決権の百分の五十を超える議決権の保有者でなくなつた" en "has ceased to be a holder of voting rights exceeding 50/100 of all shareholders' voting rights of a bank"] «銀行法».«第五十三条第二項の事由の種類».«百分の五十を超える議決権の保有者でなくなつた»
attribute [provision "53/2/5", term "解散した" en "has dissolved"] «銀行法».«第五十三条第二項の事由の種類».«解散»
attribute [provision "53/2/5", term "設立" context "（設立、株式移転" en "incorporation (judgment invalidating it has become final)"] «銀行法».«第五十三条第二項の事由の種類».«設立を無効とする判決の確定»
attribute [provision "53/2/5", term "株式移転" en "share transfer (judgment invalidating it has become final)"] «銀行法».«第五十三条第二項の事由の種類».«株式移転を無効とする判決の確定»
attribute [provision "53/2/5", term "合併（当該合併により銀行の主要株主基準値以上の数の議決権の保有者となる会社その他の法人を設立する場合に限る。）" en "merger (limited to one incorporating a company or other juridical person that becomes a holder of voting rights at or above the major shareholder threshold of a bank; judgment invalidating it has become final)"] «銀行法».«第五十三条第二項の事由の種類».«合併を無効とする判決の確定»
attribute [provision "53/2/5", term "新設分割" en "incorporation-type company split (judgment invalidating it has become final)"] «銀行法».«第五十三条第二項の事由の種類».«新設分割を無効とする判決の確定»
attribute [provision "53/2/6", term "取得され、又は保有されることとなつた" en "have come to be acquired or held"] «銀行法».«第五十三条第二項の事由の種類».«議決権の取得又は保有»
attribute [provision "53/2/7", term "その他内閣府令で定める場合" en "other cases specified by Cabinet Office Order"] «銀行法».«第五十三条第二項の事由の種類».«その他»

/-- 第三項各号: 銀行持株会社（であつた会社）に生じた事由の種類。第五号の解散には、設立、株式移転、合併又は新設分割
を無効とする判決の確定を含む。 -/
@[provision "53/3", term "次の各号" en "the following items (which one)"]
inductive «第五十三条第三項の事由の種類» where
  /-- 第一号: 第五十二条の十七第一項の認可に係る銀行持株会社になつた、又は当該認可に係る銀行持株会社として設立された。 -/
  | «銀行持株会社になつた»
  /-- 第二号: 銀行を子会社とする持株会社でなくなつた。 -/
  | «持株会社でなくなつた»
  /-- 第三号: 事由に係る会社を子会社としようとする。 -/
  | «会社を子会社としようとする»
  /-- 第四号前段: 事由に係る会社（子会社）が子会社でなくなつた。 -/
  | «子会社が子会社でなくなつた»
  /-- 第四号後段: 子会社対象銀行等に該当する子会社が子会社対象銀行等に該当しない子会社になつた、又は特例子会社
  対象会社に該当する持株特定子会社が特例子会社対象会社に該当しない持株特定子会社になつた。第七号の場合であるかは
  事由の事実（`«第五十三条_第三項第七号の場合である»`）として問う。 -/
  | «子会社の区分の変更»
  /-- 第五号: 解散した。 -/
  | «解散»
  /-- 第五号: 設立を無効とする判決が確定した。 -/
  | «設立を無効とする判決の確定»
  /-- 第五号: 株式移転を無効とする判決が確定した。 -/
  | «株式移転を無効とする判決の確定»
  /-- 第五号: 合併を無効とする判決が確定した。当該合併により当該届出をする者（銀行を子会社とする持株会社）を設立
  したかは事由の事実（`«第五十三条_当該合併により銀行を子会社とする持株会社を設立した»`）として問う。 -/
  | «合併を無効とする判決の確定»
  /-- 第五号: 新設分割を無効とする判決が確定した。 -/
  | «新設分割を無効とする判決の確定»
  /-- 第六号: 資本金の額を変更しようとする。 -/
  | «資本金の額の変更»
  /-- 第七号: この法律の規定による認可を受けた事項を実行した。第一号に規定する認可（第五十二条の十七第一項の
  認可）に係るものかは事由の事実（`«第五十三条_実行した事項が第一号に規定する認可に係る»`）として問う。 -/
  | «認可を受けた事項の実行»
  /-- 第八号: その総株主の議決権の百分の五を超える議決権が一の株主により取得され、又は保有されることとなつた。 -/
  | «議決権の取得又は保有»
  /-- 第九号: その他の事由。内閣府令で定める場合に該当するかは事由の事実として問う。 -/
  | «その他»
  deriving Repr, DecidableEq
attribute [provision "53/3/1", term "第五十二条の十七第一項の認可に係る銀行持株会社になつたとき、又は当該認可に係る銀行持株会社として設立された" en "has become, or has been incorporated as, a bank holding company pertaining to the authorisation under Article 52-17(1)"] «銀行法».«第五十三条第三項の事由の種類».«銀行持株会社になつた»
attribute [provision "53/3/2", term "銀行を子会社とする持株会社でなくなつた" en "has ceased to be a holding company having a bank as its subsidiary"] «銀行法».«第五十三条第三項の事由の種類».«持株会社でなくなつた»
attribute [provision "53/3/3", term "子会社としようとする" en "intends to make it a subsidiary"] «銀行法».«第五十三条第三項の事由の種類».«会社を子会社としようとする»
attribute [provision "53/3/4", term "その子会社が子会社でなくなつた" en "its subsidiary has ceased to be a subsidiary"] «銀行法».«第五十三条第三項の事由の種類».«子会社が子会社でなくなつた»
attribute [provision "53/3/4", term "子会社対象銀行等に該当する子会社が当該子会社対象銀行等に該当しない子会社になつたとき、若しくは特例子会社対象会社に該当する持株特定子会社が当該特例子会社対象会社に該当しない持株特定子会社になつた" en "a subsidiary that is a bank etc. eligible as a subsidiary has become one that is not, or a specified holding-company subsidiary that is a special subsidiary-eligible company has become one that is not"] «銀行法».«第五十三条第三項の事由の種類».«子会社の区分の変更»
attribute [provision "53/3/5", term "解散した" en "has dissolved"] «銀行法».«第五十三条第三項の事由の種類».«解散»
attribute [provision "53/3/5", term "設立" context "（設立、株式移転" en "incorporation (judgment invalidating it has become final)"] «銀行法».«第五十三条第三項の事由の種類».«設立を無効とする判決の確定»
attribute [provision "53/3/5", term "株式移転" en "share transfer (judgment invalidating it has become final)"] «銀行法».«第五十三条第三項の事由の種類».«株式移転を無効とする判決の確定»
attribute [provision "53/3/5", term "合併（当該合併により銀行を子会社とする持株会社を設立するものに限る。）" en "merger (limited to one incorporating a holding company having a bank as its subsidiary; judgment invalidating it has become final)"] «銀行法».«第五十三条第三項の事由の種類».«合併を無効とする判決の確定»
attribute [provision "53/3/5", term "新設分割" en "incorporation-type company split (judgment invalidating it has become final)"] «銀行法».«第五十三条第三項の事由の種類».«新設分割を無効とする判決の確定»
attribute [provision "53/3/6", term "資本金の額を変更しようとするとき" en "when it intends to change the amount of its stated capital"] «銀行法».«第五十三条第三項の事由の種類».«資本金の額の変更»
attribute [provision "53/3/7", term "この法律の規定による認可（第一号に規定する認可を除く。）を受けた事項を実行した" en "has carried out a matter authorised under this Act (excluding the authorisation in item (i))"] «銀行法».«第五十三条第三項の事由の種類».«認可を受けた事項の実行»
attribute [provision "53/3/8", term "取得され、又は保有されることとなつた" en "have come to be acquired or held"] «銀行法».«第五十三条第三項の事由の種類».«議決権の取得又は保有»
attribute [provision "53/3/9", term "その他内閣府令で定める場合" en "other cases specified by Cabinet Office Order"] «銀行法».«第五十三条第三項の事由の種類».«その他»

/-- 第四項: 銀行代理業者に生じた事由の種類。 -/
@[provision "53/4", term "銀行代理業を開始したとき、その他内閣府令で定める場合に該当するとき" en "when it has commenced bank agency business or in any other case specified by Cabinet Office Order (which)"]
inductive «第五十三条第四項の事由の種類» where
  /-- 銀行代理業を開始した。 -/
  | «銀行代理業の開始»
  /-- その他の事由。内閣府令で定める場合に該当するかは事由の事実として問う。 -/
  | «その他»
  deriving Repr, DecidableEq
attribute [provision "53/4", term "銀行代理業を開始した" en "has commenced bank agency business"] «銀行法».«第五十三条第四項の事由の種類».«銀行代理業の開始»
attribute [provision "53/4", term "その他内閣府令で定める場合" en "other cases specified by Cabinet Office Order"] «銀行法».«第五十三条第四項の事由の種類».«その他»

/-- 第五項: 電子決済等取扱業者に生じた事由の種類。 -/
@[provision "53/5", term "電子決済等取扱業を開始したとき、委託銀行との間で第五十二条の六十の十四の契約を締結したとき、その他内閣府令で定める場合に該当するとき" en "when it has commenced electronic payment handling business, has concluded the contract under Article 52-60-14 with an entrusting bank, or in any other case specified by Cabinet Office Order (which)"]
inductive «第五十三条第五項の事由の種類» where
  /-- 電子決済等取扱業を開始した。 -/
  | «電子決済等取扱業の開始»
  /-- 委託銀行との間で契約（事由が指す契約）を締結した。 -/
  | «委託銀行との契約の締結»
  /-- その他の事由。内閣府令で定める場合に該当するかは事由の事実として問う。 -/
  | «その他»
  deriving Repr, DecidableEq
attribute [provision "53/5", term "電子決済等取扱業を開始した" en "has commenced electronic payment handling business"] «銀行法».«第五十三条第五項の事由の種類».«電子決済等取扱業の開始»
attribute [provision "53/5", term "委託銀行との間で第五十二条の六十の十四の契約を締結した" en "has concluded the contract under Article 52-60-14 with an entrusting bank"] «銀行法».«第五十三条第五項の事由の種類».«委託銀行との契約の締結»
attribute [provision "53/5", term "その他内閣府令で定める場合" en "other cases specified by Cabinet Office Order"] «銀行法».«第五十三条第五項の事由の種類».«その他»

/-- 第六項: 電子決済等代行業者に生じた事由の種類。 -/
@[provision "53/6", term "電子決済等代行業を開始したとき、銀行との間で第五十二条の六十一の十第一項の契約を締結したとき、その他内閣府令で定める場合に該当するとき" en "when it has commenced electronic payment intermediary business, has concluded the contract under Article 52-61-10(1) with a bank, or in any other case specified by Cabinet Office Order (which)"]
inductive «第五十三条第六項の事由の種類» where
  /-- 電子決済等代行業を開始した。 -/
  | «電子決済等代行業の開始»
  /-- 銀行との間で契約（事由が指す契約）を締結した。 -/
  | «銀行との契約の締結»
  /-- その他の事由。内閣府令で定める場合に該当するかは事由の事実として問う。 -/
  | «その他»
  deriving Repr, DecidableEq
attribute [provision "53/6", term "電子決済等代行業を開始した" en "has commenced electronic payment intermediary business"] «銀行法».«第五十三条第六項の事由の種類».«電子決済等代行業の開始»
attribute [provision "53/6", term "銀行との間で第五十二条の六十一の十第一項の契約を締結した" en "has concluded the contract under Article 52-61-10(1) with a bank"] «銀行法».«第五十三条第六項の事由の種類».«銀行との契約の締結»
attribute [provision "53/6", term "その他内閣府令で定める場合" en "other cases specified by Cabinet Office Order"] «銀行法».«第五十三条第六項の事由の種類».«その他»

/-- 第五十三条: 次の各号のいずれか（いずれの項の届出をする者に生じた、いずれの号等の事由か）。 -/
@[provision "53/1", term "次の各号のいずれか" en "which one of the following items (of which paragraph)"]
inductive «第五十三条の事由の種類» where
  /-- 第一項（銀行）の事由。 -/
  | «第一項» («第五十三条_第一項の種類» : «第五十三条第一項の事由の種類»)
  /-- 第二項（銀行主要株主）の事由。 -/
  | «第二項» («第五十三条_第二項の種類» : «第五十三条第二項の事由の種類»)
  /-- 第三項（銀行持株会社）の事由。 -/
  | «第三項» («第五十三条_第三項の種類» : «第五十三条第三項の事由の種類»)
  /-- 第四項（銀行代理業者）の事由。 -/
  | «第四項» («第五十三条_第四項の種類» : «第五十三条第四項の事由の種類»)
  /-- 第五項（電子決済等取扱業者）の事由。 -/
  | «第五項» («第五十三条_第五項の種類» : «第五十三条第五項の事由の種類»)
  /-- 第六項（電子決済等代行業者）の事由。 -/
  | «第六項» («第五十三条_第六項の種類» : «第五十三条第六項の事由の種類»)
  deriving Repr, DecidableEq
attribute [provision "53/1", term "銀行" context "銀行は、" en "(an event of) a bank"] «銀行法».«第五十三条の事由の種類».«第一項»
attribute [provision "53/2", term "銀行主要株主" context "銀行主要株主（" en "(an event of) a bank major shareholder"] «銀行法».«第五十三条の事由の種類».«第二項»
attribute [provision "53/3", term "銀行持株会社" context "銀行持株会社（" en "(an event of) a bank holding company"] «銀行法».«第五十三条の事由の種類».«第三項»
attribute [provision "53/4", term "銀行代理業者" en "(an event of) a bank agent"] «銀行法».«第五十三条の事由の種類».«第四項»
attribute [provision "53/5", term "電子決済等取扱業者" en "(an event of) an electronic payment handling service provider"] «銀行法».«第五十三条の事由の種類».«第五項»
attribute [provision "53/6", term "電子決済等代行業者" en "(an event of) an electronic payment intermediary service provider"] «銀行法».«第五十三条の事由の種類».«第六項»

/-- 第五十三条の判断に必要な、届出の対象となる事由とその届出に関する事実。 -/
@[provision "53", situation]
structure «第五十三条の届出事由の事実» extends «民法».«人の事実», «権限の委任の事実» where
  /-- その者に生じた、この条の届出の対象となりうる事由（すべてを挙げる。）。 -/
  «第五十三条_生じた事由» : Ref «民法».«人» → List (Ref «第五十三条の届出事由»)
  /-- 事由の種類。 -/
  «第五十三条_事由の種類» : Ref «第五十三条の届出事由» → «第五十三条の事由の種類»
  /-- 事由が生じた日（「しようとするとき」にあつては、その行為をしようとする日）。 -/
  «第五十三条_事由の日» : Ref «第五十三条の届出事由» → Date
  /-- 内閣総理大臣に届け出た日。届け出ていなければ none。 -/
  «第五十三条_届出の日» : Ref «第五十三条の届出事由» → Option Date
  /-- 内閣府令で定めるところにより（その定める期限・方法に従つて）届け出たか（委任事項）。 -/
  «第五十三条_内閣府令で定めるところにより届け出た» : Ref «第五十三条の届出事由» → Bool
  /-- 第一項第二号・第三号、第三項第三号・第四号: 事由に係る会社（子会社としようとする会社、子会社でなくなつた
  会社、区分が変わつた子会社）。これらの事由に限つて問う。 -/
  «第五十三条_事由に係る会社» : Ref «第五十三条の届出事由» → Ref «民法».«人»
  /-- 第一項第三号・第三項第四号: 子会社でなくなつた原因となつた会社分割又は事業の譲渡（すべてを挙げる。その他の
  原因によるときは空）。子会社でなくなつた事由に限つて問う。 -/
  «第五十三条_原因となつた会社分割等» : Ref «第五十三条の届出事由» → List (Ref «銀行法施行令».«会社分割等»)
  /-- 第五項: 委託銀行との間で締結した契約。契約の締結の事由に限つて問う。 -/
  «第五十三条_締結した電子決済等取扱業に係る契約» : Ref «第五十三条の届出事由» → Ref «電子決済等取扱業に係る契約»
  /-- 第六項: 銀行との間で締結した契約。契約の締結の事由に限つて問う。 -/
  «第五十三条_締結した電子決済等代行業に係る契約» : Ref «第五十三条の届出事由» → Ref «電子決済等代行業に係る契約»
  /-- 第一項第三号後段: その事由（子会社対象銀行等に該当しない子会社になつた）が第五号の場合（この法律の規定による
  認可を受けた事項の実行によるもの）であるか。 -/
  «第五十三条_第一項第五号の場合である» : Ref «第五十三条の届出事由» → Bool
  /-- 第三項第四号後段: その事由（子会社の区分の変更）が第七号の場合（この法律の規定による認可を受けた事項の
  実行によるもの）であるか。 -/
  «第五十三条_第三項第七号の場合である» : Ref «第五十三条の届出事由» → Bool
  /-- 第二項第五号: 無効とする判決が確定した合併が、当該合併により銀行の主要株主基準値以上の数の議決権の保有者と
  なる会社その他の法人（届出をする者）を設立するものであつたか。 -/
  «第五十三条_当該合併により主要株主基準値以上の議決権の保有者となる法人を設立した» :
    Ref «第五十三条の届出事由» → Bool
  /-- 第三項第五号: 無効とする判決が確定した合併が、当該合併により銀行を子会社とする持株会社（届出をする者）を
  設立するものであつたか。 -/
  «第五十三条_当該合併により銀行を子会社とする持株会社を設立した» : Ref «第五十三条の届出事由» → Bool
  /-- 第三項第七号: 実行した事項に係る認可が第一号に規定する認可（第五十二条の十七第一項の認可）であるか。 -/
  «第五十三条_実行した事項が第一号に規定する認可に係る» : Ref «第五十三条の届出事由» → Bool
  /-- 第一項第八号: その事由が内閣府令（金融破綻処理制度及び金融危機管理に係るものについては、内閣府令・財務省令）で
  定める場合に該当するか（委任事項）。 -/
  «第五十三条_第一項第八号の内閣府令で定める場合に該当する» : Ref «第五十三条の届出事由» → Bool
  /-- 第二項第七号: その事由が内閣府令で定める場合に該当するか（委任事項）。 -/
  «第五十三条_第二項第七号の内閣府令で定める場合に該当する» : Ref «第五十三条の届出事由» → Bool
  /-- 第三項第九号: その事由が内閣府令で定める場合に該当するか（委任事項）。 -/
  «第五十三条_第三項第九号の内閣府令で定める場合に該当する» : Ref «第五十三条の届出事由» → Bool
  /-- 第四項: その事由が内閣府令で定める場合に該当するか（委任事項）。 -/
  «第五十三条_第四項の内閣府令で定める場合に該当する» : Ref «第五十三条の届出事由» → Bool
  /-- 第五項: その事由が内閣府令で定める場合に該当するか（委任事項）。 -/
  «第五十三条_第五項の内閣府令で定める場合に該当する» : Ref «第五十三条の届出事由» → Bool
  /-- 第六項: その事由が内閣府令で定める場合に該当するか（委任事項）。 -/
  «第五十三条_第六項の内閣府令で定める場合に該当する» : Ref «第五十三条の届出事由» → Bool
attribute [provision "53/1", term "次の各号のいずれかに該当するとき" en "occasions of falling under any of the following items"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_生じた事由»
attribute [provision "53/1/3", term "第五号の場合" en "the case of item (v) (the event is one of carrying out an authorised matter)"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_第一項第五号の場合である»
attribute [provision "53/3/4", term "第七号の場合" en "the case of item (vii) (the event is one of carrying out an authorised matter)"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_第三項第七号の場合である»
attribute [provision "53/2/5", term "当該合併により銀行の主要株主基準値以上の数の議決権の保有者となる会社その他の法人を設立する" en "the merger incorporates a company or other juridical person that becomes a holder of voting rights at or above the major shareholder threshold of a bank"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_当該合併により主要株主基準値以上の議決権の保有者となる法人を設立した»
attribute [provision "53/3/5", term "当該合併により銀行を子会社とする持株会社を設立する" en "the merger incorporates a holding company having a bank as its subsidiary"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_当該合併により銀行を子会社とする持株会社を設立した»
attribute [provision "53/3/7", term "第一号に規定する認可" en "the authorisation prescribed in item (i) (the matter carried out pertains to it)"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_実行した事項が第一号に規定する認可に係る»
attribute [provision "53/1/8", term "内閣府令（金融破綻処理制度及び金融危機管理に係るものについては、内閣府令・財務省令）で定める場合" en "a case specified by Cabinet Office Order (or Cabinet Office Order and Order of the Ministry of Finance)" status "delegated"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_第一項第八号の内閣府令で定める場合に該当する»
attribute [provision "53/2/7", term "内閣府令で定める場合" en "a case specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_第二項第七号の内閣府令で定める場合に該当する»
attribute [provision "53/3/9", term "内閣府令で定める場合" en "a case specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_第三項第九号の内閣府令で定める場合に該当する»
attribute [provision "53/4", term "内閣府令で定める場合" en "a case specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_第四項の内閣府令で定める場合に該当する»
attribute [provision "53/5", term "内閣府令で定める場合" en "a case specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_第五項の内閣府令で定める場合に該当する»
attribute [provision "53/6", term "内閣府令で定める場合" en "a case specified by Cabinet Office Order" status "delegated"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_第六項の内閣府令で定める場合に該当する»
attribute [provision "53/1", term "該当するとき" context "いずれかに該当するときは" en "when it falls under (the date)"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_事由の日»
attribute [provision "53/1", term "その旨を内閣総理大臣に届け出" en "notify the Prime Minister to that effect (date)"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_届出の日»
attribute [provision "53/1", term "内閣府令で定めるところにより" en "as specified by Cabinet Office Order (the notification)"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_内閣府令で定めるところにより届け出た»
attribute [provision "53/1/2", term "第十六条の二第一項第十一号から第十四号までに掲げる会社" en "the company concerned (to be made, or ceasing to be, a subsidiary)"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_事由に係る会社»
attribute [provision "53/1/3", term "会社分割又は事業の譲渡" en "company split or business transfer causing the cessation"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_原因となつた会社分割等»
attribute [provision "53/5", term "第五十二条の六十の十四の契約" en "the contract under Article 52-60-14 concluded"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_締結した電子決済等取扱業に係る契約»
attribute [provision "53/6", term "第五十二条の六十一の十第一項の契約" en "the contract under Article 52-61-10(1) concluded"] «銀行法».«第五十三条の届出事由の事実».«第五十三条_締結した電子決済等代行業に係る契約»

/-- 第一項: 銀行の届出を受理する内閣総理大臣の権限。 -/
@[provision "53/1", term "内閣総理大臣に届け出" actor "内閣総理大臣" en "notify the Prime Minister (authority to receive notifications under Article 53(1))"]
def «第五十三条第一項の届出の受理の権限» : Ref «権限» := named% "銀行法第五十三条第一項の届出の受理"

/-- 第二項: 銀行主要株主の届出を受理する内閣総理大臣の権限。 -/
@[provision "53/2", term "内閣総理大臣に届け出" actor "内閣総理大臣" en "notify the Prime Minister (authority to receive notifications under Article 53(2))"]
def «第五十三条第二項の届出の受理の権限» : Ref «権限» := named% "銀行法第五十三条第二項の届出の受理"

/-- 第三項: 銀行持株会社の届出を受理する内閣総理大臣の権限。 -/
@[provision "53/3", term "内閣総理大臣に届け出" actor "内閣総理大臣" en "notify the Prime Minister (authority to receive notifications under Article 53(3))"]
def «第五十三条第三項の届出の受理の権限» : Ref «権限» := named% "銀行法第五十三条第三項の届出の受理"

/-- 第四項: 銀行代理業者の届出を受理する内閣総理大臣の権限。 -/
@[provision "53/4", term "内閣総理大臣に届け出" actor "内閣総理大臣" en "notify the Prime Minister (authority to receive notifications under Article 53(4))"]
def «第五十三条第四項の届出の受理の権限» : Ref «権限» := named% "銀行法第五十三条第四項の届出の受理"

/-- 第五項: 電子決済等取扱業者の届出を受理する内閣総理大臣の権限。 -/
@[provision "53/5", term "内閣総理大臣に届け出" actor "内閣総理大臣" en "notify the Prime Minister (authority to receive notifications under Article 53(5))"]
def «第五十三条第五項の届出の受理の権限» : Ref «権限» := named% "銀行法第五十三条第五項の届出の受理"

/-- 第六項: 電子決済等代行業者の届出を受理する内閣総理大臣の権限。 -/
@[provision "53/6", term "内閣総理大臣に届け出" actor "内閣総理大臣" en "notify the Prime Minister (authority to receive notifications under Article 53(6))"]
def «第五十三条第六項の届出の受理の権限» : Ref «権限» := named% "銀行法第五十三条第六項の届出の受理"

/-- 第五十三条各項: 内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない。届出をする者が、
その届出の受理の権限を行う行政機関（第五十九条）に対して負う。 -/
@[provision "53/1", term "内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない" en "shall notify the Prime Minister to that effect as specified by Cabinet Office Order"]
def «第五十三条_届出の義務» (w : «第五十三条の届出事由の事実») («権限» : Ref «権限»)
    («届出をする者» : Ref «民法».«人») («期限» : Deadline) : Duty «民法».«人» «国家行政組織法».«行政機関» :=
  { obligor := .person «届出をする者»
    owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «権限» «届出をする者»)
    deadline := «期限» }

/-! ## 第七項 第二条第十一項の準用 -/

/-- 第七項: 第二条第十一項の規定は、第一項第七号、第二項第六号及び第三項第八号に規定する一の株主が取得し、
又は保有することとなつた銀行、銀行主要株主又は銀行持株会社の議決権について準用する。 -/
@[provision "53/7", term "第二条第十一項の規定は、第一項第七号、第二項第六号及び第三項第八号に規定する一の株主が取得し、又は保有することとなつた銀行、銀行主要株主又は銀行持株会社の議決権について準用する" en "Article 2(11) applies mutatis mutandis to the voting rights of a bank, bank major shareholder or bank holding company acquired or held by one shareholder under items of paragraphs (1), (2) and (3)", entity]
structure «第五十三条第七項の準用» where
  deriving Repr, DecidableEq

/-- 第七項: 一の株主が取得し、又は保有することとなつた当該会社の議決権の数（第二条第十一項により算入されるものに
限る。）。 -/
@[provision "53/7", applies "2/11", term "一の株主が取得し、又は保有することとなつた銀行、銀行主要株主又は銀行持株会社の議決権" en "voting rights of a bank, bank major shareholder or bank holding company acquired or held by one shareholder"]
def «第五十三条第七項_一の株主が保有する議決権の数» (w : «子会社の事実») («一の株主» «当該会社» : Ref «民法».«人») :
    Nat :=
  «保有する議決権の数の合計» w [«一の株主»] «当該会社»

/-- 第一項第七号・第三項第八号: 一の株主が当該会社の総株主の議決権の百分の五を超える議決権を保有する。 -/
@[provision "53/1/7", term "総株主の議決権の百分の五を超える議決権" en "voting rights exceeding 5/100 of all shareholders' voting rights"]
def «第五十三条_一の株主が百分の五を超える議決権を保有する» (w : «子会社の事実»)
    («一の株主» «当該会社» : Ref «民法».«人») : Prop :=
  «第五十三条第七項_一の株主が保有する議決権の数» w «一の株主» «当該会社» * 100 >
    «総株主等の議決権» w.«to人及び法人の事実» «当該会社» * 5

instance (w : «子会社の事実») (s c : Ref «民法».«人») :
    Decidable («第五十三条_一の株主が百分の五を超える議決権を保有する» w s c) := by
  unfold «第五十三条_一の株主が百分の五を超える議決権を保有する»; infer_instance

/-- 第二項第六号: 一の株主が当該会社の総株主の議決権の百分の五十を超える議決権を保有する。 -/
@[provision "53/2/6", term "総株主の議決権の百分の五十を超える議決権" en "voting rights exceeding 50/100 of all shareholders' voting rights"]
def «第五十三条_一の株主が百分の五十を超える議決権を保有する» (w : «子会社の事実»)
    («一の株主» «当該会社» : Ref «民法».«人») : Prop :=
  «第五十三条第七項_一の株主が保有する議決権の数» w «一の株主» «当該会社» * 100 >
    «総株主等の議決権» w.«to人及び法人の事実» «当該会社» * 50

instance (w : «子会社の事実») (s c : Ref «民法».«人») :
    Decidable («第五十三条_一の株主が百分の五十を超える議決権を保有する» w s c) := by
  unfold «第五十三条_一の株主が百分の五十を超える議決権を保有する»; infer_instance

/-! ## 第一項 銀行 -/

/-- 第一項の判断に必要な事実: 事由の事実、第十六条の二の子会社の範囲に関する事実、第三十条の会社分割等の事実。 -/
@[provision "53/1", situation]
structure «第五十三条第一項の事実» extends «第五十三条の届出事由の事実», «第十六条の二の事実»,
    «第三十条の会社分割等の事実» where

/-- 第一項第二号: 当該会社が第十六条の二第一項第十一号から第十四号までに掲げる会社（同条第四項の規定により子会社と
することについて認可を受けなければならないとされるもの、すなわち子会社対象銀行等を除く。）である。 -/
@[provision "53/1/2", term "第十六条の二第一項第十一号から第十四号までに掲げる会社（同条第四項の規定により子会社とすることについて認可を受けなければならないとされるものを除く。）" en "a company listed in Article 16-2(1)(xi) to (xiv) (excluding one that requires authorisation under paragraph (4) of that Article to be made a subsidiary)"]
def «第五十三条第一項第二号の会社» (w : «第十六条の二の事実») («当該銀行» «当該会社» : Ref «民法».«人»)
    («判断の日» : Date) :
    Prop :=
  «会社» w.«to人及び法人の事実» «当該会社» ∧
  («第十六条の二第一項第十一号に掲げる会社» w «当該銀行» «当該会社» ∨
    «第十六条の二第一項第十二号に掲げる会社» «判断の日» w «当該銀行» «当該会社» ∨
    «第十六条の二第一項第十三号に掲げる会社» «判断の日» w «当該銀行» «当該会社» ∨
    «第十六条の二第一項第十四号に掲げる会社» «判断の日» w «当該銀行» «当該会社») ∧
  ¬ «子会社対象銀行等» «判断の日» w «当該銀行» «当該会社»

instance (w : «第十六条の二の事実») (b c : Ref «民法».«人») (d : Date) :
    Decidable («第五十三条第一項第二号の会社» w b c d) := by
  unfold «第五十三条第一項第二号の会社»; infer_instance

/-- 第一項第二号: 第十六条の二第一項第十一号から第十四号までに掲げる会社（同条第四項の規定により子会社とすること
について認可を受けなければならないとされるものを除く。）を子会社としようとするとき（第三十条第一項から第三項
まで又は金融機関の合併及び転換に関する法律第五条第一項（認可）の規定による認可を受けて合併、会社分割又は事業の
譲受けをしようとする場合（第十六条の二第四項の `«合併等の認可を受ける場合»`）を除く。）。 -/
@[provision "53/1/2", term "第十六条の二第一項第十一号から第十四号までに掲げる会社（同条第四項の規定により子会社とすることについて認可を受けなければならないとされるものを除く。）を子会社としようとするとき（第三十条第一項から第三項まで又は金融機関の合併及び転換に関する法律第五条第一項（認可）の規定による認可を受けて合併、会社分割又は事業の譲受けをしようとする場合を除く。）" en "when it intends to make a subsidiary of a company listed in Article 16-2(1)(xi) to (xiv) (excluding cases of a merger, split or acquisition of business with authorisation under Article 30(1) to (3) or Article 5(1) of the Act on Mergers and Conversions of Financial Institutions)"]
def «第五十三条第一項第二号該当» (w : «第五十三条第一項の事実») («銀行» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第一項» .«会社を子会社としようとする» ∧
  «第五十三条第一項第二号の会社» w.«to第十六条の二の事実» «銀行» (w.«第五十三条_事由に係る会社» e)
    (w.«第五十三条_事由の日» e) ∧
  ¬ «合併等の認可を受ける場合» w.«to第十六条の二の事実» «銀行» (w.«第五十三条_事由に係る会社» e)

instance (w : «第五十三条第一項の事実») (b : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第一項第二号該当» w b e) := by
  unfold «第五十三条第一項第二号該当»; infer_instance

/-- 第一項第三号括弧書: 第三十条第二項又は第三項の規定による認可を受けて会社分割又は事業の譲渡をした場合
（事業の譲渡にあつては、当該銀行が事業を譲り渡す者であるもの）。子会社でなくなつた原因となつた会社分割等の
うちにそのようなものがある。 -/
@[provision "53/1/3", term "第三十条第二項又は第三項の規定による認可を受けて会社分割又は事業の譲渡をした場合" en "where a company split or business transfer has been effected with authorisation under Article 30(2) or (3)"]
def «第五十三条第一項第三号の認可を受けて会社分割又は事業の譲渡をした場合» (w : «第五十三条第一項の事実»)
    («銀行» : Ref «民法».«人») (e : Ref «第五十三条の届出事由») : Prop :=
  ∃ x ∈ w.«第五十三条_原因となつた会社分割等» e,
    («第三十条第二項の認可を要する会社分割» w.«to第三十条の会社分割等の事実» x ∧
      «第三十条第二項の認可を受けた» w.«to第三十条の会社分割等の事実» x) ∨
    (w.«会社分割等の別» x = .«事業の譲渡又は譲受け» ∧ w.«事業を譲り渡す者» x = «銀行» ∧
      «第三十条第三項の認可を要する事業の譲渡又は譲受け» w.«to第三十条の会社分割等の事実» x ∧
      «第三十条第三項の認可を受けた» w.«to第三十条の会社分割等の事実» x)

instance (w : «第五十三条第一項の事実») (b : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第一項第三号の認可を受けて会社分割又は事業の譲渡をした場合» w b e) := by
  unfold «第五十三条第一項第三号の認可を受けて会社分割又は事業の譲渡をした場合»; infer_instance

/-- 第一項第三号: その子会社が子会社でなくなつたとき（第三十条第二項又は第三項の規定による認可を受けて会社
分割又は事業の譲渡をした場合を除く。）、又は子会社対象銀行等に該当する子会社が当該子会社対象銀行等に該当
しない子会社になつたとき（第五号の場合を除く。）。事由の前と事由の後の状況を比べる。 -/
@[provision "53/1/3", term "その子会社が子会社でなくなつたとき（第三十条第二項又は第三項の規定による認可を受けて会社分割又は事業の譲渡をした場合を除く。）、又は子会社対象銀行等に該当する子会社が当該子会社対象銀行等に該当しない子会社になつたとき（第五号の場合を除く。）" en "when its subsidiary has ceased to be a subsidiary (excluding a split or transfer authorised under Article 30(2) or (3)), or a subsidiary that is a bank etc. eligible as a subsidiary has become one that is not (excluding the case of item (v))"]
def «第五十三条第一項第三号該当» («事由の前» w : «第五十三条第一項の事実») («銀行» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  match w.«第五十三条_事由の種類» e with
  | .«第一項» .«子会社が子会社でなくなつた» =>
      «子会社» «事由の前».«to子会社の事実» «銀行» (w.«第五十三条_事由に係る会社» e) ∧
      ¬ «子会社» w.«to子会社の事実» «銀行» (w.«第五十三条_事由に係る会社» e) ∧
      ¬ «第五十三条第一項第三号の認可を受けて会社分割又は事業の譲渡をした場合» w «銀行» e
  | .«第一項» .«子会社対象銀行等に該当しない子会社になつた» =>
      w.«第五十三条_第一項第五号の場合である» e = false ∧
      «子会社» «事由の前».«to子会社の事実» «銀行» (w.«第五十三条_事由に係る会社» e) ∧
      «子会社対象銀行等» (w.«第五十三条_事由の日» e) «事由の前».«to第十六条の二の事実» «銀行» (w.«第五十三条_事由に係る会社» e) ∧
      «子会社» w.«to子会社の事実» «銀行» (w.«第五十三条_事由に係る会社» e) ∧
      ¬ «子会社対象銀行等» (w.«第五十三条_事由の日» e) w.«to第十六条の二の事実» «銀行» (w.«第五十三条_事由に係る会社» e)
  | _ => False

instance (w0 w : «第五十三条第一項の事実») (b : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第一項第三号該当» w0 w b e) := by
  unfold «第五十三条第一項第三号該当»; split <;> infer_instance

/-- 第一項第七号: その（当該銀行の）総株主の議決権の百分の五を超える議決権が一の株主により取得され、又は保有
されることとなつたとき（事由の前には超えていなかつた株主が、事由の後に超える。一の株主はこの状況の人のうちから
求める。）。 -/
@[provision "53/1/7", term "その総株主の議決権の百分の五を超える議決権が一の株主により取得され、又は保有されることとなつたとき" en "when voting rights exceeding 5/100 of all its shareholders' voting rights have come to be acquired or held by one shareholder"]
def «第五十三条第一項第七号該当» («事由の前» w : «第五十三条第一項の事実») («銀行» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第一項» .«議決権の取得又は保有» ∧
  ∃ s ∈ w.«この状況の人», «第五十三条_一の株主が百分の五を超える議決権を保有する» w.«to子会社の事実» s «銀行» ∧
    ¬ «第五十三条_一の株主が百分の五を超える議決権を保有する» «事由の前».«to子会社の事実» s «銀行»

instance (w0 w : «第五十三条第一項の事実») (b : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第一項第七号該当» w0 w b e) := by
  unfold «第五十三条第一項第七号該当»; infer_instance

/-- 第一項第八号: その他内閣府令（金融破綻処理制度及び金融危機管理に係るものについては、内閣府令・財務省令）で
定める場合に該当するとき（委任事項）。内閣府令（銀行法施行規則第三十五条第一項）の定める場合は、事由の前後の状況
（`«事由の前»` と `w`）、第十五条第一項の政令で定める日の一覧（同条の休日以外の日の営業時間で判断する号があるため、
どの状況の欄でもない規定の引数）及び事由がその者に生じた銀行によつて決まるので、これらを受け取る。 -/
@[provision "53/1/8", term "その他内閣府令（金融破綻処理制度及び金融危機管理に係るものについては、内閣府令・財務省令）で定める場合に該当するとき" en "when it falls under any other case specified by Cabinet Office Order (or Cabinet Office Order and Order of the Ministry of Finance)"]
def «第五十三条第一項第八号該当» («事由の前» w : «第五十三条の届出事由の事実») (h : List Date)
    («銀行» : Ref «民法».«人») (e : Ref «第五十三条の届出事由») : Prop :=
  e ∈ w.«第五十三条_生じた事由» «銀行» ∧
  w.«第五十三条_事由の種類» e = .«第一項» .«その他» ∧ w.«第五十三条_第一項第八号の内閣府令で定める場合に該当する» e = true

instance (w0 w : «第五十三条の届出事由の事実») (h : List Date) (b : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Decidable («第五十三条第一項第八号該当» w0 w h b e) := by
  unfold «第五十三条第一項第八号該当»; infer_instance

/-- 第一項: 銀行は、次の各号のいずれかに該当するとき（当該者が銀行であり、その者に生じた事由が各号のいずれかに
該当する。）。 -/
@[provision "53/1", term "銀行は、次の各号のいずれかに該当するとき" en "where a bank falls under any of the following items"]
def «第五十三条第一項各号のいずれかに該当する» («事由の前» w : «第五十三条第一項の事実») (h : List Date)
    («銀行» : Ref «民法».«人») (e : Ref «第五十三条の届出事由») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ e ∈ w.«第五十三条_生じた事由» «銀行» ∧
  (w.«第五十三条_事由の種類» e = .«第一項» .«営業の開始» ∨ «第五十三条第一項第二号該当» w «銀行» e ∨
    «第五十三条第一項第三号該当» «事由の前» w «銀行» e ∨
    w.«第五十三条_事由の種類» e = .«第一項» .«資本金の額の増加» ∨
    w.«第五十三条_事由の種類» e = .«第一項» .«認可を受けた事項の実行» ∨
    w.«第五十三条_事由の種類» e = .«第一項» .«外国における駐在員事務所の設置» ∨
    «第五十三条第一項第七号該当» «事由の前» w «銀行» e ∨
    «第五十三条第一項第八号該当» «事由の前».«to第五十三条の届出事由の事実» w.«to第五十三条の届出事由の事実» h «銀行» e)

instance (w0 w : «第五十三条第一項の事実») (h : List Date) (b : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Decidable («第五十三条第一項各号のいずれかに該当する» w0 w h b e) := by
  unfold «第五十三条第一項各号のいずれかに該当する»; infer_instance

/-- 第一項: 銀行は、次の各号のいずれかに該当するときは、内閣府令で定めるところにより、その旨を内閣総理大臣に
届け出なければならない。「しようとするとき」（第二号・第四号・第六号）はその行為をする日までに（あらかじめ）、
その他は法律に期限の定めがないので内閣府令で定めるところにより届け出る。届出を受理する権限を行う行政機関に
対して負う。 -/
@[provision "53/1", term "銀行は、次の各号のいずれかに該当するときは、内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない" en "a bank shall, when it falls under any of the following items, notify the Prime Minister to that effect as specified by Cabinet Office Order"]
def «第五十三条第一項の届出義務» («事由の前» w : «第五十三条第一項の事実») (h : List Date)
    («銀行» : Ref «民法».«人») (e : Ref «第五十三条の届出事由») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十三条第一項各号のいずれかに該当する» «事由の前» w h «銀行» e then
    some («第五十三条_届出の義務» w.«to第五十三条の届出事由の事実» «第五十三条第一項の届出の受理の権限» «銀行»
      (if «第五十三条第一項第二号該当» w «銀行» e ∨ w.«第五十三条_事由の種類» e = .«第一項» .«資本金の額の増加» ∨
          w.«第五十三条_事由の種類» e = .«第一項» .«外国における駐在員事務所の設置» then
        .inAdvanceOf (w.«第五十三条_事由の日» e)
      else .continuing))
  else none

/-- 第一項の届出義務を満たす。届出を要する事由について、期限までに（期限の定めのないものは内閣府令で定めるところ
により）、内閣府令で定めるところにより届け出た。 -/
@[provision "53/1"]
def «第五十三条第一項の届出義務を満たす» («事由の前» w : «第五十三条第一項の事実») (h : List Date)
    («銀行» : Ref «民法».«人») (e : Ref «第五十三条の届出事由») : Prop :=
  ∀ d ∈ («第五十三条第一項の届出義務» «事由の前» w h «銀行» e).toList, ∃ f ∈ (w.«第五十三条_届出の日» e).toList,
    d.deadline.metBy f (w.«第五十三条_内閣府令で定めるところにより届け出た» e) = true ∧
      w.«第五十三条_内閣府令で定めるところにより届け出た» e = true

instance (w0 w : «第五十三条第一項の事実») (h : List Date) (b : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Decidable («第五十三条第一項の届出義務を満たす» w0 w h b e) := by
  unfold «第五十三条第一項の届出義務を満たす»; infer_instance

/-! ## 第二項 銀行主要株主 -/

/-- 第二項の判断に必要な事実: 事由の事実と第二条の銀行主要株主の事実。 -/
@[provision "53/2", situation]
structure «第五十三条第二項の事実» extends «第五十三条の届出事由の事実», «銀行主要株主の事実» where

/-- 第二項第一号: 第五十二条の九第一項の認可に係る銀行主要株主になつたとき、又は当該認可に係る銀行主要株主と
して設立されたとき（事由の前には銀行主要株主でなく、事由の後に銀行主要株主である。設立された者は事由の前の
状況では何も保有しない。）。 -/
@[provision "53/2/1", term "第五十二条の九第一項の認可に係る銀行主要株主になつたとき、又は当該認可に係る銀行主要株主として設立されたとき" en "when it has become, or has been incorporated as, a bank major shareholder pertaining to the authorisation under Article 52-9(1)"]
def «第五十三条第二項第一号該当» («事由の前» w : «第五十三条第二項の事実») («銀行主要株主» «銀行» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第二項» .«銀行主要株主になつた» ∧
  «銀行法».«銀行主要株主» w.«to銀行主要株主の事実» «銀行主要株主» «銀行» ∧
  ¬ «銀行法».«銀行主要株主» «事由の前».«to銀行主要株主の事実» «銀行主要株主» «銀行»

instance (w0 w : «第五十三条第二項の事実») (h b : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第二項第一号該当» w0 w h b e) := by
  unfold «第五十三条第二項第一号該当»; infer_instance

/-- 第二項第二号: 銀行の総株主の議決権の百分の五十を超える議決権の保有者となつたとき。 -/
@[provision "53/2/2", term "銀行の総株主の議決権の百分の五十を超える議決権の保有者となつたとき" en "when it has become a holder of voting rights exceeding 50/100 of all shareholders' voting rights of a bank"]
def «第五十三条第二項第二号該当» («事由の前» w : «第五十三条第二項の事実») («銀行主要株主» «銀行» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第二項» .«百分の五十を超える議決権の保有者となつた» ∧
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  «過半数の議決権を保有する» w.«to子会社の事実» [«銀行主要株主»] «銀行» ∧
  ¬ «過半数の議決権を保有する» «事由の前».«to子会社の事実» [«銀行主要株主»] «銀行»

instance (w0 w : «第五十三条第二項の事実») (h b : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第二項第二号該当» w0 w h b e) := by
  unfold «第五十三条第二項第二号該当»; infer_instance

/-- 第二項第三号: 銀行の主要株主基準値以上の数の議決権の保有者でなくなつたとき（事由の前には保有者であつた。
第五号の場合を除く。解散は第五号の種類として別に届け出る。）。 -/
@[provision "53/2/3", term "銀行の主要株主基準値以上の数の議決権の保有者でなくなつたとき（第五号の場合を除く。）" en "when it has ceased to be a holder of voting rights at or above the major shareholder threshold of a bank (excluding the case of item (v))"]
def «第五十三条第二項第三号該当» («事由の前» w : «第五十三条第二項の事実») («銀行主要株主» «銀行» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第二項» .«主要株主基準値以上の数の議決権の保有者でなくなつた» ∧
  «銀行の主要株主基準値以上の数の議決権の保有者» «事由の前».«to銀行主要株主の事実» «銀行主要株主» «銀行» ∧
  ¬ «銀行の主要株主基準値以上の数の議決権の保有者» w.«to銀行主要株主の事実» «銀行主要株主» «銀行»

instance (w0 w : «第五十三条第二項の事実») (h b : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第二項第三号該当» w0 w h b e) := by
  unfold «第五十三条第二項第三号該当»; infer_instance

/-- 第二項第四号: 銀行の総株主の議決権の百分の五十を超える議決権の保有者でなくなつたとき（前号及び次号の場合を
除く。前号の場合は、同じ変動で主要株主基準値以上の数の議決権の保有者でもなくなつた場合。）。 -/
@[provision "53/2/4", term "銀行の総株主の議決権の百分の五十を超える議決権の保有者でなくなつたとき（前号及び次号の場合を除く。）" en "when it has ceased to be a holder of voting rights exceeding 50/100 of all shareholders' voting rights of a bank (excluding the cases of the preceding and following items)"]
def «第五十三条第二項第四号該当» («事由の前» w : «第五十三条第二項の事実») («銀行主要株主» «銀行» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第二項» .«百分の五十を超える議決権の保有者でなくなつた» ∧
  «過半数の議決権を保有する» «事由の前».«to子会社の事実» [«銀行主要株主»] «銀行» ∧
  ¬ «過半数の議決権を保有する» w.«to子会社の事実» [«銀行主要株主»] «銀行» ∧
  ¬ («銀行の主要株主基準値以上の数の議決権の保有者» «事由の前».«to銀行主要株主の事実» «銀行主要株主» «銀行» ∧
    ¬ «銀行の主要株主基準値以上の数の議決権の保有者» w.«to銀行主要株主の事実» «銀行主要株主» «銀行»)

instance (w0 w : «第五十三条第二項の事実») (h b : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第二項第四号該当» w0 w h b e) := by
  unfold «第五十三条第二項第四号該当»; infer_instance

/-- 第二項第五号: 解散したとき（設立、株式移転、合併（当該合併により銀行の主要株主基準値以上の数の議決権の
保有者となる会社その他の法人を設立する場合に限る。）又は新設分割を無効とする判決が確定したときを含む。）。 -/
@[provision "53/2/5", term "解散したとき（設立、株式移転、合併（当該合併により銀行の主要株主基準値以上の数の議決権の保有者となる会社その他の法人を設立する場合に限る。）又は新設分割を無効とする判決が確定したときを含む。）" en "when it has dissolved (including when a judgment invalidating its incorporation, share transfer, merger (limited to one incorporating a company or other juridical person that becomes a holder of voting rights at or above the major shareholder threshold of a bank) or incorporation-type split has become final)"]
def «第五十三条第二項第五号該当» (w : «第五十三条第二項の事実») («銀行主要株主» «銀行» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  match w.«第五十三条_事由の種類» e with
  | .«第二項» .«合併を無効とする判決の確定» =>
      w.«第五十三条_当該合併により主要株主基準値以上の議決権の保有者となる法人を設立した» e = true ∧
        «民法».«法人» (w.«人としての事実» «銀行主要株主») ∧
        «銀行の主要株主基準値以上の数の議決権の保有者» w.«to銀行主要株主の事実» «銀行主要株主» «銀行»
  | .«第二項» .«解散» | .«第二項» .«設立を無効とする判決の確定» | .«第二項» .«株式移転を無効とする判決の確定»
  | .«第二項» .«新設分割を無効とする判決の確定» => True
  | _ => False

instance (w : «第五十三条第二項の事実») (h b : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第二項第五号該当» w h b e) := by
  unfold «第五十三条第二項第五号該当»; split <;> infer_instance

/-- 第二項第六号: その（銀行主要株主の）総株主の議決権の百分の五十を超える議決権が一の株主により取得され、
又は保有されることとなつたとき（一の株主はこの状況の人のうちから求める。）。 -/
@[provision "53/2/6", term "その総株主の議決権の百分の五十を超える議決権が一の株主により取得され、又は保有されることとなつたとき" en "when voting rights exceeding 50/100 of all its shareholders' voting rights have come to be acquired or held by one shareholder"]
def «第五十三条第二項第六号該当» («事由の前» w : «第五十三条第二項の事実») («銀行主要株主» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第二項» .«議決権の取得又は保有» ∧
  ∃ s ∈ w.«この状況の人»,
    «第五十三条_一の株主が百分の五十を超える議決権を保有する» w.«to子会社の事実» s «銀行主要株主» ∧
    ¬ «第五十三条_一の株主が百分の五十を超える議決権を保有する» «事由の前».«to子会社の事実» s «銀行主要株主»

instance (w0 w : «第五十三条第二項の事実») (h : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第二項第六号該当» w0 w h e) := by
  unfold «第五十三条第二項第六号該当»; infer_instance

/-- 第二項第七号: その他内閣府令で定める場合に該当するとき（委任事項）。 -/
@[provision "53/2/7", term "その他内閣府令で定める場合に該当するとき" en "when it falls under any other case specified by Cabinet Office Order"]
def «第五十三条第二項第七号該当» (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第二項» .«その他» ∧ w.«第五十三条_第二項第七号の内閣府令で定める場合に該当する» e = true

instance (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第二項第七号該当» w e) := by
  unfold «第五十三条第二項第七号該当»; infer_instance

/-- 第二項: 銀行主要株主（銀行主要株主であつた者を含む。）。事由の後に当該銀行の銀行主要株主であるか、事由の
前にそうであつた。 -/
@[provision "53/2", term "銀行主要株主（銀行主要株主であつた者を含む。）" en "a bank major shareholder (including a person who was one)"]
def «第五十三条第二項の届出をする者» («事由の前» w : «第五十三条第二項の事実») («銀行主要株主» «銀行» : Ref «民法».«人») :
    Prop :=
  «銀行法».«銀行主要株主» w.«to銀行主要株主の事実» «銀行主要株主» «銀行» ∨
  «銀行法».«銀行主要株主» «事由の前».«to銀行主要株主の事実» «銀行主要株主» «銀行»

instance (w0 w : «第五十三条第二項の事実») (h b : Ref «民法».«人») :
    Decidable («第五十三条第二項の届出をする者» w0 w h b) := by
  unfold «第五十三条第二項の届出をする者»; infer_instance

/-- 第二項: 銀行主要株主（銀行主要株主であつた者を含む。）は、次の各号のいずれかに該当するとき（その者に生じた
事由が各号のいずれかに該当する。）。 -/
@[provision "53/2", term "銀行主要株主（銀行主要株主であつた者を含む。）は、次の各号のいずれかに該当するとき" en "where a bank major shareholder (including a person who was one) falls under any of the following items"]
def «第五十三条第二項各号のいずれかに該当する» («事由の前» w : «第五十三条第二項の事実»)
    («銀行主要株主» «銀行» : Ref «民法».«人») (e : Ref «第五十三条の届出事由») : Prop :=
  «第五十三条第二項の届出をする者» «事由の前» w «銀行主要株主» «銀行» ∧ e ∈ w.«第五十三条_生じた事由» «銀行主要株主» ∧
  («第五十三条第二項第一号該当» «事由の前» w «銀行主要株主» «銀行» e ∨
    «第五十三条第二項第二号該当» «事由の前» w «銀行主要株主» «銀行» e ∨
    «第五十三条第二項第三号該当» «事由の前» w «銀行主要株主» «銀行» e ∨
    «第五十三条第二項第四号該当» «事由の前» w «銀行主要株主» «銀行» e ∨
    «第五十三条第二項第五号該当» w «銀行主要株主» «銀行» e ∨
    «第五十三条第二項第六号該当» «事由の前» w «銀行主要株主» e ∨
    «第五十三条第二項第七号該当» w.«to第五十三条の届出事由の事実» e)

instance (w0 w : «第五十三条第二項の事実») (h b : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第二項各号のいずれかに該当する» w0 w h b e) := by
  unfold «第五十三条第二項各号のいずれかに該当する»; infer_instance

/-- 第二項: 銀行主要株主（銀行主要株主であつた者を含む。）は、次の各号のいずれかに該当するときは、内閣府令で
定めるところにより、その旨を内閣総理大臣に届け出なければならない（法律に期限の定めはない。）。届出を受理する
権限を行う行政機関に対して負う。 -/
@[provision "53/2", term "銀行主要株主（銀行主要株主であつた者を含む。）は、次の各号のいずれかに該当するときは、内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない" en "a bank major shareholder (including a person who was one) shall, when it falls under any of the following items, notify the Prime Minister to that effect as specified by Cabinet Office Order"]
def «第五十三条第二項の届出義務» («事由の前» w : «第五十三条第二項の事実») («銀行主要株主» «銀行» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十三条第二項各号のいずれかに該当する» «事由の前» w «銀行主要株主» «銀行» e then
    some («第五十三条_届出の義務» w.«to第五十三条の届出事由の事実» «第五十三条第二項の届出の受理の権限» «銀行主要株主»
      .continuing)
  else none

/-- 第二項の届出義務を満たす。 -/
@[provision "53/2"]
def «第五十三条第二項の届出義務を満たす» («事由の前» w : «第五十三条第二項の事実») («銀行主要株主» «銀行» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  ∀ d ∈ («第五十三条第二項の届出義務» «事由の前» w «銀行主要株主» «銀行» e).toList,
    ∃ f ∈ (w.«第五十三条_届出の日» e).toList,
      d.deadline.metBy f (w.«第五十三条_内閣府令で定めるところにより届け出た» e) = true ∧
        w.«第五十三条_内閣府令で定めるところにより届け出た» e = true

instance (w0 w : «第五十三条第二項の事実») (h b : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第二項の届出義務を満たす» w0 w h b e) := by
  unfold «第五十三条第二項の届出義務を満たす»; infer_instance

/-! ## 第三項 銀行持株会社 -/

/-- 第三項の判断に必要な事実: 事由の事実と第五十二条の二十三の二の事実（第五十二条の二十三・第五十二条の
三十五の事実を含む。）。 -/
@[provision "53/3", situation]
structure «第五十三条第三項の事実» extends «第五十三条の届出事由の事実», «第五十二条の二十三の二の事実» where

/-- 第三項第一号: 第五十二条の十七第一項の認可に係る銀行持株会社になつたとき、又は当該認可に係る銀行持株会社と
して設立されたとき。 -/
@[provision "53/3/1", term "第五十二条の十七第一項の認可に係る銀行持株会社になつたとき、又は当該認可に係る銀行持株会社として設立されたとき" en "when it has become, or has been incorporated as, a bank holding company pertaining to the authorisation under Article 52-17(1)"]
def «第五十三条第三項第一号該当» («事由の前» w : «第五十三条第三項の事実») («銀行持株会社» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第三項» .«銀行持株会社になつた» ∧
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  ¬ «銀行法».«銀行持株会社» «事由の前».«to持株会社の事実» «銀行持株会社»

instance (w0 w : «第五十三条第三項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第三項第一号該当» w0 w p e) := by
  unfold «第五十三条第三項第一号該当»; infer_instance

/-- 第三項第二号: 銀行を子会社とする持株会社でなくなつたとき（事由の前にはそうであつた。第五号の場合を除く。
解散は第五号の種類として別に届け出る。）。 -/
@[provision "53/3/2", term "銀行を子会社とする持株会社でなくなつたとき（第五号の場合を除く。）" en "when it has ceased to be a holding company having a bank as its subsidiary (excluding the case of item (v))"]
def «第五十三条第三項第二号該当» («事由の前» w : «第五十三条第三項の事実») («銀行持株会社» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第三項» .«持株会社でなくなつた» ∧
  «銀行を子会社とする持株会社である» «事由の前».«to持株会社の事実» «銀行持株会社» ∧
  ¬ «銀行を子会社とする持株会社である» w.«to持株会社の事実» «銀行持株会社»

instance (w0 w : «第五十三条第三項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第三項第二号該当» w0 w p e) := by
  unfold «第五十三条第三項第二号該当»; infer_instance

/-- 第三項第三号: 当該会社が第五十二条の二十三第一項第十号から第十三号までに掲げる会社（同条第三項の規定により
子会社とすることについて認可を受けなければならないとされるもの、すなわち同項の子会社対象銀行等を除く。）である。 -/
@[provision "53/3/3", term "第五十二条の二十三第一項第十号から第十三号までに掲げる会社（同条第三項の規定により子会社とすることについて認可を受けなければならないとされるものを除く。）" en "a company listed in Article 52-23(1)(x) to (xiii) (excluding one that requires authorisation under paragraph (3) of that Article to be made a subsidiary)"]
def «第五十三条第三項第三号の会社» (w : «第五十二条の二十三_子会社の範囲に関する事実»)
    («当該銀行持株会社» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «会社» w.«to人及び法人の事実» «当該会社» ∧
  («第五十二条の二十三第一項第十号に掲げる会社» w.«to第十六条の二の事実» «当該銀行持株会社» «当該会社» ∨
    «第五十二条の二十三第一項第十一号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行持株会社» «当該会社» ∨
    «第五十二条の二十三第一項第十二号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行持株会社» «当該会社» ∨
    «第五十二条の二十三第一項第十三号に掲げる会社» «判断の日» w.«to第十六条の二の事実» «当該銀行持株会社» «当該会社») ∧
  ¬ «第五十二条の二十三_子会社対象銀行等» «判断の日» w.«to第十六条の二の事実» «当該銀行持株会社» «当該会社»

instance (w : «第五十二条の二十三_子会社の範囲に関する事実») (p c : Ref «民法».«人») (d : Date) :
    Decidable («第五十三条第三項第三号の会社» w p c d) := by
  unfold «第五十三条第三項第三号の会社»; infer_instance

/-- 第三項第三号: 第五十二条の二十三第一項第十号から第十三号までに掲げる会社（同条第三項の規定により子会社と
することについて認可を受けなければならないとされるものを除く。）を子会社としようとするとき（第五十二条の
三十五第一項から第三項までの規定による認可を受けて合併、会社分割又は事業の譲受けをしようとする場合を除く。
`«事由の前»` はその行為の前の状況）。 -/
@[provision "53/3/3", term "第五十二条の二十三第一項第十号から第十三号までに掲げる会社（同条第三項の規定により子会社とすることについて認可を受けなければならないとされるものを除く。）を子会社としようとするとき（第五十二条の三十五第一項から第三項までの規定による認可を受けて合併、会社分割又は事業の譲受けをしようとする場合を除く。）" en "when it intends to make a subsidiary of a company listed in Article 52-23(1)(x) to (xiii) (excluding cases of a merger, split or acquisition of business with authorisation under Article 52-35(1) to (3))"]
def «第五十三条第三項第三号該当» («事由の前» w : «第五十三条第三項の事実») («銀行持株会社» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第三項» .«会社を子会社としようとする» ∧
  «第五十三条第三項第三号の会社» w.«to第五十二条の二十三_子会社の範囲に関する事実» «銀行持株会社»
    (w.«第五十三条_事由に係る会社» e) (w.«第五十三条_事由の日» e) ∧
  ¬ «第五十二条の二十三_第五十二条の三十五の認可を受ける場合» «事由の前».«to持株会社の事実»
    w.«to第五十二条の二十三_子会社の範囲に関する事実» «銀行持株会社» (w.«第五十三条_事由に係る会社» e)

instance (w0 w : «第五十三条第三項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第三項第三号該当» w0 w p e) := by
  unfold «第五十三条第三項第三号該当»; infer_instance

/-- 第三項第四号括弧書: 第五十二条の三十五第二項又は第三項の規定による認可を受けて会社分割又は事業の譲渡を
した場合（子会社でなくなつた原因となつた会社分割等のうちに、同条第二項の会社分割又は第三項の事業の譲渡若しくは
譲受けであつて認可を受けたものがある。）。 -/
@[provision "53/3/4", term "第五十二条の三十五第二項又は第三項の規定による認可を受けて会社分割又は事業の譲渡をした場合" en "where a company split or business transfer has been effected with authorisation under Article 52-35(2) or (3)"]
def «第五十三条第三項第四号の認可を受けて会社分割又は事業の譲渡をした場合» («事由の前» w : «第五十三条第三項の事実»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  ∃ x ∈ w.«第五十三条_原因となつた会社分割等» e,
    («第五十二条の三十五第二項の会社分割» «事由の前».«to持株会社の事実» w.«to第五十二条の三十五の事実» x ∨
      «第五十二条の三十五第三項の事業の譲渡又は譲受け» «事由の前».«to持株会社の事実» w.«to第五十二条の三十五の事実» x) ∧
    (w.«第五十二条の三十五第二項又は第三項の認可を受けた日» x).isSome = true

instance (w0 w : «第五十三条第三項の事実») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第三項第四号の認可を受けて会社分割又は事業の譲渡をした場合» w0 w e) := by
  unfold «第五十三条第三項第四号の認可を受けて会社分割又は事業の譲渡をした場合»; infer_instance

/-- 第三項第四号括弧書: 第五十二条の二十三の二第八項の規定による届出をした場合（事由の前に同項の届出義務が
生じており、届出をした。）。 -/
@[provision "53/3/4", term "第五十二条の二十三の二第八項の規定による届出をした場合" en "where the notification under Article 52-23-2(8) has been made"]
def «第五十三条第三項第四号の第五十二条の二十三の二第八項の届出をした場合» («事由の前» : «第五十二条の二十三の二の事実»)
    («当該銀行持株会社» «当該会社» : Ref «民法».«人») : Prop :=
  («第五十二条の二十三の二第八項の届出義務» «事由の前» «当該銀行持株会社» «当該会社»).isSome = true ∧
    («事由の前».«第五十二条の二十三の二第八項の届出をした日» «当該銀行持株会社» «当該会社»).isSome = true

instance (w0 : «第五十二条の二十三の二の事実») (p c : Ref «民法».«人») :
    Decidable («第五十三条第三項第四号の第五十二条の二十三の二第八項の届出をした場合» w0 p c) := by
  unfold «第五十三条第三項第四号の第五十二条の二十三の二第八項の届出をした場合»; infer_instance

/-- 第三項第四号後段: 子会社対象銀行等に該当する子会社が当該子会社対象銀行等に該当しない子会社になつた。 -/
@[provision "53/3/4", term "子会社対象銀行等に該当する子会社が当該子会社対象銀行等に該当しない子会社になつた" en "a subsidiary that is a bank etc. eligible as a subsidiary has become a subsidiary that is not"]
def «第五十三条第三項第四号_子会社対象銀行等に該当しない子会社になつた» («事由の前» w : «第十六条の二の事実»)
    («当該銀行持株会社» «当該会社» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  «子会社» «事由の前».«to子会社の事実» «当該銀行持株会社» «当該会社» ∧
    «第五十二条の二十三_子会社対象銀行等» «判断の日» «事由の前» «当該銀行持株会社» «当該会社» ∧
  «子会社» w.«to子会社の事実» «当該銀行持株会社» «当該会社» ∧
    ¬ «第五十二条の二十三_子会社対象銀行等» «判断の日» w «当該銀行持株会社» «当該会社»

instance (w0 w : «第十六条の二の事実») (p c : Ref «民法».«人») (d : Date) :
    Decidable («第五十三条第三項第四号_子会社対象銀行等に該当しない子会社になつた» w0 w p c d) := by
  unfold «第五十三条第三項第四号_子会社対象銀行等に該当しない子会社になつた»; infer_instance

/-- 第三項第四号後段: 特例子会社対象会社に該当する持株特定子会社が当該特例子会社対象会社に該当しない持株特定
子会社になつた。 -/
@[provision "53/3/4", term "特例子会社対象会社に該当する持株特定子会社が当該特例子会社対象会社に該当しない持株特定子会社になつた" en "a specified holding-company subsidiary that is a special subsidiary-eligible company has become one that is not"]
def «第五十三条第三項第四号_特例子会社対象会社に該当しない持株特定子会社になつた»
    («事由の前» w : «第五十二条の二十三の二の事実») («当該銀行持株会社» «当該会社» : Ref «民法».«人»)
    («判断の日» : Date) : Prop :=
  «持株特定子会社» «判断の日» «事由の前» «当該銀行持株会社» «当該会社» ∧
    «特例子会社対象会社» «判断の日» «事由の前» «当該銀行持株会社» «当該会社» ∧
  «子会社» w.«to子会社の事実» «当該銀行持株会社» «当該会社» ∧
    ¬ «特例子会社対象会社» «判断の日» w «当該銀行持株会社» «当該会社»

instance (w0 w : «第五十二条の二十三の二の事実») (p c : Ref «民法».«人») (d : Date) :
    Decidable («第五十三条第三項第四号_特例子会社対象会社に該当しない持株特定子会社になつた» w0 w p c d) := by
  unfold «第五十三条第三項第四号_特例子会社対象会社に該当しない持株特定子会社になつた»; infer_instance

/-- 第三項第四号: その子会社が子会社でなくなつたとき（第五十二条の三十五第二項又は第三項の規定による認可を受けて
会社分割又は事業の譲渡をした場合及び第二号の場合（同じ変動で銀行を子会社とする持株会社でなくなつた場合）を
除く。）、又は子会社対象銀行等に該当する子会社が当該子会社対象銀行等に該当しない子会社になつたとき、若しくは
特例子会社対象会社に該当する持株特定子会社が当該特例子会社対象会社に該当しない持株特定子会社になつたとき（第七号
の場合及び第五十二条の二十三の二第八項の規定による届出をした場合を除く。）。 -/
@[provision "53/3/4", term "その子会社が子会社でなくなつたとき（第五十二条の三十五第二項又は第三項の規定による認可を受けて会社分割又は事業の譲渡をした場合及び第二号の場合を除く。）、又は子会社対象銀行等に該当する子会社が当該子会社対象銀行等に該当しない子会社になつたとき、若しくは特例子会社対象会社に該当する持株特定子会社が当該特例子会社対象会社に該当しない持株特定子会社になつたとき（第七号の場合及び第五十二条の二十三の二第八項の規定による届出をした場合を除く。）" en "when its subsidiary has ceased to be a subsidiary (with exclusions), or a subsidiary has changed category as described (excluding the case of item (vii) and where the notification under Article 52-23-2(8) has been made)"]
def «第五十三条第三項第四号該当» («事由の前» w : «第五十三条第三項の事実») («銀行持株会社» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  match w.«第五十三条_事由の種類» e with
  | .«第三項» .«子会社が子会社でなくなつた» =>
      «子会社» «事由の前».«to子会社の事実» «銀行持株会社» (w.«第五十三条_事由に係る会社» e) ∧
      ¬ «子会社» w.«to子会社の事実» «銀行持株会社» (w.«第五十三条_事由に係る会社» e) ∧
      ¬ «第五十三条第三項第四号の認可を受けて会社分割又は事業の譲渡をした場合» «事由の前» w e ∧
      ¬ («銀行を子会社とする持株会社である» «事由の前».«to持株会社の事実» «銀行持株会社» ∧
        ¬ «銀行を子会社とする持株会社である» w.«to持株会社の事実» «銀行持株会社»)
  | .«第三項» .«子会社の区分の変更» =>
      w.«第五十三条_第三項第七号の場合である» e = false ∧
      ¬ «第五十三条第三項第四号の第五十二条の二十三の二第八項の届出をした場合»
        «事由の前».«to第五十二条の二十三の二の事実» «銀行持株会社» (w.«第五十三条_事由に係る会社» e) ∧
      («第五十三条第三項第四号_子会社対象銀行等に該当しない子会社になつた» «事由の前».«to第十六条の二の事実»
          w.«to第十六条の二の事実» «銀行持株会社» (w.«第五十三条_事由に係る会社» e)
          (w.«第五十三条_事由の日» e) ∨
        «第五十三条第三項第四号_特例子会社対象会社に該当しない持株特定子会社になつた»
          «事由の前».«to第五十二条の二十三の二の事実» w.«to第五十二条の二十三の二の事実» «銀行持株会社»
          (w.«第五十三条_事由に係る会社» e) (w.«第五十三条_事由の日» e))
  | _ => False

instance (w0 w : «第五十三条第三項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第三項第四号該当» w0 w p e) := by
  unfold «第五十三条第三項第四号該当»; split <;> infer_instance

/-- 第三項第五号: 解散したとき（設立、株式移転、合併（当該合併により銀行を子会社とする持株会社を設立するもの
に限る。）又は新設分割を無効とする判決が確定したときを含む。）。 -/
@[provision "53/3/5", term "解散したとき（設立、株式移転、合併（当該合併により銀行を子会社とする持株会社を設立するものに限る。）又は新設分割を無効とする判決が確定したときを含む。）" en "when it has dissolved (including when a judgment invalidating its incorporation, share transfer, merger (limited to one incorporating a holding company having a bank as its subsidiary) or incorporation-type split has become final)"]
def «第五十三条第三項第五号該当» (w : «第五十三条第三項の事実») («銀行持株会社» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  match w.«第五十三条_事由の種類» e with
  | .«第三項» .«合併を無効とする判決の確定» =>
      w.«第五十三条_当該合併により銀行を子会社とする持株会社を設立した» e = true ∧
        «銀行を子会社とする持株会社である» w.«to持株会社の事実» «銀行持株会社»
  | .«第三項» .«解散» | .«第三項» .«設立を無効とする判決の確定» | .«第三項» .«株式移転を無効とする判決の確定»
  | .«第三項» .«新設分割を無効とする判決の確定» => True
  | _ => False

instance (w : «第五十三条第三項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第三項第五号該当» w p e) := by
  unfold «第五十三条第三項第五号該当»; split <;> infer_instance

/-- 第三項第七号: この法律の規定による認可（第一号に規定する認可を除く。）を受けた事項を実行したとき。 -/
@[provision "53/3/7", term "この法律の規定による認可（第一号に規定する認可を除く。）を受けた事項を実行したとき" en "when it has carried out a matter authorised under this Act (excluding the authorisation in item (i))"]
def «第五十三条第三項第七号該当» (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第三項» .«認可を受けた事項の実行» ∧
  w.«第五十三条_実行した事項が第一号に規定する認可に係る» e = false

instance (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第三項第七号該当» w e) := by
  unfold «第五十三条第三項第七号該当»; infer_instance

/-- 第三項第八号: その（銀行持株会社の）総株主の議決権の百分の五を超える議決権が一の株主により取得され、又は
保有されることとなつたとき（一の株主はこの状況の人のうちから求める。）。 -/
@[provision "53/3/8", term "その総株主の議決権の百分の五を超える議決権が一の株主により取得され、又は保有されることとなつたとき" en "when voting rights exceeding 5/100 of all its shareholders' voting rights have come to be acquired or held by one shareholder"]
def «第五十三条第三項第八号該当» («事由の前» w : «第五十三条第三項の事実») («銀行持株会社» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第三項» .«議決権の取得又は保有» ∧
  ∃ s ∈ w.«この状況の人»,
    «第五十三条_一の株主が百分の五を超える議決権を保有する» w.«to子会社の事実» s «銀行持株会社» ∧
    ¬ «第五十三条_一の株主が百分の五を超える議決権を保有する» «事由の前».«to子会社の事実» s «銀行持株会社»

instance (w0 w : «第五十三条第三項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第三項第八号該当» w0 w p e) := by
  unfold «第五十三条第三項第八号該当»; infer_instance

/-- 第三項第九号: その他内閣府令で定める場合に該当するとき（委任事項）。 -/
@[provision "53/3/9", term "その他内閣府令で定める場合に該当するとき" en "when it falls under any other case specified by Cabinet Office Order"]
def «第五十三条第三項第九号該当» (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第三項» .«その他» ∧ w.«第五十三条_第三項第九号の内閣府令で定める場合に該当する» e = true

instance (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第三項第九号該当» w e) := by
  unfold «第五十三条第三項第九号該当»; infer_instance

/-- 第三項: 銀行持株会社（銀行持株会社であつた会社を含む。）。事由の後に銀行持株会社であるか、事由の前にそうで
あつた。 -/
@[provision "53/3", term "銀行持株会社（銀行持株会社であつた会社を含む。）" en "a bank holding company (including a company that was one)"]
def «第五十三条第三項の届出をする者» («事由の前» w : «第五十三条第三項の事実») («銀行持株会社» : Ref «民法».«人») :
    Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∨
  «銀行法».«銀行持株会社» «事由の前».«to持株会社の事実» «銀行持株会社»

instance (w0 w : «第五十三条第三項の事実») (p : Ref «民法».«人») :
    Decidable («第五十三条第三項の届出をする者» w0 w p) := by
  unfold «第五十三条第三項の届出をする者»; infer_instance

/-- 第三項: 銀行持株会社（銀行持株会社であつた会社を含む。）は、次の各号のいずれかに該当するとき（その会社に
生じた事由が各号のいずれかに該当する。）。 -/
@[provision "53/3", term "銀行持株会社（銀行持株会社であつた会社を含む。）は、次の各号のいずれかに該当するとき" en "where a bank holding company (including a company that was one) falls under any of the following items"]
def «第五十三条第三項各号のいずれかに該当する» («事由の前» w : «第五十三条第三項の事実») («銀行持株会社» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  «第五十三条第三項の届出をする者» «事由の前» w «銀行持株会社» ∧ e ∈ w.«第五十三条_生じた事由» «銀行持株会社» ∧
  («第五十三条第三項第一号該当» «事由の前» w «銀行持株会社» e ∨
    «第五十三条第三項第二号該当» «事由の前» w «銀行持株会社» e ∨
    «第五十三条第三項第三号該当» «事由の前» w «銀行持株会社» e ∨
    «第五十三条第三項第四号該当» «事由の前» w «銀行持株会社» e ∨
    «第五十三条第三項第五号該当» w «銀行持株会社» e ∨
    w.«第五十三条_事由の種類» e = .«第三項» .«資本金の額の変更» ∨
    «第五十三条第三項第七号該当» w.«to第五十三条の届出事由の事実» e ∨
    «第五十三条第三項第八号該当» «事由の前» w «銀行持株会社» e ∨
    «第五十三条第三項第九号該当» w.«to第五十三条の届出事由の事実» e)

instance (w0 w : «第五十三条第三項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第三項各号のいずれかに該当する» w0 w p e) := by
  unfold «第五十三条第三項各号のいずれかに該当する»; infer_instance

/-- 第三項: 銀行持株会社（銀行持株会社であつた会社を含む。）は、次の各号のいずれかに該当するときは、内閣府令で
定めるところにより、その旨を内閣総理大臣に届け出なければならない。「しようとするとき」（第三号・第六号）は
その行為をする日までに（あらかじめ）、その他は内閣府令で定めるところにより届け出る。届出を受理する権限を行う
行政機関に対して負う。 -/
@[provision "53/3", term "銀行持株会社（銀行持株会社であつた会社を含む。）は、次の各号のいずれかに該当するときは、内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない" en "a bank holding company (including a company that was one) shall, when it falls under any of the following items, notify the Prime Minister to that effect as specified by Cabinet Office Order"]
def «第五十三条第三項の届出義務» («事由の前» w : «第五十三条第三項の事実») («銀行持株会社» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第五十三条第三項各号のいずれかに該当する» «事由の前» w «銀行持株会社» e then
    some («第五十三条_届出の義務» w.«to第五十三条の届出事由の事実» «第五十三条第三項の届出の受理の権限» «銀行持株会社»
      (if «第五十三条第三項第三号該当» «事由の前» w «銀行持株会社» e ∨
          w.«第五十三条_事由の種類» e = .«第三項» .«資本金の額の変更» then
        .inAdvanceOf (w.«第五十三条_事由の日» e)
      else .continuing))
  else none

/-- 第三項の届出義務を満たす。 -/
@[provision "53/3"]
def «第五十三条第三項の届出義務を満たす» («事由の前» w : «第五十三条第三項の事実») («銀行持株会社» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  ∀ d ∈ («第五十三条第三項の届出義務» «事由の前» w «銀行持株会社» e).toList,
    ∃ f ∈ (w.«第五十三条_届出の日» e).toList,
      d.deadline.metBy f (w.«第五十三条_内閣府令で定めるところにより届け出た» e) = true ∧
        w.«第五十三条_内閣府令で定めるところにより届け出た» e = true

instance (w0 w : «第五十三条第三項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第三項の届出義務を満たす» w0 w p e) := by
  unfold «第五十三条第三項の届出義務を満たす»; infer_instance

/-! ## 第四項 銀行代理業者 -/

/-- 第四項の判断に必要な事実: 事由の事実と第二条の銀行代理業の事実。 -/
@[provision "53/4", situation]
structure «第五十三条第四項の事実» extends «第五十三条の届出事由の事実», «銀行代理業の事実» where

/-- 第四項: その他内閣府令で定める場合に該当するとき（委任事項）。 -/
@[provision "53/4", term "その他内閣府令で定める場合に該当するとき" en "when it falls under any other case specified by Cabinet Office Order"]
def «第五十三条第四項の内閣府令で定める場合» (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第四項» .«その他» ∧ w.«第五十三条_第四項の内閣府令で定める場合に該当する» e = true

instance (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第四項の内閣府令で定める場合» w e) := by
  unfold «第五十三条第四項の内閣府令で定める場合»; infer_instance

/-- 第四項: 銀行代理業者は、銀行代理業を開始したとき、その他内閣府令で定める場合に該当するときは、内閣府令で
定めるところにより、その旨を内閣総理大臣に届け出なければならない（法律に期限の定めはない。）。届出を受理する
権限を行う行政機関に対して負う。 -/
@[provision "53/4", term "銀行代理業者は、銀行代理業を開始したとき、その他内閣府令で定める場合に該当するときは、内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない" en "a bank agent shall, when it has commenced bank agency business or in any other case specified by Cabinet Office Order, notify the Prime Minister to that effect as specified by Cabinet Office Order"]
def «第五十三条第四項の届出義務» (w : «第五十三条第四項の事実») («銀行代理業者» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行代理業者» w.«to銀行代理業の事実» «銀行代理業者» ∧ e ∈ w.«第五十三条_生じた事由» «銀行代理業者» ∧
      (w.«第五十三条_事由の種類» e = .«第四項» .«銀行代理業の開始» ∨
        «第五十三条第四項の内閣府令で定める場合» w.«to第五十三条の届出事由の事実» e) then
    some («第五十三条_届出の義務» w.«to第五十三条の届出事由の事実» «第五十三条第四項の届出の受理の権限» «銀行代理業者»
      .continuing)
  else none

/-- 第四項の届出義務を満たす。 -/
@[provision "53/4"]
def «第五十三条第四項の届出義務を満たす» (w : «第五十三条第四項の事実») («銀行代理業者» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  ∀ d ∈ («第五十三条第四項の届出義務» w «銀行代理業者» e).toList, ∃ f ∈ (w.«第五十三条_届出の日» e).toList,
    d.deadline.metBy f (w.«第五十三条_内閣府令で定めるところにより届け出た» e) = true ∧
      w.«第五十三条_内閣府令で定めるところにより届け出た» e = true

instance (w : «第五十三条第四項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第四項の届出義務を満たす» w p e) := by
  unfold «第五十三条第四項の届出義務を満たす»; infer_instance

/-! ## 第五項 電子決済等取扱業者 -/

/-- 第五項の判断に必要な事実: 事由の事実と第五十二条の六十の十四の事実。 -/
@[provision "53/5", situation]
structure «第五十三条第五項の事実» extends «第五十三条の届出事由の事実», «第五十二条の六十の十四の事実» where

/-- 第五項: 当該電子決済等取扱業者が委託銀行との間で締結した第五十二条の六十の十四の契約（同条の
`«第五十二条の六十の十四の契約»` に当たる。委託銀行はこの状況の人のうちから求める。）。 -/
@[provision "53/5", term "委託銀行との間で第五十二条の六十の十四の契約" en "the contract under Article 52-60-14 with an entrusting bank"]
def «第五十三条第五項_第五十二条の六十の十四の契約» (w : «第五十三条第五項の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    («契約» : Ref «電子決済等取扱業に係る契約») : Prop :=
  ∃ b ∈ w.«この状況の人», «第五十二条の六十の十四の契約» w.«to第五十二条の六十の十四の事実» «電子決済等取扱業者» b «契約»

instance (w : «第五十三条第五項の事実») (p : Ref «民法».«人») (c : Ref «電子決済等取扱業に係る契約») :
    Decidable («第五十三条第五項_第五十二条の六十の十四の契約» w p c) := by
  unfold «第五十三条第五項_第五十二条の六十の十四の契約»; infer_instance

/-- 第五項: 委託銀行との間で第五十二条の六十の十四の契約を締結したとき。 -/
@[provision "53/5", term "委託銀行との間で第五十二条の六十の十四の契約を締結したとき" en "when it has concluded the contract under Article 52-60-14 with an entrusting bank"]
def «第五十三条第五項_委託銀行との間で契約を締結した» (w : «第五十三条第五項の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第五項» .«委託銀行との契約の締結» ∧
  «第五十三条第五項_第五十二条の六十の十四の契約» w «電子決済等取扱業者»
    (w.«第五十三条_締結した電子決済等取扱業に係る契約» e)

instance (w : «第五十三条第五項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第五項_委託銀行との間で契約を締結した» w p e) := by
  unfold «第五十三条第五項_委託銀行との間で契約を締結した»; infer_instance

/-- 第五項: その他内閣府令で定める場合に該当するとき（委任事項）。 -/
@[provision "53/5", term "その他内閣府令で定める場合に該当するとき" en "when it falls under any other case specified by Cabinet Office Order"]
def «第五十三条第五項の内閣府令で定める場合» (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第五項» .«その他» ∧ w.«第五十三条_第五項の内閣府令で定める場合に該当する» e = true

instance (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第五項の内閣府令で定める場合» w e) := by
  unfold «第五十三条第五項の内閣府令で定める場合»; infer_instance

/-- 第五項: 電子決済等取扱業者は、電子決済等取扱業を開始したとき、委託銀行との間で第五十二条の六十の十四の契約を
締結したとき、その他内閣府令で定める場合に該当するときは、内閣府令で定めるところにより、その旨を内閣総理大臣に
届け出なければならない（法律に期限の定めはない。）。届出を受理する権限を行う行政機関に対して負う。 -/
@[provision "53/5", term "電子決済等取扱業者は、電子決済等取扱業を開始したとき、委託銀行との間で第五十二条の六十の十四の契約を締結したとき、その他内閣府令で定める場合に該当するときは、内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない" en "an electronic payment handling service provider shall, when it has commenced that business, has concluded the contract under Article 52-60-14 with an entrusting bank, or in any other case specified by Cabinet Office Order, notify the Prime Minister to that effect as specified by Cabinet Office Order"]
def «第五十三条第五項の届出義務» (w : «第五十三条第五項の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
      e ∈ w.«第五十三条_生じた事由» «電子決済等取扱業者» ∧
      (w.«第五十三条_事由の種類» e = .«第五項» .«電子決済等取扱業の開始» ∨
        «第五十三条第五項_委託銀行との間で契約を締結した» w «電子決済等取扱業者» e ∨
        «第五十三条第五項の内閣府令で定める場合» w.«to第五十三条の届出事由の事実» e) then
    some («第五十三条_届出の義務» w.«to第五十三条の届出事由の事実» «第五十三条第五項の届出の受理の権限»
      «電子決済等取扱業者» .continuing)
  else none

/-- 第五項の届出義務を満たす。 -/
@[provision "53/5"]
def «第五十三条第五項の届出義務を満たす» (w : «第五十三条第五項の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  ∀ d ∈ («第五十三条第五項の届出義務» w «電子決済等取扱業者» e).toList, ∃ f ∈ (w.«第五十三条_届出の日» e).toList,
    d.deadline.metBy f (w.«第五十三条_内閣府令で定めるところにより届け出た» e) = true ∧
      w.«第五十三条_内閣府令で定めるところにより届け出た» e = true

instance (w : «第五十三条第五項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第五項の届出義務を満たす» w p e) := by
  unfold «第五十三条第五項の届出義務を満たす»; infer_instance

/-! ## 第六項 電子決済等代行業者 -/

/-- 第六項の判断に必要な事実: 事由の事実と第五十二条の六十一の十の事実。 -/
@[provision "53/6", situation]
structure «第五十三条第六項の事実» extends «第五十三条の届出事由の事実», «第五十二条の六十一の十の事実» where

/-- 第六項: 銀行との間で第五十二条の六十一の十第一項の契約を締結したとき（当該電子決済等代行業者が、この状況の
人のうちの銀行との間で締結したもの）。 -/
@[provision "53/6", term "銀行との間で第五十二条の六十一の十第一項の契約を締結したとき" en "when it has concluded the contract under Article 52-61-10(1) with a bank"]
def «第五十三条第六項_銀行との間で契約を締結した» (w : «第五十三条第六項の事実») («電子決済等代行業者» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第六項» .«銀行との契約の締結» ∧
  ∃ b ∈ w.«この状況の人», «銀行法».«銀行» w.«to銀行の事実» b ∧
    «第五十二条の六十一の十第一項の契約を締結した» w.«to第五十二条の六十一の十の事実» «電子決済等代行業者» b
      (w.«第五十三条_締結した電子決済等代行業に係る契約» e)

instance (w : «第五十三条第六項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第六項_銀行との間で契約を締結した» w p e) := by
  unfold «第五十三条第六項_銀行との間で契約を締結した»; infer_instance

/-- 第六項: その他内閣府令で定める場合に該当するとき（委任事項）。 -/
@[provision "53/6", term "その他内閣府令で定める場合に該当するとき" en "when it falls under any other case specified by Cabinet Office Order"]
def «第五十三条第六項の内閣府令で定める場合» (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») : Prop :=
  w.«第五十三条_事由の種類» e = .«第六項» .«その他» ∧ w.«第五十三条_第六項の内閣府令で定める場合に該当する» e = true

instance (w : «第五十三条の届出事由の事実») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第六項の内閣府令で定める場合» w e) := by
  unfold «第五十三条第六項の内閣府令で定める場合»; infer_instance

/-- 第六項: 電子決済等代行業者は、電子決済等代行業を開始したとき、銀行との間で第五十二条の六十一の十第一項の
契約を締結したとき、その他内閣府令で定める場合に該当するときは、内閣府令で定めるところにより、その旨を内閣
総理大臣に届け出なければならない（法律に期限の定めはない。）。届出を受理する権限を行う行政機関に対して負う。 -/
@[provision "53/6", term "電子決済等代行業者は、電子決済等代行業を開始したとき、銀行との間で第五十二条の六十一の十第一項の契約を締結したとき、その他内閣府令で定める場合に該当するときは、内閣府令で定めるところにより、その旨を内閣総理大臣に届け出なければならない" en "an electronic payment intermediary service provider shall, when it has commenced that business, has concluded the contract under Article 52-61-10(1) with a bank, or in any other case specified by Cabinet Office Order, notify the Prime Minister to that effect as specified by Cabinet Office Order"]
def «第五十三条第六項の届出義務» (w : «第五十三条第六項の事実») («電子決済等代行業者» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«電子決済等代行業者» w.«to電子決済等代行業の事実» «電子決済等代行業者» ∧
      e ∈ w.«第五十三条_生じた事由» «電子決済等代行業者» ∧
      (w.«第五十三条_事由の種類» e = .«第六項» .«電子決済等代行業の開始» ∨
        «第五十三条第六項_銀行との間で契約を締結した» w «電子決済等代行業者» e ∨
        «第五十三条第六項の内閣府令で定める場合» w.«to第五十三条の届出事由の事実» e) then
    some («第五十三条_届出の義務» w.«to第五十三条の届出事由の事実» «第五十三条第六項の届出の受理の権限»
      «電子決済等代行業者» .continuing)
  else none

/-- 第六項の届出義務を満たす。 -/
@[provision "53/6"]
def «第五十三条第六項の届出義務を満たす» (w : «第五十三条第六項の事実») («電子決済等代行業者» : Ref «民法».«人»)
    (e : Ref «第五十三条の届出事由») : Prop :=
  ∀ d ∈ («第五十三条第六項の届出義務» w «電子決済等代行業者» e).toList, ∃ f ∈ (w.«第五十三条_届出の日» e).toList,
    d.deadline.metBy f (w.«第五十三条_内閣府令で定めるところにより届け出た» e) = true ∧
      w.«第五十三条_内閣府令で定めるところにより届け出た» e = true

instance (w : «第五十三条第六項の事実») (p : Ref «民法».«人») (e : Ref «第五十三条の届出事由») :
    Decidable («第五十三条第六項の届出義務を満たす» w p e) := by
  unfold «第五十三条第六項の届出義務を満たす»; infer_instance

/-! ## 第五十三条の事実 -/

/-- 第五十三条のすべての項の判断に必要な事実（後続の条が届出義務を参照するときに用いる。）。 -/
@[provision "53", situation]
structure «第五十三条の事実» extends «第五十三条第一項の事実», «第五十三条第二項の事実», «第五十三条第三項の事実»,
    «第五十三条第四項の事実», «第五十三条第五項の事実», «第五十三条第六項の事実» where

end «銀行法»
