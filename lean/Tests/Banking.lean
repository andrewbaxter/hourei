import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_61
import Law.L356AC0000000059.Art52_61_6

/-!
# Tests for the Banking Act encoding

Concrete applicants run through the encoded rules with `decide`, a few general
properties proven, then the corpus-wide checks and the export. Relational
encoding: persons are `Ref «民法».«人»`, acts of 電子決済等代行業 are `Ref «行為»`,
and every fact is a function of them in a situation.
-/

open Horei «銀行法»

namespace «Tests_Banking»

/-- A clean domestic corporation applying on 2026-12-04. -/
def «基準日» : Date := ⟨2026, 12, 4⟩

def «清廉な役員» : «自然人» := {
  «破産手続開始の決定を受けて復権を得ない» := false
  «拘禁刑以上の刑の執行終了等の日» := none
  «処分前三十日以内に役員であった法人の登録取消し処分» := []
  «命令前三十日以内に役員であった法人の廃止命令» := [] }

def «内国法人» : «民法».«人» := { «種別» := .«内国法人» }
def «外国法人» : «民法».«人» := { «種別» := .«外国法人» }
def «個人» : «民法».«人» := { «種別» := .«個人» }
def «人格のない社団» : «民法».«人» := { «種別» := .«法人でない社団又は財団» }

/-- The terms other instruments borrow partition a person's kind. -/
example : «民法».«法人» «内国法人» ∧ ¬ «民法».«外国法人» «内国法人» ∧ ¬ «民法».«個人» «内国法人» := by decide
example : «民法».«法人» «外国法人» ∧ «民法».«外国法人» «外国法人» ∧ ¬ «民法».«個人» «外国法人» := by decide
example : ¬ «民法».«法人» «個人» ∧ ¬ «民法».«外国法人» «個人» ∧ «民法».«個人» «個人» := by decide
/-- An association without legal personality is neither an individual nor a corporation. -/
example : ¬ «民法».«法人» «人格のない社団» ∧ ¬ «民法».«個人» «人格のない社団» := by decide

/-- An individual is never a 法人, and a 外国法人 is always a 法人: the contradictory
answers a flat pair of yes/no inputs allowed cannot be written down. (The converse
of the first no longer holds: a 法人でない社団又は財団 is neither.) -/
theorem «個人は法人でない» (p : «民法».«人») (h : «民法».«個人» p) : ¬ «民法».«法人» p := by
  cases p with | mk k => cases k <;> simp_all [«民法».«個人», «民法».«法人»]

theorem «外国法人は法人» (p : «民法».«人») (h : «民法».«外国法人» p) : «民法».«法人» p := by
  unfold «民法».«外国法人» at h; unfold «民法».«法人»; exact Or.inr h

def «個人申請者の事実» : «個人である申請者の事実» := {
  «外国に住所を有する» := false
  «日本における代理人を定めている» := false }

/-! ### 登録の拒否（関係による符号化）

The applicant and its officers are persons of one situation; every fact is
asked of a person. -/

def «申請者» : Ref «民法».«人» := ⟨0⟩
def «役員甲» : Ref «民法».«人» := ⟨1⟩
def «役員乙» : Ref «民法».«人» := ⟨2⟩

