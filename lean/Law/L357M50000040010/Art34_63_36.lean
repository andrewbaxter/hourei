import Horei
import Law.L356AC0000000059.Art52_60_17
import Law.L357M50000040010.Art14_11_11

/-! # 銀行法施行規則 第三十四条の六十三の三十六（申出をした特定投資家以外の顧客である法人が同意を行う書面の記載事項）

法第五十二条の六十の十七において準用する金融商品取引法第三十四条の三第二項（電子決済等取扱業者が、特定投資家と
して取り扱うよう申し出た法人の申出を承諾する場合に、あらかじめ、各号に掲げる事項を記載した書面により申出者の
同意を得る義務）のうち、同項第四号イの「内閣府令で定める事項」（第一項）と同項第七号の「内閣府令で定める事項」
（第二項第一号〜第三号）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 本条は、法第十三条の四について同じ事項を定める第十四条の十一の十一（Art14_11_11）と、準用する法の条名及び
  第二項第二号の「銀行」が「電子決済等取扱業者」であることを除いて同じ文言である。同意を行う書面は申出ごとに一つ
  であり、記載したかは申出の事実である。法第五十二条の六十の十七の申出は同条の実体
  `«第五十二条の六十の十七_特定投資家として取り扱う申出»` であつて、第十四条の十一の十一の事実が問う法第十三条の
  四の申出とは別の実体であるから、同条の事実を再利用することはできない。そこで本条の記載の事実を、法第五十二条の
  六十の十七の申出の事実として `«第三十四条の六十三の三十六の同意を行う書面の事実»`
  （`«第五十二条の六十の十七_第三十四条の三の申出の事実»` を拡張する。）に置き、規定は状況と申出を受け取る
  （旧符号化は一の書面の記録を第十四条の十一の十一の書面の記録に読み替えて同条の定義を呼んでいた。）。
  第二項第二号の記載は、承諾を行つた電子決済等取扱業者のみから取り扱われる旨の記載として問う。
* 第一項は法第五十二条の六十の十七の委任事項
  `«銀行法».«第五十二条の六十の十七_第三十四条の三第二項第四号イの事項を記載した»` に、第二項は
  `«銀行法».«第五十二条の六十の十七_第三十四条の三第二項第七号の事項を記載した»` に答える（`defines`）。
  同意を得る義務そのものは法第五十二条の六十の十七で符号化されている。
* 「対象契約」「申出者」「期限日」「承諾日」、金融商品取引法第四十五条各号及び同条ただし書は、書面に記載すべき
  旨の内容を示す語であり、本条はある契約や者がそれに当たるか、同条が適用されるかを判断しない。第一項括弧書の
  「対象契約」「申出者」の定義（「次項…において同じ」）は、金融商品取引法第三十四条の三第二項の定義をそのまま
  引くものである。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第三十四条の六十三の三十六: 電子決済等取扱業者に対し特定投資家として取り扱うよう申し出た法人（申出者）が
同意を行う書面の記載に関する事実（申出ごと）。 -/
@[provision "34_63_36", situation]
structure «第三十四条の六十三の三十六の同意を行う書面の事実»
    extends «第五十二条の六十の十七_第三十四条の三の申出の事実» where
  /-- 第一項: 法第五十二条の六十の十七において準用する金融商品取引法第四十五条各号（第三号及び第四号を除く。）に
  掲げる規定は、対象契約に関して申出者が当該各号に定める者である場合（同条ただし書に規定する場合を除く。）には
  適用されない旨を書面に記載したか。 -/
  «第三十四条の六十三の三十六_第四十五条各号の規定が対象契約に関して適用されない旨を記載した» :
    Ref «第五十二条の六十の十七_特定投資家として取り扱う申出» → Bool
  /-- 第二項第一号: 期限日以前に締結した対象契約に関して法令の規定又は契約の定めに基づいて行う行為については、
  期限日後に行うものであつても、申出者を特定投資家として取り扱う旨を書面に記載したか。 -/
  «第三十四条の六十三の三十六_期限日以前に締結した対象契約に基づく行為は期限日後も特定投資家として取り扱う旨を記載した» :
    Ref «第五十二条の六十の十七_特定投資家として取り扱う申出» → Bool
  /-- 第二項第二号: 申出者は、承諾を行つた電子決済等取扱業者のみから対象契約に関して特定投資家として取り扱われる
  ことになる旨を書面に記載したか。 -/
  «第三十四条の六十三の三十六_承諾を行つた電子決済等取扱業者のみから特定投資家として取り扱われる旨を記載した» :
    Ref «第五十二条の六十の十七_特定投資家として取り扱う申出» → Bool
  /-- 第二項第三号: 申出者は、承諾日以後いつでも、法第五十二条の六十の十七において準用する金融商品取引法第三十四条
  の三第九項の規定による申出ができる旨を書面に記載したか。 -/
  «第三十四条の六十三の三十六_承諾日以後いつでも第三十四条の三第九項の申出ができる旨を記載した» :
    Ref «第五十二条の六十の十七_特定投資家として取り扱う申出» → Bool
