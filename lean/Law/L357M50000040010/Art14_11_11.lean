import Horei
import Law.L356AC0000000059.Art13_4

/-! # 銀行法施行規則 第十四条の十一の十一（申出をした特定投資家以外の顧客である法人が同意を行う書面の記載事項）

法第十三条の四において準用する金融商品取引法第三十四条の三第二項（銀行が、特定投資家として取り扱うよう申し出た
法人の申出を承諾する場合に、あらかじめ、各号に掲げる事項を記載した書面により申出者の同意を得る義務）のうち、
同項第四号イの「内閣府令で定める事項」（第一項）と同項第七号の「内閣府令で定める事項」（第二項第一号〜第三号）
を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 同意を行う書面は申出ごとに一つであり（法第十三条の四の符号化も書面の記載を申出の事実として問う。）、本条の
  記載事項を記載したかは、法第十三条の四の実体 `«第十三条の四_特定投資家として取り扱う申出»` の事実として
  `«第十四条の十一の十一の同意を行う書面の事実»`（`«第十三条の四_第三十四条の三の申出の事実»` を拡張する。）に
  置く。規定は状況と申出を受け取る（旧符号化は一の書面の記録で問うていた。）。
* 第一項は法第十三条の四の委任事項 `«銀行法».«第十三条の四_第三十四条の三第二項第四号イの事項を記載した»` に、
  第二項は `«銀行法».«第十三条の四_第三十四条の三第二項第七号の事項を記載した»` に答える（`defines`）。
  同意を得る義務そのものは法第十三条の四で符号化されている。
* 「対象契約」（金融商品取引法第三十四条の三第二項第二号）、「申出者」（同項）、「期限日」「承諾日」、
  同法第四十五条各号及び同条ただし書は、書面に記載すべき旨の内容を示す語であり、本条はある契約や者がそれに
  当たるか、同条が適用されるかを判断しない（その判断は法第十三条の四の第四十五条の規定による。）。第一項括弧書の
  「対象契約」「申出者」の定義（「次項…において同じ」）は、金融商品取引法第三十四条の三第二項の定義をそのまま
  引くものである。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第十四条の十一の十一: 特定投資家として取り扱うよう申し出た法人（申出者）が同意を行う書面の記載に関する事実
（申出ごと）。 -/
@[provision "14_11_11", situation]
structure «第十四条の十一の十一の同意を行う書面の事実» extends «第十三条の四_第三十四条の三の申出の事実» where
  /-- 第一項: 法第十三条の四において準用する金融商品取引法第四十五条各号（第三号及び第四号を除く。）に掲げる
  規定は、対象契約に関して申出者が当該各号に定める者である場合（同条ただし書に規定する場合を除く。）には
  適用されない旨を書面に記載したか。 -/
  «第十四条の十一の十一_第四十五条各号の規定が対象契約に関して適用されない旨を記載した» :
    Ref «第十三条の四_特定投資家として取り扱う申出» → Bool
  /-- 第二項第一号: 期限日以前に締結した対象契約に関して法令の規定又は契約の定めに基づいて行う行為については、
  期限日後に行うものであつても、申出者を特定投資家として取り扱う旨を書面に記載したか。 -/
  «第十四条の十一の十一_期限日以前に締結した対象契約に基づく行為は期限日後も特定投資家として取り扱う旨を記載した» :
    Ref «第十三条の四_特定投資家として取り扱う申出» → Bool
  /-- 第二項第二号: 申出者は、承諾を行つた銀行のみから対象契約に関して特定投資家として取り扱われることになる旨を
  書面に記載したか。 -/
  «第十四条の十一の十一_承諾を行つた銀行のみから特定投資家として取り扱われる旨を記載した» :
    Ref «第十三条の四_特定投資家として取り扱う申出» → Bool
  /-- 第二項第三号: 申出者は、承諾日以後いつでも、法第十三条の四において準用する金融商品取引法第三十四条の三
  第九項の規定による申出ができる旨を書面に記載したか。 -/
  «第十四条の十一の十一_承諾日以後いつでも第三十四条の三第九項の申出ができる旨を記載した» :
    Ref «第十三条の四_特定投資家として取り扱う申出» → Bool
