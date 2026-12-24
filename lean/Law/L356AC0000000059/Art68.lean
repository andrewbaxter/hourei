import Horei
import Law.L323AC0000000120.Organs
import Law.L322AC0000000059.Courts
import Law.L356AC0000000059.Art63_2_3
import Law.L356AC0000000059.Art69
import Law.L129AC0000000089.Art141

/-! # 銀行法 第六十八条（第三者の財産の没収手続等）

第六十三条の二の三第一項の規定による没収について、被告人以外の者（第三者）の財産・権利を没収する手続を定める。

* 第一項: 没収すべき債権等（不動産及び動産以外の財産）が第三者に帰属する場合、その第三者が被告事件の手続への参加を
  許されていなければ没収の裁判をすることができない。財産の別は第六十九条の `«第六十九条_財産の種別»` を使う。
* 第二項: 第三者の権利（地上権、抵当権その他）がその上に存在する財産を没収しようとする場合も同様。
* 第三項: 金融商品取引法第二百九条の四第三項から第五項まで（存続させる旨の宣告、宣告がない没収の裁判が確定した場合の
  裁判の請求、その裁判があつたときの補償）の準用。同法は未符号化なので、読替え後の文言で書いて `applies` で引用し、
  その文言を用語とする。準用の一文は実体 `«第六十八条第三項の準用»`。存続させるべき権利かどうかは第六十三条の二の三
  第二項（同法第二百九条の三第二項の準用）の符号化を呼ぶ。補償の額は刑事補償法（未符号化）の例による。
* 第四項: 刑事事件における第三者所有物の没収手続に関する応急措置法（338AC0000000138）の準用。準用の一文は実体
  `«第六十八条第四項の準用»`。同法は未符号化なので、第一項・第二項の没収の裁判の可否を左右する規定（第二条 告知・公告、
  第三条第一項・第三項・第四項 参加の申立てとその裁判、第七条 没収の裁判の制限とその例外）を、同法の本文の写し
  （スナップショット）の文言を用語として `applies` で書く。「物」は準用する側の「財産」と読む（`reading "物" "財産"`）。
  「所有に属する」は第一項・第二項の帰属・権利に当たるが、読替え先の文言が第四項にないので読み替えず、定義の本体で
  帰属する者と権利を有する者を取る。第七条ただし書の例外は、第一項・第二項に「特別の定め」としてその本文と同旨が置かれて
  いても、準用により適用されるものと解する（`«第六十八条第四項_没収の裁判をすることができない»`）。第一項・第二項単独の
  判断も別に定める。同法のその他の規定（第一条の二、第三条第二項・第五項から第七項まで、第四条から第六条まで、第八条から
  第十三条まで: 移送、参加の取消し、参加人の権利、出頭、証拠、上訴、訴訟能力、代理人、訴訟費用、刑事訴訟法との関係、
  没収の裁判の取消し）は訴訟手続の細目で、ここで表す事実から何も決めないので符号化しない。参加を許されているかどうかは、
  第一項・第二項の文言のとおり、財産と第三者の事実 `«第六十八条_被告事件の手続への参加を許されている»` とする。

読み方（関係による符号化。`Horei.Relation`）:

* 没収すべき財産は第六十三条の二の三の実体 `«第六十三条の二の三の財産上の利益»`、その上に存在する権利は同条の実体
  `«第六十三条の二の三の権利»` である。状況 `«第六十八条の事実»` は第六十九条の `«第六十九条の事実»`（第六十三条の二の三の
  事実を拡張する。）を拡張し、財産の別（`«第六十九条_財産の種別»`）と没収の裁判が確定した日
  （`«第六十九条_没収の裁判が確定した日»`）は第六十九条の事実を使う。
* 財産が帰属する者、権利を有する者（第六十三条の二の三の `«第六十三条の二の三_権利を取得した者»`）は人である。
  「被告人以外の者」（第三者）は、その財産の没収に係る被告事件の被告人でない者（利益と人の事実
  `«第六十八条_被告人である»`）とする。
* 権利を有する者に関する第三項の事実（宣告、権利を主張することができなかつた理由、存続させるべき場合に該当する旨の
  裁判）は権利の事実とする。
* 義務: 第三項の宣告は裁判所（利益の事実 `«第六十八条_裁判所»`）が負う（`Duty «民法».«人» «裁判所法».«裁判所»`）。
  補償を行う者は文言にないので、補償の義務の引数（`«補償を行う裁判所»`）とし、権利を有する者に対して負うものとする。
  第四項の告知・公告・証明書面の提出は検察官（第六十九条の `«検察官»`）が負う。告知はその第三者に対して負い、公告は
  特定の者に対して負うものではない。証明書面の提出先は裁判所であるが、`Duty` は行政機関と裁判所を同時に当事者とする
  ことができないので `.none` とする。
* 第四項の第三者の手続（告知・公告、参加の申立てとその後の裁判・取下げ）は、財産とその第三者との事実とする。同法第三条
  第一項の参加の申立ては、その日（`«第六十八条_参加の申立てをした日»`。申立てがなければ none）で表す。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第六十八条の判断に必要な、第六十三条の二の三第一項の規定により没収すべき（没収しようとする）財産、その上の権利、