/-- A clean domestic corporation with two clean officers. -/
def «清廉な法人» : «登録の申請に関する事実» where
  «国内に住所を有する» := fun _ => true
  «国内に居所を有する» := fun _ => false
  «日本の国籍を有する» := fun _ => true
  «住所が知れない» := fun _ => false
  «居所» := fun _ => none
  «準拠法を定める法律に従いその者の住所地法によるべき» := fun _ => false
  «この法律その他の法律の規定により成立した» := fun _ => true
  «設立の日» := fun _ => none
  «この法律その他の法律の定めるところによる» := fun _ => true
  «外国である» := fun _ => false
  «国の行政区画である» := fun _ => false
  «外国会社である» := fun _ => false
  «法律又は条約の規定により認許された» := fun _ => false
  «外国人が享有することのできない» := fun _ => false
  «法律又は条約中に特別の規定がある» := fun _ => false
  «この法律その他の法令の定めるところにより登記をした» := fun _ => false
  «死亡した日» := fun _ => none
  «この状況の人» := []
  «生活の本拠» := fun _ => none
  «就いている地位» := fun _ _ => []
  «地位を退いた日» := fun _ _ _ => none
  «常務に従事する» := fun _ _ => false
  «職務を行うべき者» := fun _ _ _ => false
  «職務を行うべき者を退いた日» := fun _ _ _ => none
  «外国の団体である» := fun _ => false
  «法人の職員である» := fun _ _ => false
  «職員の職を退いた日» := fun _ _ => none
  «解散した日» := fun _ => none
  «金融機関としての種類» := fun _ => .«いずれでもない»
  «合併により消滅した日» := fun _ => none
  «債務を負う» := fun _ _ => false
  «公的主体としての別» := fun _ => .«その他の者»
  «人としての事実» := fun _ => «内国法人»
  «内閣府令で定める基準に適合する財産的基礎を有する» := fun _ => true
  «適正かつ確実に遂行する体制の整備が行われている» := fun _ => true
  «受けた登録取消し処分» := fun _ => []
  «受けた廃止命令» := fun _ => []
  «受けた罰金刑» := fun _ => []
  «日本における代表者を定めている» := fun _ => true
  «役員» := fun p => if p = «申請者» then [«役員甲», «役員乙»] else []
  «自然人としての事実» := fun _ => «清廉な役員»
  «個人である申請者としての事実» := fun _ => «個人申請者の事実»
  «第五十二条の六十一の五_職務を適正に執行できない者として内閣府令で定める者» := fun _ => false
  «第五十二条の六十一の五_業を適正に行えない者として内閣府令で定める者» := fun _ => false
  «申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある» := fun _ => false

example : ¬ «登録拒否事由» «基準日» «清廉な法人» «申請者» := by decide

/-- Same corporation, but one officer's prison sentence ended four years ago. -/
def «前科のある役員» : «自然人» :=
  { «清廉な役員» with «拘禁刑以上の刑の執行終了等の日» := some ⟨2022, 12, 4⟩ }

def «前科役員法人» : «登録の申請に関する事実» :=
  { «清廉な法人» with «自然人としての事実» := fun r => if r = «役員乙» then «前科のある役員» else «清廉な役員» }

example : «登録拒否事由» «基準日» «前科役員法人» «申請者» := by decide

/-- Five years and a day later the same officer is no longer a ground. -/
def «前科役員のみの法人» : «登録の申請に関する事実» :=
  { «前科役員法人» with «役員» := fun p => if p = «申請者» then [«役員乙»] else [] }

example : ¬ «登録拒否事由» ⟨2027, 12, 5⟩ «前科役員のみの法人» «申請者» := by decide

/-- The officer's record is the officer's: it is no ground against an applicant
whose officers do not include them. -/
example : ¬ «登録拒否事由» «基準日»
    { «前科役員法人» with «役員» := fun p => if p = «申請者» then [«役員甲»] else [] } «申請者» := by decide

/-- One person's facts serve every role they play: the same officer, applying
as an individual, is caught by 第三号ハ on the same record. -/
example : «第三号該当» «基準日» { «前科役員法人» with «人としての事実» := fun _ => «個人» } «役員乙» := by decide

/-- A foreign corporation without a representative in Japan is refused. -/
def «外国法人_代表者なし» : «登録の申請に関する事実» :=
  { «清廉な法人» with
    «人としての事実» := fun _ => «外国法人»
    «日本における代表者を定めている» := fun _ => false }

example : «登録拒否事由» «基準日» «外国法人_代表者なし» «申請者» := by decide

/-- A domestic corporation is not asked for a representative in Japan: the
same missing representative is no ground for it. -/
example : ¬ «登録拒否事由» «基準日» { «外国法人_代表者なし» with «人としての事実» := fun _ => «内国法人» } «申請者» := by decide

/-- An individual applicant who lives abroad with no agent in Japan is refused,
and the corporate-only grounds do not fire for them. -/
def «在外個人_代理人なし» : «登録の申請に関する事実» :=
  { «清廉な法人» with
    «人としての事実» := fun _ => «個人»
    «個人である申請者としての事実» := fun _ => { «個人申請者の事実» with «外国に住所を有する» := true } }

example : «登録拒否事由» «基準日» «在外個人_代理人なし» «申請者» := by decide
example : «第三号該当» «基準日» «在外個人_代理人なし» «申請者» := by decide

