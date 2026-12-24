import Horei
import Law.L323AC0000000120.Organs
import Law.L410AC1000000130.Organs
import Law.L326AC0100000198.Managers
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2
import Law.L357M50000040010.Art14_11_13

/-! # 銀行法施行規則 第一条の三（会社又は議決権の保有者が保有する議決権に含めない議決権）

法第二条第十一項が内閣府令に委ねる二つの事項を定める。

* 第一項: 保有する議決権に含まないものとされる内閣府令で定める議決権（第一号から第五号までに掲げる株式等に
  係る議決権）。法第二条の `«内閣府令で定める含まない議決権»` に答える（defines）。
* 第二項: 委託者又は受益者として行使し、又は指図を行うことができる議決権から除かれる内閣府令で定める議決権
  （投資信託委託会社として投資信託及び投資法人に関する法律第十条により指図を行う株式等に係る議決権等）。
  法第二条の `«委託者等として行使できるもののうち内閣府令で定める議決権»` に答える（defines）。
* 第三項: 第一項第五号の承認を受けようとする銀行の承認申請書（理由書を添付）の提出義務。期限の定めが
  ないので `.continuing` とし、金融庁長官に対して負う。
* 第四項: 金融庁長官の審査（期限の定めなし、`.continuing`）。申請をした銀行に対して負う。

法第二条第十一項の各準用規定（法第三条の二第二項等、令第四条第四項等）は同項を準用するにとどまり、本条の
定めはそのまま当てはまる。

第一号の「有価証券関連業を営む金融商品取引業者及び外国の会社」は、「有価証券関連業を営む」が金融商品取引
業者と外国の会社の双方に係るものと読む。金融商品取引業者（金融商品取引法第二条第九項）と有価証券関連業
（同法第二十八条第八項）は法第十六条の二の PLACEHOLDER（`«金融商品取引業者»`・`«有価証券関連業を営む»`）を、
外国の会社は同条の `«外国の会社»` を用いる。民法第六百六十七条第一項の組合契約は第十四条の十一の十三の
PLACEHOLDER を用いる。投資信託委託会社は `«投資信託及び投資法人に関する法律».«投資信託委託会社»`（同法第二条第十一項の
定義）を用いる（旧符号化はこの条に独自の PLACEHOLDER を置いていた。）。

未符号化の他の法律の概念（PLACEHOLDER）: 金融機関の信託業務の兼営等に関する法律第六条の元本の補塡又は
利益の補足の契約をしている金銭信託、投資事業有限責任組合契約に関する法律第二条第二項の投資事業有限責任
組合。外国の法令による類似のもの（「類するもの」「類似するもの」「相当する」）は判断を要する事項として入力
とする。第五号の「前二号に準ずる」も判断を要する事項とする。

関係による符号化（`Horei.Relation`）:
* 議決権の一口は法第二条の実体 `«議決権の保有»`、その保有者は `Ref «民法».«人»` であり、規則はその保有者と
  一口を受け取り、その一口が保有者の `«保有する議決権»` に挙げられていることを確かめる（旧符号化の番号の
  照合に代わる。）。
* 株式等の保有の形態（各号）はその一口の事実であり、第二号の信託（`«第一条の三の信託»`）、第三号の組合又は
  団体（`«第一条の三の投資事業有限責任組合等»`）はそれぞれの実体、第四号の組合又は民法組合類似団体は、それを
  成立させた契約（第十四条の十一の十三の `«組合契約等の契約»`）で識別する。信託・組合・契約についての事実は
  その実体の事実、保有者が有限責任組合員であるか（第三号）、業務の執行を委任された者であるか（第四号。第十四条
  の十一の十三の `«組合の業務の執行を委任された組合員である»` を用いる。）は保有者とその組合又は契約の間の
  事実である。行使・指図ができるかは、「当該株式等」についての事実としてその一口の事実とする。
* 第二号括弧書の「当該株式等に係る議決権について、委託者又は受益者が行使し、又はその行使について当該議決権の
  保有者に指図を行うことができるもの」は、法第二条第十一項の「信託財産として所有する株式等に係る議決権（委託者
  又は受益者が行使し、又は…指図を行うことができるものに限る。）」と同じ事実であり、法第二条の保有の態様
  （`«信託財産として所有する株式等に係る議決権»`）で判断する（旧符号化は別の入力を置いていた。）。
* 第四号の組合員であることは、組合財産として保有する一口であることによる（旧符号化と同じ。）。
* 第二項の、当該会社が投資信託及び投資法人に関する法律第十条の規定により（又は同条に相当する外国の法令の規定により）その行使について指図を行うかはその一口の事実、外国の
  法令により投資信託委託会社に相当する者であるかはその会社の事実である。
* 第三項・第四項の承認の申請は実体 `«第一条の三第五号の承認の申請»` であり、銀行がその承認を受けようとするかは
  銀行と申請の間の事実、提出・添付・審査はその申請の事実である。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 実体 -/

/-- 第一項第二号: 株式等をその信託財産とする一の信託。 -/
@[provision "1_3/1/2", term "信託" context "以外の信託に係る" en "a trust", entity]
structure «第一条の三の信託» where
  deriving Repr, DecidableEq

/-- 第一項第三号: 株式等をその組合財産とする一の投資事業有限責任組合又は外国の法令に基づいて設立された団体。 -/
@[provision "1_3/1/3", term "投資事業有限責任組合" context "に規定する投資事業有限責任組合（以下" en "an investment limited partnership (or a similar foreign body)", entity]
structure «第一条の三の投資事業有限責任組合等» where
  deriving Repr, DecidableEq

/-- 第三項・第四項: 第一項第五号の承認についての一の申請。 -/
@[provision "1_3/4", term "当該申請" context "当該申請に係る株式等" en "the application", entity]
structure «第一条の三第五号の承認の申請» where
  deriving Repr, DecidableEq

/-! ## 事実 -/

/-- 第一項第三号: 投資事業有限責任組合又はこれに類似する外国の団体と、その構成員に関する事実。 -/
@[provision "1_3/1/3", situation]
structure «第一条の三_投資事業有限責任組合等の事実» where
  /-- 外国の法令に基づいて設立された団体であるか。 -/
  «第一条の三第三号_外国の法令に基づいて設立された団体である» :
    Ref «第一条の三の投資事業有限責任組合等» → Bool
  /-- 投資事業有限責任組合契約に関する法律第二条第二項に規定する投資事業有限責任組合であるか（外国の法令に
  基づいて設立された団体でない場合に限つて問う。）。 -/
  «第一条の三第三号_投資事業有限責任組合契約に関する法律第二条第二項の投資事業有限責任組合である» :
    Ref «第一条の三の投資事業有限責任組合等» → Bool
  /-- 外国の法令に基づいて設立された団体が投資事業有限責任組合に類似するものであるか（判断を要する事項。
  外国の法令に基づいて設立された団体である場合に限つて問う。）。 -/
  «第一条の三第三号_投資事業有限責任組合に類似する» : Ref «第一条の三の投資事業有限責任組合等» → Bool
  /-- その者がその組合の有限責任組合員（類似団体にあつては、これに相当する構成員）であるか。 -/
  «第一条の三第三号_有限責任組合員又はこれに相当する構成員である» :
    («構成員» : Ref «民法».«人») → («組合» : Ref «第一条の三の投資事業有限責任組合等») → Bool