第三者の参加に関する事実（第六十九条の事実を拡張する。）。 -/
@[provision "68", situation]
structure «第六十八条の事実» extends «第六十九条の事実» where
  /-- その財産の没収に係る被告事件の被告人であるか。 -/
  «第六十八条_被告人である» :
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («者» : Ref «民法».«人») → Bool
  /-- 財産が帰属する者。 -/
  «第六十八条_財産が帰属する者» : Ref «第六十三条の二の三の財産上の利益» → Ref «民法».«人»
  /-- 第一項・第二項: その第三者が、その財産の没収に係る被告事件の手続への参加を許されているか。 -/
  «第六十八条_被告事件の手続への参加を許されている» :
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
  /-- 第三項（金融商品取引法第二百九条の四第三項の準用）: 没収の言渡しをする裁判所。 -/
  «第六十八条_裁判所» : Ref «第六十三条の二の三の財産上の利益» → Ref «裁判所法».«裁判所»
  /-- 第三項（同項の準用）: 没収の言渡しの日。 -/
  «第六十八条_没収の言渡しの日» : Ref «第六十三条の二の三の財産上の利益» → Date
  /-- 第三項（同項の準用）: 裁判所が、没収の言渡しと同時に、その権利を存続させる旨を宣告したか。 -/
  «第六十八条_権利を存続させる旨を宣告した» : Ref «第六十三条の二の三の権利» → Bool
  /-- 第三項（同条第四項の準用）: 権利を有する者が、自己の責めに帰することのできない理由により被告事件の手続において
  権利を主張することができなかつたか（評価を要する。）。 -/
  «第六十八条_責めに帰することのできない理由により権利を主張することができなかつた» : Ref «第六十三条の二の三の権利» → Bool
  /-- 第三項（同条第五項の準用）: その権利について、存続させるべき場合に該当する旨の裁判（前項の裁判）があつたか。 -/
  «第六十八条_存続させるべき場合に該当する旨の裁判があつた» : Ref «第六十三条の二の三の権利» → Bool
  /-- 第四項（応急措置法第二条第一項の準用）: 検察官が、公訴を提起した場合において、その第三者の所有に属する財産の没収を
  必要と認めるか（評価を要する。）。 -/
  «第六十八条_検察官が没収を必要と認める» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
  /-- 第四項（同法第二条第二項の準用）: 第三者の所在が分からないため、又はその他の理由によつて、告知をすることができないか。 -/
  «第六十八条_第三者に告知をすることができない» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
  /-- 第四項（同法第二条第一項の準用）: 検察官が告知をすみやかにしたか（すみやかに、は評価を要する。）。 -/
  «第六十八条_告知をすみやかにした» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
  /-- 第四項（同法第二条第三項の準用）: 検察官がその第三者に告知（告知をすることができないときは公告）をした日。していなければ
  none。 -/
  «第六十八条_告知又は公告をした日» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Option Date
  /-- 第四項（同法第二条第三項の準用）: 検察官が告知又は公告を証明する書面を裁判所に提出したか。 -/
  «第六十八条_告知又は公告を証明する書面を裁判所に提出した» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
  /-- 第四項（同法第三条第一項の準用）: 第一審の裁判があつた日（略式手続又は交通事件即決裁判手続による裁判があつたときは、
  正式裁判の請求をすることのできる期間が経過した日。正式裁判の請求があつたときは、通常の規定による第一審の裁判があつた日。）。
  まだなければ none。 -/
  «第六十八条_第一審の裁判があつた日» : Ref «第六十三条の二の三の財産上の利益» → Option Date
  /-- 第四項（同法第三条第一項の準用）: その第三者が、被告事件の係属する裁判所に対し、書面により、その財産の没収に係る被告
  事件の手続への参加を申し立てた日。申し立てていなければ none。 -/
  «第六十八条_参加の申立てをした日» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Option Date
  /-- 第四項（同法第三条第三項の準用）: その第三者の参加の申立てが法令上の方式に違反するか。 -/
  «第六十八条_参加の申立てが法令上の方式に違反する» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
  /-- 第四項（同法第三条第三項の準用）: 没収すべき財産が申立人の所有に属しない（帰属せず、その上に申立人の権利もない）ことが
  明らかであるか。 -/
  «第六十八条_没収すべき財産が申立人の所有に属しないことが明らかである» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
  /-- 第四項（同法第三条第三項ただし書の準用）: 告知又は公告があつた日から十四日の期間内に参加の申立てをしなかつたことが、
  申立人の責めに帰することのできない理由によると裁判所が認めるか（期間の経過後に申し立てた場合にだけ問う。）。 -/
  «第六十八条_期間内に申立てをしなかつたことが責めに帰することのできない理由による» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
  /-- 第四項（同法第三条第四項ただし書の準用）: 没収をすることができないか又はこれを必要としない旨の検察官の意見を裁判所が
  相当と認めるか。 -/
  «第六十八条_没収不能又は不要の検察官の意見を相当と認める» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
  /-- 第四項（同法第七条第一号の準用）: 没収すべき財産が申立人若しくは参加人の所有に属しないことが明らかであることを理由とし、
  又は没収をすることができないか若しくはこれを必要としない旨の検察官の意見に基づいて、その第三者の参加の申立てが棄却され、
  又は参加を許す裁判が取り消されたか。 -/
  «第六十八条_所有に属しないこと又は検察官の意見により参加の申立てが棄却され又は参加を許す裁判が取り消された» :
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
  /-- 第四項（同法第七条第二号の準用）: その第三者の参加の申立てが法令上の方式に違反したため棄却されたか。 -/
  «第六十八条_参加の申立てが法令上の方式に違反したため棄却された» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
  /-- 第四項（同法第七条第三号の準用）: その第三者の参加の取下げがあつたか。 -/
  «第六十八条_参加の取下げがあつた» : («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») → («第三者» : Ref «民法».«人») → Bool
attribute [provision "68/1", term "被告人" en "the accused"] «銀行法».«第六十八条の事実».«第六十八条_被告人である»
attribute [provision "68/1", term "被告人以外の者（以下この条において「第三者」という。）に帰属する" en "belongs to a person other than the accused (hereinafter referred to as a \"third party\" in this Article)"] «銀行法».«第六十八条の事実».«第六十八条_財産が帰属する者»
attribute [provision "68/1", term "当該第三者が被告事件の手続への参加を許され" en "the third party has been permitted to participate in the proceedings of the criminal case"] «銀行法».«第六十八条の事実».«第六十八条_被告事件の手続への参加を許されている»
attribute [provision "68/3", applies "323AC0000000025:209_4/3", term "裁判所" en "the court"] «銀行法».«第六十八条の事実».«第六十八条_裁判所»
attribute [provision "68/3", applies "323AC0000000025:209_4/3", term "没収の言渡し" en "the pronouncement of forfeiture"] «銀行法».«第六十八条の事実».«第六十八条_没収の言渡しの日»
attribute [provision "68/3", applies "323AC0000000025:209_4/3", term "その旨を宣告し" en "declared to that effect"] «銀行法».«第六十八条の事実».«第六十八条_権利を存続させる旨を宣告した»
attribute [provision "68/3", applies "323AC0000000025:209_4/4", term "自己の責めに帰することのできない理由により被告事件の手続において権利を主張することができなかつた" en "was unable to assert the right in the proceedings of the criminal case for reasons not attributable to oneself" status "open"] «銀行法».«第六十八条の事実».«第六十八条_責めに帰することのできない理由により権利を主張することができなかつた»
attribute [provision "68/3", applies "323AC0000000025:209_4/5", term "前項の裁判があつた" en "the ruling under the preceding paragraph has been made"] «銀行法».«第六十八条の事実».«第六十八条_存続させるべき場合に該当する旨の裁判があつた»
attribute [provision "68/4", applies "338AC0000000138:2/1", term "没収を必要と認める" en "deems forfeiture necessary"] «銀行法».«第六十八条の事実».«第六十八条_検察官が没収を必要と認める»
attribute [provision "68/4", applies "338AC0000000138:2/2", term "第三者の所在が分からないため、又はその他の理由によつて、前項の告知をすることができない" en "the notice under the preceding paragraph cannot be given because the whereabouts of the third party are unknown or for other reasons"] «銀行法».«第六十八条の事実».«第六十八条_第三者に告知をすることができない»
attribute [provision "68/4", applies "338AC0000000138:2/1", term "すみやかに" en "promptly"] «銀行法».«第六十八条の事実».«第六十八条_告知をすみやかにした»
attribute [provision "68/4", applies "338AC0000000138:2/3", term "告知又は公告をした" en "has given the notice or public notice"] «銀行法».«第六十八条の事実».«第六十八条_告知又は公告をした日»
attribute [provision "68/4", applies "338AC0000000138:2/3", term "これを証明する書面を裁判所に提出し" en "has submitted a document proving it to the court"] «銀行法».«第六十八条の事実».«第六十八条_告知又は公告を証明する書面を裁判所に提出した»
attribute [provision "68/4", applies "338AC0000000138:3/1", term "第一審の裁判" context "第三者は、第一審の裁判があるまで（" en "the judgment of first instance"] «銀行法».«第六十八条の事実».«第六十八条_第一審の裁判があつた日»
attribute [provision "68/4", applies "338AC0000000138:3/1", term "被告事件の手続への参加を申し立て" en "has applied to participate in the proceedings of the criminal case"] «銀行法».«第六十八条の事実».«第六十八条_参加の申立てをした日»
attribute [provision "68/4", applies "338AC0000000138:3/3", term "参加の申立てが法令上の方式に違反し" en "the application for participation violates the formalities prescribed by laws and regulations"] «銀行法».«第六十八条の事実».«第六十八条_参加の申立てが法令上の方式に違反する»
attribute [provision "68/4", applies "338AC0000000138:3/3" reading "物" "財産", term "没収すべき財産が申立人の所有に属しないことが明らかである" en "it is clear that the property to be forfeited does not belong to the applicant"] «銀行法».«第六十八条の事実».«第六十八条_没収すべき財産が申立人の所有に属しないことが明らかである»
attribute [provision "68/4", applies "338AC0000000138:3/3", term "第一項ただし書に規定する期間内に参加の申立てをしなかつたことが、申立人の責めに帰することのできない理由による" en "the failure to apply for participation within the period under the proviso to paragraph (1) is due to reasons not attributable to the applicant" status "open"] «銀行法».«第六十八条の事実».«第六十八条_期間内に申立てをしなかつたことが責めに帰することのできない理由による»
attribute [provision "68/4", applies "338AC0000000138:3/4", term "没収をすることができないか又はこれを必要としない旨の検察官の意見を相当と認める" en "finds appropriate the public prosecutor's opinion that forfeiture cannot be made or is unnecessary"] «銀行法».«第六十八条の事実».«第六十八条_没収不能又は不要の検察官の意見を相当と認める»
attribute [provision "68/4", applies "338AC0000000138:7/1/1" reading "物" "財産", term "没収すべき財産が申立人若しくは参加人の所有に属しないことが明らかであることを理由とし、又は没収をすることができないか若しくはこれを必要としない旨の検察官の意見に基づいて、参加の申立てが棄却され、又は参加を許す裁判が取り消された" en "the application for participation was dismissed, or the ruling permitting participation was revoked, on the ground that the property to be forfeited clearly does not belong to the applicant or participant, or on the basis of the public prosecutor's opinion that forfeiture cannot be made or is unnecessary"] «銀行法».«第六十八条の事実».«第六十八条_所有に属しないこと又は検察官の意見により参加の申立てが棄却され又は参加を許す裁判が取り消された»
attribute [provision "68/4", applies "338AC0000000138:7/1/2", term "参加の申立てが法令上の方式に違反したため棄却された" en "the application for participation was dismissed for violating the formalities prescribed by laws and regulations"] «銀行法».«第六十八条の事実».«第六十八条_参加の申立てが法令上の方式に違反したため棄却された»
attribute [provision "68/4", applies "338AC0000000138:7/1/3", term "参加の取下げがあつた" en "the participation was withdrawn"] «銀行法».«第六十八条の事実».«第六十八条_参加の取下げがあつた»