/-- Facts on the side that does not apply never matter: an individual whose
"officers" include a disqualified person is not caught by 第二号, and a
corporation whose individual-side facts say "lives abroad, no agent" is not
caught by 第三号. -/
example : ¬ «第二号該当» «基準日» { «前科役員法人» with «人としての事実» := fun _ => «個人» } «申請者» := by decide
example : ¬ «第三号該当» «基準日» { «在外個人_代理人なし» with «人としての事実» := fun _ => «内国法人» } «申請者» := by decide
example : ¬ «登録拒否事由» «基準日» { «在外個人_代理人なし» with «人としての事実» := fun _ => «内国法人» } «申請者» := by decide

/-- 第三号ロ and 第三号ハ each suffice for an individual. -/
example : «登録拒否事由» «基準日»
    { «清廉な法人» with
      «人としての事実» := fun _ => «個人»
      «第五十二条の六十一の五_業を適正に行えない者として内閣府令で定める者» := fun _ => true } «申請者» := by decide
example : «登録拒否事由» «基準日»
    { «清廉な法人» with
      «人としての事実» := fun _ => «個人»
      «自然人としての事実» := fun _ => «前科のある役員» } «申請者» := by decide
example : ¬ «登録拒否事由» «基準日» { «清廉な法人» with «人としての事実» := fun _ => «個人» } «申請者» := by decide

/-! ### 電子決済等代行業（第二条第二十一項）と登録（第五十二条の六十一の二）

The business is a person's; what it does is a list of acts, each an entity
with its own facts. -/

/-- The business operator. -/
def «業者» : Ref «民法».«人» := ⟨0⟩
/-- Relaying payment instructions for depositors. -/
def «指図伝達» : Ref «行為» := ⟨0⟩
/-- The same relay, but carved out by the ordinance. -/
def «除外された指図伝達» : Ref «行為» := ⟨1⟩

/-- A business relaying payment instructions for depositors, unregistered; the
second act is the same relay but excluded by the ordinance. Each case below sets
the facts of the act it examines. -/
def «代行の事実» : «電子決済等代行業の事実» where
  «国内に住所を有する» := fun _ => true
  «国内に居所を有する» := fun _ => false
  «日本の国籍を有する» := fun _ => true
  «住所が知れない» := fun _ => false
  «居所» := fun _ => none
  «準拠法を定める法律に従いその者の住所地法によるべき» := fun _ => false
  «この法律その他の法律の規定により成立した» := fun _ => true
  «設立の日» := fun _ => none
  «この法律その他の法律の定めるところによる» := fun _ => true
  «外国である» := fun _ => false
  «国の行政区画である» := fun _ => false
  «外国会社である» := fun _ => false
  «法律又は条約の規定により認許された» := fun _ => false
  «外国人が享有することのできない» := fun _ => false
  «法律又は条約中に特別の規定がある» := fun _ => false
  «この法律その他の法令の定めるところにより登記をした» := fun _ => false
  «死亡した日» := fun _ => none
  «この状況の人» := []
  «生活の本拠» := fun _ => none
  «就いている地位» := fun _ _ => []
  «地位を退いた日» := fun _ _ _ => none
  «常務に従事する» := fun _ _ => false
  «職務を行うべき者» := fun _ _ _ => false
  «職務を行うべき者を退いた日» := fun _ _ _ => none
  «外国の団体である» := fun _ => false
  «法人の職員である» := fun _ _ => false
  «職員の職を退いた日» := fun _ _ => none
  «解散した日» := fun _ => none
  «金融機関としての種類» := fun _ => .«いずれでもない»
  «合併により消滅した日» := fun _ => none
  «債務を負う» := fun _ _ => false
  «公的主体としての別» := fun _ => .«その他の者»
  «人としての事実» := fun _ => «内国法人»
  «会社である» := fun _ => true
  «株式会社である» := fun _ => true
  «一般社団法人である» := fun _ => false
  «総株主又は総出資者の議決権の数» := fun _ => 0
  «特別清算事件の管轄に関し議決権を有するものとみなされる株式についての議決権の数» := fun _ => 0
  «営む行為» := fun _ => [«指図伝達»]
  «委託をした者の別» := fun _ => some .«預金者»
  «電子情報処理組織を使用する» := fun _ => true
  «為替取引の指図の伝達を受け銀行に伝達する» := fun _ => true
  «指図の内容のみの伝達である» := fun _ => false
  «内容のみの伝達が内閣府令で定める方法による» := fun _ => false
  «口座情報を銀行から取得し預金者等に提供する» := fun _ => false
  «内閣府令で定める除外行為に該当する» := fun x => x == «除外された指図伝達»
  «第五十二条の六十一の二の登録を受けている» := fun _ => false
  «第五十二条の六十一の十九の認定を受けている» := fun _ => false

