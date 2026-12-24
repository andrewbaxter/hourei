import Horei
import Law.L129AC0000000089.Art141
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_62

/-! # 銀行法施行規則 第三十四条の六十六（銀行業関係業者に対する意見聴取等）

法第五十二条の六十二第二項（指定の申請をしようとする者による銀行業関係業者への業務規程の説明と
意見聴取、結果を記載した書類の作成）について、説明会の開催の方法（第一項）、結果を記載した
書類の記載事項（第二項）と意見書の添付（第三項）、電磁的方法による交付・提出（第四項）を定める。

読み方（関係による符号化。`Horei.Relation`）:

* 申請をしようとする者と銀行業関係業者は人（`Ref «民法».«人»`）、申請は法第五十二条の六十二の実体
  （`«第五十二条の六十二第一項の指定の申請»`）である。申請をした者であるかは同条の `«指定申請者»`、説明会と
  意見聴取の義務が生じるかは同条第二項の `«意見聴取義務»` で判断する（申請の日に先立つて行う。）。銀行業関係業者
  であるかは法第二条の `«銀行業関係業者»` で判断し、全ての銀行業関係業者は状況の人（`«この状況の人»`）から
  探す（参照符号化は `«関係者»` の主体の番号で手続の記録と照合していた。第三十四条の六十五の二の「全ての銀行業関係業者」
  の定義は同条が本条を import するので呼べない。）。
* 説明会、業務規程等の交付又は送付、意見書はそれぞれ実体（`«第三十四条の六十六の説明会»`、
  `«第三十四条の六十六の業務規程等の交付»`、`«第三十四条の六十六の意見書»`）である。申請について開催した説明会、
  申請について銀行業関係業者にした交付又は送付、銀行業関係業者から提出を受けた意見書をすべて挙げ、開催日・
  参集の便、交付日・方法・記載事項、提出の方法・電磁的記録であるかはそれぞれの実体の事実とする。意見書を提出
  すべき一定の期間と結果を記載した書類の記載・添付は申請の事実とする（参照符号化は申請者の記録を含む
  `«説明会による意見聴取»` の記録であつた。）。
* 第一項第二号の業務規程等の交付又は送付の義務は、銀行業関係業者ごとに、申請をした者がその銀行業関係業者に
  対して負う（参照符号化は期限のみを返していた。）。第一項・第二項・第三項の義務は申請をした者が負い、特定の者に
  対して負うものではない（法第五十二条の六十二第二項の義務と同じ。）。
* 異議の内容（述べたか、合理的な理由、第五十二条の六十七の事項のみに係るか）は法第五十二条の六十二の申請と
  銀行業関係業者との事実なので、ここでは問わない。第二項第五号の「提出を受けた意見書に…第八号に規定する異議に
  該当しない異議の記載がある場合」は、意見書を提出した銀行業関係業者が述べた異議のうち同号の `«算入される異議»`
  に当たらないものがある場合とする（参照符号化は意見書の提出を問わなかつた。本文は「提出を受けた意見書に」と
  いうので、意見書の提出を要件に加えた。）。
* 「開催日の二週間前までに」は、交付の日と開催日との間に中二週間を置くものと解し、開催日の
  十五日前の日までとする。
* 「参集の便を考慮して」は判断に委ねられる語であり、入力とする。
-/



open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 開催する一の説明会。 -/
@[provision "34_66/1", term "説明会" en "briefing session" context "説明会を開催して", entity]
structure «第三十四条の六十六の説明会» where
  deriving Repr, DecidableEq

/-- 第一項第二号: 一の銀行業関係業者に対する業務規程等の一の交付又は送付。 -/
@[provision "34_66/1/2", term "交付し、又は送付" en "delivery or sending", entity]
structure «第三十四条の六十六の業務規程等の交付» where
  deriving Repr, DecidableEq

/-- 第三項: 銀行業関係業者から提出を受けた一の意見書。 -/
@[provision "34_66/3", term "意見書" en "written opinion", entity]
structure «第三十四条の六十六の意見書» where
  deriving Repr, DecidableEq

/-- 第四項: 業務規程等の交付若しくは送付又は意見書の提出の方法（業務規程等は交付・送付・電磁的方法、意見書は
提出・電磁的方法による。電磁的方法は両者に共通の一の文言なので一の構成子とする。）。 -/
@[provision "34_66/4", term "業務規程等の交付若しくは送付又は意見書の提出" en "delivery or sending of the operational rules etc. or submission of a written opinion (method)"]
inductive «第三十四条の六十六第四項の方法» where
  /-- 書面の交付。 -/
  | «交付»
  /-- 書面の送付。 -/
  | «送付»
  /-- 書面による意見書の提出。 -/
  | «提出»
  /-- 電磁的方法。 -/
  | «電磁的方法»
  deriving Repr, DecidableEq