/-! ## 第一項 -/

/-- 第一項: 債権等（不動産及び動産以外の財産をいう。次条及び第七十条において同じ。）。 -/
@[provision "68/1", term "債権等（不動産及び動産以外の財産をいう。次条及び第七十条において同じ。）"
    en "claims, etc. (meaning property other than real property and movables; the same applies in the following Article and Article 70)"]
def «第六十八条第一項_債権等» (k : «財産の種別») : Prop :=
  k ≠ .«不動産» ∧ k ≠ .«動産»

instance (k : «財産の種別») : Decidable («第六十八条第一項_債権等» k) := by
  unfold «第六十八条第一項_債権等»; infer_instance

/-- 第一項: 第六十三条の二の三第一項の規定により没収すべき財産である債権等である。 -/
@[provision "68/1", term "第六十三条の二の三第一項の規定により没収すべき財産である債権等（不動産及び動産以外の財産をいう。次条及び第七十条において同じ。）"
    en "claims, etc. that are property to be forfeited under Article 63-2-3(1)"]
def «第六十八条第一項_没収すべき債権等» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Prop :=
  «第六十三条の二の三第一項_没収する» w.«to第六十三条の二の三の事実» «財産上の利益» ∧
    «第六十八条第一項_債権等» (w.«第六十九条_財産の種別» «財産上の利益»)

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («第六十八条第一項_没収すべき債権等» w x) := by
  unfold «第六十八条第一項_没収すべき債権等»; infer_instance

/-- 第一項: 被告人以外の者（以下この条において「第三者」という。）である（その財産の没収に係る被告事件の被告人でない。）。 -/
@[provision "68/1", term "被告人以外の者（以下この条において「第三者」という"
    en "a person other than the accused (hereinafter referred to as a \"third party\" in this Article)"]
def «第六十八条_第三者である» (w : «第六十八条の事実») («財産上の利益» : Ref «第六十三条の二の三の財産上の利益»)
    («者» : Ref «民法».«人») : Prop :=
  w.«第六十八条_被告人である» «財産上の利益» «者» = false

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») :
    Decidable («第六十八条_第三者である» w x p) := by
  unfold «第六十八条_第三者である»; infer_instance

/-- 第一項・第二項: 当該第三者が被告事件の手続への参加を許されていない（第三者であつて、参加を許されていない。）。 -/
@[provision "68/1", term "当該第三者が被告事件の手続への参加を許されていない"
    en "the third party has not been permitted to participate in the proceedings of the criminal case"]
def «第六十八条_参加を許されていない第三者である» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («者» : Ref «民法».«人») : Prop :=
  «第六十八条_第三者である» w «財産上の利益» «者» ∧
    w.«第六十八条_被告事件の手続への参加を許されている» «財産上の利益» «者» = false

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») :
    Decidable («第六十八条_参加を許されていない第三者である» w x p) := by
  unfold «第六十八条_参加を許されていない第三者である»; infer_instance

/-- 第一項: 第六十三条の二の三第一項の規定により没収すべき財産である債権等が第三者に帰属する場合において、当該第三者が
被告事件の手続への参加を許されていないときは、没収の裁判をすることができない。 -/
@[provision "68/1", term "第六十三条の二の三第一項の規定により没収すべき財産である債権等（不動産及び動産以外の財産をいう。次条及び第七十条において同じ。）が被告人以外の者（以下この条において「第三者」という。）に帰属する場合において、当該第三者が被告事件の手続への参加を許されていないときは、没収の裁判をすることができない"
    en "where claims, etc. that are property to be forfeited under Article 63-2-3(1) belong to a third party, no judgment of forfeiture may be rendered unless the third party has been permitted to participate in the proceedings of the criminal case"]
def «第六十八条第一項_没収の裁判をすることができない» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Prop :=
  «第六十八条第一項_没収すべき債権等» w «財産上の利益» ∧
    «第六十八条_参加を許されていない第三者である» w «財産上の利益» (w.«第六十八条_財産が帰属する者» «財産上の利益»)

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («第六十八条第一項_没収の裁判をすることができない» w x) := by
  unfold «第六十八条第一項_没収の裁判をすることができない»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 第六十三条の二の三第一項の規定により、地上権、抵当権その他の第三者の権利がその上に存在する財産を没収しよう
