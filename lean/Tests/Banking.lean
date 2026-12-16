import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_61
import Law.L356AC0000000059.Art52_61_6

/-!
# Tests for the Banking Act encoding

Concrete applicants run through the encoded rules with `decide`, a few general
properties proven, then the corpus-wide checks and the export.
-/

open Horei «銀行法»

/-- A clean domestic corporation applying on 2026-12-04. -/
def «基準日» : Date := ⟨2026, 12, 4⟩

def «清廉な役員» : «自然人» := {
  «職務を適正に執行できない者として内閣府令で定める者» := false
  «破産手続開始の決定を受けて復権を得ない» := false
  «拘禁刑以上の刑の執行終了等の日» := none
  «処分前三十日以内に役員であった法人の登録取消し処分» := []
  «命令前三十日以内に役員であった法人の廃止命令» := []
  «受けた登録取消し処分» := []
  «受けた廃止命令» := []
  «受けた罰金刑» := [] }

def «内国法人» : «民法».«人» := { «種別» := .«内国法人» }
def «外国法人» : «民法».«人» := { «種別» := .«外国法人» }
def «個人» : «民法».«人» := { «種別» := .«個人» }

/-- The terms other instruments borrow partition a person's kind. -/
example : «民法».«法人» «内国法人» ∧ ¬ «民法».«外国法人» «内国法人» ∧ ¬ «民法».«個人» «内国法人» := by decide
example : «民法».«法人» «外国法人» ∧ «民法».«外国法人» «外国法人» ∧ ¬ «民法».«個人» «外国法人» := by decide
example : ¬ «民法».«法人» «個人» ∧ ¬ «民法».«外国法人» «個人» ∧ «民法».«個人» «個人» := by decide

/-- 個人 is exactly "not a 法人", and a 外国法人 is always a 法人: the contradictory
answers a flat pair of yes/no inputs allowed cannot be written down. -/
theorem «個人は法人でない» (p : «民法».«人») : «民法».«個人» p ↔ ¬ «民法».«法人» p := by
  cases p with | mk k => cases k <;> simp [«民法».«個人», «民法».«法人»]

theorem «外国法人は法人» (p : «民法».«人») (h : «民法».«外国法人» p) : «民法».«法人» p := by
  unfold «民法».«外国法人» at h; unfold «民法».«法人»; exact Or.inr h

def «個人申請者の事実» : «個人である申請者の事実» := {
  «外国に住所を有する» := false
  «日本における代理人を定めている» := false
  «業を適正に行えない者として内閣府令で定める者» := false
  «本人» := «清廉な役員» }

/-! ### 登録の拒否（関係による符号化）

The applicant and its officers are persons of one situation; every fact is
asked of a person. -/

def «申請者» : Ref «民法».«人» := ⟨0⟩
def «役員甲» : Ref «民法».«人» := ⟨1⟩
def «役員乙» : Ref «民法».«人» := ⟨2⟩

/-- A clean domestic corporation with two clean officers. -/
def «清廉な法人» : «登録の申請に関する事実» where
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
  «申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある» := fun _ => false

example : «登録を拒否されない» «基準日» «清廉な法人» «申請者» := by decide

/-- Same corporation, but one officer's prison sentence ended four years ago. -/
def «前科のある役員» : «自然人» :=
  { «清廉な役員» with «拘禁刑以上の刑の執行終了等の日» := some ⟨2022, 12, 4⟩ }

def «前科役員法人» : «登録の申請に関する事実» :=
  { «清廉な法人» with «自然人としての事実» := fun r => if r = «役員乙» then «前科のある役員» else «清廉な役員» }

example : «登録拒否事由» «基準日» «前科役員法人» «申請者» := by decide

/-- Five years and a day later the same officer is no longer a ground. -/
def «前科役員のみの法人» : «登録の申請に関する事実» :=
  { «前科役員法人» with «役員» := fun p => if p = «申請者» then [«役員乙»] else [] }

example : «登録を拒否されない» ⟨2027, 12, 5⟩ «前科役員のみの法人» «申請者» := by decide