attribute [provision "34_66/4", term "交付" en "delivery"] «銀行法施行規則».«第三十四条の六十六第四項の方法».«交付»
attribute [provision "34_66/4", term "送付" en "sending"] «銀行法施行規則».«第三十四条の六十六第四項の方法».«送付»
attribute [provision "34_66/4", term "提出" en "submission"] «銀行法施行規則».«第三十四条の六十六第四項の方法».«提出»
attribute [provision "34_66/4", term "電磁的方法" en "electronic or magnetic means"] «銀行法施行規則».«第三十四条の六十六第四項の方法».«電磁的方法»

/-- 法第五十二条の六十二第一項の申請をしようとする者が同条第二項により行う、説明会による意見聴取に関する事実。 -/
@[provision "34_66", situation]
structure «第三十四条の六十六の事実» extends «第五十二条の六十二の事実» where
  /-- 第一項: その申請について開催した説明会（すべてを挙げる。）。 -/
  «第三十四条の六十六_開催した説明会» :
    Ref «第五十二条の六十二第一項の指定の申請» → List (Ref «第三十四条の六十六の説明会»)
  /-- 第一項第二号: 説明会の開催日。 -/
  «第三十四条の六十六_説明会の開催日» : Ref «第三十四条の六十六の説明会» → Date
  /-- 第一項第一号: 説明会を開催する日時及び場所が全ての銀行業関係業者の参集の便を考慮して定められたか
  （判断に委ねられる。）。 -/
  «第三十四条の六十六_日時及び場所が参集の便を考慮して定められた» : Ref «第三十四条の六十六の説明会» → Bool
  /-- 第一項第二号: その申請について、申請をしようとする者がその銀行業関係業者にした業務規程等の交付又は送付
  （すべてを挙げる。していなければ空。）。 -/
  «第三十四条の六十六_業務規程等の交付» :
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») → («銀行業関係業者» : Ref «民法».«人») →
      List (Ref «第三十四条の六十六の業務規程等の交付»)
  /-- 第一項第二号: 交付し、又は送付した日。 -/
  «第三十四条の六十六_交付日» : Ref «第三十四条の六十六の業務規程等の交付» → Date
  /-- 第一項第二号・第四項: 交付又は送付の方法。 -/
  «第三十四条の六十六_交付の方法» : Ref «第三十四条の六十六の業務規程等の交付» → «第三十四条の六十六第四項の方法»
  /-- 第一項第二号イ: 申請をしようとする者の商号又は名称、主たる営業所又は事務所の所在地及び電話番号その他の
  連絡先の記載があるか。 -/
  «第三十四条の六十六_商号名称所在地及び連絡先の記載がある» : Ref «第三十四条の六十六の業務規程等の交付» → Bool
  /-- 第一項第二号ロ: 説明会の開催年月日時及び場所の記載があるか。 -/
  «第三十四条の六十六_説明会の開催年月日時及び場所の記載がある» : Ref «第三十四条の六十六の業務規程等の交付» → Bool
  /-- 第一項第二号ハ: 銀行業関係業者は最後の説明会の開催日から一定の期間内に意見書を提出しなければならない旨の
  記載があるか。 -/
  «第三十四条の六十六_一定の期間内に意見書を提出すべき旨の記載がある» :
    Ref «第三十四条の六十六の業務規程等の交付» → Bool
  /-- 第一項第二号: 業務規程を含むか。 -/
  «第三十四条の六十六_業務規程を含む» : Ref «第三十四条の六十六の業務規程等の交付» → Bool
  /-- 第四項: 業務規程等が電磁的記録で作成されているか。 -/
  «第三十四条の六十六_業務規程等が電磁的記録で作成されている» : Ref «第三十四条の六十六の業務規程等の交付» → Bool
  /-- 第一項第二号ハ・第三項: その申請について、その銀行業関係業者から提出を受けた意見書（すべてを挙げる。提出が
  なければ空。）。 -/
  «第三十四条の六十六_提出を受けた意見書» :
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») → («銀行業関係業者» : Ref «民法».«人») →
      List (Ref «第三十四条の六十六の意見書»)
  /-- 第四項: 意見書の提出の方法。 -/
  «第三十四条の六十六_意見書の提出の方法» : Ref «第三十四条の六十六の意見書» → «第三十四条の六十六第四項の方法»
  /-- 第四項: 意見書が電磁的記録で作成されているか。 -/
  «第三十四条の六十六_意見書が電磁的記録で作成されている» : Ref «第三十四条の六十六の意見書» → Bool
  /-- 第一項第二号ハ・第三号: 意見書を提出すべき一定の期間（最後の説明会の開催日から）。 -/
  «第三十四条の六十六_意見書の提出期間» : Ref «第五十二条の六十二第一項の指定の申請» → Period
  /-- 第二項第一号: 結果を記載した書類に全ての説明会の開催年月日時及び場所の記載があるか。 -/
  «第三十四条の六十六_全ての説明会の開催年月日時及び場所» : Ref «第五十二条の六十二第一項の指定の申請» → Bool
  /-- 第二項第二号: 全ての銀行業関係業者の説明会への出席の有無の記載があるか。 -/
  «第三十四条の六十六_全ての銀行業関係業者の説明会への出席の有無» :
    Ref «第五十二条の六十二第一項の指定の申請» → Bool
  /-- 第二項第三号: 全ての銀行業関係業者の意見書の提出の有無の記載があるか。 -/
  «第三十四条の六十六_全ての銀行業関係業者の意見書の提出の有無» :
    Ref «第五十二条の六十二第一項の指定の申請» → Bool
  /-- 第二項第四号: 提出を受けた意見書における異議の記載の有無の記載があるか。 -/
  «第三十四条の六十六_意見書における異議の記載の有無» : Ref «第五十二条の六十二第一項の指定の申請» → Bool
  /-- 第二項第五号: 第八号に規定する異議に該当しない異議の記載がある旨及び該当しないと判断した理由の記載が
  あるか。 -/
  «第三十四条の六十六_第八号の異議に該当しない旨及びその理由» : Ref «第五十二条の六十二第一項の指定の申請» → Bool
  /-- 第三項: 銀行業関係業者から提出を受けた全ての意見書を添付したか。 -/
  «第三十四条の六十六_全ての意見書を添付した» : Ref «第五十二条の六十二第一項の指定の申請» → Bool