attribute [provision "14_11_11/1", term "法第十三条の四において準用する金融商品取引法第四十五条各号（第三号及び第四号を除く。）に掲げる規定は、対象契約（同項第二号に規定する対象契約をいう。次項及び第十四条の十一の十二の二において同じ。）に関して申出者（法第十三条の四において準用する金融商品取引法第三十四条の三第二項に規定する申出者をいう。次項において同じ。）が当該各号に定める者である場合（法第十三条の四において準用する金融商品取引法第四十五条ただし書に規定する場合を除く。）には適用されない旨" en "that the provisions listed in the items of Article 45 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act (excluding items 3 and 4) do not apply where, in relation to the target contract, the applicant is a person specified in those items (excluding the cases under the proviso to that Article)"] «銀行法施行規則».«第十四条の十一の十一の同意を行う書面の事実».«第十四条の十一の十一_第四十五条各号の規定が対象契約に関して適用されない旨を記載した»
attribute [provision "14_11_11/2/1", term "期限日以前に締結した対象契約に関して法令の規定又は契約の定めに基づいて行う行為については、期限日後に行うものであつても、申出者を特定投資家として取り扱う旨" en "that, for acts performed under laws and regulations or contract terms in relation to target contracts concluded on or before the expiry date, the applicant is treated as a professional investor even if the acts are performed after the expiry date"] «銀行法施行規則».«第十四条の十一の十一の同意を行う書面の事実».«第十四条の十一の十一_期限日以前に締結した対象契約に基づく行為は期限日後も特定投資家として取り扱う旨を記載した»
attribute [provision "14_11_11/2/2", term "申出者は、法第十三条の四において準用する金融商品取引法第三十四条の三第二項の規定による承諾を行つた銀行のみから対象契約に関して特定投資家として取り扱われることになる旨" en "that the applicant will be treated as a professional investor in relation to target contracts only by the bank that gave consent under Article 34-3, paragraph 2 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act"] «銀行法施行規則».«第十四条の十一の十一の同意を行う書面の事実».«第十四条の十一の十一_承諾を行つた銀行のみから特定投資家として取り扱われる旨を記載した»
attribute [provision "14_11_11/2/3", term "申出者は、承諾日以後いつでも、法第十三条の四において準用する金融商品取引法第三十四条の三第九項の規定による申出ができる旨" en "that the applicant may, at any time on or after the consent date, make a request under Article 34-3, paragraph 9 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act"] «銀行法施行規則».«第十四条の十一の十一の同意を行う書面の事実».«第十四条の十一の十一_承諾日以後いつでも第三十四条の三第九項の申出ができる旨を記載した»

/-! ## 第一項 -/

/-- 第一項: 法第十三条の四において準用する金融商品取引法第三十四条の三第二項第四号イに規定する内閣府令で定める
事項は、法第十三条の四において準用する金融商品取引法第四十五条各号（第三号及び第四号を除く。）に掲げる規定は、
対象契約（同項第二号に規定する対象契約をいう。）に関して申出者（同条第二項に規定する申出者をいう。）が当該各号に
定める者である場合（同条ただし書に規定する場合を除く。）には適用されない旨とする。申出 r の書面にその旨を記載した。 -/
@[provision "14_11_11/1", term "法第十三条の四において準用する金融商品取引法第三十四条の三第二項第四号イに規定する内閣府令で定める事項は、法第十三条の四において準用する金融商品取引法第四十五条各号（第三号及び第四号を除く。）に掲げる規定は、対象契約（同項第二号に規定する対象契約をいう。次項及び第十四条の十一の十二の二において同じ。）に関して申出者（法第十三条の四において準用する金融商品取引法第三十四条の三第二項に規定する申出者をいう。次項において同じ。）が当該各号に定める者である場合（法第十三条の四において準用する金融商品取引法第四十五条ただし書に規定する場合を除く。）には適用されない旨とする" en "the matters specified by Cabinet Office Order under Article 34-3, paragraph 2, item 4 (a) of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act are that the provisions listed in the items of Article 45 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act (excluding items 3 and 4) do not apply where, in relation to the target contract, the applicant is a person specified in those items (excluding the cases under the proviso to that Article)", defines «銀行法».«第十三条の四_第三十四条の三第二項第四号イの事項を記載した»]
def «第十四条の十一の十一第一項の事項を記載した» (w : «第十四条の十一の十一の同意を行う書面の事実»)
    (r : Ref «第十三条の四_特定投資家として取り扱う申出») : Prop :=
  w.«第十四条の十一の十一_第四十五条各号の規定が対象契約に関して適用されない旨を記載した» r = true

instance (w : «第十四条の十一の十一の同意を行う書面の事実») (r : Ref «第十三条の四_特定投資家として取り扱う申出») :
    Decidable («第十四条の十一の十一第一項の事項を記載した» w r) := by
  unfold «第十四条の十一の十一第一項の事項を記載した»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号: 期限日以前に締結した対象契約に関して法令の規定又は契約の定めに基づいて行う行為については、