/-- The officer's record is the officer's: it is no ground against an applicant
whose officers do not include them. -/
example : «登録を拒否されない» «基準日»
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
example : «登録を拒否されない» «基準日» { «外国法人_代表者なし» with «人としての事実» := fun _ => «内国法人» } «申請者» := by decide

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
example : «登録を拒否されない» «基準日» { «在外個人_代理人なし» with «人としての事実» := fun _ => «内国法人» } «申請者» := by decide

/-- 第三号ロ and 第三号ハ each suffice for an individual. -/
example : «登録拒否事由» «基準日»
    { «清廉な法人» with
      «人としての事実» := fun _ => «個人»
      «個人である申請者としての事実» := fun _ =>
        { «個人申請者の事実» with «業を適正に行えない者として内閣府令で定める者» := true } } «申請者» := by decide
example : «登録拒否事由» «基準日»
    { «清廉な法人» with
      «人としての事実» := fun _ => «個人»
      «自然人としての事実» := fun _ => «前科のある役員» } «申請者» := by decide
example : «登録を拒否されない» «基準日» { «清廉な法人» with «人としての事実» := fun _ => «個人» } «申請者» := by decide

/-- A business relaying payment instructions for depositors is 電子決済等代行業,
and an unregistered one breaches 52-61-2. -/
def «指図伝達» : «行為» := {
  «委託者» := .«預金者»
  «電子情報処理組織を使用する» := true
  «為替取引の指図の伝達を受け銀行に伝達する» := true
  «指図の内容のみの伝達である» := false
  «内容のみの伝達が内閣府令で定める方法による» := false
  «口座情報を銀行から取得し預金者等に提供する» := false
  «内閣府令で定める除外行為に該当する» := false }

example : «電子決済等代行業» [«指図伝達»] := by decide
example : ¬ «登録義務を満たす» { «第五十二条の六十一の二の登録を受けている» := false, «営む行為» := [«指図伝達»] } := by decide
example : «登録義務を満たす» { «第五十二条の六十一の二の登録を受けている» := true, «営む行為» := [«指図伝達»] } := by decide

/-- Relaying only the content of an instruction counts only by the ordinance's
method; when the whole instruction is relayed the method is not asked. -/
example : ¬ «第一号行為» { «指図伝達» with «指図の内容のみの伝達である» := true } := by decide
example : «第一号行為» { «指図伝達» with
    «指図の内容のみの伝達である» := true, «内容のみの伝達が内閣府令で定める方法による» := true } := by decide

/-- A depositor is also a 預金者等: one answer serves both items, and an
installment-savings-only customer reaches item (ii) but not item (i). -/
example : «預金者等の委託を受けている» «指図伝達» := by decide
example : ¬ «第一号行為» { «指図伝達» with «委託者» := .«定期積金等のみの預金者等» } := by decide
example : «第二号行為» { «指図伝達» with
    «委託者» := .«定期積金等のみの預金者等», «口座情報を銀行から取得し預金者等に提供する» := true } := by decide

/-- The ordinance carve-out removes an act from the definition. -/
example : ¬ «電子決済等代行業» [{ «指図伝達» with «内閣府令で定める除外行為に該当する» := true }] := by decide

/-- General property: the carve-out never creates liability. -/
theorem «除外行為は業を構成しない» (x : «行為») (h : «除外行為» x) : ¬ «電子決済等代行業» [x] := by
  intro ⟨y, hy, hyu⟩
  simp at hy
  subst hy
  exact hyu.2 h

/-- General property: a clean record can only be refused on the non-record grounds. -/
theorem «処分歴なし法人の拒否事由» (d : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人»)
    («h法人» : (w.«人としての事実» p).«種別» = .«内国法人»)
    («h役員» : w.«役員» p = [])
    («h処分» : w.«受けた登録取消し処分» p = []) («h命令» : w.«受けた廃止命令» p = []) («h罰金» : w.«受けた罰金刑» p = [])
    («h虚偽» : w.«申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある» p = false) :
    «登録拒否事由» d w p ↔ («イ_財産的基礎を有しない» w p ∨ «ロ_体制の整備が行われていない» w p) := by
  simp [«登録拒否事由», «第五十二条の六十一の五_登録申請書等の重要な虚偽記載等», «第一号該当», «第二号該当», «第三号該当»,
        «欠格事由に該当する役員がある», «ハ_五年内の登録取消し»,
        «ニ_五年内の廃止命令», «ホ_五年内の罰金刑», «民法».«法人», «民法».«外国法人», «民法».«個人»,
        «h法人», «h役員», «h処分», «h命令», «h罰金», «h虚偽»]