とする場合において、当該第三者が被告事件の手続への参加を許されていないときも、前項と同様とする（没収の裁判をすることが
できない。）。 -/
@[provision "68/2", term "第六十三条の二の三第一項の規定により、地上権、抵当権その他の第三者の権利がその上に存在する財産を没収しようとする場合において、当該第三者が被告事件の手続への参加を許されていないときも、前項と同様とする"
    en "the same applies where property on which a superficies, mortgage or other right of a third party exists is to be forfeited under Article 63-2-3(1) and the third party has not been permitted to participate in the proceedings of the criminal case"]
def «第六十八条第二項_没収の裁判をすることができない» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Prop :=
  «第六十三条の二の三第一項_没収する» w.«to第六十三条の二の三の事実» «財産上の利益» ∧
    ∃ r ∈ w.«第六十三条の二の三_財産の上に存在する権利» «財産上の利益»,
      «第六十八条_参加を許されていない第三者である» w «財産上の利益» (w.«第六十三条の二の三_権利を取得した者» r)

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («第六十八条第二項_没収の裁判をすることができない» w x) := by
  unfold «第六十八条第二項_没収の裁判をすることができない»; infer_instance

/-! ## 第三項（金融商品取引法第二百九条の四第三項から第五項までの準用） -/

/-- 第三項: 金融商品取引法第二百九条の四第三項から第五項までの規定を、第三者の権利を存続させるべきときについて
準用する（同条第三項及び第四項の「前条第二項」を読み替える。）。 -/
@[provision "68/3", term "金融商品取引法第二百九条の四第三項から第五項まで（第三者の財産の没収手続等）の規定は、地上権、抵当権その他の第三者の権利がその上に存在する財産を没収する場合において、第六十三条の二の三第二項において準用する同法第二百九条の三第二項（没収の要件等）の規定により当該権利を存続させるべきときについて準用する。この場合において、同法第二百九条の四第三項及び第四項中「前条第二項」とあるのは、「銀行法第六十三条の二の三第二項において準用する前条第二項」と読み替えるものとする"
    en "Article 209-4(3) to (5) of the Financial Instruments and Exchange Act apply mutatis mutandis where a right of a third party existing on forfeited property is to be preserved under Article 209-3(2) of that Act as applied under Article 63-2-3(2), with \"paragraph (2) of the preceding Article\" in Article 209-4(3) and (4) read as \"paragraph (2) of the preceding Article as applied mutatis mutandis under Article 63-2-3(2) of the Banking Act\"", entity]
structure «第六十八条第三項の準用» where
  deriving Repr, DecidableEq

/-- 第三項: 地上権、抵当権その他の第三者の権利がその上に存在する財産を没収する場合において、第六十三条の二の三第二項に
おいて準用する金融商品取引法第二百九条の三第二項（没収の要件等）の規定により当該権利を存続させるべきとき。 -/
@[provision "68/3", term "地上権、抵当権その他の第三者の権利がその上に存在する財産を没収する場合において、第六十三条の二の三第二項において準用する同法第二百九条の三第二項（没収の要件等）の規定により当該権利を存続させるべきとき"
    en "where property on which a superficies, mortgage or other right of a third party exists is forfeited and the right is to be preserved under Article 209-3(2) of that Act as applied under Article 63-2-3(2)"]
def «第六十八条第三項_第三者の権利を存続させるべきとき» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («権利» : Ref «第六十三条の二の三の権利») : Prop :=
  «権利» ∈ w.«第六十三条の二の三_財産の上に存在する権利» «財産上の利益» ∧
    «第六十八条_第三者である» w «財産上の利益» (w.«第六十三条の二の三_権利を取得した者» «権利») ∧
    «第六十三条の二の三第二項_権利を存続させる» w.«to第六十三条の二の三の事実» «財産上の利益» «権利»

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (r : Ref «第六十三条の二の三の権利») :
    Decidable («第六十八条第三項_第三者の権利を存続させるべきとき» w x r) := by
  unfold «第六十八条第三項_第三者の権利を存続させるべきとき»; infer_instance

/-- 第三項（金融商品取引法第二百九条の四第三項の準用）: 地上権、抵当権その他の第三者の権利がその上に存在する財産を
没収する場合において、銀行法第六十三条の二の三第二項において準用する前条第二項の規定により当該権利を存続させるときは、
裁判所は、没収の言渡しと同時に、その旨を宣告しなければならない。裁判所が負い、特定の者に対して負うものではない。期限は
没収の言渡しの日。 -/
@[provision "68/3", applies "323AC0000000025:209_4/3"
    reading "前条第二項" "銀行法第六十三条の二の三第二項において準用する前条第二項",
  term "地上権、抵当権その他の第三者の権利がその上に存在する財産を没収する場合において、銀行法第六十三条の二の三第二項において準用する前条第二項の規定により当該権利を存続させるときは、裁判所は、没収の言渡しと同時に、その旨を宣告しなければならない"
    en "where property on which a superficies, mortgage or other right of a third party exists is forfeited and the right is preserved, the court must declare so at the same time as pronouncing the forfeiture"]
def «第六十八条第三項_存続させる旨の宣告義務» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («権利» : Ref «第六十三条の二の三の権利») :
    Option (Duty «民法».«人» «裁判所法».«裁判所») :=
  if «第六十八条第三項_第三者の権利を存続させるべきとき» w «財産上の利益» «権利» then
    some { obligor := .organ (w.«第六十八条_裁判所» «財産上の利益»), owedTo := .none,
           deadline := .between (w.«第六十八条_没収の言渡しの日» «財産上の利益») (w.«第六十八条_没収の言渡しの日» «財産上の利益») }
  else none

/-- 第三項（金融商品取引法第二百九条の四第三項の準用）: 存続させるべき第三者の権利のすべてについて、没収の言渡しと
同時に存続させる旨を宣告している。 -/
@[provision "68/3", applies "323AC0000000025:209_4/3"]
def «第六十八条第三項_存続させる旨の宣告義務を満たす» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Prop :=
  ∀ r ∈ w.«第六十三条の二の三_財産の上に存在する権利» «財産上の利益»,
    ∀ _d ∈ («第六十八条第三項_存続させる旨の宣告義務» w «財産上の利益» r).toList,
      w.«第六十八条_権利を存続させる旨を宣告した» r = true

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («第六十八条第三項_存続させる旨の宣告義務を満たす» w x) := by
  unfold «第六十八条第三項_存続させる旨の宣告義務を満たす»; infer_instance

/-- 第三項（金融商品取引法第二百九条の四第四項の準用）: 自己の責めに帰することのできない理由により被告事件の手続に
おいて権利を主張することができなかつた（評価を要する。）。 -/
@[provision "68/3", applies "323AC0000000025:209_4/4",
  term "自己の責めに帰することのできない理由により被告事件の手続において権利を主張することができなかつた"
    en "was unable to assert the right in the proceedings of the criminal case for reasons not attributable to oneself" status "open"]