期限日後に行うものであつても、申出者を特定投資家として取り扱う旨を記載した。 -/
@[provision "14_11_11/2/1", term "期限日以前に締結した対象契約に関して法令の規定又は契約の定めに基づいて行う行為については、期限日後に行うものであつても、申出者を特定投資家として取り扱う旨" en "that, for acts performed under laws and regulations or contract terms in relation to target contracts concluded on or before the expiry date, the applicant is treated as a professional investor even if the acts are performed after the expiry date (stated in the document)"]
def «第十四条の十一の十一第二項第一号の事項を記載した» (w : «第十四条の十一の十一の同意を行う書面の事実»)
    (r : Ref «第十三条の四_特定投資家として取り扱う申出») : Prop :=
  w.«第十四条の十一の十一_期限日以前に締結した対象契約に基づく行為は期限日後も特定投資家として取り扱う旨を記載した»
    r = true

instance (w : «第十四条の十一の十一の同意を行う書面の事実») (r : Ref «第十三条の四_特定投資家として取り扱う申出») :
    Decidable («第十四条の十一の十一第二項第一号の事項を記載した» w r) := by
  unfold «第十四条の十一の十一第二項第一号の事項を記載した»; infer_instance

/-- 第二項第二号: 申出者は、法第十三条の四において準用する金融商品取引法第三十四条の三第二項の規定による承諾を
行つた銀行のみから対象契約に関して特定投資家として取り扱われることになる旨を記載した。 -/
@[provision "14_11_11/2/2", term "申出者は、法第十三条の四において準用する金融商品取引法第三十四条の三第二項の規定による承諾を行つた銀行のみから対象契約に関して特定投資家として取り扱われることになる旨" en "that the applicant will be treated as a professional investor in relation to target contracts only by the bank that gave consent under Article 34-3, paragraph 2 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act (stated in the document)"]
def «第十四条の十一の十一第二項第二号の事項を記載した» (w : «第十四条の十一の十一の同意を行う書面の事実»)
    (r : Ref «第十三条の四_特定投資家として取り扱う申出») : Prop :=
  w.«第十四条の十一の十一_承諾を行つた銀行のみから特定投資家として取り扱われる旨を記載した» r = true

instance (w : «第十四条の十一の十一の同意を行う書面の事実») (r : Ref «第十三条の四_特定投資家として取り扱う申出») :
    Decidable («第十四条の十一の十一第二項第二号の事項を記載した» w r) := by
  unfold «第十四条の十一の十一第二項第二号の事項を記載した»; infer_instance

/-- 第二項第三号: 申出者は、承諾日以後いつでも、法第十三条の四において準用する金融商品取引法第三十四条の三
第九項の規定による申出ができる旨を記載した。 -/
@[provision "14_11_11/2/3", term "申出者は、承諾日以後いつでも、法第十三条の四において準用する金融商品取引法第三十四条の三第九項の規定による申出ができる旨" en "that the applicant may, at any time on or after the consent date, make a request under Article 34-3, paragraph 9 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act (stated in the document)"]
def «第十四条の十一の十一第二項第三号の事項を記載した» (w : «第十四条の十一の十一の同意を行う書面の事実»)
    (r : Ref «第十三条の四_特定投資家として取り扱う申出») : Prop :=
  w.«第十四条の十一の十一_承諾日以後いつでも第三十四条の三第九項の申出ができる旨を記載した» r = true

instance (w : «第十四条の十一の十一の同意を行う書面の事実») (r : Ref «第十三条の四_特定投資家として取り扱う申出») :
    Decidable («第十四条の十一の十一第二項第三号の事項を記載した» w r) := by
  unfold «第十四条の十一の十一第二項第三号の事項を記載した»; infer_instance

/-- 第二項: 法第十三条の四において準用する金融商品取引法第三十四条の三第二項第七号に規定する内閣府令で定める事項
は、次に掲げる事項とする。書面に第一号から第三号までの事項をすべて記載した。 -/
@[provision "14_11_11/2", term "法第十三条の四において準用する金融商品取引法第三十四条の三第二項第七号に規定する内閣府令で定める事項は、次に掲げる事項とする" en "the matters specified by Cabinet Office Order under Article 34-3, paragraph 2, item 7 of the Financial Instruments and Exchange Act as applied mutatis mutandis under Article 13-4 of the Act are the following", defines «銀行法».«第十三条の四_第三十四条の三第二項第七号の事項を記載した»]
def «第十四条の十一の十一第二項の事項をすべて記載した» (w : «第十四条の十一の十一の同意を行う書面の事実»)
    (r : Ref «第十三条の四_特定投資家として取り扱う申出») : Prop :=
  «第十四条の十一の十一第二項第一号の事項を記載した» w r ∧
  «第十四条の十一の十一第二項第二号の事項を記載した» w r ∧
  «第十四条の十一の十一第二項第三号の事項を記載した» w r

instance (w : «第十四条の十一の十一の同意を行う書面の事実») (r : Ref «第十三条の四_特定投資家として取り扱う申出») :
    Decidable («第十四条の十一の十一第二項の事項をすべて記載した» w r) := by
  unfold «第十四条の十一の十一第二項の事項をすべて記載した»; infer_instance

end «銀行法施行規則»
