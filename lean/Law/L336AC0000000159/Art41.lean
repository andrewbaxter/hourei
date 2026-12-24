import Horei
import Law.L323AC0000000120.Organs
import Law.L411AC0000000099.Organs
import Law.L132AC0000000048.Offices
import Law.L336AC0000000159.Art40
import Law.L416AC0000000075.Bankruptcy

/-!
# 割賦販売法 第四十一条（立入検査）

第一項〜第六項（経済産業大臣・内閣総理大臣が、その職員に、各項の相手方の営業所又は事務所に立ち入り、帳簿、書類
その他の物件の検査をさせることができる場合）、第七項（職員の身分証明書の携帯・提示の義務）、第八項（立入検査の
権限は犯罪捜査のために認められたものと解釈してはならない）、第九項（内閣総理大臣の経済産業大臣への事前の協議の
義務）を符号化する。銀行法第二十五条（立入検査）と前条（報告の徴収）の書き方に倣う。

関係による符号化（`Horei.Relation`）:
* 一の立入検査は実体 `«第四十一条の立入検査»` であり、その事実（状況 `«第四十一条の立入検査の事実»`。第四十八条の
  権限の事実、行政機関の職員の事実、営業所の事実を拡張する。）として、根拠とする項（`«第四十一条の項»`）、する日、
  立ち入る場所（`Ref «商法».«営業所»`。事務所も営業所の実体で表す。）、検査が帳簿、書類その他の物件の検査であるか、
  項ごとの判断（必要な限度・特に必要。`status "open"`）、第三項〜第六項の括弧書の範囲に係るか、立入検査をする職員
  （人）と関係人（人）、職員ごとの証明書の携帯と関係人ごとの提示、犯罪捜査のためにするか、経済産業大臣に協議した日を
  問う。参照符号化の `«立入検査»`・`«根拠»`（相手方の記録を持つ構成子）・`«立入検査の事実»` の記録と
  `«第一項の相手方»`・`«第二項の相手方»` の列挙型は廃した。
* 相手方は人（`Ref «民法».«人»`）であり、各項の規則はその項の語で相手方を受け取り、その人について前条又は各条の定義を
  呼ぶ（項ごとに必要な状況を受け取る。前条と同じ。）: 第一項は本条の `«第四十一条第一項の事実»`（各条の状況を合わせる。）、
  第二項は前条第二項・第四項・第六項の相手方（「前条第二項、第四項又は第六項に規定する場合」。前条の各状況と、第四項の
  大臣が定める割合・政令で定める金額を受け取る。第四項の基準日は立入検査をする日。）、第三項は前条第七項の相手方
  （第三十五条の十六の状況）、第四項は前条第九項の受託者、第五項は前条第十項の密接関係者、第六項は前条第十二項の
  相手方（基準日は立入検査をする日）。
* 「営業所又は事務所に立ち入り」は、立ち入る場所がその相手方の置く営業所（`«商法».«営業所の事実».«置く営業所»`）で
  あること（`«営業所又は事務所に立ち入る»`）。「その職員に」は、立入検査をする職員のすべてが、その立入検査をさせる
  行政機関の職員であること（`«当該職員による»`。銀行法第二十五条と同じ。）。
* 立入検査の権限は項ごとの `Ref «第四十八条の権限»` の定数（`named% "割賦販売法第四十一条第N項の立入検査"`）とし、
  立入検査をさせる行政機関（「その職員に」の「その」）は第四十八条の `«第四十八条_行使者»` で相手方について定める（参照符号化の `«させる大臣»` に
  当たる。前条と同じく、項が名指す大臣はその権限の事実（`«権限を有する大臣»`）による。）。
* 参照符号化が前条から借りた「必要な限度において」「この法律の施行のため特に必要があると認めるとき」「特定信用情報
  提供等業務の適正な運営を確保するため特に必要があると認めるとき」は、前条の定義が報告の徴収について問うものになつた
  ため、本条で立入検査について定める（context "立入検査"）。
* 第七項: 参照符号化は義務を前各項の要件（相手方等）を満たす立入検査に限つたが、前各項は項ごとに異なる状況を受け取る
  ため、第一項〜第六項を根拠としてする立入検査（`«前各項の規定による立入検査»`）について、立入検査をする職員が、関係人
  に対して負う（証明書を携帯し提示する。期限の定めのない、立入検査の間を通じた義務。`.continuing`）。
* 第八項: 解釈規定。立入検査が犯罪捜査のためのものでないことを、第一項〜第六項の権限の範囲内であることとする。
* 第九項の協議の義務は、第二項の権限を第四十八条により行使する行政機関が、経済産業大臣に対して、立入検査をする日に
  先立つて（`.inAdvanceOf`）負う（前条第十四項と同じ形）。
* 立入検査を拒む等の罰則は第四十九条以下にあり、本条では符号化しない。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

namespace «第四十一条»

/-! ## 立入検査 -/

/-- 一の立入検査（職員に営業所又は事務所に立ち入らせ、帳簿、書類その他の物件の検査をさせること）。 -/
@[provision "41/7", term "立入検査" en "on-site inspection", entity]
structure «第四十一条の立入検査» where
  deriving Repr, DecidableEq