def «第六十八条第三項_責めに帰することのできない理由により権利を主張することができなかつた»
    (w : «第六十八条の事実») («権利» : Ref «第六十三条の二の三の権利») : Prop :=
  w.«第六十八条_責めに帰することのできない理由により権利を主張することができなかつた» «権利» = true

instance (w : «第六十八条の事実») (r : Ref «第六十三条の二の三の権利») :
    Decidable («第六十八条第三項_責めに帰することのできない理由により権利を主張することができなかつた» w r) := by
  unfold «第六十八条第三項_責めに帰することのできない理由により権利を主張することができなかつた»; infer_instance

/-- 第三項（金融商品取引法第二百九条の四第四項の準用）: 銀行法第六十三条の二の三第二項において準用する前条第二項の規定に
より存続させるべき権利について前項の宣告がない没収の裁判が確定したときは、当該権利を有する者で自己の責めに帰することの
できない理由により被告事件の手続において権利を主張することができなかつたものは、当該権利について、これを存続させるべき
場合に該当する旨の裁判を請求することができる。没収の裁判が確定したことは第六十九条の事実による。 -/
@[provision "68/3", applies "323AC0000000025:209_4/4"
    reading "前条第二項" "銀行法第六十三条の二の三第二項において準用する前条第二項",
  term "銀行法第六十三条の二の三第二項において準用する前条第二項の規定により存続させるべき権利について前項の宣告がない没収の裁判が確定したときは、当該権利を有する者で自己の責めに帰することのできない理由により被告事件の手続において権利を主張することができなかつたものは、当該権利について、これを存続させるべき場合に該当する旨の裁判を請求することができる"
    en "where a judgment of forfeiture without the declaration has become final, the holder of a right to be preserved who could not assert it for reasons not attributable to them may request a ruling that the right should be preserved"]
def «第六十八条第三項_存続させるべき場合に該当する旨の裁判を請求することができる» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («権利» : Ref «第六十三条の二の三の権利») : Prop :=
  «第六十八条第三項_第三者の権利を存続させるべきとき» w «財産上の利益» «権利» ∧
    (w.«第六十九条_没収の裁判が確定した日» «財産上の利益»).isSome ∧
    w.«第六十八条_権利を存続させる旨を宣告した» «権利» = false ∧
    «第六十八条第三項_責めに帰することのできない理由により権利を主張することができなかつた» w «権利»

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (r : Ref «第六十三条の二の三の権利») :
    Decidable («第六十八条第三項_存続させるべき場合に該当する旨の裁判を請求することができる» w x r) := by
  unfold «第六十八条第三項_存続させるべき場合に該当する旨の裁判を請求することができる»; infer_instance

/-- 第三項（金融商品取引法第二百九条の四第五項の準用）: 前項の裁判があつたときは、刑事補償法（昭和二十五年法律第一号）
に定める処分された没収物に係る補償の例により、補償を行う。補償の額は刑事補償法（未符号化）による。補償を行う者は文言に
ないので引数とし（補償の請求を受けた裁判所の決定による。）、権利を有する者に対して負う。期限の定めはない。 -/
@[provision "68/3", applies "323AC0000000025:209_4/5",
  term "前項の裁判があつたときは、刑事補償法（昭和二十五年法律第一号）に定める処分された没収物に係る補償の例により、補償を行う"
    en "where the ruling under the preceding paragraph has been made, compensation is paid in accordance with the compensation for disposed-of forfeited articles under the Criminal Compensation Act"]
def «第六十八条第三項_補償を行う義務» (w : «第六十八条の事実»)
    («補償を行う裁判所» : Ref «裁判所法».«裁判所»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («権利» : Ref «第六十三条の二の三の権利») :
    Option (Duty «民法».«人» «裁判所法».«裁判所») :=
  if «第六十八条第三項_存続させるべき場合に該当する旨の裁判を請求することができる» w «財産上の利益» «権利» ∧
      w.«第六十八条_存続させるべき場合に該当する旨の裁判があつた» «権利» = true then
    some { obligor := .organ «補償を行う裁判所»,
           owedTo := .person (w.«第六十三条の二の三_権利を取得した者» «権利»), deadline := .continuing }
  else none

/-! ## 第四項（刑事事件における第三者所有物の没収手続に関する応急措置法の準用） -/

/-- 第四項: 第一項及び第二項に規定する財産の没収に関する手続について、刑事事件における第三者所有物の没収手続に関する
応急措置法の規定を準用する。準用される規定は以下に、同法の文言を用語として書く。 -/
@[provision "68/4", term "第一項及び第二項に規定する財産の没収に関する手続については、この法律に特別の定めがあるもののほか、刑事事件における第三者所有物の没収手続に関する応急措置法（昭和三十八年法律第百三十八号）の規定を準用する"
    en "the Act on Emergency Measures concerning Procedures for Forfeiture of Third-Party Property in Criminal Cases applies mutatis mutandis to the forfeiture procedure for the property under paragraphs (1) and (2), except as otherwise provided in this Act", entity]
structure «第六十八条第四項の準用» where
  deriving Repr, DecidableEq

/-- 第四項（応急措置法第二条第一項の準用）: 被告人以外の者（第三者）の所有に属する第一項又は第二項の財産（その財産が帰属し、
又はその上に存在する権利を有する第三者である。「所有に属する」は第一項・第二項の帰属・権利に当たる。）。 -/
@[provision "68/4", applies "338AC0000000138:2/1" reading "物" "財産",
  term "被告人以外の者（以下「第三者」という。）の所有に属する財産"
    en "property belonging to a person other than the accused (hereinafter a \"third party\")"]
def «第六十八条_財産に係る第三者である» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («者» : Ref «民法».«人») : Prop :=
  «第六十八条_第三者である» w «財産上の利益» «者» ∧
    (w.«第六十八条_財産が帰属する者» «財産上の利益» = «者» ∨
      ∃ r ∈ w.«第六十三条の二の三_財産の上に存在する権利» «財産上の利益», w.«第六十三条の二の三_権利を取得した者» r = «者»)

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») :
    Decidable («第六十八条_財産に係る第三者である» w x p) := by
  unfold «第六十八条_財産に係る第三者である»; infer_instance

/-- 第四項（応急措置法第二条第一項の準用）: 検察官が、公訴を提起した場合において、第三者の財産の没収を必要と認める
（評価を要する。）。 -/
@[provision "68/4", applies "338AC0000000138:2/1",
  term "没収を必要と認める" en "deems forfeiture necessary" status "open"]
def «第六十八条第四項_検察官が没収を必要と認める» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») : Prop :=
  w.«第六十八条_検察官が没収を必要と認める» «財産上の利益» «第三者» = true

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») :
    Decidable («第六十八条第四項_検察官が没収を必要と認める» w x p) := by
  unfold «第六十八条第四項_検察官が没収を必要と認める»; infer_instance