attribute [provision "1_3/1/3", term "外国の法令に基づいて設立された団体" en "an organization established under foreign laws and regulations"] «銀行法施行規則».«第一条の三_投資事業有限責任組合等の事実».«第一条の三第三号_外国の法令に基づいて設立された団体である»
attribute [provision "1_3/1/3", term "投資事業有限責任組合契約に関する法律（平成十年法律第九十号）第二条第二項に規定する投資事業有限責任組合" en "an investment limited partnership as defined in Article 2(2) of the Limited Partnership Act for Investment"] «銀行法施行規則».«第一条の三_投資事業有限責任組合等の事実».«第一条の三第三号_投資事業有限責任組合契約に関する法律第二条第二項の投資事業有限責任組合である»
attribute [provision "1_3/1/3", term "投資事業有限責任組合に類似する" en "is similar to an investment limited partnership"] «銀行法施行規則».«第一条の三_投資事業有限責任組合等の事実».«第一条の三第三号_投資事業有限責任組合に類似する»
attribute [provision "1_3/1/3", term "有限責任組合員" context "以下この号において「有限責任組合員」という" en "limited partner (or an equivalent member)"] «銀行法施行規則».«第一条の三_投資事業有限責任組合等の事実».«第一条の三第三号_有限責任組合員又はこれに相当する構成員である»

/-- 第一条の三の判断に必要な事実。保有者・発行者・保有の態様は法第二条の事実、金融商品取引業者・有価証券関連業・
外国の会社は法第十六条の二の事実、組合契約の種類と業務の執行を委任された組合員は第十四条の十一の十三の事実、
投資信託委託会社は投資信託及び投資法人に関する法律の事実による。 -/
@[provision "1_3", situation]
structure «第一条の三の事実» extends «第十六条の二の事実», «第十四条の十一の十三の事実»,
    «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実», «第一条の三_投資事業有限責任組合等の事実» where
  /-- 第一項・第二項: その一口を保有する者（会社又は議決権の保有者）。 -/
  «第一条の三_議決権の保有者» : Ref «議決権の保有» → Ref «民法».«人»
  /-- 第一項第一号: その一口を業務として所有するか。 -/
  «第一条の三第一号_業務として所有する» : Ref «議決権の保有» → Bool
  /-- 第一項第二号: その一口が信託財産である信託（信託財産でなければ `none`）。 -/
  «第一条の三第二号_信託財産である» : Ref «議決権の保有» → Option (Ref «第一条の三の信託»)
  /-- 第一項第三号: その一口を組合財産として取得し、又は所有する投資事業有限責任組合又は類似団体（そうでなければ
  `none`）。 -/
  «第一条の三第三号_組合財産として取得し又は所有する» :
    Ref «議決権の保有» → Option (Ref «第一条の三の投資事業有限責任組合等»)
  /-- 第一項第四号: その一口を組合財産として取得し、又は所有する組合（それを成立させた契約で示す。そうでなければ
  `none`）。 -/
  «第一条の三第四号_組合財産として取得し又は所有する» : Ref «議決権の保有» → Option (Ref «組合契約等の契約»)
  /-- 第一項第二号: 外国において外国の法令に基づいて設定された信託であるか。 -/
  «第一条の三_外国において外国の法令に基づいて設定された信託である» : Ref «第一条の三の信託» → Bool
  /-- 第一項第二号: 金融機関の信託業務の兼営等に関する法律第六条の規定により元本の補塡又は利益の補足の契約を
  している金銭信託であるか（外国の法令に基づく信託でない場合に限つて問う。）。 -/
  «第一条の三_兼営法第六条の規定により元本の補塡又は利益の補足の契約をしている金銭信託である» :
    Ref «第一条の三の信託» → Bool
  /-- 第一項第二号: 外国の法令に基づいて設定された信託が、当該金銭信託に類するものであるか（判断を要する事項。
  外国の法令に基づく信託である場合に限つて問う。）。 -/
  «第一条の三_元本の補塡又は利益の補足の契約をしている金銭信託に類する» : Ref «第一条の三の信託» → Bool
  /-- 第一項第三号: 当該株式等について、有限責任組合員が議決権を行使することができるか。 -/
  «第一条の三第三号_有限責任組合員が議決権を行使することができる» : Ref «議決権の保有» → Bool
  /-- 第一項第三号: 当該株式等の議決権の行使について、有限責任組合員が無限責任組合員（類似団体にあつては、
  これに相当する構成員）に指図を行うことができるか。 -/
  «第一条の三第三号_有限責任組合員が無限責任組合員に指図を行うことができる» : Ref «議決権の保有» → Bool
  /-- 第一項第四号: その契約により成立したものが、外国の法令に基づいて設立された団体であるか。 -/
  «第一条の三第四号_外国の法令に基づいて設立された団体である» : Ref «組合契約等の契約» → Bool
  /-- 第一項第四号: その契約が、会社に対する投資事業を営むことを約するものであるか（外国の法令に基づいて
  設立された団体でない場合に限つて問う。）。 -/
  «第一条の三第四号_会社に対する投資事業を営むことを約する» : Ref «組合契約等の契約» → Bool
  /-- 第一項第四号: 外国の法令に基づいて設立された団体が当該組合に類似するものであるか（判断を要する事項。
  外国の法令に基づいて設立された団体である場合に限つて問う。）。 -/
  «第一条の三第四号_当該組合に類似する» : Ref «組合契約等の契約» → Bool
  /-- 第一項第四号: その組合（類似団体を含む。）が一人又は数人の組合員（類似団体の構成員を含む。）にその業務の
  執行を委任しているか。 -/
  «第一条の三第四号_一人又は数人の組合員にその業務の執行を委任している» : Ref «組合契約等の契約» → Bool
  /-- 第一項第四号: 当該株式等について、非業務執行組合員が議決権を行使することができるか。 -/
  «第一条の三第四号_非業務執行組合員が議決権を行使することができる» : Ref «議決権の保有» → Bool
  /-- 第一項第四号: 当該株式等の議決権の行使について、非業務執行組合員が業務の執行を委任された者に指図を行う
  ことができるか。 -/
  «第一条の三第四号_非業務執行組合員が業務の執行を委任された者に指図を行うことができる» :
    Ref «議決権の保有» → Bool
  /-- 第一項第五号: 当該株式等が第三号又は第四号に掲げる株式等に準ずる株式等であるか（判断を要する事項）。 -/
  «第一条の三第五号_前二号に準ずる株式等である» : Ref «議決権の保有» → Bool
  /-- 第一項第五号: 当該株式等について、金融庁長官の承認を受けているか。 -/
  «第一条の三第五号_金融庁長官の承認を受けた» : Ref «議決権の保有» → Bool
  /-- 第二項: 投資信託及び投資法人に関する法律第十条の規定により当該会社が投資信託委託会社としてその一口の議決権
  の行使について指図を行うか。 -/
  «第一条の三第二項_第十条の規定により投資信託委託会社としてその行使について指図を行う» : Ref «議決権の保有» → Bool
  /-- 第二項: 同法第十条の規定に相当する外国の法令の規定により当該会社が投資信託委託会社に相当する者としてその
  一口の議決権の行使について指図を行うか。 -/
  «第一条の三第二項_外国の法令の規定により投資信託委託会社に相当する者としてその行使について指図を行う» :
    Ref «議決権の保有» → Bool
  /-- 第二項: その会社が、投資信託及び投資法人に関する法律に相当する外国の法令の規定により投資信託委託会社に
  相当する者であるか（判断を要する事項）。 -/
  «第一条の三第二項_外国の法令の規定により投資信託委託会社に相当する者である» : Ref «民法».«人» → Bool
  /-- 第三項: その者（銀行）がその申請により第一項第五号の承認を受けようとするか。 -/
  «第一条の三第三項_第一項第五号の承認を受けようとする» :
    («銀行» : Ref «民法».«人») → («申請» : Ref «第一条の三第五号の承認の申請») → Bool
  /-- 第三項: その申請について、承認申請書を金融庁長官に提出したか。 -/
  «第一条の三第三項_承認申請書を提出した» : Ref «第一条の三第五号の承認の申請» → Bool
  /-- 第三項: その申請の承認申請書に理由書を添付したか。 -/
  «第一条の三第三項_理由書を添付した» : Ref «第一条の三第五号の承認の申請» → Bool
  /-- 第四項: 当該申請に係る株式等について、当該申請をした銀行が議決権を行使し、又はその行使について指図を
  行うことができないものであるか。 -/
  «第一条の三第四項_申請をした銀行が議決権を行使し又は指図を行うことができない» :
    Ref «第一条の三第五号の承認の申請» → Bool
  /-- 第四項: 金融庁長官が、行使し又は指図を行うことができないものであるかどうかを審査したか。 -/
  «第一条の三第四項_行使又は指図を行うことができないものであるかどうかを審査した» :
    Ref «第一条の三第五号の承認の申請» → Bool