attribute [provision "34_66/1/2", term "説明会の開催日" en "date of the briefing session" context "説明会の開催日（二以上の説明会を開催する場合には、その最初"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_説明会の開催日»
attribute [provision "34_66/1", term "説明会を開催し" en "briefing sessions held"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_開催した説明会»
attribute [provision "34_66/1/1", term "全ての銀行業関係業者の参集の便を考慮して定め" en "fixed taking into account the convenience of all bank-related business operators in attending"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_日時及び場所が参集の便を考慮して定められた»
attribute [provision "34_66/1/2", term "銀行業関係業者に対し" en "deliveries or sendings made to the bank-related business operator"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_業務規程等の交付»
attribute [provision "34_66/1/2", term "交付し、又は送付" en "date of delivery or sending"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_交付日»
attribute [provision "34_66/4", term "業務規程等の交付若しくは送付" en "method of delivery or sending of the operational rules etc."] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_交付の方法»
attribute [provision "34_66/1/2/1", term "当該申請をしようとする者の商号又は名称、主たる営業所又は事務所の所在地及び電話番号その他の連絡先" en "the trade name or name of the applicant, the location of its principal business office or other office, and its telephone number and other contact details"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_商号名称所在地及び連絡先の記載がある»
attribute [provision "34_66/1/2/2", term "説明会の開催年月日時及び場所" en "the date, time and place of the briefing session"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_説明会の開催年月日時及び場所の記載がある»
attribute [provision "34_66/1/2/3", term "銀行業関係業者は当該申請をしようとする者に対し説明会の開催日（二以上の説明会を開催する場合には、その最後の説明会の開催日）から一定の期間内に意見書を提出しなければならない旨" en "that bank-related business operators must submit written opinions to the applicant within a certain period from the date of the (last) briefing session"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_一定の期間内に意見書を提出すべき旨の記載がある»
attribute [provision "34_66/1/2", term "業務規程" en "operational rules" context "書面及び業務規程"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_業務規程を含む»
attribute [provision "34_66/4", term "当該業務規程等" "が電磁的記録で作成されている" en "the operational rules etc. are prepared as an electronic or magnetic record"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_業務規程等が電磁的記録で作成されている»
attribute [provision "34_66/3", term "銀行業関係業者から提出を受けた全ての意見書" en "all written opinions submitted by the bank-related business operator"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_提出を受けた意見書»
attribute [provision "34_66/4", term "意見書の提出" en "submission of the written opinion (method)"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_意見書の提出の方法»
attribute [provision "34_66/4", term "意見書が電磁的記録で作成されている" en "the written opinion is prepared as an electronic or magnetic record"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_意見書が電磁的記録で作成されている»
attribute [provision "34_66/1/3", term "一定の期間" en "the certain period"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_意見書の提出期間»
attribute [provision "34_66/2/1", term "全ての説明会の開催年月日時及び場所" en "the dates, times and places of all briefing sessions"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_全ての説明会の開催年月日時及び場所»
attribute [provision "34_66/2/2", term "全ての銀行業関係業者の説明会への出席の有無" en "whether each bank-related business operator attended the briefing sessions"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_全ての銀行業関係業者の説明会への出席の有無»
attribute [provision "34_66/2/3", term "全ての銀行業関係業者の意見書の提出の有無" en "whether each bank-related business operator submitted a written opinion"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_全ての銀行業関係業者の意見書の提出の有無»
attribute [provision "34_66/2/4", term "提出を受けた意見書における異議の記載の有無" en "whether the submitted written opinions contain objections"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_意見書における異議の記載の有無»
attribute [provision "34_66/2/5", term "その旨及び同号に規定する異議に該当しないと判断した理由" en "that fact and the reasons for judging that it does not fall under the objection prescribed in that item"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_第八号の異議に該当しない旨及びその理由»
attribute [provision "34_66/3", term "銀行業関係業者から提出を受けた全ての意見書を添付" en "attached all written opinions submitted by bank-related business operators"] «銀行法施行規則».«第三十四条の六十六の事実».«第三十四条の六十六_全ての意見書を添付した»

/-! ## 第一項 説明会 -/

/-- 第一項第一号: 説明会を開催する日時及び場所は、全ての銀行業関係業者の参集の便を考慮して定めること。 -/
@[provision "34_66/1/1", term "説明会を開催する日時及び場所は、全ての銀行業関係業者の参集の便を考慮して定めること" en "the date, time and place of the briefing sessions shall be fixed taking into account the convenience of all bank-related business operators in attending" status "open"]
def «第一号_参集の便を考慮して定めた» (w : «第三十四条の六十六の事実») («説明会» : Ref «第三十四条の六十六の説明会») :
    Prop :=
  w.«第三十四条の六十六_日時及び場所が参集の便を考慮して定められた» «説明会» = true

instance (w : «第三十四条の六十六の事実») (m : Ref «第三十四条の六十六の説明会») :
    Decidable («第一号_参集の便を考慮して定めた» w m) := by
  unfold «第一号_参集の便を考慮して定めた»; infer_instance

/-- 第一項第二号: 説明会の開催日（二以上の説明会を開催する場合には、その最初の説明会の開催日）。説明会がなければ
none。 -/
@[provision "34_66/1/2", term "説明会の開催日（二以上の説明会を開催する場合には、その最初の説明会の開催日）" en "the date of the briefing session (where two or more are held, the date of the first one)"]
def «最初の説明会の開催日» (w : «第三十四条の六十六の事実») («申請» : Ref «第五十二条の六十二第一項の指定の申請») :
    Option Date :=
  (((w.«第三十四条の六十六_開催した説明会» «申請»).map fun m =>
    (w.«第三十四条の六十六_説明会の開催日» m).ordinal).min?).map Date.ofOrdinal

/-- 第一項第二号ハ: 説明会の開催日（二以上の説明会を開催する場合には、その最後の説明会の開催日）。説明会がなければ
none。 -/
@[provision "34_66/1/2/3", term "説明会の開催日（二以上の説明会を開催する場合には、その最後の説明会の開催日）" en "the date of the briefing session (where two or more are held, the date of the last one)"]
def «最後の説明会の開催日» (w : «第三十四条の六十六の事実») («申請» : Ref «第五十二条の六十二第一項の指定の申請») :
    Option Date :=
  (((w.«第三十四条の六十六_開催した説明会» «申請»).map fun m =>
    (w.«第三十四条の六十六_説明会の開催日» m).ordinal).max?).map Date.ofOrdinal

/-! ## 第一項第二号 業務規程等 -/

/-- 第一項第二号イ: 申請をしようとする者の商号又は名称、主たる営業所又は事務所の所在地及び電話番号その他の
連絡先。 -/
@[provision "34_66/1/2/1", term "当該申請をしようとする者の商号又は名称、主たる営業所又は事務所の所在地及び電話番号その他の連絡先" en "the trade name or name of the applicant, the location of its principal business office or other office, and its telephone number and other contact details"]
def «イ_商号名称所在地及び連絡先» (w : «第三十四条の六十六の事実»)
    («交付» : Ref «第三十四条の六十六の業務規程等の交付») : Prop :=
  w.«第三十四条の六十六_商号名称所在地及び連絡先の記載がある» «交付» = true

instance (w : «第三十四条の六十六の事実») (t : Ref «第三十四条の六十六の業務規程等の交付») :
    Decidable («イ_商号名称所在地及び連絡先» w t) := by
  unfold «イ_商号名称所在地及び連絡先»; infer_instance

/-- 第一項第二号ロ: 説明会の開催年月日時及び場所。 -/
@[provision "34_66/1/2/2", term "説明会の開催年月日時及び場所" en "the date, time and place of the briefing session"]
def «ロ_説明会の開催年月日時及び場所» (w : «第三十四条の六十六の事実»)
    («交付» : Ref «第三十四条の六十六の業務規程等の交付») : Prop :=
  w.«第三十四条の六十六_説明会の開催年月日時及び場所の記載がある» «交付» = true

instance (w : «第三十四条の六十六の事実») (t : Ref «第三十四条の六十六の業務規程等の交付») :
    Decidable («ロ_説明会の開催年月日時及び場所» w t) := by
  unfold «ロ_説明会の開催年月日時及び場所»; infer_instance

/-- 第一項第二号ハ: 銀行業関係業者は申請をしようとする者に対し最後の説明会の開催日から一定の期間内に
意見書を提出しなければならない旨。 -/
@[provision "34_66/1/2/3", term "銀行業関係業者は当該申請をしようとする者に対し説明会の開催日（二以上の説明会を開催する場合には、その最後の説明会の開催日）から一定の期間内に意見書を提出しなければならない旨" en "that bank-related business operators must submit written opinions to the applicant within a certain period from the date of the briefing session (where two or more are held, the last one)"]
def «ハ_意見書を提出すべき旨» (w : «第三十四条の六十六の事実»)
    («交付» : Ref «第三十四条の六十六の業務規程等の交付») : Prop :=
  w.«第三十四条の六十六_一定の期間内に意見書を提出すべき旨の記載がある» «交付» = true

instance (w : «第三十四条の六十六の事実») (t : Ref «第三十四条の六十六の業務規程等の交付») :
    Decidable («ハ_意見書を提出すべき旨» w t) := by
  unfold «ハ_意見書を提出すべき旨»; infer_instance

/-- 第一項第二号: イからハまでに掲げる事項を記載した書面及び業務規程（「業務規程等」）である。 -/
@[provision "34_66/1/2", term "次に掲げる事項を記載した書面及び業務規程（第四項、次条及び第三十四条の六十八第二項において「業務規程等」という" en "a document stating the following matters and the operational rules (referred to as \"operational rules etc.\")"]
def «業務規程等» (w : «第三十四条の六十六の事実») («交付» : Ref «第三十四条の六十六の業務規程等の交付») : Prop :=
  «イ_商号名称所在地及び連絡先» w «交付» ∧ «ロ_説明会の開催年月日時及び場所» w «交付» ∧
  «ハ_意見書を提出すべき旨» w «交付» ∧ w.«第三十四条の六十六_業務規程を含む» «交付» = true

instance (w : «第三十四条の六十六の事実») (t : Ref «第三十四条の六十六の業務規程等の交付») :
    Decidable («業務規程等» w t) := by
  unfold «業務規程等»; infer_instance

/-- 第四項: 業務規程等の交付若しくは送付は、業務規程等が電磁的記録で作成されている場合には、
電磁的方法をもつて行うことができる。電磁的方法による交付は、電磁的記録で作成されている場合に
限り認められる。 -/
@[provision "34_66/4", term "業務規程等の交付若しくは送付" "については、当該業務規程等" "が電磁的記録で作成されている" "場合には、電磁的方法をもつて行うことができる" en "the delivery or sending of the operational rules etc. may be made by electronic or magnetic means where they are prepared as an electronic or magnetic record"]
def «認められる方法による業務規程等の交付» (w : «第三十四条の六十六の事実»)
    («交付» : Ref «第三十四条の六十六の業務規程等の交付») : Prop :=
  w.«第三十四条の六十六_交付の方法» «交付» = .«電磁的方法» →
    w.«第三十四条の六十六_業務規程等が電磁的記録で作成されている» «交付» = true

instance (w : «第三十四条の六十六の事実») (t : Ref «第三十四条の六十六の業務規程等の交付») :
    Decidable («認められる方法による業務規程等の交付» w t) := by
  unfold «認められる方法による業務規程等の交付»; infer_instance

/-- 第四項: 意見書の提出は、意見書が電磁的記録で作成されている場合には、電磁的方法をもつて
行うことができる。 -/
@[provision "34_66/4", term "意見書の提出" "意見書が電磁的記録で作成されている場合には、電磁的方法をもつて行うことができる" en "the submission of a written opinion may be made by electronic or magnetic means where it is prepared as an electronic or magnetic record"]
def «認められる方法による意見書の提出» (w : «第三十四条の六十六の事実»)
    («意見書» : Ref «第三十四条の六十六の意見書») : Prop :=
  w.«第三十四条の六十六_意見書の提出の方法» «意見書» = .«電磁的方法» →
    w.«第三十四条の六十六_意見書が電磁的記録で作成されている» «意見書» = true

instance (w : «第三十四条の六十六の事実») (o : Ref «第三十四条の六十六の意見書») :
    Decidable («認められる方法による意見書の提出» w o) := by
  unfold «認められる方法による意見書の提出»; infer_instance

/-! ## 第一項 義務 -/

/-- 第一項: 法第五十二条の六十二第一項の申請をしようとする者は、同条第二項の規定により銀行業関係
業者に対し業務規程の内容を説明し意見を聴取する場合には、説明会を開催してしなければならない。
同項の義務と同じく、申請をした者が申請の日に先立つて行い、特定の者に対して負うものではない。 -/
@[provision "34_66/1", term "法第五十二条の六十二第一項の申請をしようとする者は、同条第二項の規定により、銀行業関係業者に対し、業務規程の内容を説明し、これについて異議がないかどうかの意見（異議がある場合には、その理由を含む。）を聴取する場合には、次に定めるところにより、説明会を開催してしなければならない" en "a person intending to file the application under Article 52-62(1) of the Act who, under paragraph 2 of that Article, explains the operational rules to bank-related business operators and hears their opinions must do so by holding briefing sessions as follows"]
def «説明会開催義務» (w : «第三十四条の六十六の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  «意見聴取義務» w.«to第五十二条の六十二の事実» «申請者» «申請»

/-- 第一項第二号: 業務規程等を交付し、又は送付すべき最終日。最初の説明会の開催日の二週間前
（中二週間を置くので、開催日の十五日前の日）。 -/
@[provision "34_66/1/2", term "説明会の開催日（二以上の説明会を開催する場合には、その最初の説明会の開催日）の二週間前まで" en "by two weeks before the date of the (first) briefing session"]
def «業務規程等の交付期限» (w : «第三十四条の六十六の事実») («申請» : Ref «第五十二条の六十二第一項の指定の申請») :
    Option Date :=
  («最初の説明会の開催日» w «申請»).map fun d => d.subDays 15

/-- 第一項第二号: 申請をしようとする者は、全ての銀行業関係業者に対し、最初の説明会の開催日の二週間前までに、
業務規程等を交付し、又は送付すること。銀行業関係業者ごとに、申請をした者がその銀行業関係業者に対して負う
（説明会がなく期限が定まらなければ生じない。）。 -/
@[provision "34_66/1/2", term "当該申請をしようとする者は、全ての銀行業関係業者に対し、説明会の開催日（二以上の説明会を開催する場合には、その最初の説明会の開催日）の二週間前までに、次に掲げる事項を記載した書面及び業務規程（第四項、次条及び第三十四条の六十八第二項において「業務規程等」という。）を交付し、又は送付すること" en "the applicant shall deliver or send the operational rules etc. to all bank-related business operators by two weeks before the date of the (first) briefing session"]
def «業務規程等の交付義務» (w : «第三十四条の六十六の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») («銀行業関係業者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if («意見聴取義務» w.«to第五十二条の六十二の事実» «申請者» «申請»).isSome ∧
      «銀行法».«銀行業関係業者» w.«to電子決済等取扱業の事実» «銀行業関係業者» then
    («業務規程等の交付期限» w «申請»).map fun d =>
      { obligor := .person «申請者», owedTo := .person «銀行業関係業者», deadline := .onOrBefore d }
  else none

/-- 第一項第二号: 銀行業関係業者に対し、期限までに、認められる方法で業務規程等を交付し、又は送付した。 -/
@[provision "34_66/1/2", term "説明会の開催日（二以上の説明会を開催する場合には、その最初の説明会の開催日）の二週間前までに、次に掲げる事項を記載した書面及び業務規程（第四項、次条及び第三十四条の六十八第二項において「業務規程等」という。）を交付し、又は送付" en "delivered or sent the operational rules etc. by two weeks before the date of the (first) briefing session"]
def «業務規程等を交付した» (w : «第三十四条の六十六の事実») («申請» : Ref «第五十二条の六十二第一項の指定の申請»)
    («銀行業関係業者» : Ref «民法».«人») (d : Deadline) : Prop :=
  ∃ t ∈ w.«第三十四条の六十六_業務規程等の交付» «申請» «銀行業関係業者»,
    d.metBy (w.«第三十四条の六十六_交付日» t) false = true ∧ «業務規程等» w t ∧
    «認められる方法による業務規程等の交付» w t

instance (w : «第三十四条の六十六の事実») (a : Ref «第五十二条の六十二第一項の指定の申請»)
    (p : Ref «民法».«人») (d : Deadline) : Decidable («業務規程等を交付した» w a p d) := by
  unfold «業務規程等を交付した»; infer_instance

/-- 第一項第二号の義務を満たす: 全ての銀行業関係業者（状況の人のうち）に対し、期限までに業務規程等を交付し、
又は送付した。 -/
@[provision "34_66/1/2"]
def «業務規程等の交付義務を満たす» (w : «第三十四条の六十六の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  ∀ p ∈ w.«この状況の人», ∀ d ∈ («業務規程等の交付義務» w «申請者» «申請» p).toList,
    «業務規程等を交付した» w «申請» p d.deadline

instance (w : «第三十四条の六十六の事実») (p : Ref «民法».«人») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («業務規程等の交付義務を満たす» w p a) := by
  unfold «業務規程等の交付義務を満たす»; infer_instance

/-- 第一項第三号: 前号ハの一定の期間が、二週間を下らないものであること（最後の説明会の開催日から
数えた期間の末日が、二週間の末日より前でない。）。 -/
@[provision "34_66/1/3", term "前号ハの一定の期間が、二週間を下らないものであること" en "the certain period under (c) of the preceding item shall be not less than two weeks"]
def «第三号_提出期間が二週間を下らない» (w : «第三十四条の六十六の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  ∀ e ∈ («最後の説明会の開催日» w «申請»).toList,
    «民法».«期間の末日» { «期間» := .weeks 2, «期間の初日» := e, «午前零時から始まる» := false }
      ≤ «民法».«期間の末日» { «期間» := w.«第三十四条の六十六_意見書の提出期間» «申請», «期間の初日» := e, «午前零時から始まる» := false }

instance (w : «第三十四条の六十六の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («第三号_提出期間が二週間を下らない» w a) := by
  unfold «第三号_提出期間が二週間を下らない»; infer_instance

/-- 第一項の義務を満たす: 申請の日に先立ち説明会を開催し、各号に定めるところによつた。 -/
@[provision "34_66/1"]
def «説明会開催義務を満たす» (w : «第三十四条の六十六の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  ∀ d ∈ («説明会開催義務» w «申請者» «申請»).toList,
    (w.«第三十四条の六十六_開催した説明会» «申請»).isEmpty = false ∧
    (∀ m ∈ w.«第三十四条の六十六_開催した説明会» «申請»,
      d.deadline.metBy (w.«第三十四条の六十六_説明会の開催日» m) false = true ∧
      «第一号_参集の便を考慮して定めた» w m) ∧
    «業務規程等の交付義務を満たす» w «申請者» «申請» ∧
    «第三号_提出期間が二週間を下らない» w «申請»

instance (w : «第三十四条の六十六の事実») (p : Ref «民法».«人») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («説明会開催義務を満たす» w p a) := by
  unfold «説明会開催義務を満たす»; infer_instance

/-! ## 第二項・第三項 結果を記載した書類 -/

/-- 第二項第五号の場合: 提出を受けた意見書に、法第五十二条の六十二第一項第八号に規定する異議
（合理的な理由が付されたもので、第五十二条の六十七に掲げる事項のみに係るものでないもの）に
該当しない異議の記載がある（意見書を提出した銀行業関係業者が、算入される異議に当たらない異議を述べた。）。 -/
@[provision "34_66/2/5", term "提出を受けた意見書に法第五十二条の六十二第一項第八号に規定する異議に該当しない異議の記載がある" en "a submitted written opinion contains an objection not falling under the objection prescribed in Article 52-62(1)(viii) of the Act"]
def «第八号の異議に該当しない異議がある» (w : «第三十四条の六十六の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  ∃ p ∈ w.«この状況の人»,
    «銀行法».«銀行業関係業者» w.«to電子決済等取扱業の事実» p ∧
    (w.«第三十四条の六十六_提出を受けた意見書» «申請» p).isEmpty = false ∧
    w.«異議を述べた» «申請» p = true ∧ ¬ «算入される異議» w.«to第五十二条の六十二の事実» «申請» p

instance (w : «第三十四条の六十六の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («第八号の異議に該当しない異議がある» w a) := by
  unfold «第八号の異議に該当しない異議がある»; infer_instance

/-- 第二項第一号: 全ての説明会の開催年月日時及び場所。 -/
@[provision "34_66/2/1", term "全ての説明会の開催年月日時及び場所" en "the dates, times and places of all briefing sessions"]
def «第二項第一号_説明会の開催年月日時及び場所» (w : «第三十四条の六十六の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  w.«第三十四条の六十六_全ての説明会の開催年月日時及び場所» «申請» = true

instance (w : «第三十四条の六十六の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («第二項第一号_説明会の開催年月日時及び場所» w a) := by
  unfold «第二項第一号_説明会の開催年月日時及び場所»; infer_instance

/-- 第二項第二号: 全ての銀行業関係業者の説明会への出席の有無。 -/
@[provision "34_66/2/2", term "全ての銀行業関係業者の説明会への出席の有無" en "whether each bank-related business operator attended the briefing sessions"]
def «第二項第二号_説明会への出席の有無» (w : «第三十四条の六十六の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  w.«第三十四条の六十六_全ての銀行業関係業者の説明会への出席の有無» «申請» = true

instance (w : «第三十四条の六十六の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («第二項第二号_説明会への出席の有無» w a) := by
  unfold «第二項第二号_説明会への出席の有無»; infer_instance

/-- 第二項第三号: 全ての銀行業関係業者の意見書の提出の有無。 -/
@[provision "34_66/2/3", term "全ての銀行業関係業者の意見書の提出の有無" en "whether each bank-related business operator submitted a written opinion"]
def «第二項第三号_意見書の提出の有無» (w : «第三十四条の六十六の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  w.«第三十四条の六十六_全ての銀行業関係業者の意見書の提出の有無» «申請» = true

instance (w : «第三十四条の六十六の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («第二項第三号_意見書の提出の有無» w a) := by
  unfold «第二項第三号_意見書の提出の有無»; infer_instance

/-- 第二項第四号: 提出を受けた意見書における異議の記載の有無。 -/
@[provision "34_66/2/4", term "提出を受けた意見書における異議の記載の有無" en "whether the submitted written opinions contain objections"]
def «第二項第四号_異議の記載の有無» (w : «第三十四条の六十六の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  w.«第三十四条の六十六_意見書における異議の記載の有無» «申請» = true

instance (w : «第三十四条の六十六の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («第二項第四号_異議の記載の有無» w a) := by
  unfold «第二項第四号_異議の記載の有無»; infer_instance

/-- 第二項第五号: 第八号に規定する異議に該当しない異議の記載がある場合には、その旨及び同号に
規定する異議に該当しないと判断した理由。 -/
@[provision "34_66/2/5", term "提出を受けた意見書に法第五十二条の六十二第一項第八号に規定する異議に該当しない異議の記載がある場合には、その旨及び同号に規定する異議に該当しないと判断した理由" en "where a submitted written opinion contains an objection not falling under item (viii), that fact and the reasons for that judgment"]
def «第二項第五号_該当しない異議の旨及び理由» (w : «第三十四条の六十六の事実»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  «第八号の異議に該当しない異議がある» w «申請» →
    w.«第三十四条の六十六_第八号の異議に該当しない旨及びその理由» «申請» = true

instance (w : «第三十四条の六十六の事実») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («第二項第五号_該当しない異議の旨及び理由» w a) := by
  unfold «第二項第五号_該当しない異議の旨及び理由»; infer_instance

/-- 第二項: 法第五十二条の六十二第二項に規定する結果を記載した書類には、次に掲げる事項の全てを
記載しなければならない。書類は同項により申請をした者が申請の日に先立つて作成する（特定の者に対して負う
ものではない。）。 -/
@[provision "34_66/2", term "法第五十二条の六十二第二項に規定する結果を記載した書類には、次に掲げる事項の全てを記載しなければならない" en "the document stating the results under Article 52-62(2) of the Act must state all of the following matters"]
def «結果を記載した書類の記載義務» (w : «第三十四条の六十六の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  «意見聴取義務» w.«to第五十二条の六十二の事実» «申請者» «申請»

/-- 第二項の義務を満たす: 結果を記載した書類を作成し、第一号から第五号までの事項の全てを記載した。 -/
@[provision "34_66/2"]
def «結果を記載した書類の記載義務を満たす» (w : «第三十四条の六十六の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  ∀ _d ∈ («結果を記載した書類の記載義務» w «申請者» «申請»).toList,
    w.«結果を記載した書類を作成した» «申請» = true ∧
    «第二項第一号_説明会の開催年月日時及び場所» w «申請» ∧ «第二項第二号_説明会への出席の有無» w «申請» ∧
    «第二項第三号_意見書の提出の有無» w «申請» ∧ «第二項第四号_異議の記載の有無» w «申請» ∧
    «第二項第五号_該当しない異議の旨及び理由» w «申請»

instance (w : «第三十四条の六十六の事実») (p : Ref «民法».«人») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («結果を記載した書類の記載義務を満たす» w p a) := by
  unfold «結果を記載した書類の記載義務を満たす»; infer_instance

/-- 第三項: 前項の書類には、銀行業関係業者から提出を受けた全ての意見書を添付するものとする。
銀行業関係業者から意見書の提出を受けた場合に生じる（書類の作成と同じく申請の日に先立つ。）。 -/
@[provision "34_66/3", term "前項の書類には、銀行業関係業者から提出を受けた全ての意見書を添付するものとする" en "all written opinions submitted by bank-related business operators shall be attached to the document under the preceding paragraph"]
def «意見書の添付義務» (w : «第三十四条の六十六の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if ∃ p ∈ w.«この状況の人», «銀行法».«銀行業関係業者» w.«to電子決済等取扱業の事実» p ∧
      (w.«第三十四条の六十六_提出を受けた意見書» «申請» p).isEmpty = false then
    «結果を記載した書類の記載義務» w «申請者» «申請»
  else none

/-- 第三項の義務を満たす。 -/
@[provision "34_66/3"]
def «意見書の添付義務を満たす» (w : «第三十四条の六十六の事実») («申請者» : Ref «民法».«人»)
    («申請» : Ref «第五十二条の六十二第一項の指定の申請») : Prop :=
  ∀ _d ∈ («意見書の添付義務» w «申請者» «申請»).toList,
    w.«第三十四条の六十六_全ての意見書を添付した» «申請» = true

instance (w : «第三十四条の六十六の事実») (p : Ref «民法».«人») (a : Ref «第五十二条の六十二第一項の指定の申請») :
    Decidable («意見書の添付義務を満たす» w p a) := by
  unfold «意見書の添付義務を満たす»; infer_instance

end «銀行法施行規則»