/-- 第四項（応急措置法第二条第一項の準用）: 検察官は、公訴を提起した場合において、第三者の所有に属する財産の没収を必要と
認めるときは、すみやかに、その第三者に対し、書面により、同項各号の事項を告知しなければならない。検察官がその第三者に
対して負う。告知をすることができないときは none（同条第二項の公告による。）。 -/
@[provision "68/4", applies "338AC0000000138:2/1" reading "物" "財産",
  term "検察官は、公訴を提起した場合において、被告人以外の者（以下「第三者」という。）の所有に属する財産（被告人の所有に属するか第三者の所有に属するかが明らかでない財産を含む。以下同じ。）の没収を必要と認めるときは、すみやかに、その第三者に対し、書面により、次の事項を告知しなければならない"
    en "where a public prosecutor, having instituted prosecution, deems necessary the forfeiture of property belonging to a third party, the prosecutor must promptly notify the third party in writing of the following matters"]
def «第六十八条第四項_告知義務» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第六十八条_財産に係る第三者である» w «財産上の利益» «第三者» ∧
      «第六十八条第四項_検察官が没収を必要と認める» w «財産上の利益» «第三者» ∧
      w.«第六十八条_第三者に告知をすることができない» «財産上の利益» «第三者» = false then
    some { obligor := .organ «検察官», owedTo := .person «第三者», deadline := .promptly }
  else none

/-- 第四項（応急措置法第二条第二項の準用）: 第三者の所在が分からないため、又はその他の理由によつて、前項の告知をする
ことができないときは、検察官は、同項に掲げる事項を政令で定める方法によつて公告しなければならない。検察官が負い、特定の
者に対して負うものではない。期限の定めはない。 -/
@[provision "68/4", applies "338AC0000000138:2/2",
  term "第三者の所在が分からないため、又はその他の理由によつて、前項の告知をすることができないときは、検察官は、同項に掲げる事項を政令で定める方法によつて公告しなければならない"
    en "where the notice cannot be given because the whereabouts of the third party are unknown or for other reasons, the public prosecutor must give public notice of those matters by the method prescribed by Cabinet Order"]
def «第六十八条第四項_公告義務» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第六十八条_財産に係る第三者である» w «財産上の利益» «第三者» ∧
      «第六十八条第四項_検察官が没収を必要と認める» w «財産上の利益» «第三者» ∧
      w.«第六十八条_第三者に告知をすることができない» «財産上の利益» «第三者» = true then
    some { obligor := .organ «検察官», owedTo := .none, deadline := .continuing }
  else none

/-- 第四項（応急措置法第二条第一項・第二項の準用）: 告知又は公告の義務が生じていれば、検察官がこれをしている（告知は
すみやかに）。 -/
@[provision "68/4", applies "338AC0000000138:2/1"]
def «第六十八条第四項_告知又は公告の義務を満たす» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») : Prop :=
  (∀ d ∈ («第六十八条第四項_告知義務» w «財産上の利益» «第三者»).toList,
    ∃ f ∈ (w.«第六十八条_告知又は公告をした日» «財産上の利益» «第三者»).toList,
      d.deadline.metBy f (w.«第六十八条_告知をすみやかにした» «財産上の利益» «第三者») = true) ∧
  (∀ d ∈ («第六十八条第四項_公告義務» w «財産上の利益» «第三者»).toList,
    ∃ f ∈ (w.«第六十八条_告知又は公告をした日» «財産上の利益» «第三者»).toList, d.deadline.metBy f true = true)

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») :
    Decidable («第六十八条第四項_告知又は公告の義務を満たす» w x p) := by
  unfold «第六十八条第四項_告知又は公告の義務を満たす»; infer_instance

/-- 第四項（応急措置法第二条第三項の準用）: 検察官は、前二項の規定による告知又は公告をしたときは、これを証明する書面を
裁判所に提出しなければならない。検察官が負う（提出先は裁判所であるが、`Duty` は行政機関と裁判所を同時に当事者とする
ことができないので、負う相手は none とする。）。期限の定めはない。 -/
@[provision "68/4", applies "338AC0000000138:2/3",
  term "検察官は、前二項の規定による告知又は公告をしたときは、これを証明する書面を裁判所に提出しなければならない"
    en "when the public prosecutor has given the notice or public notice, the prosecutor must submit a document proving it to the court"]
def «第六十八条第四項_証明書面提出義務» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if (w.«第六十八条_告知又は公告をした日» «財産上の利益» «第三者»).isSome then
    some { obligor := .organ «検察官», owedTo := .none, deadline := .continuing }
  else none

/-- 第四項（応急措置法第二条第三項の準用）: 証明書面の提出義務が生じていれば、検察官がこれを提出している。 -/
@[provision "68/4", applies "338AC0000000138:2/3"]
def «第六十八条第四項_証明書面提出義務を満たす» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第六十八条第四項_証明書面提出義務» w «財産上の利益» «第三者»).toList,
    w.«第六十八条_告知又は公告を証明する書面を裁判所に提出した» «財産上の利益» «第三者» = true

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») :
    Decidable («第六十八条第四項_証明書面提出義務を満たす» w x p) := by
  unfold «第六十八条第四項_証明書面提出義務を満たす»; infer_instance

/-- 第四項（応急措置法第三条第一項ただし書の準用）: 告知又は公告があつたときの参加の申立ての期間の末日（告知又は公告が
あつた日から十四日以内。初日不算入。末日は民法第百四十一条の `«民法».«期間の末日»` による。）。告知も公告もなければ none。 -/
@[provision "68/4", applies "338AC0000000138:3/1",
  term "告知又は公告があつた日から十四日以内" en "within fourteen days from the day of the notice or public notice"]
def «第六十八条第四項_告知後の参加申立て期間の末日» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») : Option Date :=
  (w.«第六十八条_告知又は公告をした日» «財産上の利益» «第三者»).map (fun n => «民法».«期間の末日» { «期間» := .days 14, «期間の初日» := n, «午前零時から始まる» := false })

/-- 第四項（応急措置法第三条第一項ただし書の準用）: 参加の申立てがされ、告知又は公告があつたときは、告知又は公告があつた
日から十四日以内にされた（告知も公告もなかつたときは、この制限はない。）。 -/
@[provision "68/4", applies "338AC0000000138:3/1",
  term "ただし、前条第一項又は第二項の規定による告知又は公告があつたときは、告知又は公告があつた日から十四日以内に限る"
    en "provided that, where a notice or public notice has been given, only within fourteen days from the day of the notice or public notice"]
def «第六十八条第四項_告知後十四日以内の申立て» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») : Prop :=
  ∃ a ∈ (w.«第六十八条_参加の申立てをした日» «財産上の利益» «第三者»).toList,
    ∀ e ∈ («第六十八条第四項_告知後の参加申立て期間の末日» w «財産上の利益» «第三者»).toList, a ≤ e

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») :
    Decidable («第六十八条第四項_告知後十四日以内の申立て» w x p) := by
  unfold «第六十八条第四項_告知後十四日以内の申立て»; infer_instance

/-- 第四項（応急措置法第三条第一項本文の準用）: 参加の申立てがされ、第一審の裁判があるまでにされた。 -/
@[provision "68/4", applies "338AC0000000138:3/1",
  term "第一審の裁判があるまで" context "第三者は、第一審の裁判があるまで（" en "until the judgment of first instance"]