attribute [provision "34_63_36/1", term "準用金融商品取引法第四十五条各号（第三号及び第四号を除く。）に掲げる規定は、対象契約（同項第二号に規定する対象契約をいう。次項及び第三十四条の六十三の三十八において同じ。）に関して申出者（準用金融商品取引法第三十四条の三第二項に規定する申出者をいう。次項において同じ。）が当該各号に定める者である場合（準用金融商品取引法第四十五条ただし書に規定する場合を除く。）には適用されない旨" en "that the provisions listed in the items of Article 45 of the applied Financial Instruments and Exchange Act (excluding items 3 and 4) do not apply where, in relation to the target contract, the applicant is a person specified in those items (excluding the cases under the proviso to that Article)"] «銀行法施行規則».«第三十四条の六十三の三十六の同意を行う書面の事実».«第三十四条の六十三の三十六_第四十五条各号の規定が対象契約に関して適用されない旨を記載した»
attribute [provision "34_63_36/2/1", term "期限日以前に締結した対象契約に関して法令の規定又は契約の定めに基づいて行う行為については、期限日後に行うものであつても、申出者を特定投資家として取り扱う旨" en "that, for acts performed under laws and regulations or contract terms in relation to target contracts concluded on or before the expiry date, the applicant is treated as a professional investor even if the acts are performed after the expiry date"] «銀行法施行規則».«第三十四条の六十三の三十六の同意を行う書面の事実».«第三十四条の六十三の三十六_期限日以前に締結した対象契約に基づく行為は期限日後も特定投資家として取り扱う旨を記載した»
attribute [provision "34_63_36/2/2", term "申出者は、準用金融商品取引法第三十四条の三第二項の規定による承諾を行つた電子決済等取扱業者のみから対象契約に関して特定投資家として取り扱われることになる旨" en "that the applicant will be treated as a professional investor in relation to target contracts only by the electronic payment handling service provider that gave consent under Article 34-3, paragraph 2 of the applied Financial Instruments and Exchange Act"] «銀行法施行規則».«第三十四条の六十三の三十六の同意を行う書面の事実».«第三十四条の六十三の三十六_承諾を行つた電子決済等取扱業者のみから特定投資家として取り扱われる旨を記載した»
attribute [provision "34_63_36/2/3", term "申出者は、承諾日以後いつでも、準用金融商品取引法第三十四条の三第九項の規定による申出ができる旨" en "that the applicant may, at any time on or after the consent date, make a request under Article 34-3, paragraph 9 of the applied Financial Instruments and Exchange Act"] «銀行法施行規則».«第三十四条の六十三の三十六の同意を行う書面の事実».«第三十四条の六十三の三十六_承諾日以後いつでも第三十四条の三第九項の申出ができる旨を記載した»

/-! ## 第一項 -/