/-- A business relaying payment instructions for depositors is 電子決済等代行業,
and an unregistered one breaches 52-61-2. -/
example : «電子決済等代行業» «代行の事実» «業者» := by decide
example : ¬ «登録義務を満たす» «代行の事実» «業者» := by decide
example : «登録義務を満たす» { «代行の事実» with «第五十二条の六十一の二の登録を受けている» := fun _ => true } «業者» := by
  decide

/-- Relaying only the content of an instruction counts only by the ordinance's
method; when the whole instruction is relayed the method is not asked. -/
example : ¬ «第一号行為» { «代行の事実» with «指図の内容のみの伝達である» := fun _ => true } «指図伝達» := by decide
example : «第一号行為» { «代行の事実» with
    «指図の内容のみの伝達である» := fun _ => true
    «内容のみの伝達が内閣府令で定める方法による» := fun _ => true } «指図伝達» := by decide

/-- A depositor is also a 預金者等: one answer serves both items, and an
installment-savings-only customer reaches item (ii) but not item (i). -/
example : «預金者等の委託を受けている» «代行の事実» «指図伝達» := by decide
example : ¬ «第一号行為» { «代行の事実» with «委託をした者の別» := fun _ => some .«定期積金等のみの預金者等» } «指図伝達» := by
  decide
example : «第二号行為» { «代行の事実» with
    «委託をした者の別» := fun _ => some .«定期積金等のみの預金者等»
    «口座情報を銀行から取得し預金者等に提供する» := fun _ => true } «指図伝達» := by decide

/-- The ordinance carve-out removes an act from the definition. -/
example : ¬ «電子決済等代行業» { «代行の事実» with «営む行為» := fun _ => [«除外された指図伝達»] } «業者» := by decide

/-- Relational: the business is the operator's. Another person of the same
situation who performs none of the acts is not in the business. -/
example : ¬ «電子決済等代行業» { «代行の事実» with
    «営む行為» := fun p => if p = «業者» then [«指図伝達»] else [] } ⟨5⟩ := by decide

/-- General property: the carve-out never creates liability. -/
theorem «除外行為は業を構成しない» (w : «電子決済等代行業の事実») (p : Ref «民法».«人»)
    (h : ∀ x ∈ w.«営む行為» p, «除外行為» w x) : ¬ «電子決済等代行業» w p := by
  intro ⟨y, hy, hyu⟩
  exact hyu.2 (h y hy)

/-- General property: a clean record can only be refused on the non-record grounds. -/
theorem «処分歴なし法人の拒否事由» (d : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人»)
    («h法人» : (w.«人としての事実» p).«種別» = .«内国法人»)
    («h役員» : w.«役員» p = [])
    («h処分» : w.«受けた登録取消し処分» p = []) («h命令» : w.«受けた廃止命令» p = []) («h罰金» : w.«受けた罰金刑» p = [])
    («h虚偽» : w.«申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある» p = false) :
    «登録拒否事由» d w p ↔ («イ_財産的基礎を有しない» w p ∨ «ロ_体制の整備が行われていない» w p) := by
  simp [«登録拒否事由», «第五十二条の六十一の五_登録申請書等の重要な虚偽記載等», «第一号該当», «第二号該当», «第三号該当»,
        «欠格事由に該当する役員がある», «第二号イ_外国法人であつて日本における代表者を定めていない者», «ハ_五年内の登録取消し»,
        «ニ_五年内の廃止命令», «ホ_五年内の罰金刑», «民法».«法人», «民法».«外国法人», «民法».«個人»,
        «h法人», «h役員», «h処分», «h命令», «h罰金», «h虚偽»]

/-! ## Vectors for the IR interpreter

The same cases as above, recorded as data so the interpreter can be checked
against Lean's evaluation. -/

def «登録業者の事実» : «電子決済等代行業の事実» :=
  { «代行の事実» with «第五十二条の六十一の二の登録を受けている» := fun _ => true }