/-! ## Vectors for the IR interpreter

The same cases as above, recorded as data so the interpreter can be checked
against Lean's evaluation. -/

def «未登録業者» : «者» := { «第五十二条の六十一の二の登録を受けている» := false, «営む行為» := [«指図伝達»] }
def «登録業者» : «者» := { «第五十二条の六十一の二の登録を受けている» := true, «営む行為» := [«指図伝達»] }
def «除外された指図伝達» : «行為» := { «指図伝達» with «内閣府令で定める除外行為に該当する» := true }

#vector «登録を拒否されない» «基準日» «清廉な法人» «申請者»
#vector «登録拒否事由» «基準日» «清廉な法人» «申請者»
#vector «登録拒否事由» «基準日» «前科役員法人» «申請者»
#vector «登録を拒否されない» ⟨2027, 12, 5⟩ «前科役員のみの法人» «申請者»
#vector «登録拒否事由» «基準日» «外国法人_代表者なし» «申請者»
#vector «登録拒否事由» «基準日» «在外個人_代理人なし» «申請者»
#vector «登録を拒否されない» «基準日» { «外国法人_代表者なし» with «人としての事実» := fun _ => «内国法人» } «申請者»
#vector «第二号該当» «基準日» { «前科役員法人» with «人としての事実» := fun _ => «個人» } «申請者»
#vector «第三号該当» «基準日» «在外個人_代理人なし» «申請者»
#vector «第三号該当» «基準日» { «在外個人_代理人なし» with «人としての事実» := fun _ => «内国法人» } «申請者»
#vector «登録を拒否されない» «基準日» { «清廉な法人» with «人としての事実» := fun _ => «個人» } «申請者»
#vector «第三号該当» «基準日» { «前科役員法人» with «人としての事実» := fun _ => «個人» } «役員乙»
#vector «民法».«法人» «内国法人»
#vector «民法».«法人» «外国法人»
#vector «民法».«法人» «個人»
#vector «民法».«外国法人» «内国法人»
#vector «民法».«外国法人» «外国法人»
#vector «民法».«個人» «個人»
#vector «民法».«個人» «外国法人»
#vector «電子決済等代行業» [«指図伝達»]
#vector «電子決済等代行業» [«除外された指図伝達»]
#vector «電子決済等代行業» []
#vector «登録義務を満たす» «未登録業者»
#vector «登録義務を満たす» «登録業者»
#vector «第一号行為» «指図伝達»
#vector «第二号行為» «指図伝達»
#vector «第一号行為» { «指図伝達» with «指図の内容のみの伝達である» := true }
#vector «第一号行為» { «指図伝達» with «委託者» := .«定期積金等のみの預金者等» }
#vector «第二号行為» { «指図伝達» with «委託者» := .«定期積金等のみの預金者等», «口座情報を銀行から取得し預金者等に提供する» := true }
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
  «内閣府令で定める事項を記載» := true
  «欠格事由非該当の誓約書を添付» := true
  «定款及び登記事項証明書を添付» := true
  «業務の内容及び方法を記載した書類を添付» := true
  «内閣府令で定める書類を添付» := true }

#vector «登録申請書が要件を満たす» «内国法人» «完全な法人申請書»
#vector «登録申請書が要件を満たす» «内国法人» { «完全な法人申請書» with «役員の氏名を記載» := false }
#vector «登録申請書が要件を満たす» «外国法人» { «完全な法人申請書» with «定款及び登記事項証明書を添付» := false }
#vector «登録申請書が要件を満たす» «個人» { «完全な法人申請書» with «役員の氏名を記載» := false, «定款及び登記事項証明書を添付» := false }
#vector «登録申請書が要件を満たす» «内国法人» { «完全な法人申請書» with «内閣府令で定める書類を添付» := false }