/-- 第四十一条の判断に必要な、立入検査に関する事実（第四十八条の権限の事実、行政機関の職員の事実、営業所の事実を
拡張する。）。 -/
@[provision "41", situation]
structure «第四十一条の立入検査の事実» extends «第四十八条の権限の事実», «国家行政組織法».«行政機関の職員の事実»,
    «破産法».«破産法第五条第一項の営業所の事実» where
  /-- その立入検査の権限（第一項〜第六項のいずれの規定による権限としてするか）。 -/
  «第四十一条_立入検査の権限» : Ref «第四十一条の立入検査» → Ref «第四十八条の権限»
  /-- 立入検査をする日（立入検査をしようとするとき）。 -/
  «第四十一条_立入検査をする日» : Ref «第四十一条の立入検査» → Date
  /-- 職員が立ち入る営業所又は事務所。 -/
  «第四十一条_立ち入る場所» : Ref «第四十一条の立入検査» → Ref «商法».«営業所»
  /-- 検査が帳簿、書類その他の物件の検査であるか。 -/
  «第四十一条_帳簿書類その他の物件の検査である» : Ref «第四十一条の立入検査» → Bool
  /-- 第一項〜第六項: この法律の施行に必要な限度において（その必要な限度において）するものであるか。 -/
  «第四十一条_必要な限度においてする» : Ref «第四十一条の立入検査» → Bool
  /-- 第二項: 内閣総理大臣が、利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者の利益を
  保護するため特に必要があると認めるか。 -/
  «第四十一条_利用者等の利益を保護するため特に必要があると認める» : Ref «第四十一条の立入検査» → Bool
  /-- 第四項・第五項: 経済産業大臣が、この法律の施行のため特に必要があると認めるか。 -/
  «第四十一条_この法律の施行のため特に必要があると認める» : Ref «第四十一条の立入検査» → Bool
  /-- 第六項: 経済産業大臣が、特定信用情報提供等業務の適正な運営を確保するため特に必要があると認めるか。 -/
  «第四十一条_特定信用情報提供等業務の適正な運営を確保するため特に必要があると認める» :
    Ref «第四十一条の立入検査» → Bool
  /-- 第三項: 検査が、クレジットカード番号等の適切な管理等の状況に係るものであるか。 -/
  «第四十一条_クレジットカード番号等の適切な管理等の状況に係る» : Ref «第四十一条の立入検査» → Bool
  /-- 第四項: 検査が、その委託を受けた包括信用購入あつせんに係る業務に係るものであるか。 -/
  «第四十一条_委託を受けた包括信用購入あつせんに係る業務に係る» : Ref «第四十一条の立入検査» → Bool
  /-- 第五項: 検査が、個別信用購入あつせん業者の第三十五条の三の五及び第三十五条の三の七本文の規定の遵守の状況に係る
  ものであるか。 -/
  «第四十一条_規定の遵守の状況に係る» : Ref «第四十一条の立入検査» → Bool
  /-- 第六項: 検査が、当該指定信用情報機関の業務又は財産に係るものであるか。 -/
  «第四十一条_指定信用情報機関の業務又は財産に係る» : Ref «第四十一条の立入検査» → Bool
  /-- 立入検査をする職員（すべて）。 -/
  «第四十一条_立入検査をする職員» : Ref «第四十一条の立入検査» → List (Ref «民法».«人»)
  /-- 第七項: その職員が、その身分を示す証明書を携帯したか。 -/
  «第四十一条_職員が身分を示す証明書を携帯した» :
    («立入検査» : Ref «第四十一条の立入検査») → («職員» : Ref «民法».«人») → Bool
  /-- 第七項: その立入検査の関係人（すべて）。 -/
  «第四十一条_関係人» : Ref «第四十一条の立入検査» → List (Ref «民法».«人»)
  /-- 第七項: その職員が、その証明書をその関係人に提示したか。 -/
  «第四十一条_職員が証明書を関係人に提示した» :
    («立入検査» : Ref «第四十一条の立入検査») → («職員» : Ref «民法».«人») → («関係人» : Ref «民法».«人») → Bool
  /-- 第八項: 立入検査が犯罪捜査のためにされるものであるか。 -/
  «第四十一条_犯罪捜査のためにする» : Ref «第四十一条の立入検査» → Bool
  /-- 第九項: その立入検査について経済産業大臣に協議した日（協議していなければ none）。 -/
  «第四十一条_経済産業大臣に協議した日» : Ref «第四十一条の立入検査» → Option Date