#vector «登録拒否事由» «基準日» «清廉な法人» «申請者»
#vector «登録拒否事由» «基準日» «前科役員法人» «申請者»
#vector «登録拒否事由» ⟨2027, 12, 5⟩ «前科役員のみの法人» «申請者»
#vector «登録拒否事由» «基準日» «外国法人_代表者なし» «申請者»
#vector «登録拒否事由» «基準日» «在外個人_代理人なし» «申請者»
#vector «登録拒否事由» «基準日» { «外国法人_代表者なし» with «人としての事実» := fun _ => «内国法人» } «申請者»
#vector «第二号該当» «基準日» { «前科役員法人» with «人としての事実» := fun _ => «個人» } «申請者»
#vector «第三号該当» «基準日» «在外個人_代理人なし» «申請者»
#vector «第三号該当» «基準日» { «在外個人_代理人なし» with «人としての事実» := fun _ => «内国法人» } «申請者»
#vector «登録拒否事由» «基準日» { «清廉な法人» with «人としての事実» := fun _ => «個人» } «申請者»
#vector «第三号該当» «基準日» { «前科役員法人» with «人としての事実» := fun _ => «個人» } «役員乙»
#vector «民法».«法人» «内国法人»
#vector «民法».«法人» «外国法人»
#vector «民法».«法人» «個人»
#vector «民法».«法人» «人格のない社団»
#vector «民法».«外国法人» «内国法人»
#vector «民法».«外国法人» «外国法人»
#vector «民法».«個人» «個人»
#vector «民法».«個人» «外国法人»
#vector «電子決済等代行業» «代行の事実» «業者»
#vector «電子決済等代行業» { «代行の事実» with «営む行為» := fun _ => [«除外された指図伝達»] } «業者»
#vector «電子決済等代行業» { «代行の事実» with «営む行為» := fun _ => [] } «業者»
#vector «登録義務を満たす» «代行の事実» «業者»
#vector «登録義務を満たす» «登録業者の事実» «業者»
#vector «第一号行為» «代行の事実» «指図伝達»
#vector «第二号行為» «代行の事実» «指図伝達»
#vector «第一号行為» { «代行の事実» with «指図の内容のみの伝達である» := fun _ => true } «指図伝達»
#vector «第一号行為» { «代行の事実» with «委託をした者の別» := fun _ => some .«定期積金等のみの預金者等» } «指図伝達»
#vector «第二号行為» { «代行の事実» with
  «委託をした者の別» := fun _ => some .«定期積金等のみの預金者等»
  «口座情報を銀行から取得し預金者等に提供する» := fun _ => true } «指図伝達»
#vector «ハ_五年内の登録取消し» «基準日» [⟨.«銀行法の登録の取消し», ⟨2022, 1, 1⟩⟩]
#vector «ハ_五年内の登録取消し» «基準日» [⟨.«外国法令による同種の登録の取消し», ⟨2021, 12, 4⟩⟩]
-- 民法 第百四十条・第百四十三条: five years from 4 December 2021 run from the
-- 5th and end on 4 December 2026, which is still within them.
example : «ハ_五年内の登録取消し» ⟨2026, 12, 4⟩ [⟨.«外国法令による同種の登録の取消し», ⟨2021, 12, 4⟩⟩] := by decide
example : ¬ «ハ_五年内の登録取消し» ⟨2026, 12, 5⟩ [⟨.«外国法令による同種の登録の取消し», ⟨2021, 12, 4⟩⟩] := by decide
#vector «ハ_五年内の登録取消し» ⟨2026, 12, 5⟩ [⟨.«外国法令による同種の登録の取消し», ⟨2021, 12, 4⟩⟩]
def «完全な法人申請書» : «登録申請書» := {
  «商号名称又は氏名を記載» := true
  «役員の氏名を記載» := true
  «営業所又は事務所の名称及び所在地を記載» := true
  «欠格事由非該当の誓約書を添付» := true
  «定款及び登記事項証明書を添付» := true
  «業務の内容及び方法を記載した書類を添付» := true }