/-- 第一項: 法第五十二条の六十の十七において準用する金融商品取引法第三十四条の三第二項第四号イに規定する内閣府令で
定める事項は、法第五十二条の六十の十七において準用する金融商品取引法第四十五条各号（第三号及び第四号を除く。）に
掲げる規定は、対象契約に関して申出者が当該各号に定める者である場合（同条ただし書に規定する場合を除く。）には
適用されない旨とする。申出 r の書面にその旨を記載した（第十四条の十一の十一第一項と同じ。）。 -/
@[provision "34_63_36/1",
  term "準用金融商品取引法第三十四条の三第二項第四号イに規定する内閣府令で定める事項は、準用金融商品取引法第四十五条各号（第三号及び第四号を除く。）に掲げる規定は、対象契約（同項第二号に規定する対象契約をいう。次項及び第三十四条の六十三の三十八において同じ。）に関して申出者（準用金融商品取引法第三十四条の三第二項に規定する申出者をいう。次項において同じ。）が当該各号に定める者である場合（準用金融商品取引法第四十五条ただし書に規定する場合を除く。）には適用されない旨とする" en "the matters specified by Cabinet Office Order under Article 34-3, paragraph 2, item 4 (a) of the applied Financial Instruments and Exchange Act are that the provisions listed in the items of Article 45 of the applied Financial Instruments and Exchange Act (excluding items 3 and 4) do not apply where, in relation to the target contract, the applicant is a person specified in those items (excluding the cases under the proviso to that Article)", defines «銀行法».«第五十二条の六十の十七_第三十四条の三第二項第四号イの事項を記載した»]
def «第三十四条の六十三の三十六第一項の事項を記載した» (w : «第三十四条の六十三の三十六の同意を行う書面の事実»)
    (r : Ref «第五十二条の六十の十七_特定投資家として取り扱う申出») : Prop :=
  w.«第三十四条の六十三の三十六_第四十五条各号の規定が対象契約に関して適用されない旨を記載した» r = true

instance (w : «第三十四条の六十三の三十六の同意を行う書面の事実») (r : Ref «第五十二条の六十の十七_特定投資家として取り扱う申出») :
    Decidable («第三十四条の六十三の三十六第一項の事項を記載した» w r) := by
  unfold «第三十四条の六十三の三十六第一項の事項を記載した»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号: 期限日以前に締結した対象契約に関して法令の規定又は契約の定めに基づいて行う行為については、
期限日後に行うものであつても、申出者を特定投資家として取り扱う旨を記載した（第十四条の十一の十一第二項第一号と
同じ。）。 -/
@[provision "34_63_36/2/1", term "期限日以前に締結した対象契約に関して法令の規定又は契約の定めに基づいて行う行為については、期限日後に行うものであつても、申出者を特定投資家として取り扱う旨" en "that, for acts performed under laws and regulations or contract terms in relation to target contracts concluded on or before the expiry date, the applicant is treated as a professional investor even if the acts are performed after the expiry date (stated in the document)"]
def «第三十四条の六十三の三十六第二項第一号の事項を記載した» (w : «第三十四条の六十三の三十六の同意を行う書面の事実»)
    (r : Ref «第五十二条の六十の十七_特定投資家として取り扱う申出») : Prop :=
  w.«第三十四条の六十三の三十六_期限日以前に締結した対象契約に基づく行為は期限日後も特定投資家として取り扱う旨を記載した»
    r = true

instance (w : «第三十四条の六十三の三十六の同意を行う書面の事実») (r : Ref «第五十二条の六十の十七_特定投資家として取り扱う申出») :
    Decidable («第三十四条の六十三の三十六第二項第一号の事項を記載した» w r) := by
  unfold «第三十四条の六十三の三十六第二項第一号の事項を記載した»; infer_instance