def «第六十八条第四項_第一審の裁判までの申立て» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») : Prop :=
  ∃ a ∈ (w.«第六十八条_参加の申立てをした日» «財産上の利益» «第三者»).toList,
    ∀ e ∈ (w.«第六十八条_第一審の裁判があつた日» «財産上の利益»).toList, a ≤ e

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») :
    Decidable («第六十八条第四項_第一審の裁判までの申立て» w x p) := by
  unfold «第六十八条第四項_第一審の裁判までの申立て»; infer_instance

/-- 第四項（応急措置法第三条第一項の準用）: 没収されるおそれのある財産を所有する第三者は、第一審の裁判があるまで、被告
事件の係属する裁判所に対し、書面により、被告事件の手続への参加を申し立てることができる。ただし、告知又は公告があつた
ときは、告知又は公告があつた日から十四日以内に限る。申立てがその期間内にされた。 -/
@[provision "68/4", applies "338AC0000000138:3/1" reading "物" "財産",
  term "没収されるおそれのある財産を所有する第三者は、第一審の裁判があるまで（略式手続又は交通事件即決裁判手続による裁判があつたときは、正式裁判の請求をすることのできる期間が経過するまでとし、この場合において、正式裁判の請求があつたときは、さらに通常の規定による第一審の裁判があるまでとする。以下同じ。）、被告事件の係属する裁判所に対し、書面により、被告事件の手続への参加を申し立てることができる。ただし、前条第一項又は第二項の規定による告知又は公告があつたときは、告知又は公告があつた日から十四日以内に限る"
    en "a third party owning property liable to forfeiture may, until the judgment of first instance, apply in writing to the court before which the criminal case is pending to participate in the proceedings; provided that where a notice or public notice has been given, only within fourteen days from it"]
def «第六十八条第四項_期間内の参加の申立て» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») : Prop :=
  «第六十八条第四項_第一審の裁判までの申立て» w «財産上の利益» «第三者» ∧
    «第六十八条第四項_告知後十四日以内の申立て» w «財産上の利益» «第三者»

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») :
    Decidable («第六十八条第四項_期間内の参加の申立て» w x p) := by
  unfold «第六十八条第四項_期間内の参加の申立て»; infer_instance

/-- 第四項（応急措置法第三条第三項ただし書の準用）: 告知後十四日の期間内に参加の申立てをしなかつたことが、申立人の
責めに帰することのできない理由によると認める（評価を要する。）。 -/
@[provision "68/4", applies "338AC0000000138:3/3",
  term "第一項ただし書に規定する期間内に参加の申立てをしなかつたことが、申立人の責めに帰することのできない理由による"
    en "the failure to apply for participation within the period under the proviso to paragraph (1) is due to reasons not attributable to the applicant" status "open"]
def «第六十八条第四項_申立ての遅れが責めに帰することのできない理由による» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») : Prop :=
  w.«第六十八条_期間内に申立てをしなかつたことが責めに帰することのできない理由による» «財産上の利益» «第三者» = true

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») :
    Decidable («第六十八条第四項_申立ての遅れが責めに帰することのできない理由による» w x p) := by
  unfold «第六十八条第四項_申立ての遅れが責めに帰することのできない理由による»; infer_instance

/-- 第四項（応急措置法第三条第四項ただし書の準用）: 没収をすることができないか又はこれを必要としない旨の検察官の意見を
相当と認める（評価を要する。）。 -/
@[provision "68/4", applies "338AC0000000138:3/4",
  term "没収をすることができないか又はこれを必要としない旨の検察官の意見を相当と認める"
    en "finds appropriate the public prosecutor's opinion that forfeiture cannot be made or is unnecessary" status "open"]
def «第六十八条第四項_検察官の意見を相当と認める» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») : Prop :=
  w.«第六十八条_没収不能又は不要の検察官の意見を相当と認める» «財産上の利益» «第三者» = true

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») :
    Decidable («第六十八条第四項_検察官の意見を相当と認める» w x p) := by
  unfold «第六十八条第四項_検察官の意見を相当と認める»; infer_instance

/-- 第四項（応急措置法第三条第三項・第四項の準用）: 参加の申立てに対して裁判所がすべき裁判（各構成子が同法の文言を用語と
する。）。 -/
@[provision "68/4"]
inductive «第六十八条_参加の申立てに対する裁判» where
  /-- 参加の申立てを棄却しなければならない（第三条第三項本文）。 -/
  | «棄却しなければならない»
  /-- 第一審の裁判があるまで参加を許すことができる（第三条第三項ただし書）。 -/
  | «参加を許すことができる»
  /-- 参加を許さなければならない（第三条第四項本文）。 -/
  | «参加を許さなければならない»
  /-- 参加の申立てを棄却することができる（第三条第四項ただし書）。 -/
  | «棄却することができる»
  deriving Repr, DecidableEq
attribute [provision "68/4", applies "338AC0000000138:3/3", term "参加の申立てを棄却しなければならない" en "must dismiss the application for participation"] «銀行法».«第六十八条_参加の申立てに対する裁判».«棄却しなければならない»
attribute [provision "68/4", applies "338AC0000000138:3/3", term "第一審の裁判があるまで参加を許すことができる" en "may permit participation until the judgment of first instance"] «銀行法».«第六十八条_参加の申立てに対する裁判».«参加を許すことができる»
attribute [provision "68/4", applies "338AC0000000138:3/4", term "申立人の参加を許さなければならない" en "must permit the applicant's participation"] «銀行法».«第六十八条_参加の申立てに対する裁判».«参加を許さなければならない»
attribute [provision "68/4", applies "338AC0000000138:3/4", term "参加の申立てを棄却することができる" en "may dismiss the application for participation"] «銀行法».«第六十八条_参加の申立てに対する裁判».«棄却することができる»

/-- 第四項（応急措置法第三条第三項の準用）: 裁判所は、参加の申立てが法令上の方式に違反し、若しくは第一項に規定する期間の
経過後にされたとき、又は没収すべき財産が申立人の所有に属しないことが明らかであるときは、参加の申立てを棄却しなければ
ならない。ただし、告知後十四日の期間内に参加の申立てをしなかつたことが、申立人の責めに帰することのできない理由によると
認めるときは、第一審の裁判があるまで参加を許すことができる。同項の裁判に当たらないとき（申立てがないときを含む。）は
none。 -/
@[provision "68/4", applies "338AC0000000138:3/3" reading "物" "財産",
  term "裁判所は、参加の申立てが法令上の方式に違反し、若しくは第一項に規定する期間の経過後にされたとき、又は没収すべき財産が申立人の所有に属しないことが明らかであるときは、参加の申立てを棄却しなければならない。ただし、第一項ただし書に規定する期間内に参加の申立てをしなかつたことが、申立人の責めに帰することのできない理由によると認めるときは、第一審の裁判があるまで参加を許すことができる"
    en "the court must dismiss an application for participation that violates the prescribed formalities or is made after the period, or where the property clearly does not belong to the applicant; provided that where the lateness is not attributable to the applicant, the court may permit participation until the judgment of first instance"]