/-- 第五十二条の六十一の三: 登録を受けようとする内国法人（«申請者»）が、すべて記載・添付した申請書を提出した。
第一項第四号・第二項第四号の内閣府令で定める事項・書類は申請者についての事実として問う。 -/
def «法人申請の事実» : «第五十二条の六十一の三の登録申請の事実» where
  «国内に住所を有する» := fun _ => true
  «国内に居所を有する» := fun _ => false
  «日本の国籍を有する» := fun _ => true
  «住所が知れない» := fun _ => false
  «居所» := fun _ => none
  «準拠法を定める法律に従いその者の住所地法によるべき» := fun _ => false
  «この法律その他の法律の規定により成立した» := fun _ => true
  «設立の日» := fun _ => none
  «この法律その他の法律の定めるところによる» := fun _ => true
  «外国である» := fun _ => false
  «国の行政区画である» := fun _ => false
  «外国会社である» := fun _ => false
  «法律又は条約の規定により認許された» := fun _ => false
  «外国人が享有することのできない» := fun _ => false
  «法律又は条約中に特別の規定がある» := fun _ => false
  «この法律その他の法令の定めるところにより登記をした» := fun _ => false
  «死亡した日» := fun _ => none
  «この状況の人» := []
  «生活の本拠» := fun _ => none
  «就いている地位» := fun _ _ => []
  «地位を退いた日» := fun _ _ _ => none
  «常務に従事する» := fun _ _ => false
  «職務を行うべき者» := fun _ _ _ => false
  «職務を行うべき者を退いた日» := fun _ _ _ => none
  «外国の団体である» := fun _ => false
  «法人の職員である» := fun _ _ => false
  «職員の職を退いた日» := fun _ _ => none
  «解散した日» := fun _ => none
  «金融機関としての種類» := fun _ => .«いずれでもない»
  «合併により消滅した日» := fun _ => none
  «債務を負う» := fun _ _ => false
  «公的主体としての別» := fun _ => .«その他の者»
  «人としての事実» := fun _ => «内国法人»
  «第五十二条の六十一の三_登録を受けようとする» := fun _ => true
  «第五十二条の六十一の三_登録申請書と添付書類» := fun _ => «完全な法人申請書»
  «第五十二条の六十一の三_内閣府令で定める事項を記載した» := fun _ => true
  «第五十二条の六十一の三_内閣府令で定める書類を添付した» := fun _ => true
  «第五十二条の六十一の三_登録申請書を内閣総理大臣に提出した» := fun _ => true

#vector «登録申請書の記載事項を満たす» «法人申請の事実» «申請者»
#vector «添付書類を満たす» «法人申請の事実» «申請者»
#vector «登録申請書の記載事項を満たす» { «法人申請の事実» with
  «第五十二条の六十一の三_登録申請書と添付書類» := fun _ => { «完全な法人申請書» with «役員の氏名を記載» := false } } «申請者»
#vector «添付書類を満たす» { «法人申請の事実» with
  «第五十二条の六十一の三_登録申請書と添付書類» := fun _ => { «完全な法人申請書» with «役員の氏名を記載» := false } } «申請者»
#vector «登録申請書の記載事項を満たす» { «法人申請の事実» with
  «人としての事実» := fun _ => «外国法人»
  «第五十二条の六十一の三_登録申請書と添付書類» := fun _ => { «完全な法人申請書» with «定款及び登記事項証明書を添付» := false } } «申請者»
#vector «添付書類を満たす» { «法人申請の事実» with
  «人としての事実» := fun _ => «外国法人»
  «第五十二条の六十一の三_登録申請書と添付書類» := fun _ => { «完全な法人申請書» with «定款及び登記事項証明書を添付» := false } } «申請者»
#vector «登録申請書の記載事項を満たす» { «法人申請の事実» with
  «人としての事実» := fun _ => «個人»
  «第五十二条の六十一の三_登録申請書と添付書類» := fun _ =>
    { «完全な法人申請書» with «役員の氏名を記載» := false, «定款及び登記事項証明書を添付» := false } } «申請者»
#vector «添付書類を満たす» { «法人申請の事実» with
  «人としての事実» := fun _ => «個人»
  «第五十二条の六十一の三_登録申請書と添付書類» := fun _ =>
    { «完全な法人申請書» with «役員の氏名を記載» := false, «定款及び登記事項証明書を添付» := false } } «申請者»
#vector «登録申請書の記載事項を満たす» { «法人申請の事実» with «第五十二条の六十一の三_内閣府令で定める書類を添付した» := fun _ => false } «申請者»
#vector «添付書類を満たす» { «法人申請の事実» with «第五十二条の六十一の三_内閣府令で定める書類を添付した» := fun _ => false } «申請者»
-- 第一項第四号「その他内閣府令で定める事項」は申請者ごとの事実: 役員甲 の申請書だけが欠く。
#vector «登録申請書の記載事項を満たす» { «法人申請の事実» with
  «第五十二条の六十一の三_内閣府令で定める事項を記載した» := fun p => p != «役員甲» } «申請者»
#vector «登録申請書の記載事項を満たす» { «法人申請の事実» with
  «第五十二条の六十一の三_内閣府令で定める事項を記載した» := fun p => p != «役員甲» } «役員甲»

end «Tests_Banking»