/-- 第二項第二号: 申出者は、法第五十二条の六十の十七において準用する金融商品取引法第三十四条の三第二項の規定に
よる承諾を行つた電子決済等取扱業者のみから対象契約に関して特定投資家として取り扱われることになる旨を記載した
（第十四条の十一の十一第二項第二号の「銀行」を「電子決済等取扱業者」とした記載）。 -/
@[provision "34_63_36/2/2", term "申出者は、準用金融商品取引法第三十四条の三第二項の規定による承諾を行つた電子決済等取扱業者のみから対象契約に関して特定投資家として取り扱われることになる旨" en "that the applicant will be treated as a professional investor in relation to target contracts only by the electronic payment handling service provider that gave consent under Article 34-3, paragraph 2 of the applied Financial Instruments and Exchange Act (stated in the document)"]
def «第三十四条の六十三の三十六第二項第二号の事項を記載した» (w : «第三十四条の六十三の三十六の同意を行う書面の事実»)
    (r : Ref «第五十二条の六十の十七_特定投資家として取り扱う申出») : Prop :=
  w.«第三十四条の六十三の三十六_承諾を行つた電子決済等取扱業者のみから特定投資家として取り扱われる旨を記載した» r = true

instance (w : «第三十四条の六十三の三十六の同意を行う書面の事実») (r : Ref «第五十二条の六十の十七_特定投資家として取り扱う申出») :
    Decidable («第三十四条の六十三の三十六第二項第二号の事項を記載した» w r) := by
  unfold «第三十四条の六十三の三十六第二項第二号の事項を記載した»; infer_instance

/-- 第二項第三号: 申出者は、承諾日以後いつでも、法第五十二条の六十の十七において準用する金融商品取引法第三十四条
の三第九項の規定による申出ができる旨を記載した（第十四条の十一の十一第二項第三号と同じ。）。 -/
@[provision "34_63_36/2/3", term "申出者は、承諾日以後いつでも、準用金融商品取引法第三十四条の三第九項の規定による申出ができる旨" en "that the applicant may, at any time on or after the consent date, make a request under Article 34-3, paragraph 9 of the applied Financial Instruments and Exchange Act (stated in the document)"]
def «第三十四条の六十三の三十六第二項第三号の事項を記載した» (w : «第三十四条の六十三の三十六の同意を行う書面の事実»)
    (r : Ref «第五十二条の六十の十七_特定投資家として取り扱う申出») : Prop :=
  w.«第三十四条の六十三の三十六_承諾日以後いつでも第三十四条の三第九項の申出ができる旨を記載した» r = true

instance (w : «第三十四条の六十三の三十六の同意を行う書面の事実») (r : Ref «第五十二条の六十の十七_特定投資家として取り扱う申出») :
    Decidable («第三十四条の六十三の三十六第二項第三号の事項を記載した» w r) := by
  unfold «第三十四条の六十三の三十六第二項第三号の事項を記載した»; infer_instance

/-- 第二項: 法第五十二条の六十の十七において準用する金融商品取引法第三十四条の三第二項第七号に規定する内閣府令で
定める事項は、次に掲げる事項とする。書面に第一号から第三号までの事項をすべて記載した。 -/
@[provision "34_63_36/2",
  term "準用金融商品取引法第三十四条の三第二項第七号に規定する内閣府令で定める事項は、次に掲げる事項とする" en "the matters specified by Cabinet Office Order under Article 34-3, paragraph 2, item 7 of the applied Financial Instruments and Exchange Act are the following", defines «銀行法».«第五十二条の六十の十七_第三十四条の三第二項第七号の事項を記載した»]
def «第三十四条の六十三の三十六第二項の事項をすべて記載した» (w : «第三十四条の六十三の三十六の同意を行う書面の事実»)
    (r : Ref «第五十二条の六十の十七_特定投資家として取り扱う申出») : Prop :=
  «第三十四条の六十三の三十六第二項第一号の事項を記載した» w r ∧
  «第三十四条の六十三の三十六第二項第二号の事項を記載した» w r ∧
  «第三十四条の六十三の三十六第二項第三号の事項を記載した» w r

instance (w : «第三十四条の六十三の三十六の同意を行う書面の事実») (r : Ref «第五十二条の六十の十七_特定投資家として取り扱う申出») :
    Decidable («第三十四条の六十三の三十六第二項の事項をすべて記載した» w r) := by
  unfold «第三十四条の六十三の三十六第二項の事項をすべて記載した»; infer_instance

end «銀行法施行規則»