attribute [provision "41/8", term "立入検査の権限" en "authority for the on-site inspection (the authority under which it is conducted)"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_立入検査の権限»
attribute [provision "41/9", term "立入検査をしようとするとき" en "when it is going to conduct the on-site inspection (its date)"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_立入検査をする日»
attribute [provision "41/1", term "営業所又は事務所" en "business office or other office (entered)"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_立ち入る場所»
attribute [provision "41/1", term "帳簿、書類その他の物件の検査" en "inspection of books, documents or other articles"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_帳簿書類その他の物件の検査である»
attribute [provision "41/1", term "必要な限度において" en "to the extent necessary (on-site inspection)" status "open"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_必要な限度においてする»
attribute [provision "41/2", term "利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者の利益を保護するため特に必要があると認めるとき" actor "内閣総理大臣" en "when deemed particularly necessary to protect the interests of users, purchasers or service recipients, or recipients of designated services" status "open"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_利用者等の利益を保護するため特に必要があると認める»
attribute [provision "41/4", term "この法律の施行のため特に必要があると認めるとき" actor "経済産業大臣" en "when deemed particularly necessary for the enforcement of this Act (on-site inspection)" status "open"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_この法律の施行のため特に必要があると認める»
attribute [provision "41/6", term "特定信用情報提供等業務の適正な運営を確保するため特に必要があると認めるとき" actor "経済産業大臣" en "when deemed particularly necessary to ensure proper operation of specified credit information provision services (on-site inspection)" status "open"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_特定信用情報提供等業務の適正な運営を確保するため特に必要があると認める»
attribute [provision "41/3", term "クレジットカード番号等の適切な管理等の状況に係るもの" en "one relating to the status of appropriate management, etc. of credit card numbers, etc."] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_クレジットカード番号等の適切な管理等の状況に係る»
attribute [provision "41/4", term "その委託を受けた包括信用購入あつせんに係る業務に係るもの" en "one relating to the comprehensive credit purchase intermediation business entrusted to it"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_委託を受けた包括信用購入あつせんに係る業務に係る»
attribute [provision "41/5", term "個別信用購入あつせん業者の第三十五条の三の五及び第三十五条の三の七本文の規定の遵守の状況に係るもの" en "one relating to the status of compliance by the individual credit purchase intermediary with Article 35-3-5 and the main clause of Article 35-3-7"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_規定の遵守の状況に係る»
attribute [provision "41/6", term "当該指定信用情報機関の業務又は財産に係るもの" en "one relating to the business or property of the designated credit information agency"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_指定信用情報機関の業務又は財産に係る»
attribute [provision "41/7", term "立入検査をする職員" en "officials conducting the on-site inspection"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_立入検査をする職員»
attribute [provision "41/7", term "その身分を示す証明書を携帯し" en "carry a certificate showing their status"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_職員が身分を示す証明書を携帯した»
attribute [provision "41/7", term "関係人" en "persons concerned with the on-site inspection"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_関係人»
attribute [provision "41/7", term "関係人に提示" en "present it to the persons concerned"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_職員が証明書を関係人に提示した»
attribute [provision "41/8", term "犯罪捜査のため" en "for a criminal investigation"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_犯罪捜査のためにする»
attribute [provision "41/9", term "経済産業大臣に協議し" actor "内閣総理大臣" en "consult the Minister of Economy, Trade and Industry"] «割賦販売法».«第四十一条».«第四十一条の立入検査の事実».«第四十一条_経済産業大臣に協議した日»

/-! ## 判断を要する事項 -/

/-- 第一項等: この法律の施行に必要な限度において／その必要な限度において（判断を要する事項）。 -/
@[provision "41/1", term "必要な限度において" en "to the extent necessary (on-site inspection)"
    status "open"]
def «必要な限度においてする» (v : «第四十一条の立入検査の事実») («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  v.«第四十一条_必要な限度においてする» «立入検査» = true

instance (v : «第四十一条の立入検査の事実») (x : Ref «第四十一条の立入検査») :
    Decidable («必要な限度においてする» v x) := by
  unfold «必要な限度においてする»; infer_instance

/-- 第二項: 利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者の利益を保護するため特に
必要があると認めるとき（判断を要する事項）。 -/
@[provision "41/2", term "利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者の利益を保護するため特に必要があると認めるとき"
    actor "内閣総理大臣"
    en "when deemed particularly necessary to protect the interests of users, purchasers or service recipients, or recipients of designated services"
    status "open"]
def «利用者等の利益を保護するため特に必要がある» (v : «第四十一条の立入検査の事実»)
    («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  v.«第四十一条_利用者等の利益を保護するため特に必要があると認める» «立入検査» = true

instance (v : «第四十一条の立入検査の事実») (x : Ref «第四十一条の立入検査») :
    Decidable («利用者等の利益を保護するため特に必要がある» v x) := by
  unfold «利用者等の利益を保護するため特に必要がある»; infer_instance

/-- 第四項・第五項: この法律の施行のため特に必要があると認めるとき（判断を要する事項）。 -/
@[provision "41/4", term "この法律の施行のため特に必要があると認めるとき" actor "経済産業大臣"
    en "when deemed particularly necessary for the enforcement of this Act (on-site inspection)" status "open"]
def «この法律の施行のため特に必要がある» (v : «第四十一条の立入検査の事実»)
    («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  v.«第四十一条_この法律の施行のため特に必要があると認める» «立入検査» = true

instance (v : «第四十一条の立入検査の事実») (x : Ref «第四十一条の立入検査») :
    Decidable («この法律の施行のため特に必要がある» v x) := by
  unfold «この法律の施行のため特に必要がある»; infer_instance

/-- 第六項: 特定信用情報提供等業務の適正な運営を確保するため特に必要があると認めるとき（判断を要する事項）。 -/
@[provision "41/6", term "特定信用情報提供等業務の適正な運営を確保するため特に必要があると認めるとき"
    actor "経済産業大臣"
    en "when deemed particularly necessary to ensure proper operation of specified credit information provision services (on-site inspection)"
    status "open"]
def «特定信用情報提供等業務の適正な運営の確保のため特に必要がある» (v : «第四十一条の立入検査の事実»)
    («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  v.«第四十一条_特定信用情報提供等業務の適正な運営を確保するため特に必要があると認める» «立入検査» = true

instance (v : «第四十一条の立入検査の事実») (x : Ref «第四十一条の立入検査») :
    Decidable («特定信用情報提供等業務の適正な運営の確保のため特に必要がある» v x) := by
  unfold «特定信用情報提供等業務の適正な運営の確保のため特に必要がある»; infer_instance

/-! ## 権限 -/

/-- 第一項: 許可割賦販売業者等の営業所又は事務所に職員を立ち入らせ検査をさせる経済産業大臣の権限。 -/
@[provision "41/1", term "その職員に、許可割賦販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者、指定信用情報機関、第三十五条の三の六十一の許可を受けた者、指定受託機関、クレジットカード番号等取扱契約締結事業者又は認定割賦販売協会の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査をさせることができる"
    en "may have its officials enter the business offices or other offices of permitted installment sellers, … or certified installment sales associations and inspect books, documents or other articles"]
def «第四十一条第一項の立入検査の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第四十一条第一項の立入検査"

/-- 第二項: 許可割賦販売業者等の営業所又は事務所に職員を立ち入らせ検査をさせる内閣総理大臣の権限。 -/
@[provision "41/2", term "その職員に、許可割賦販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者又は第三十五条の三の六十一の許可を受けた者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査をさせることができる"
    en "may have its officials enter the business offices or other offices of permitted installment sellers, comprehensive or individual credit purchase intermediaries or persons permitted under Article 35-3-61 and inspect books, documents or other articles"]
def «第四十一条第二項の立入検査の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第四十一条第二項の立入検査"

/-- 第三項: クレジットカード番号等取扱業者等の営業所又は事務所に職員を立ち入らせ検査をさせる経済産業大臣の権限。 -/
@[provision "41/3", term "その職員に、クレジットカード番号等取扱業者又はクレジットカード番号等取扱受託業者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査（クレジットカード番号等の適切な管理等の状況に係るものに限る。）をさせることができる"
    en "may have its officials enter the business offices or other offices of credit card number handlers or their contractors and inspect books, documents or other articles (limited to the status of appropriate management, etc. of credit card numbers, etc.)"]
def «第四十一条第三項の立入検査の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第四十一条第三項の立入検査"

/-- 第四項: 包括信用購入あつせん業者の受託者の営業所又は事務所に職員を立ち入らせ検査をさせる経済産業大臣の権限。 -/
@[provision "41/4", term "その職員に、包括信用購入あつせん業者から包括信用購入あつせんに係る業務の委託を受けた者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査（その委託を受けた包括信用購入あつせんに係る業務に係るものに限る。）をさせることができる"
    en "may have its officials enter the business offices or other offices of persons entrusted by comprehensive credit purchase intermediaries and inspect books, documents or other articles (limited to the entrusted business)"]
def «第四十一条第四項の立入検査の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第四十一条第四項の立入検査"

/-- 第五項: 密接関係者の営業所又は事務所に職員を立ち入らせ検査をさせる経済産業大臣の権限。 -/
@[provision "41/5", term "その職員に、密接関係者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査（個別信用購入あつせん業者の第三十五条の三の五及び第三十五条の三の七本文の規定の遵守の状況に係るものに限る。）をさせることができる"
    en "may have its officials enter the business offices or other offices of closely related persons and inspect books, documents or other articles (limited to compliance with Article 35-3-5 and the main clause of Article 35-3-7)"]
def «第四十一条第五項の立入検査の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第四十一条第五項の立入検査"

/-- 第六項: 指定信用情報機関を利用する者等の営業所又は事務所に職員を立ち入らせ検査をさせる経済産業大臣の権限。 -/
@[provision "41/6", term "その職員に、加入包括信用購入あつせん業者、加入個別信用購入あつせん業者その他の指定信用情報機関を利用する者又は第三十五条の三の四十二各項の規定による委託を受けた者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査（当該指定信用情報機関の業務又は財産に係るものに限る。）をさせることができる"
    en "may have its officials enter the business offices or other offices of users of a designated credit information agency or persons entrusted under Article 35-3-42 and inspect books, documents or other articles (limited to the agency's business or property)"]
def «第四十一条第六項の立入検査の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第四十一条第六項の立入検査"

/-- 「その職員に」: 立入検査をする職員がおり、そのすべてが、その立入検査の権限をその相手方について第四十八条により
行使する行政機関の職員である。 -/
@[provision "41/1", term "その職員に" en "(have) its officials"]
def «当該職員による» (v : «第四十一条の立入検査の事実») («相手方» : Ref «民法».«人»)
    («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  v.«第四十一条_立入検査をする職員» «立入検査» ≠ [] ∧
  ∀ s ∈ v.«第四十一条_立入検査をする職員» «立入検査»,
    v.«職員である» s
      («第四十八条_行使者» v.«to第四十八条の権限の事実» (v.«第四十一条_立入検査の権限» «立入検査») «相手方») = true

instance (v : «第四十一条の立入検査の事実») (p : Ref «民法».«人») (x : Ref «第四十一条の立入検査») :
    Decidable («当該職員による» v p x) := by
  unfold «当該職員による»; infer_instance

/-- 職員が立ち入る場所が、相手方の営業所又は事務所（その者の置く営業所）である。 -/
@[provision "41/1", term "営業所又は事務所に立ち入り"
    en "enter the business office or other office (of the other party)"]
def «営業所又は事務所に立ち入る» (v : «第四十一条の立入検査の事実») («相手方» : Ref «民法».«人»)
    («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  v.«第四十一条_立ち入る場所» «立入検査» ∈ v.«置く営業所» «相手方»

instance (v : «第四十一条の立入検査の事実») (p : Ref «民法».«人») (x : Ref «第四十一条の立入検査») :
    Decidable («営業所又は事務所に立ち入る» v p x) := by
  unfold «営業所又は事務所に立ち入る»; infer_instance

/-- その職員に、相手方の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査をさせる。 -/
@[provision "41/1", term "その職員に、許可割賦販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者、指定信用情報機関、第三十五条の三の六十一の許可を受けた者、指定受託機関、クレジットカード番号等取扱契約締結事業者又は認定割賦販売協会の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査"
    en "have its officials enter the business office or other office of the other party and inspect books, documents or other articles"]
def «営業所等に立ち入り物件の検査をする» (v : «第四十一条の立入検査の事実») («相手方» : Ref «民法».«人»)
    («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  «当該職員による» v «相手方» «立入検査» ∧ «営業所又は事務所に立ち入る» v «相手方» «立入検査» ∧
  v.«第四十一条_帳簿書類その他の物件の検査である» «立入検査» = true

instance (v : «第四十一条の立入検査の事実») (p : Ref «民法».«人») (x : Ref «第四十一条の立入検査») :
    Decidable («営業所等に立ち入り物件の検査をする» v p x) := by
  unfold «営業所等に立ち入り物件の検査をする»; infer_instance

/-! ## 相手方 -/

/-- 第一項の相手方の判断に必要な、各条の状況（許可割賦販売業者・指定受託機関（第十八条の三）、包括信用購入あつせん
業者・クレジットカード番号等取扱契約締結事業者・認定割賦販売協会（第三十五条の十八）、個別信用購入あつせん業者、
指定信用情報機関、第三十五条の三の六十一の許可を受けた者）。 -/
@[provision "41/1", situation]
structure «第四十一条第一項の事実» extends «認定割賦販売協会の事実», «第十八条の三».«第十八条の三の事実»,
    «個別信用購入あつせん業者の事実», «前払式特定取引業の事実», «指定信用情報機関の事実» where

/-- 第一項: 許可割賦販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者、指定信用情報機関、第三十五条の三
の六十一の許可を受けた者、指定受託機関、クレジットカード番号等取扱契約締結事業者又は認定割賦販売協会（指定信用情報
機関であるかは基準日に判断する。）。 -/
@[provision "41/1", term "許可割賦販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者、指定信用情報機関、第三十五条の三の六十一の許可を受けた者、指定受託機関、クレジットカード番号等取扱契約締結事業者又は認定割賦販売協会"
    en "permitted installment sellers, comprehensive credit purchase intermediaries, individual credit purchase intermediaries, designated credit information agencies, persons permitted under Article 35-3-61, designated trust institutions, credit card number handling contract concluding businesses or certified installment sales associations"]
def «第一項の相手方に当たる» («基準日» : Date) (w : «第四十一条第一項の事実») («相手方» : Ref «民法».«人») : Prop :=
  «割賦販売法».«許可割賦販売業者» w.«to前払式割賦販売の事実» «相手方» ∨
  «割賦販売法».«包括信用購入あつせん業者» w.«to包括信用購入あつせん業者の事実» «相手方» ∨
  «割賦販売法».«個別信用購入あつせん業者» w.«to個別信用購入あつせん業者の事実» «相手方» ∨
  «割賦販売法».«指定信用情報機関» «基準日» w.«to指定信用情報機関の事実» «相手方» ∨
  «第三十五条の三の六十二».«許可を受けた者» w.«to前払式特定取引業の事実» «相手方» ∨
  «割賦販売法».«指定受託機関» w.«to第十八条の三の事実» «相手方» ∨
  «割賦販売法».«クレジットカード番号等取扱契約締結事業者» w.«to第三十五条の十七の二の事実» «相手方» ∨
  «割賦販売法».«認定割賦販売協会» w.«to認定割賦販売協会の事実» «相手方»

instance (d : Date) (w : «第四十一条第一項の事実») (p : Ref «民法».«人») : Decidable («第一項の相手方に当たる» d w p) := by
  unfold «第一項の相手方に当たる»; infer_instance

/-- 第二項の相手方（前条第二項、第四項又は第六項の相手方）の判断に必要な事実。 -/
@[provision "41/2", situation]
structure «第四十一条第二項の相手方の事実» extends «第四十条».«第四十条第四項の相手方の事実»,
    «第四十条».«第四十条第六項の事実» where

/-- 第二項: 前条第二項、第四項又は第六項に規定する場合（その相手方が、前条第二項、第四項又は第六項の相手方に当たる。
前条第四項の相手方は基準日に判断する。同項の大臣が定める割合・政令で定める金額は引数。）。 -/
@[provision "41/2", term "前条第二項、第四項又は第六項に規定する場合"
    en "a case specified in paragraph (2), (4) or (6) of the preceding Article"]
def «第二項の相手方に当たる» («基準日» : Date) («大臣が定める割合» : Rat) («極度額の上限として政令で定める金額» : Nat)
    (w : «第四十一条第二項の相手方の事実») («相手方» : Ref «民法».«人») : Prop :=
  «第四十条».«第二項の相手方に当たる» w.«to第二十条の二の事実» «相手方» ∨
  «第四十条».«第四項の相手方に当たる» «基準日» «大臣が定める割合» «極度額の上限として政令で定める金額»
    w.«to第四十条第四項の相手方の事実» «相手方» ∨
  «第四十条».«第六項の相手方に当たる» w.«to第四十条第六項の事実» «相手方»

instance (d : Date) (r : Rat) (g : Nat) (w : «第四十一条第二項の相手方の事実») (p : Ref «民法».«人») :
    Decidable («第二項の相手方に当たる» d r g w p) := by
  unfold «第二項の相手方に当たる»; infer_instance


/-! ## 各項の事実 -/

/-- 第一項の判断に必要な事実（相手方の事実と立入検査の事実を合わせたもの）。 -/
@[provision "41/1", situation]
structure «第四十一条第一項の立入検査の事実» extends «第四十一条第一項の事実», «第四十一条の立入検査の事実» where

/-- 第二項の判断に必要な事実（相手方の事実と立入検査の事実を合わせたもの）。 -/
@[provision "41/2", situation]
structure «第四十一条第二項の立入検査の事実» extends «第四十一条第二項の相手方の事実», «第四十一条の立入検査の事実» where

/-- 第三項の判断に必要な事実（相手方の事実と立入検査の事実を合わせたもの）。 -/
@[provision "41/3", situation]
structure «第四十一条第三項の立入検査の事実» extends «第三十五条の十六の事実», «第四十一条の立入検査の事実» where

/-- 第四項の判断に必要な事実（相手方の事実と立入検査の事実を合わせたもの）。 -/
@[provision "41/4", situation]
structure «第四十一条第四項の立入検査の事実» extends «第四十条».«第四十条第九項の事実», «第四十一条の立入検査の事実» where

/-- 第五項の判断に必要な事実（相手方の事実と立入検査の事実を合わせたもの）。 -/
@[provision "41/5", situation]
structure «第四十一条第五項の立入検査の事実» extends «第四十条».«第四十条第十項の事実», «第四十一条の立入検査の事実» where

/-- 第六項の判断に必要な事実（相手方の事実と立入検査の事実を合わせたもの）。 -/
@[provision "41/6", situation]
structure «第四十一条第六項の立入検査の事実» extends «第四十条».«第四十条第十二項の事実», «第四十一条の立入検査の事実» where

/-! ## 第一項〜第六項 -/

/-- 第一項: 経済産業大臣は、この法律の施行に必要な限度において、その職員に、許可割賦販売業者、…又は認定割賦販売
協会の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査をさせることができる。 -/
@[provision "41/1", term "経済産業大臣は、この法律の施行に必要な限度において、その職員に、許可割賦販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者、指定信用情報機関、第三十五条の三の六十一の許可を受けた者、指定受託機関、クレジットカード番号等取扱契約締結事業者又は認定割賦販売協会の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査をさせることができる"
    en "the Minister of Economy, Trade and Industry may, to the extent necessary for the enforcement of this Act, have its officials enter the business offices or other offices of permitted installment sellers, … or certified installment sales associations and inspect books, documents or other articles"]
def «第一項_立入検査をさせることができる» (w : «第四十一条第一項の立入検査の事実»)
    («相手方» : Ref «民法».«人») («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  w.«to第四十一条の立入検査の事実».«第四十一条_立入検査の権限» «立入検査» = «第四十一条第一項の立入検査の権限» ∧
  «第一項の相手方に当たる» (w.«to第四十一条の立入検査の事実».«第四十一条_立入検査をする日» «立入検査») w.«to第四十一条第一項の事実» «相手方» ∧
  «必要な限度においてする» w.«to第四十一条の立入検査の事実» «立入検査» ∧ «営業所等に立ち入り物件の検査をする» w.«to第四十一条の立入検査の事実» «相手方» «立入検査»

instance (w : «第四十一条第一項の立入検査の事実») (p : Ref «民法».«人»)
    (x : Ref «第四十一条の立入検査») : Decidable («第一項_立入検査をさせることができる» w p x) := by
  unfold «第一項_立入検査をさせることができる»; infer_instance

/-- 第二項: 内閣総理大臣は、前条第二項、第四項又は第六項に規定する場合において利用者又は購入者若しくは役務の提供を
受ける者若しくは指定役務の提供を受ける者の利益を保護するため特に必要があると認めるときは、その必要な限度において、
その職員に、許可割賦販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者又は第三十五条の三の六十一の許可を
受けた者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査をさせることができる（前条第四項の相手方の基準日
は立入検査をする日。）。 -/
@[provision "41/2", term "内閣総理大臣は、前条第二項、第四項又は第六項に規定する場合において利用者又は購入者若しくは役務の提供を受ける者若しくは指定役務の提供を受ける者の利益を保護するため特に必要があると認めるときは、その必要な限度において、その職員に、許可割賦販売業者、包括信用購入あつせん業者、個別信用購入あつせん業者又は第三十五条の三の六十一の許可を受けた者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査をさせることができる"
    en "the Prime Minister may, in a case specified in paragraph (2), (4) or (6) of the preceding Article, when deeming it particularly necessary to protect the interests of users, purchasers or service recipients, or recipients of designated services, have its officials, to the extent necessary, enter the business offices or other offices of the persons listed and inspect books, documents or other articles"]
def «第二項_立入検査をさせることができる» («大臣が定める割合» : Rat) («極度額の上限として政令で定める金額» : Nat)
    (w : «第四十一条第二項の立入検査の事実») («相手方» : Ref «民法».«人») («立入検査» : Ref «第四十一条の立入検査») :
    Prop :=
  w.«to第四十一条の立入検査の事実».«第四十一条_立入検査の権限» «立入検査» = «第四十一条第二項の立入検査の権限» ∧
  «第二項の相手方に当たる» (w.«to第四十一条の立入検査の事実».«第四十一条_立入検査をする日» «立入検査») «大臣が定める割合»
    «極度額の上限として政令で定める金額» w.«to第四十一条第二項の相手方の事実» «相手方» ∧
  «利用者等の利益を保護するため特に必要がある» w.«to第四十一条の立入検査の事実» «立入検査» ∧ «必要な限度においてする» w.«to第四十一条の立入検査の事実» «立入検査» ∧
  «営業所等に立ち入り物件の検査をする» w.«to第四十一条の立入検査の事実» «相手方» «立入検査»

instance (r : Rat) (g : Nat) (w : «第四十一条第二項の立入検査の事実») (p : Ref «民法».«人») (x : Ref «第四十一条の立入検査») :
    Decidable («第二項_立入検査をさせることができる» r g w p x) := by
  unfold «第二項_立入検査をさせることができる»; infer_instance

/-- 第三項: 経済産業大臣は、この法律の施行に必要な限度において、その職員に、クレジットカード番号等取扱業者（包括信用
購入あつせん業者を除く。）又はクレジットカード番号等取扱受託業者の営業所又は事務所に立ち入り、帳簿、書類その他の物件
の検査（クレジットカード番号等の適切な管理等の状況に係るものに限る。）をさせることができる。 -/
@[provision "41/3", term "経済産業大臣は、この法律の施行に必要な限度において、その職員に、クレジットカード番号等取扱業者又はクレジットカード番号等取扱受託業者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査（クレジットカード番号等の適切な管理等の状況に係るものに限る。）をさせることができる"
    en "the Minister of Economy, Trade and Industry may, to the extent necessary for the enforcement of this Act, have its officials enter the business offices or other offices of credit card number handlers or their contractors and inspect books, documents or other articles (limited to the management of credit card numbers, etc.)"]
def «第三項_立入検査をさせることができる» (w : «第四十一条第三項の立入検査の事実»)
    («相手方» : Ref «民法».«人») («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  w.«to第四十一条の立入検査の事実».«第四十一条_立入検査の権限» «立入検査» = «第四十一条第三項の立入検査の権限» ∧
  «第四十条».«第七項の相手方に当たる» w.«to第三十五条の十六の事実» «相手方» ∧
  «必要な限度においてする» w.«to第四十一条の立入検査の事実» «立入検査» ∧ «営業所等に立ち入り物件の検査をする» w.«to第四十一条の立入検査の事実» «相手方» «立入検査» ∧
  w.«to第四十一条の立入検査の事実».«第四十一条_クレジットカード番号等の適切な管理等の状況に係る» «立入検査» = true

instance (w : «第四十一条第三項の立入検査の事実») (p : Ref «民法».«人»)
    (x : Ref «第四十一条の立入検査») : Decidable («第三項_立入検査をさせることができる» w p x) := by
  unfold «第三項_立入検査をさせることができる»; infer_instance

/-- 第四項: 経済産業大臣は、この法律の施行のため特に必要があると認めるときは、その必要な限度において、その職員に、
包括信用購入あつせん業者から包括信用購入あつせんに係る業務の委託を受けた者の営業所又は事務所に立ち入り、帳簿、書類
その他の物件の検査（その委託を受けた包括信用購入あつせんに係る業務に係るものに限る。）をさせることができる。 -/
@[provision "41/4", term "経済産業大臣は、この法律の施行のため特に必要があると認めるときは、その必要な限度において、その職員に、包括信用購入あつせん業者から包括信用購入あつせんに係る業務の委託を受けた者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査（その委託を受けた包括信用購入あつせんに係る業務に係るものに限る。）をさせることができる"
    en "the Minister of Economy, Trade and Industry may, when deeming it particularly necessary for the enforcement of this Act, have its officials, to the extent necessary, enter the business offices or other offices of persons entrusted by comprehensive credit purchase intermediaries and inspect books, documents or other articles (limited to the entrusted business)"]
def «第四項_立入検査をさせることができる» (w : «第四十一条第四項の立入検査の事実»)
    («包括信用購入あつせん業者» «委託を受けた者» : Ref «民法».«人») («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  w.«to第四十一条の立入検査の事実».«第四十一条_立入検査の権限» «立入検査» = «第四十一条第四項の立入検査の権限» ∧
  «第四十条».«包括信用購入あつせん業者から業務の委託を受けた者» w.«to第四十条第九項の事実» «包括信用購入あつせん業者» «委託を受けた者» ∧
  «この法律の施行のため特に必要がある» w.«to第四十一条の立入検査の事実» «立入検査» ∧ «必要な限度においてする» w.«to第四十一条の立入検査の事実» «立入検査» ∧
  «営業所等に立ち入り物件の検査をする» w.«to第四十一条の立入検査の事実» «委託を受けた者» «立入検査» ∧ w.«to第四十一条の立入検査の事実».«第四十一条_委託を受けた包括信用購入あつせんに係る業務に係る» «立入検査» = true

instance (w : «第四十一条第四項の立入検査の事実») (p q : Ref «民法».«人»)
    (x : Ref «第四十一条の立入検査») : Decidable («第四項_立入検査をさせることができる» w p q x) := by
  unfold «第四項_立入検査をさせることができる»; infer_instance

/-- 第五項: 経済産業大臣は、この法律の施行のため特に必要があると認めるときは、その必要な限度において、その職員に、
密接関係者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査（個別信用購入あつせん業者の第三十五条の三の五
及び第三十五条の三の七本文の規定の遵守の状況に係るものに限る。）をさせることができる。 -/
@[provision "41/5", term "経済産業大臣は、この法律の施行のため特に必要があると認めるときは、その必要な限度において、その職員に、密接関係者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査（個別信用購入あつせん業者の第三十五条の三の五及び第三十五条の三の七本文の規定の遵守の状況に係るものに限る。）をさせることができる"
    en "the Minister of Economy, Trade and Industry may, when deeming it particularly necessary for the enforcement of this Act, have its officials, to the extent necessary, enter the business offices or other offices of closely related persons and inspect books, documents or other articles (limited to compliance with Article 35-3-5 and the main clause of Article 35-3-7)"]
def «第五項_立入検査をさせることができる» (w : «第四十一条第五項の立入検査の事実»)
    («個別信用購入あつせん業者» «密接関係者» : Ref «民法».«人») («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  w.«to第四十一条の立入検査の事実».«第四十一条_立入検査の権限» «立入検査» = «第四十一条第五項の立入検査の権限» ∧
  «第四十条».«密接関係者» w.«to第四十条第十項の事実» «個別信用購入あつせん業者» «密接関係者» ∧
  «この法律の施行のため特に必要がある» w.«to第四十一条の立入検査の事実» «立入検査» ∧ «必要な限度においてする» w.«to第四十一条の立入検査の事実» «立入検査» ∧
  «営業所等に立ち入り物件の検査をする» w.«to第四十一条の立入検査の事実» «密接関係者» «立入検査» ∧ w.«to第四十一条の立入検査の事実».«第四十一条_規定の遵守の状況に係る» «立入検査» = true

instance (w : «第四十一条第五項の立入検査の事実») (a p : Ref «民法».«人»)
    (x : Ref «第四十一条の立入検査») : Decidable («第五項_立入検査をさせることができる» w a p x) := by
  unfold «第五項_立入検査をさせることができる»; infer_instance

/-- 第六項: 経済産業大臣は、特定信用情報提供等業務の適正な運営を確保するため特に必要があると認めるときは、その必要な
限度において、その職員に、加入包括信用購入あつせん業者、…又は第三十五条の三の四十二各項の規定による委託を受けた者の
営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査（当該指定信用情報機関の業務又は財産に係るものに限る。）を
させることができる（相手方の基準日は立入検査をする日。）。 -/
@[provision "41/6", term "経済産業大臣は、特定信用情報提供等業務の適正な運営を確保するため特に必要があると認めるときは、その必要な限度において、その職員に、加入包括信用購入あつせん業者、加入個別信用購入あつせん業者その他の指定信用情報機関を利用する者又は第三十五条の三の四十二各項の規定による委託を受けた者の営業所又は事務所に立ち入り、帳簿、書類その他の物件の検査（当該指定信用情報機関の業務又は財産に係るものに限る。）をさせることができる"
    en "the Minister of Economy, Trade and Industry may, when deeming it particularly necessary to ensure proper operation of specified credit information provision services, have its officials, to the extent necessary, enter the business offices or other offices of users of a designated credit information agency or persons entrusted under Article 35-3-42 and inspect books, documents or other articles (limited to the agency's business or property)"]
def «第六項_立入検査をさせることができる» (w : «第四十一条第六項の立入検査の事実»)
    («指定信用情報機関» «相手方» : Ref «民法».«人») («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  w.«to第四十一条の立入検査の事実».«第四十一条_立入検査の権限» «立入検査» = «第四十一条第六項の立入検査の権限» ∧
  «第四十条».«第十二項の相手方に当たる» (w.«to第四十一条の立入検査の事実».«第四十一条_立入検査をする日» «立入検査») w.«to第四十条第十二項の事実» «指定信用情報機関» «相手方» ∧
  «特定信用情報提供等業務の適正な運営の確保のため特に必要がある» w.«to第四十一条の立入検査の事実» «立入検査» ∧
  «必要な限度においてする» w.«to第四十一条の立入検査の事実» «立入検査» ∧ «営業所等に立ち入り物件の検査をする» w.«to第四十一条の立入検査の事実» «相手方» «立入検査» ∧
  w.«to第四十一条の立入検査の事実».«第四十一条_指定信用情報機関の業務又は財産に係る» «立入検査» = true

instance (w : «第四十一条第六項の立入検査の事実») (m p : Ref «民法».«人»)
    (x : Ref «第四十一条の立入検査») : Decidable («第六項_立入検査をさせることができる» w m p x) := by
  unfold «第六項_立入検査をさせることができる»; infer_instance

/-- 第一項から第六項までの規定による立入検査の権限（その立入検査の権限が第一項〜第六項のいずれかの権限である。）。 -/
@[provision "41/8", term "第一項から第六項までの規定による立入検査の権限"
    en "authority for on-site inspection under paragraphs (1) to (6)"]
def «前各項の規定による立入検査» (v : «第四十一条の立入検査の事実») («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  v.«第四十一条_立入検査の権限» «立入検査» ∈ [«第四十一条第一項の立入検査の権限», «第四十一条第二項の立入検査の権限»,
    «第四十一条第三項の立入検査の権限», «第四十一条第四項の立入検査の権限», «第四十一条第五項の立入検査の権限»,
    «第四十一条第六項の立入検査の権限»]

instance (v : «第四十一条の立入検査の事実») (x : Ref «第四十一条の立入検査») :
    Decidable («前各項の規定による立入検査» v x) := by
  unfold «前各項の規定による立入検査»; infer_instance

/-! ## 第七項 -/

/-- 第七項: 前各項の規定により立入検査をする職員は、その身分を示す証明書を携帯し、関係人に提示しなければならない
（その職員が、その関係人に対して負う、立入検査の間を通じた義務）。 -/
@[provision "41/7", term "前各項の規定により立入検査をする職員は、その身分を示す証明書を携帯し、関係人に提示しなければならない"
    en "officials conducting an on-site inspection under the preceding paragraphs must carry a certificate showing their status and present it to the persons concerned"]
def «第七項の義務» (v : «第四十一条の立入検査の事実») («職員» «関係人» : Ref «民法».«人»)
    («立入検査» : Ref «第四十一条の立入検査») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «前各項の規定による立入検査» v «立入検査» ∧ «職員» ∈ v.«第四十一条_立入検査をする職員» «立入検査» ∧
      «関係人» ∈ v.«第四十一条_関係人» «立入検査» then
    some { obligor := .person «職員», owedTo := .person «関係人», deadline := .continuing }
  else none

/-- 第七項の義務を満たす: 立入検査をするすべての職員が、証明書を携帯し、すべての関係人に提示した。 -/
@[provision "41/7"]
def «第七項の義務を満たす» (v : «第四十一条の立入検査の事実») («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  ∀ s ∈ v.«第四十一条_立入検査をする職員» «立入検査», ∀ r ∈ v.«第四十一条_関係人» «立入検査»,
    ∀ _d ∈ («第七項の義務» v s r «立入検査»).toList,
      v.«第四十一条_職員が身分を示す証明書を携帯した» «立入検査» s = true ∧
      v.«第四十一条_職員が証明書を関係人に提示した» «立入検査» s r = true

instance (v : «第四十一条の立入検査の事実») (x : Ref «第四十一条の立入検査») :
    Decidable («第七項の義務を満たす» v x) := by
  unfold «第七項の義務を満たす»; infer_instance

/-! ## 第八項 -/

/-- 第八項: 第一項から第六項までの規定による立入検査の権限は、犯罪捜査のために認められたものと解釈してはならない。
この定義は、当該立入検査がこれらの規定による立入検査であつて犯罪捜査のためのものでない（禁止に反しない）ことをいう。 -/
@[provision "41/8", term "第一項から第六項までの規定による立入検査の権限は、犯罪捜査のために認められたものと解釈してはならない"
    en "the authority for on-site inspection under paragraphs (1) to (6) must not be construed as granted for criminal investigation"]
def «第八項_立入検査の権限は犯罪捜査のために認められたものと解釈してはならない» (v : «第四十一条の立入検査の事実») («立入検査» : Ref «第四十一条の立入検査») :
    Prop :=
  «前各項の規定による立入検査» v «立入検査» ∧ v.«第四十一条_犯罪捜査のためにする» «立入検査» = false

instance (v : «第四十一条の立入検査の事実») (x : Ref «第四十一条の立入検査») :
    Decidable («第八項_立入検査の権限は犯罪捜査のために認められたものと解釈してはならない» v x) := by
  unfold «第八項_立入検査の権限は犯罪捜査のために認められたものと解釈してはならない»; infer_instance

/-! ## 第九項 -/

/-- 第九項: 内閣総理大臣は、第二項の規定による立入検査をしようとするときは、あらかじめ、経済産業大臣に協議しなければ
ならない（第二項の権限を第四十八条により行使する行政機関が、経済産業大臣に対して、立入検査をする日に先立つて）。 -/
@[provision "41/9", term "内閣総理大臣は、第二項の規定による立入検査をしようとするときは、あらかじめ、経済産業大臣に協議しなければならない"
    en "the Prime Minister must consult the Minister of Economy, Trade and Industry in advance when going to conduct an on-site inspection under paragraph (2)"]
def «第九項の協議義務» (v : «第四十一条の立入検査の事実») («相手方» : Ref «民法».«人»)
    («立入検査» : Ref «第四十一条の立入検査») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if v.«第四十一条_立入検査の権限» «立入検査» = «第四十一条第二項の立入検査の権限» then
    some { obligor := .organ («第四十八条_行使者» v.«to第四十八条の権限の事実» «第四十一条第二項の立入検査の権限» «相手方»)
           owedTo := .organ «経済産業省設置法».«経済産業大臣»
           deadline := .inAdvanceOf (v.«第四十一条_立入検査をする日» «立入検査») }
  else none

/-- 第九項の義務を満たす: 立入検査をする日に先立つて協議した。 -/
@[provision "41/9"]
def «第九項の協議義務を満たす» (v : «第四十一条の立入検査の事実») («相手方» : Ref «民法».«人»)
    («立入検査» : Ref «第四十一条の立入検査») : Prop :=
  ∀ d ∈ («第九項の協議義務» v «相手方» «立入検査»).toList,
    ∃ f ∈ (v.«第四十一条_経済産業大臣に協議した日» «立入検査»).toList, d.deadline.metBy f false = true

instance (v : «第四十一条の立入検査の事実») (p : Ref «民法».«人») (x : Ref «第四十一条の立入検査») :
    Decidable («第九項の協議義務を満たす» v p x) := by
  unfold «第九項の協議義務を満たす»; infer_instance

end «第四十一条»

end «割賦販売法»