attribute [provision "1_3/1", term "議決権の保有者" context "会社又は議決権の保有者が保有する" en "holder of the voting rights"] «銀行法施行規則».«第一条の三の事実».«第一条の三_議決権の保有者»
attribute [provision "1_3/1/1", term "業務として所有する" en "owned as business"] «銀行法施行規則».«第一条の三の事実».«第一条の三第一号_業務として所有する»
attribute [provision "1_3/1/2", term "信託財産である" en "being trust property"] «銀行法施行規則».«第一条の三の事実».«第一条の三第二号_信託財産である»
attribute [provision "1_3/1/3", term "組合財産（投資事業有限責任組合類似団体の財産を含む。）として取得し、又は所有する" en "acquired or owned as partnership property (including property of a body similar to an investment limited partnership)"] «銀行法施行規則».«第一条の三の事実».«第一条の三第三号_組合財産として取得し又は所有する»
attribute [provision "1_3/1/4", term "組合財産（民法組合類似団体の財産を含む。）として取得し、又は所有する" en "acquired or owned as partnership property (including property of a body similar to a Civil Code partnership)"] «銀行法施行規則».«第一条の三の事実».«第一条の三第四号_組合財産として取得し又は所有する»
attribute [provision "1_3/1/2", term "外国において外国の法令に基づいて設定された信託" en "a trust created in a foreign country under foreign laws and regulations"] «銀行法施行規則».«第一条の三の事実».«第一条の三_外国において外国の法令に基づいて設定された信託である»
attribute [provision "1_3/1/2", term "金融機関の信託業務の兼営等に関する法律（昭和十八年法律第四十三号）第六条の規定により元本の補塡又は利益の補足の契約をしている金銭信託" en "a money trust with a contract to compensate for principal or supplement profits under Article 6 of the Act on Concurrent Operation of Trust Business by Financial Institutions"] «銀行法施行規則».«第一条の三の事実».«第一条の三_兼営法第六条の規定により元本の補塡又は利益の補足の契約をしている金銭信託である»
attribute [provision "1_3/1/2", term "当該金銭信託に類する" en "is similar to such money trust"] «銀行法施行規則».«第一条の三の事実».«第一条の三_元本の補塡又は利益の補足の契約をしている金銭信託に類する»
attribute [provision "1_3/1/3", term "有限責任組合員が議決権を行使することができる" en "the limited partners may exercise the voting rights"] «銀行法施行規則».«第一条の三の事実».«第一条の三第三号_有限責任組合員が議決権を行使することができる»
attribute [provision "1_3/1/3", term "議決権の行使について有限責任組合員が投資事業有限責任組合の無限責任組合員（投資事業有限責任組合類似団体のこれに相当する構成員を含む。）に指図を行うことができる" en "the limited partners may give instructions on the exercise of the voting rights to the general partner of the investment limited partnership (including the equivalent member of a similar body)"] «銀行法施行規則».«第一条の三の事実».«第一条の三第三号_有限責任組合員が無限責任組合員に指図を行うことができる»
attribute [provision "1_3/1/4", term "外国の法令に基づいて設立された団体" en "an organization established under foreign laws and regulations"] «銀行法施行規則».«第一条の三の事実».«第一条の三第四号_外国の法令に基づいて設立された団体である»
attribute [provision "1_3/1/4", term "会社に対する投資事業を営むことを約する" en "provides for carrying on investment business in companies"] «銀行法施行規則».«第一条の三の事実».«第一条の三第四号_会社に対する投資事業を営むことを約する»
attribute [provision "1_3/1/4", term "当該組合に類似する" en "is similar to such a partnership"] «銀行法施行規則».«第一条の三の事実».«第一条の三第四号_当該組合に類似する»
attribute [provision "1_3/1/4", term "一人又は数人の組合員（民法組合類似団体の構成員を含む。以下この号において同じ。）にその業務の執行を委任している" en "has entrusted the execution of its business to one or more partners (including members of a similar body)"] «銀行法施行規則».«第一条の三の事実».«第一条の三第四号_一人又は数人の組合員にその業務の執行を委任している»
attribute [provision "1_3/1/4", term "非業務執行組合員が議決権を行使することができる" en "the non-executive partners may exercise the voting rights"] «銀行法施行規則».«第一条の三の事実».«第一条の三第四号_非業務執行組合員が議決権を行使することができる»
attribute [provision "1_3/1/4", term "議決権の行使について非業務執行組合員が業務の執行を委任された者に指図を行うことができる" en "the non-executive partners may give instructions on the exercise of the voting rights to the person entrusted with the execution of the business"] «銀行法施行規則».«第一条の三の事実».«第一条の三第四号_非業務執行組合員が業務の執行を委任された者に指図を行うことができる»
attribute [provision "1_3/1/5", term "前二号に準ずる株式等" en "shares, etc. equivalent to those in the preceding two items"] «銀行法施行規則».«第一条の三の事実».«第一条の三第五号_前二号に準ずる株式等である»
attribute [provision "1_3/1/5", term "金融庁長官の承認を受けた" en "has obtained the approval of the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第一条の三の事実».«第一条の三第五号_金融庁長官の承認を受けた»
attribute [provision "1_3/2", term "投資信託及び投資法人に関する法律（昭和二十六年法律第百九十八号）第十条の規定により当該会社が投資信託委託会社（同法第二条第十一項に規定する投資信託委託会社をいう。以下同じ。）としてその行使について指図を行う" en "the company gives instructions on the exercise as an investment trust management company (as defined in Article 2(11) of that Act) under Article 10 of the Act on Investment Trusts and Investment Corporations"] «銀行法施行規則».«第一条の三の事実».«第一条の三第二項_第十条の規定により投資信託委託会社としてその行使について指図を行う»
attribute [provision "1_3/2", term "同法第十条の規定に相当する外国の法令の規定により当該会社が同法に相当する外国の法令の規定により投資信託委託会社に相当する者としてその行使について指図を行う" en "the company gives instructions on the exercise, under foreign laws equivalent to Article 10 of that Act, as a person equivalent to an investment trust management company under foreign laws equivalent to that Act"] «銀行法施行規則».«第一条の三の事実».«第一条の三第二項_外国の法令の規定により投資信託委託会社に相当する者としてその行使について指図を行う»
attribute [provision "1_3/2", term "同法に相当する外国の法令の規定により投資信託委託会社に相当する者" en "a person equivalent to an investment trust management company under foreign laws equivalent to that Act"] «銀行法施行規則».«第一条の三の事実».«第一条の三第二項_外国の法令の規定により投資信託委託会社に相当する者である»
attribute [provision "1_3/3", term "第一項第五号の承認を受けようとする" en "seeks the approval under paragraph 1, item 5"] «銀行法施行規則».«第一条の三の事実».«第一条の三第三項_第一項第五号の承認を受けようとする»
attribute [provision "1_3/3", term "金融庁長官に提出" en "has submitted (the written application for approval) to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第一条の三の事実».«第一条の三第三項_承認申請書を提出した»
attribute [provision "1_3/3", term "承認申請書に理由書を添付" en "has attached a statement of reasons to the written application for approval"] «銀行法施行規則».«第一条の三の事実».«第一条の三第三項_理由書を添付した»
attribute [provision "1_3/4", term "当該申請をした銀行が議決権を行使し、又はその行使について指図を行うことができない" en "the applying bank cannot exercise the voting rights or give instructions on their exercise"] «銀行法施行規則».«第一条の三の事実».«第一条の三第四項_申請をした銀行が議決権を行使し又は指図を行うことができない»
attribute [provision "1_3/4", term "当該申請に係る株式等について、当該申請をした銀行が議決権を行使し、又はその行使について指図を行うことができないものであるかどうかを審査" en "has examined whether, for the shares, etc. covered by the application, the applying bank cannot exercise the voting rights or give instructions on their exercise" actor "金融庁長官"] «銀行法施行規則».«第一条の三の事実».«第一条の三第四項_行使又は指図を行うことができないものであるかどうかを審査した»

/-! ## 共通 -/

/-- 第一項・第二項: その一口が、その者（会社又は議決権の保有者）が保有する議決権に挙げられている。 -/
@[provision "1_3/1", term "会社又は議決権の保有者が保有する議決権" en "voting rights held by a company or a holder of voting rights"]
def «第一条の三_保有者が当該議決権の保有者である» (w : «第一条の三の事実»)
    (h : Ref «議決権の保有») : Prop :=
  h ∈ w.«保有する議決権» (w.«第一条の三_議決権の保有者» h)

instance (w : «第一条の三の事実») (h : Ref «議決権の保有») :
    Decidable («第一条の三_保有者が当該議決権の保有者である» w h) := by
  unfold «第一条の三_保有者が当該議決権の保有者である»; infer_instance

/-! ## 第一項第一号 -/

/-- 第一項第一号: 有価証券関連業（金融商品取引法第二十八条第八項）を営む金融商品取引業者（同法第二条第九項）
又は外国の会社。 -/
@[provision "1_3/1/1", term "有価証券関連業（金融商品取引法（昭和二十三年法律第二十五号）第二十八条第八項に規定する有価証券関連業をいう。以下同じ。）を営む金融商品取引業者（同法第二条第九項に規定する金融商品取引業者をいう。以下同じ。）及び外国の会社" en "financial instruments business operators (as defined in Article 2(9) of the FIEA) and foreign companies engaged in securities-related business (as defined in Article 28(8) of the FIEA)"]
def «第一条の三_有価証券関連業を営む金融商品取引業者又は外国の会社» (w : «第十六条の二の事実»)
    («議決権の保有者» : Ref «民法».«人») : Prop :=
  «会社» w.«to人及び法人の事実» «議決権の保有者» ∧ «有価証券関連業を営む» w «議決権の保有者» ∧
  («金融商品取引業者» w «議決権の保有者» ∨ «外国の会社» w.«to人及び法人の事実» «議決権の保有者»)

instance (w : «第十六条の二の事実») (p : Ref «民法».«人») :
    Decidable («第一条の三_有価証券関連業を営む金融商品取引業者又は外国の会社» w p) := by
  unfold «第一条の三_有価証券関連業を営む金融商品取引業者又は外国の会社»; infer_instance

/-- 第一項第一号: 有価証券関連業を営む金融商品取引業者及び外国の会社が業務として所有する株式等。 -/
@[provision "1_3/1/1", term "有価証券関連業（金融商品取引法（昭和二十三年法律第二十五号）第二十八条第八項に規定する有価証券関連業をいう。以下同じ。）を営む金融商品取引業者（同法第二条第九項に規定する金融商品取引業者をいう。以下同じ。）及び外国の会社が業務として所有する株式等" en "shares, etc. owned as business by financial instruments business operators and foreign companies engaged in securities-related business"]
def «第一条の三第一項第一号の株式等» (w : «第一条の三の事実») («議決権の保有者» : Ref «民法».«人»)
    (h : Ref «議決権の保有») : Prop :=
  «第一条の三_有価証券関連業を営む金融商品取引業者又は外国の会社» w.«to第十六条の二の事実»
    «議決権の保有者» ∧
  w.«第一条の三第一号_業務として所有する» h = true

instance (w : «第一条の三の事実») (p : Ref «民法».«人») (h : Ref «議決権の保有») :
    Decidable («第一条の三第一項第一号の株式等» w p h) := by
  unfold «第一条の三第一項第一号の株式等»; infer_instance

/-! ## 第一項第二号 -/

-- PLACEHOLDER 318AC0000000043:6 «第一条の三_兼営法第六条の元本の補塡又は利益の補足の契約をしている金銭信託»
/-- 金融機関の信託業務の兼営等に関する法律第六条の規定により元本の補塡又は利益の補足の契約をしている金銭
信託（同法は未符号化。それまでは入力による。）。 -/
@[provision "1_3/1/2", term "金融機関の信託業務の兼営等に関する法律（昭和十八年法律第四十三号）第六条の規定により元本の補塡又は利益の補足の契約をしている金銭信託"
    en "money trust with a contract for compensation of principal or supplement of profit under Article 6 of the Act on Concurrent Operation of Trust Business by Financial Institutions"
    status "external"]
def «第一条の三_兼営法第六条の元本の補塡又は利益の補足の契約をしている金銭信託» (w : «第一条の三の事実»)
    (t : Ref «第一条の三の信託») : Prop :=
  w.«第一条の三_兼営法第六条の規定により元本の補塡又は利益の補足の契約をしている金銭信託である» t = true

instance (w : «第一条の三の事実») (t : Ref «第一条の三の信託») :
    Decidable («第一条の三_兼営法第六条の元本の補塡又は利益の補足の契約をしている金銭信託» w t) := by
  unfold «第一条の三_兼営法第六条の元本の補塡又は利益の補足の契約をしている金銭信託»; infer_instance

/-- 第一項第二号括弧書: 外国において外国の法令に基づいて設定された信託で当該金銭信託に類するもの（判断を
要する事項）。 -/
@[provision "1_3/1/2", term "外国において外国の法令に基づいて設定された信託で当該金銭信託に類するもの" en "trust created in a foreign country under foreign laws and regulations that is similar to such money trust" status "open"]
def «第一条の三_外国の信託で当該金銭信託に類するもの» (w : «第一条の三の事実») (t : Ref «第一条の三の信託») :
    Prop :=
  w.«第一条の三_外国において外国の法令に基づいて設定された信託である» t = true ∧
  w.«第一条の三_元本の補塡又は利益の補足の契約をしている金銭信託に類する» t = true

instance (w : «第一条の三の事実») (t : Ref «第一条の三の信託») :
    Decidable («第一条の三_外国の信託で当該金銭信託に類するもの» w t) := by
  unfold «第一条の三_外国の信託で当該金銭信託に類するもの»; infer_instance

/-- 第一項第二号: 元本の補塡又は利益の補足の契約をしている金銭信託（外国の信託で当該金銭信託に類するものを
含む。）。 -/
@[provision "1_3/1/2", term "金融機関の信託業務の兼営等に関する法律（昭和十八年法律第四十三号）第六条の規定により元本の補塡又は利益の補足の契約をしている金銭信託（外国において外国の法令に基づいて設定された信託で当該金銭信託に類するものを含む。）" en "money trust with a contract for compensation of principal or supplement of profit (including similar foreign trusts)"]
def «第一条の三第一項第二号の除かれる金銭信託» (w : «第一条の三の事実») (t : Ref «第一条の三の信託») : Prop :=
  (w.«第一条の三_外国において外国の法令に基づいて設定された信託である» t = false ∧
    «第一条の三_兼営法第六条の元本の補塡又は利益の補足の契約をしている金銭信託» w t) ∨
  «第一条の三_外国の信託で当該金銭信託に類するもの» w t

instance (w : «第一条の三の事実») (t : Ref «第一条の三の信託») :
    Decidable («第一条の三第一項第二号の除かれる金銭信託» w t) := by
  unfold «第一条の三第一項第二号の除かれる金銭信託»; infer_instance

/-- 第一項第二号: 元本の補塡又は利益の補足の契約をしている金銭信託以外の信託。 -/
@[provision "1_3/1/2", term "金融機関の信託業務の兼営等に関する法律（昭和十八年法律第四十三号）第六条の規定により元本の補塡又は利益の補足の契約をしている金銭信託（外国において外国の法令に基づいて設定された信託で当該金銭信託に類するものを含む。）以外の信託" en "trust other than a money trust with a contract for compensation of principal or supplement of profit"]
def «第一条の三第一項第二号の信託» (w : «第一条の三の事実») (t : Ref «第一条の三の信託») : Prop :=
  ¬ «第一条の三第一項第二号の除かれる金銭信託» w t

instance (w : «第一条の三の事実») (t : Ref «第一条の三の信託») : Decidable («第一条の三第一項第二号の信託» w t) := by
  unfold «第一条の三第一項第二号の信託»; infer_instance

/-- 第一項第二号: 元本の補塡又は利益の補足の契約をしている金銭信託以外の信託に係る信託財産である株式等
（当該株式等に係る議決権について、委託者又は受益者が行使し、又はその行使について当該議決権の保有者に指図を
行うことができるもの（法第二条第十一項の信託財産として所有する株式等に係る議決権）を除く。）。 -/
@[provision "1_3/1/2", term "金融機関の信託業務の兼営等に関する法律（昭和十八年法律第四十三号）第六条の規定により元本の補塡又は利益の補足の契約をしている金銭信託（外国において外国の法令に基づいて設定された信託で当該金銭信託に類するものを含む。）以外の信託に係る信託財産である株式等（当該株式等に係る議決権について、委託者又は受益者が行使し、又はその行使について当該議決権の保有者に指図を行うことができるものを除く。）" en "shares, etc. that are trust property of a trust other than such money trust (excluding those whose voting rights the settlor or beneficiary may exercise or instruct the holder on)"]
def «第一条の三第一項第二号の株式等» (w : «第一条の三の事実») (h : Ref «議決権の保有») : Prop :=
  match w.«第一条の三第二号_信託財産である» h with
  | some t =>
    «第一条の三第一項第二号の信託» w t ∧
    ¬ «信託財産として所有する株式等に係る議決権» w.«to子会社の事実» h
  | _ => False

instance (w : «第一条の三の事実») (h : Ref «議決権の保有») : Decidable («第一条の三第一項第二号の株式等» w h) := by
  unfold «第一条の三第一項第二号の株式等»; split <;> infer_instance

/-! ## 第一項第三号 -/

-- PLACEHOLDER 410AC0000000090:2/2 «第一条の三_投資事業有限責任組合契約に関する法律の投資事業有限責任組合»
/-- 第一項第三号: 投資事業有限責任組合契約に関する法律第二条第二項に規定する投資事業有限責任組合（同法は
未符号化。それまでは入力による。）。 -/
@[provision "1_3/1/3", term "投資事業有限責任組合契約に関する法律（平成十年法律第九十号）第二条第二項に規定する投資事業有限責任組合" en "investment limited partnership as defined in Article 2(2) of the Limited Partnership Act for Investment" status "external"]
def «第一条の三_投資事業有限責任組合契約に関する法律の投資事業有限責任組合»
    (w : «第一条の三_投資事業有限責任組合等の事実») (g : Ref «第一条の三の投資事業有限責任組合等») : Prop :=
  w.«第一条の三第三号_投資事業有限責任組合契約に関する法律第二条第二項の投資事業有限責任組合である» g = true

instance (w : «第一条の三_投資事業有限責任組合等の事実») (g : Ref «第一条の三の投資事業有限責任組合等») :
    Decidable («第一条の三_投資事業有限責任組合契約に関する法律の投資事業有限責任組合» w g) := by
  unfold «第一条の三_投資事業有限責任組合契約に関する法律の投資事業有限責任組合»; infer_instance

/-- 第一項第三号: 投資事業有限責任組合（以下「投資事業有限責任組合」という。）。外国の法令に基づいて設立された
団体でないもの。 -/
@[provision "1_3/1/3", term "投資事業有限責任組合契約に関する法律（平成十年法律第九十号）第二条第二項に規定する投資事業有限責任組合（以下「投資事業有限責任組合」という" en "investment limited partnership as defined in Article 2(2) of the Limited Partnership Act for Investment (hereinafter \"investment limited partnership\")"]
def «第一条の三_投資事業有限責任組合» (w : «第一条の三_投資事業有限責任組合等の事実»)
    (g : Ref «第一条の三の投資事業有限責任組合等») : Prop :=
  w.«第一条の三第三号_外国の法令に基づいて設立された団体である» g = false ∧
  «第一条の三_投資事業有限責任組合契約に関する法律の投資事業有限責任組合» w g

instance (w : «第一条の三_投資事業有限責任組合等の事実») (g : Ref «第一条の三の投資事業有限責任組合等») :
    Decidable («第一条の三_投資事業有限責任組合» w g) := by
  unfold «第一条の三_投資事業有限責任組合»; infer_instance

/-- 第一項第三号: 外国の法令に基づいて設立された団体であつて投資事業有限責任組合に類似するもの（類似する
かは判断を要する事項）。 -/
@[provision "1_3/1/3", term "外国の法令に基づいて設立された団体であつて投資事業有限責任組合に類似するもの（以下この号において「投資事業有限責任組合類似団体」という"
    en "body established under foreign laws and regulations that is similar to an investment limited partnership (hereinafter in this item \"body similar to an investment limited partnership\")" status "open"]
def «第一条の三_投資事業有限責任組合類似団体» (w : «第一条の三_投資事業有限責任組合等の事実»)
    (g : Ref «第一条の三の投資事業有限責任組合等») : Prop :=
  w.«第一条の三第三号_外国の法令に基づいて設立された団体である» g = true ∧
  w.«第一条の三第三号_投資事業有限責任組合に類似する» g = true

instance (w : «第一条の三_投資事業有限責任組合等の事実») (g : Ref «第一条の三の投資事業有限責任組合等») :
    Decidable («第一条の三_投資事業有限責任組合類似団体» w g) := by
  unfold «第一条の三_投資事業有限責任組合類似団体»; infer_instance

/-- 第一項第三号: その者が投資事業有限責任組合の有限責任組合員（投資事業有限責任組合類似団体のこれに相当する
構成員を含む。以下この号において「有限責任組合員」という。）である。 -/
@[provision "1_3/1/3", term "投資事業有限責任組合契約に関する法律（平成十年法律第九十号）第二条第二項に規定する投資事業有限責任組合（以下「投資事業有限責任組合」という。）の有限責任組合員（外国の法令に基づいて設立された団体であつて投資事業有限責任組合に類似するもの（以下この号において「投資事業有限責任組合類似団体」という。）のこれに相当する構成員を含む。以下この号において「有限責任組合員」という" en "limited partner of an investment limited partnership (including the equivalent member of a similar body; hereinafter in this item \"limited partner\")"]
def «第一条の三_有限責任組合員» (w : «第一条の三_投資事業有限責任組合等の事実») («構成員» : Ref «民法».«人»)
    (g : Ref «第一条の三の投資事業有限責任組合等») : Prop :=
  («第一条の三_投資事業有限責任組合» w g ∨ «第一条の三_投資事業有限責任組合類似団体» w g) ∧
  w.«第一条の三第三号_有限責任組合員又はこれに相当する構成員である» «構成員» g = true

instance (w : «第一条の三_投資事業有限責任組合等の事実») (p : Ref «民法».«人»)
    (g : Ref «第一条の三の投資事業有限責任組合等») : Decidable («第一条の三_有限責任組合員» w p g) := by
  unfold «第一条の三_有限責任組合員»; infer_instance

/-- 第一項第三号: 有限責任組合員となり、組合財産（投資事業有限責任組合類似団体の財産を含む。）として取得し、
又は所有する株式等（有限責任組合員が議決権を行使することができる場合及び議決権の行使について有限責任組合員が
無限責任組合員（類似団体のこれに相当する構成員を含む。）に指図を行うことができる場合を除く。）。 -/
@[provision "1_3/1/3", term "投資事業有限責任組合契約に関する法律（平成十年法律第九十号）第二条第二項に規定する投資事業有限責任組合（以下「投資事業有限責任組合」という。）の有限責任組合員（外国の法令に基づいて設立された団体であつて投資事業有限責任組合に類似するもの（以下この号において「投資事業有限責任組合類似団体」という。）のこれに相当する構成員を含む。以下この号において「有限責任組合員」という。）となり、組合財産（投資事業有限責任組合類似団体の財産を含む。）として取得し、又は所有する株式等（有限責任組合員が議決権を行使することができる場合及び議決権の行使について有限責任組合員が投資事業有限責任組合の無限責任組合員（投資事業有限責任組合類似団体のこれに相当する構成員を含む。）に指図を行うことができる場合を除く。）" en "shares, etc. acquired or owned as partnership property by a person who has become a limited partner (excluding cases where the limited partners may exercise the voting rights or instruct the general partner on their exercise)"]
def «第一条の三第一項第三号の株式等» (w : «第一条の三の事実») («議決権の保有者» : Ref «民法».«人»)
    (h : Ref «議決権の保有») : Prop :=
  match w.«第一条の三第三号_組合財産として取得し又は所有する» h with
  | some g =>
    «第一条の三_有限責任組合員» w.«to第一条の三_投資事業有限責任組合等の事実» «議決権の保有者» g ∧
    w.«第一条の三第三号_有限責任組合員が議決権を行使することができる» h = false ∧
    w.«第一条の三第三号_有限責任組合員が無限責任組合員に指図を行うことができる» h = false
  | _ => False

instance (w : «第一条の三の事実») (p : Ref «民法».«人») (h : Ref «議決権の保有») :
    Decidable («第一条の三第一項第三号の株式等» w p h) := by
  unfold «第一条の三第一項第三号の株式等»; split <;> infer_instance

/-! ## 第一項第四号 -/

/-- 第一項第四号: 民法第六百六十七条第一項に規定する組合契約で会社に対する投資事業を営むことを約するものに
よつて成立する組合。 -/
@[provision "1_3/1/4", term "民法（明治二十九年法律第八十九号）第六百六十七条第一項に規定する組合契約で会社に対する投資事業を営むことを約するものによつて成立する組合" en "partnership formed by a partnership contract under Article 667(1) of the Civil Code providing for carrying on investment business in companies"]
def «第一条の三_投資事業を営むことを約する組合契約によつて成立する組合» (w : «第一条の三の事実»)
    (c : Ref «組合契約等の契約») : Prop :=
  w.«第一条の三第四号_外国の法令に基づいて設立された団体である» c = false ∧
  «民法第六百六十七条第一項の組合契約» w.«to第十四条の十一の十三の事実» c ∧
  w.«第一条の三第四号_会社に対する投資事業を営むことを約する» c = true

instance (w : «第一条の三の事実») (c : Ref «組合契約等の契約») :
    Decidable («第一条の三_投資事業を営むことを約する組合契約によつて成立する組合» w c) := by
  unfold «第一条の三_投資事業を営むことを約する組合契約によつて成立する組合»; infer_instance

/-- 第一項第四号: 外国の法令に基づいて設立された団体であつて当該組合に類似するもの（類似するかは判断を要する
事項）。 -/
@[provision "1_3/1/4", term "外国の法令に基づいて設立された団体であつて当該組合に類似するもの（以下この号において「民法組合類似団体」という" en "body established under foreign laws and regulations that is similar to such partnership (hereinafter in this item \"body similar to a Civil Code partnership\")" status "open"]
def «第一条の三_民法組合類似団体» (w : «第一条の三の事実») (c : Ref «組合契約等の契約») : Prop :=
  w.«第一条の三第四号_外国の法令に基づいて設立された団体である» c = true ∧
  w.«第一条の三第四号_当該組合に類似する» c = true

instance (w : «第一条の三の事実») (c : Ref «組合契約等の契約») : Decidable («第一条の三_民法組合類似団体» w c) := by
  unfold «第一条の三_民法組合類似団体»; infer_instance

/-- 第一項第四号: 組合（民法組合類似団体を含み、一人又は数人の組合員にその業務の執行を委任しているものに
限る。）の組合員（業務の執行を委任された者を除く。以下この号において「非業務執行組合員」という。）であるその者。 -/
@[provision "1_3/1/4", term "民法（明治二十九年法律第八十九号）第六百六十七条第一項に規定する組合契約で会社に対する投資事業を営むことを約するものによつて成立する組合（外国の法令に基づいて設立された団体であつて当該組合に類似するもの（以下この号において「民法組合類似団体」という。）を含み、一人又は数人の組合員（民法組合類似団体の構成員を含む。以下この号において同じ。）にその業務の執行を委任しているものに限る。）の組合員（業務の執行を委任された者を除く。以下この号において「非業務執行組合員」という" en "partner (other than one entrusted with the execution of the business; hereinafter in this item \"non-executive partner\") of such a partnership (including a similar foreign body) that has entrusted the execution of its business to one or more partners"]
def «第一条の三_非業務執行組合員» (w : «第一条の三の事実») («組合員» : Ref «民法».«人»)
    (c : Ref «組合契約等の契約») : Prop :=
  («第一条の三_投資事業を営むことを約する組合契約によつて成立する組合» w c ∨ «第一条の三_民法組合類似団体» w c) ∧
  w.«第一条の三第四号_一人又は数人の組合員にその業務の執行を委任している» c = true ∧
  w.«組合の業務の執行を委任された組合員である» «組合員» c = false

instance (w : «第一条の三の事実») (p : Ref «民法».«人») (c : Ref «組合契約等の契約») :
    Decidable («第一条の三_非業務執行組合員» w p c) := by
  unfold «第一条の三_非業務執行組合員»; infer_instance

/-- 第一項第四号: 非業務執行組合員となり、組合財産（民法組合類似団体の財産を含む。）として取得し、又は所有
する株式等（非業務執行組合員が議決権を行使することができる場合及び議決権の行使について非業務執行組合員が
業務の執行を委任された者に指図を行うことができる場合を除く。）。 -/
@[provision "1_3/1/4", term "民法（明治二十九年法律第八十九号）第六百六十七条第一項に規定する組合契約で会社に対する投資事業を営むことを約するものによつて成立する組合（外国の法令に基づいて設立された団体であつて当該組合に類似するもの（以下この号において「民法組合類似団体」という。）を含み、一人又は数人の組合員（民法組合類似団体の構成員を含む。以下この号において同じ。）にその業務の執行を委任しているものに限る。）の組合員（業務の執行を委任された者を除く。以下この号において「非業務執行組合員」という。）となり、組合財産（民法組合類似団体の財産を含む。）として取得し、又は所有する株式等（非業務執行組合員が議決権を行使することができる場合及び議決権の行使について非業務執行組合員が業務の執行を委任された者に指図を行うことができる場合を除く。）" en "shares, etc. acquired or owned as partnership property by a person who has become a non-executive partner (excluding cases where the non-executive partners may exercise the voting rights or instruct the person entrusted with the execution of the business on their exercise)"]
def «第一条の三第一項第四号の株式等» (w : «第一条の三の事実») («議決権の保有者» : Ref «民法».«人»)
    (h : Ref «議決権の保有») : Prop :=
  match w.«第一条の三第四号_組合財産として取得し又は所有する» h with
  | some c =>
    «第一条の三_非業務執行組合員» w «議決権の保有者» c ∧
    w.«第一条の三第四号_非業務執行組合員が議決権を行使することができる» h = false ∧
    w.«第一条の三第四号_非業務執行組合員が業務の執行を委任された者に指図を行うことができる» h = false
  | _ => False

instance (w : «第一条の三の事実») (p : Ref «民法».«人») (h : Ref «議決権の保有») :
    Decidable («第一条の三第一項第四号の株式等» w p h) := by
  unfold «第一条の三第一項第四号の株式等»; split <;> infer_instance

/-! ## 第一項第五号 -/

/-- 第一項第五号: 前二号に準ずる株式等（判断を要する事項）。 -/
@[provision "1_3/1/5", term "前二号に準ずる株式等" en "shares, etc. equivalent to those in the preceding two items"
    status "open"]
def «第一条の三_前二号に準ずる株式等» (w : «第一条の三の事実») (h : Ref «議決権の保有») : Prop :=
  w.«第一条の三第五号_前二号に準ずる株式等である» h = true

instance (w : «第一条の三の事実») (h : Ref «議決権の保有») : Decidable («第一条の三_前二号に準ずる株式等» w h) := by
  unfold «第一条の三_前二号に準ずる株式等»; infer_instance

/-- 第一項第五号: 前二号に準ずる株式等で、金融庁長官の承認を受けたもの。 -/
@[provision "1_3/1/5", term "前二号に準ずる株式等で、金融庁長官の承認を受けたもの" en "shares, etc. equivalent to those in the preceding two items that have been approved by the Commissioner of the Financial Services Agency"]
def «第一条の三第一項第五号の株式等» (w : «第一条の三の事実») (h : Ref «議決権の保有») : Prop :=
  «第一条の三_前二号に準ずる株式等» w h ∧ w.«第一条の三第五号_金融庁長官の承認を受けた» h = true

instance (w : «第一条の三の事実») (h : Ref «議決権の保有») : Decidable («第一条の三第一項第五号の株式等» w h) := by
  unfold «第一条の三第一項第五号の株式等»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 法第二条第十一項の規定により、会社又は議決権の保有者が保有する議決権に含まないものとされる内閣府令で
定める議決権は、次に掲げる株式等に係る議決権（法第二条第六項に規定する議決権）とする。 -/
@[provision "1_3/1", term "法第二条第十一項（法第三条の二第二項、第十六条の四第九項、第五十二条の二の十一第二項、第五十二条の三第五項、第五十二条の四第四項、第五十二条の二十四第九項及び第五十三条第七項並びに銀行法施行令（昭和五十七年政令第四十号。以下「令」という。）第四条第四項並びに第十七条の二第十六項、第十七条の三第六項、第十七条の五第十一項、第十七条の五の二第五項、第十七条の七第三項、第十七条の七の三第五項、第二十二条第二項、第二十二条の二第二項、第二十三条第二項、第三十四条の十第六項、第三十四条の十六第十四項、第三十四条の十九第十一項、第三十四条の十九の二第五項、第三十四条の二十一第三項、第三十四条の二十三の二第五項、第三十四条の二十八の三第二項、第三十四条の二十九第三項、第三十四条の三十第三項、第三十四条の三十一第三項及び第三十五条第十三項において準用する場合を含む。次項において同じ。）の規定により、会社又は議決権の保有者が保有する議決権に含まないものとされる内閣府令で定める議決権は、次に掲げる株式等に係る議決権（法第二条第六項に規定する議決権をいう。第二号、次項、第一条の五から第一条の八まで、第三条、第三章、第五章、第八章（第三十四条の二十六を除く。）、第八章の三、第八章の五及び第九章において同じ。）とする"
    en "the voting rights specified by Cabinet Office Order that are not included in the voting rights held by a company or a holder of voting rights under Article 2(11) of the Act (including as applied mutatis mutandis) are the voting rights pertaining to the shares, etc. listed below", defines «銀行法».«内閣府令で定める含まない議決権»]
def «第一条の三第一項の議決権» (w : «第一条の三の事実») (h : Ref «議決権の保有») : Prop :=
  «第一条の三_保有者が当該議決権の保有者である» w h ∧
  («第一条の三第一項第一号の株式等» w (w.«第一条の三_議決権の保有者» h) h ∨ «第一条の三第一項第二号の株式等» w h ∨
    «第一条の三第一項第三号の株式等» w (w.«第一条の三_議決権の保有者» h) h ∨ «第一条の三第一項第四号の株式等» w (w.«第一条の三_議決権の保有者» h) h ∨
    «第一条の三第一項第五号の株式等» w h)

instance (w : «第一条の三の事実») (h : Ref «議決権の保有») :
    Decidable («第一条の三第一項の議決権» w h) := by
  unfold «第一条の三第一項の議決権»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 同法に相当する外国の法令の規定により投資信託委託会社に相当する者（判断を要する事項）。 -/
@[provision "1_3/2", term "同法に相当する外国の法令の規定により投資信託委託会社に相当する者" en "person equivalent to an investment trust management company under foreign laws equivalent to that Act"
    status "open"]
def «第一条の三_投資信託委託会社に相当する者» (w : «第一条の三の事実») («当該会社» : Ref «民法».«人») : Prop :=
  w.«第一条の三第二項_外国の法令の規定により投資信託委託会社に相当する者である» «当該会社» = true

instance (w : «第一条の三の事実») (p : Ref «民法».«人») : Decidable («第一条の三_投資信託委託会社に相当する者» w p) := by
  unfold «第一条の三_投資信託委託会社に相当する者»; infer_instance

/-- 第二項: 投資信託及び投資法人に関する法律第十条の規定により当該会社が投資信託委託会社としてその行使について
指図を行う株式等に係る議決権、又は同条に相当する外国の法令の規定により当該会社が投資信託委託会社に相当する者
としてその行使について指図を行う株式等に係る議決権。 -/
@[provision "1_3/2", term "投資信託及び投資法人に関する法律（昭和二十六年法律第百九十八号）第十条の規定により当該会社が投資信託委託会社（同法第二条第十一項に規定する投資信託委託会社をいう。以下同じ。）としてその行使について指図を行う株式等に係る議決権及び同法第十条の規定に相当する外国の法令の規定により当該会社が同法に相当する外国の法令の規定により投資信託委託会社に相当する者としてその行使について指図を行う株式等に係る議決権" en "voting rights pertaining to shares, etc. on whose exercise the company gives instructions as an investment trust management company under Article 10 of the Act on Investment Trusts and Investment Corporations, and those on whose exercise it gives instructions as an equivalent person under equivalent foreign laws"]
def «第一条の三第二項_投資信託委託会社等として指図を行う» (w : «第一条の三の事実») («当該会社» : Ref «民法».«人»)
    (h : Ref «議決権の保有») : Prop :=
  (w.«第一条の三第二項_第十条の規定により投資信託委託会社としてその行使について指図を行う» h = true ∧
      «投資信託及び投資法人に関する法律».«投資信託委託会社» w.«to投資信託委託会社等の事実» «当該会社») ∨
    (w.«第一条の三第二項_外国の法令の規定により投資信託委託会社に相当する者としてその行使について指図を行う» h = true ∧
      «第一条の三_投資信託委託会社に相当する者» w «当該会社»)

instance (w : «第一条の三の事実») (p : Ref «民法».«人») (h : Ref «議決権の保有») :
    Decidable («第一条の三第二項_投資信託委託会社等として指図を行う» w p h) := by
  unfold «第一条の三第二項_投資信託委託会社等として指図を行う»; infer_instance

/-- 第二項: 法第二条第十一項の規定により、信託財産である株式等に係る議決権で、会社又は当該議決権の保有者が委託者
若しくは受益者として行使し、又はその行使について指図を行うことができるものから除かれる内閣府令で定める議決権は、
投資信託及び投資法人に関する法律第十条の規定により当該会社が投資信託委託会社としてその行使について指図を行う
株式等に係る議決権及び同条に相当する外国の法令の規定により当該会社が投資信託委託会社に相当する者としてその
行使について指図を行う株式等に係る議決権とする。 -/
@[provision "1_3/2", term "法第二条第十一項の規定により、信託財産である株式等に係る議決権で、会社又は当該議決権の保有者が委託者若しくは受益者として行使し、又はその行使について指図を行うことができるものから除かれる内閣府令で定める議決権は、投資信託及び投資法人に関する法律（昭和二十六年法律第百九十八号）第十条の規定により当該会社が投資信託委託会社（同法第二条第十一項に規定する投資信託委託会社をいう。以下同じ。）としてその行使について指図を行う株式等に係る議決権及び同法第十条の規定に相当する外国の法令の規定により当該会社が同法に相当する外国の法令の規定により投資信託委託会社に相当する者としてその行使について指図を行う株式等に係る議決権とする" en "the voting rights specified by Cabinet Office Order that are excluded, under Article 2(11) of the Act, from voting rights on trust-property shares that a company or holder may exercise or instruct on as settlor or beneficiary are those on whose exercise the company gives instructions as an investment trust management company under Article 10 of the Act on Investment Trusts and Investment Corporations or as an equivalent person under equivalent foreign laws", defines «銀行法».«委託者等として行使できるもののうち内閣府令で定める議決権»]
def «第一条の三第二項の議決権» (w : «第一条の三の事実») (h : Ref «議決権の保有») : Prop :=
  w.«議決権の保有の態様» h = .«委託者又は受益者として行使又は指図できる» ∧
  «第一条の三_保有者が当該議決権の保有者である» w h ∧
  «会社» w.«to人及び法人の事実» (w.«第一条の三_議決権の保有者» h) ∧
  «第一条の三第二項_投資信託委託会社等として指図を行う» w (w.«第一条の三_議決権の保有者» h) h

instance (w : «第一条の三の事実») (h : Ref «議決権の保有») :
    Decidable («第一条の三第二項の議決権» w h) := by
  unfold «第一条の三第二項の議決権»; infer_instance

/-! ## 第三項 承認申請書の提出 -/

/-- 第三項: 銀行が第一項第五号の承認を受けようとするとき。 -/
@[provision "1_3/3", term "銀行は、第一項第五号の承認を受けようとする" en "a bank seeks the approval under paragraph 1, item 5"]
def «第一条の三第三項_銀行が第一項第五号の承認を受けようとする» (w : «第一条の三の事実»)
    («銀行» : Ref «民法».«人») (a : Ref «第一条の三第五号の承認の申請») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧ w.«第一条の三第三項_第一項第五号の承認を受けようとする» «銀行» a = true

instance (w : «第一条の三の事実») (p : Ref «民法».«人») (a : Ref «第一条の三第五号の承認の申請») :
    Decidable («第一条の三第三項_銀行が第一項第五号の承認を受けようとする» w p a) := by
  unfold «第一条の三第三項_銀行が第一項第五号の承認を受けようとする»; infer_instance

/-- 第三項: 銀行は、第一項第五号の承認を受けようとするときは、承認申請書に理由書を添付して金融庁長官に提出し
なければならない。期限の定めはない。銀行が金融庁長官に対して負う。 -/
@[provision "1_3/3", term "銀行は、第一項第五号の承認を受けようとするときは、承認申請書に理由書を添付して金融庁長官に提出しなければならない" en "a bank seeking the approval under paragraph 1, item 5 must submit a written application for approval, with a statement of reasons attached, to the Commissioner of the Financial Services Agency"]
def «第一条の三第三項_承認申請書の提出義務» (w : «第一条の三の事実») («銀行» : Ref «民法».«人»)
    (a : Ref «第一条の三第五号の承認の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一条の三第三項_銀行が第一項第五号の承認を受けようとする» w «銀行» a then
    some { obligor := .person «銀行», owedTo := .organ «金融庁設置法».«金融庁長官», deadline := .continuing }
  else none

/-- 第三項の義務を満たす: 承認申請書に理由書を添付して提出した（義務が生じない場合を含む。）。 -/
@[provision "1_3/3"]
def «第一条の三第三項_承認申請書の提出義務を満たす» (w : «第一条の三の事実») («銀行» : Ref «民法».«人»)
    (a : Ref «第一条の三第五号の承認の申請») : Prop :=
  ∀ _d ∈ («第一条の三第三項_承認申請書の提出義務» w «銀行» a).toList,
    w.«第一条の三第三項_承認申請書を提出した» a = true ∧ w.«第一条の三第三項_理由書を添付した» a = true

instance (w : «第一条の三の事実») (p : Ref «民法».«人») (a : Ref «第一条の三第五号の承認の申請») :
    Decidable («第一条の三第三項_承認申請書の提出義務を満たす» w p a) := by
  unfold «第一条の三第三項_承認申請書の提出義務を満たす»; infer_instance

/-! ## 第四項 審査 -/

/-- 第四項: 前項の規定による承認の申請があつた（銀行が承認を受けようとして承認申請書を提出した。）。 -/
@[provision "1_3/4", term "前項の規定による承認の申請があつた" en "an application for approval under the preceding paragraph has been filed"]
def «第一条の三第四項_前項の規定による承認の申請があつた» (w : «第一条の三の事実») («銀行» : Ref «民法».«人»)
    (a : Ref «第一条の三第五号の承認の申請») : Prop :=
  «第一条の三第三項_銀行が第一項第五号の承認を受けようとする» w «銀行» a ∧
  w.«第一条の三第三項_承認申請書を提出した» a = true

instance (w : «第一条の三の事実») (p : Ref «民法».«人») (a : Ref «第一条の三第五号の承認の申請») :
    Decidable («第一条の三第四項_前項の規定による承認の申請があつた» w p a) := by
  unfold «第一条の三第四項_前項の規定による承認の申請があつた»; infer_instance

/-- 第四項: 金融庁長官は、前項の規定による承認の申請があつたときは、当該申請に係る株式等について、当該申請を
した銀行が議決権を行使し、又はその行使について指図を行うことができないものであるかどうかを審査するものとする。
期限の定めはない。金融庁長官が申請をした銀行に対して負う。 -/
@[provision "1_3/4", term "金融庁長官は、前項の規定による承認の申請があつたときは、当該申請に係る株式等について、当該申請をした銀行が議決権を行使し、又はその行使について指図を行うことができないものであるかどうかを審査するものとする" en "when an application for approval under the preceding paragraph has been filed, the Commissioner of the Financial Services Agency shall examine whether, for the shares, etc. covered by the application, the applying bank cannot exercise the voting rights or give instructions on their exercise"]
def «第一条の三第四項_審査義務» (w : «第一条の三の事実») («銀行» : Ref «民法».«人»)
    (a : Ref «第一条の三第五号の承認の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一条の三第四項_前項の規定による承認の申請があつた» w «銀行» a then
    some { obligor := .organ «金融庁設置法».«金融庁長官», owedTo := .person «銀行», deadline := .continuing }
  else none

/-- 第四項の義務を満たす: 金融庁長官が、行使し又は指図を行うことができないものであるかどうかを審査した
（義務が生じない場合を含む。）。 -/
@[provision "1_3/4"]
def «第一条の三第四項_審査義務を満たす» (w : «第一条の三の事実») («銀行» : Ref «民法».«人»)
    (a : Ref «第一条の三第五号の承認の申請») : Prop :=
  ∀ _d ∈ («第一条の三第四項_審査義務» w «銀行» a).toList,
    w.«第一条の三第四項_行使又は指図を行うことができないものであるかどうかを審査した» a = true

instance (w : «第一条の三の事実») (p : Ref «民法».«人») (a : Ref «第一条の三第五号の承認の申請») :
    Decidable («第一条の三第四項_審査義務を満たす» w p a) := by
  unfold «第一条の三第四項_審査義務を満たす»; infer_instance

/-- 第四項: 審査の基準に適合する: 申請があつた株式等について、当該申請をした銀行が議決権を行使し、又はその行使
について指図を行うことができないものである。 -/
@[provision "1_3/4", term "当該申請に係る株式等について、当該申請をした銀行が議決権を行使し、又はその行使について指図を行うことができないもの" en "shares, etc. covered by the application for which the applying bank cannot exercise the voting rights or give instructions on their exercise"]
def «第一条の三第四項_審査の基準に適合する» (w : «第一条の三の事実») («銀行» : Ref «民法».«人»)
    (a : Ref «第一条の三第五号の承認の申請») : Prop :=
  «第一条の三第四項_前項の規定による承認の申請があつた» w «銀行» a ∧
  w.«第一条の三第四項_申請をした銀行が議決権を行使し又は指図を行うことができない» a = true

instance (w : «第一条の三の事実») (p : Ref «民法».«人») (a : Ref «第一条の三第五号の承認の申請») :
    Decidable («第一条の三第四項_審査の基準に適合する» w p a) := by
  unfold «第一条の三第四項_審査の基準に適合する»; infer_instance

end «銀行法施行規則»