def «第六十八条第四項_第三条第三項の裁判» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») :
    Option «第六十八条_参加の申立てに対する裁判» :=
  if (w.«第六十八条_参加の申立てをした日» «財産上の利益» «第三者»).isNone then none
  else if w.«第六十八条_参加の申立てが法令上の方式に違反する» «財産上の利益» «第三者» = true ∨
      w.«第六十八条_没収すべき財産が申立人の所有に属しないことが明らかである» «財産上の利益» «第三者» = true ∨
      ¬ «第六十八条第四項_第一審の裁判までの申立て» w «財産上の利益» «第三者» then
    some .«棄却しなければならない»
  else if ¬ «第六十八条第四項_告知後十四日以内の申立て» w «財産上の利益» «第三者» then
    if «第六十八条第四項_申立ての遅れが責めに帰することのできない理由による» w «財産上の利益» «第三者» then
      some .«参加を許すことができる»
    else some .«棄却しなければならない»
  else none

/-- 第四項（応急措置法第三条第四項の準用）: 前項の場合を除き、裁判所は、申立人の参加を許さなければならない。ただし、
没収をすることができないか又はこれを必要としない旨の検察官の意見を相当と認めるときは、参加の申立てを棄却することができる。
参加の申立てがなければ none。 -/
@[provision "68/4", applies "338AC0000000138:3/4",
  term "前項の場合を除き、裁判所は、申立人の参加を許さなければならない。ただし、没収をすることができないか又はこれを必要としない旨の検察官の意見を相当と認めるときは、参加の申立てを棄却することができる"
    en "except in the cases of the preceding paragraph, the court must permit the applicant's participation; provided that it may dismiss the application where it finds appropriate the prosecutor's opinion that forfeiture cannot be made or is unnecessary"]
def «第六十八条第四項_参加の申立てに対する裁判» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») :
    Option «第六十八条_参加の申立てに対する裁判» :=
  if (w.«第六十八条_参加の申立てをした日» «財産上の利益» «第三者»).isNone then none
  else match «第六十八条第四項_第三条第三項の裁判» w «財産上の利益» «第三者» with
  | some j => some j
  | none =>
    if «第六十八条第四項_検察官の意見を相当と認める» w «財産上の利益» «第三者» then some .«棄却することができる»
    else some .«参加を許さなければならない»

/-- 第四項（応急措置法第七条第一号の準用）: 告知又は公告があつた場合において、告知後十四日の参加の申立ての期間が経過した
とき（没収すべき財産が申立人若しくは参加人の所有に属しないことが明らかであることを理由とし、又は検察官の意見に基づいて、
参加の申立てが棄却され、又は参加を許す裁判が取り消された場合を除く。）。`d` は没収の裁判をする日。 -/
@[provision "68/4", applies "338AC0000000138:7/1/1" reading "物" "財産",
  term "第二条第一項又は第二項の規定による告知又は公告があつた場合において、第三条第一項ただし書に規定する期間が経過したとき（没収すべき財産が申立人若しくは参加人の所有に属しないことが明らかであることを理由とし、又は没収をすることができないか若しくはこれを必要としない旨の検察官の意見に基づいて、参加の申立てが棄却され、又は参加を許す裁判が取り消された場合を除く。）"
    en "where a notice or public notice has been given and the period under the proviso to Article 3(1) has elapsed (excluding cases where the application was dismissed or the permission revoked because the property clearly does not belong to the applicant or participant, or on the basis of the prosecutor's opinion)"]
def «第六十八条第四項_第七条第一号に該当する» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») (d : Date) : Prop :=
  (∃ e ∈ («第六十八条第四項_告知後の参加申立て期間の末日» w «財産上の利益» «第三者»).toList, e < d) ∧
    w.«第六十八条_所有に属しないこと又は検察官の意見により参加の申立てが棄却され又は参加を許す裁判が取り消された»
      «財産上の利益» «第三者» = false

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») (d : Date) :
    Decidable («第六十八条第四項_第七条第一号に該当する» w x p d) := by
  unfold «第六十八条第四項_第七条第一号に該当する»; infer_instance

/-- 第四項（応急措置法第七条ただし書の準用）: 次の各号のいずれかに該当する場合は、この限りでない（第三者が参加を許されていなくても没収の
裁判をすることができる。第一号: 告知後の期間の経過、第二号: 方式違反による棄却、第三号: 参加の取下げ）。`d` は没収の
裁判をする日。 -/
@[provision "68/4", applies "338AC0000000138:7/1",
  term "ただし、次の各号のいずれかに該当する場合は、この限りでない"
    en "provided that this does not apply where any of the following items applies"]
def «第六十八条第四項_第七条ただし書によりこの限りでない» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») («第三者» : Ref «民法».«人») (d : Date) : Prop :=
  «第六十八条第四項_第七条第一号に該当する» w «財産上の利益» «第三者» d ∨
    w.«第六十八条_参加の申立てが法令上の方式に違反したため棄却された» «財産上の利益» «第三者» = true ∨
    w.«第六十八条_参加の取下げがあつた» «財産上の利益» «第三者» = true

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») (p : Ref «民法».«人») (d : Date) :
    Decidable («第六十八条第四項_第七条ただし書によりこの限りでない» w x p d) := by
  unfold «第六十八条第四項_第七条ただし書によりこの限りでない»; infer_instance

/-- 第四項（応急措置法第七条の準用）: 第三者の所有に属する財産については、その第三者が参加を許されていないときは、没収の
裁判をすることができない。第一項及び第二項の規定に、準用する同条ただし書の例外を加えて、没収の言渡しの日に没収の裁判を
することができない（第一項の債権等が帰属する第三者、又は第二項の権利を有する第三者が、参加を許されておらず、ただし書の
いずれにも該当しない。）。 -/
@[provision "68/4", applies "338AC0000000138:7/1" reading "物" "財産",
  term "第三者の所有に属する財産については、その第三者が参加を許されていないときは、没収の裁判をすることができない"
    en "as to property belonging to a third party, no judgment of forfeiture may be rendered unless the third party has been permitted to participate"]
def «第六十八条第四項_没収の裁判をすることができない» (w : «第六十八条の事実»)
    («財産上の利益» : Ref «第六十三条の二の三の財産上の利益») : Prop :=
  («第六十八条第一項_没収の裁判をすることができない» w «財産上の利益» ∧
      ¬ «第六十八条第四項_第七条ただし書によりこの限りでない» w «財産上の利益»
        (w.«第六十八条_財産が帰属する者» «財産上の利益») (w.«第六十八条_没収の言渡しの日» «財産上の利益»)) ∨
    («第六十八条第二項_没収の裁判をすることができない» w «財産上の利益» ∧
      ∃ r ∈ w.«第六十三条の二の三_財産の上に存在する権利» «財産上の利益»,
        «第六十八条_参加を許されていない第三者である» w «財産上の利益» (w.«第六十三条の二の三_権利を取得した者» r) ∧
        ¬ «第六十八条第四項_第七条ただし書によりこの限りでない» w «財産上の利益» (w.«第六十三条の二の三_権利を取得した者» r)
          (w.«第六十八条_没収の言渡しの日» «財産上の利益»))

instance (w : «第六十八条の事実») (x : Ref «第六十三条の二の三の財産上の利益») :
    Decidable («第六十八条第四項_没収の裁判をすることができない» w x) := by
  unfold «第六十八条第四項_没収の裁判をすることができない»; infer_instance

end «銀行法»
