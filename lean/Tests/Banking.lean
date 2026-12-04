import Law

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

def «清廉な法人» : «登録申請者» := {
  «法人である» := true
  «外国法人である» := false
  «日本における代表者を定めている» := true
  «役員» := [«清廉な役員», «清廉な役員»]
  «外国に住所を有する» := false
  «日本における代理人を定めている» := false
  «業を適正に行えない者として内閣府令で定める者» := false
  «個人としての事実» := none
  «内閣府令で定める基準に適合する財産的基礎を有する» := true
  «適正かつ確実に遂行する体制の整備が行われている» := true
  «受けた登録取消し処分» := []
  «受けた廃止命令» := []
  «受けた罰金刑» := []
  «申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある» := false }

example : «登録を拒否されない» «基準日» «清廉な法人» := by decide

/-- Same corporation, but one officer's prison sentence ended four years ago. -/
def «前科のある役員» : «自然人» :=
  { «清廉な役員» with «拘禁刑以上の刑の執行終了等の日» := some ⟨2022, 12, 4⟩ }

example : «登録拒否事由» «基準日» { «清廉な法人» with «役員» := [«清廉な役員», «前科のある役員»] } := by decide

/-- Five years and a day later the same officer is no longer a ground. -/
example : «登録を拒否されない» ⟨2027, 12, 5⟩ { «清廉な法人» with «役員» := [«前科のある役員»] } := by decide

/-- A foreign corporation without a representative in Japan is refused. -/
example : «登録拒否事由» «基準日»
    { «清廉な法人» with «外国法人である» := true, «日本における代表者を定めている» := false } := by decide

/-- An individual applicant who lives abroad with no agent in Japan is refused,
and the corporate-only grounds do not fire for them. -/
example : «登録拒否事由» «基準日»
    { «清廉な法人» with «法人である» := false, «個人としての事実» := some «清廉な役員»,
                     «外国に住所を有する» := true } := by decide

example : ¬ «第二号該当» «基準日» { «清廉な法人» with «法人である» := false } := by decide

/-- A business relaying payment instructions for depositors is 電子決済等代行業,
and an unregistered one breaches 52-61-2. -/
def «指図伝達» : «行為» := {
  «預金口座の預金者の委託を受けている» := true
  «預金等口座の預金者等の委託を受けている» := false
  «電子情報処理組織を使用する» := true
  «為替取引の指図の伝達を受け銀行に伝達する» := true
  «指図の内容のみの伝達は内閣府令で定める方法による» := true
  «口座情報を銀行から取得し預金者等に提供する» := false
  «内閣府令で定める除外行為に該当する» := false }

example : «電子決済等代行業» [«指図伝達»] := by decide
example : ¬ «登録義務を満たす» { «第五十二条の六十一の二の登録を受けている» := false, «営む行為» := [«指図伝達»] } := by decide
example : «登録義務を満たす» { «第五十二条の六十一の二の登録を受けている» := true, «営む行為» := [«指図伝達»] } := by decide

/-- The ordinance carve-out removes an act from the definition. -/
example : ¬ «電子決済等代行業» [{ «指図伝達» with «内閣府令で定める除外行為に該当する» := true }] := by decide

/-- General property: the carve-out never creates liability. -/
theorem «除外行為は業を構成しない» (x : «行為») (h : «除外行為» x) : ¬ «電子決済等代行業» [x] := by
  intro ⟨y, hy, hyu⟩
  simp at hy
  subst hy
  exact hyu.2 h

/-- General property: a clean record can only be refused on the non-record grounds. -/
theorem «処分歴なし法人の拒否事由» (d : Date) (x : «登録申請者»)
    («h法人» : x.«法人である» = true)
    («h代表» : x.«外国法人である» = false)
    («h役員» : x.«役員» = [])
    («h処分» : x.«受けた登録取消し処分» = []) («h命令» : x.«受けた廃止命令» = []) («h罰金» : x.«受けた罰金刑» = [])
    («h虚偽» : x.«申請書等に重要事項の虚偽記載又は重要事実の記載欠落がある» = false) :
    «登録拒否事由» d x ↔ («イ_財産的基礎を有しない» x ∨ «ロ_体制の整備が行われていない» x) := by
  simp [«登録拒否事由», «第一号該当», «第二号該当», «第三号該当», «ハ_五年内の登録取消し»,
        «ニ_五年内の廃止命令», «ホ_五年内の罰金刑», «h法人», «h代表», «h役員», «h処分», «h命令», «h罰金», «h虚偽»]

/-! ## Vectors for the IR interpreter

The same cases as above, recorded as data so the interpreter can be checked
against Lean's evaluation. -/

def «前科役員法人» : «登録申請者» := { «清廉な法人» with «役員» := [«清廉な役員», «前科のある役員»] }
def «外国法人_代表者なし» : «登録申請者» :=
  { «清廉な法人» with «外国法人である» := true, «日本における代表者を定めている» := false }
def «在外個人_代理人なし» : «登録申請者» :=
  { «清廉な法人» with «法人である» := false, «個人としての事実» := some «清廉な役員», «外国に住所を有する» := true }
def «未登録業者» : «者» := { «第五十二条の六十一の二の登録を受けている» := false, «営む行為» := [«指図伝達»] }
def «登録業者» : «者» := { «第五十二条の六十一の二の登録を受けている» := true, «営む行為» := [«指図伝達»] }
def «除外された指図伝達» : «行為» := { «指図伝達» with «内閣府令で定める除外行為に該当する» := true }

#vector «登録を拒否されない» «基準日» «清廉な法人»
#vector «登録拒否事由» «基準日» «清廉な法人»
#vector «登録拒否事由» «基準日» «前科役員法人»
#vector «登録を拒否されない» ⟨2027, 12, 5⟩ { «清廉な法人» with «役員» := [«前科のある役員»] }
#vector «登録拒否事由» «基準日» «外国法人_代表者なし»
#vector «登録拒否事由» «基準日» «在外個人_代理人なし»
#vector «第二号該当» «基準日» { «清廉な法人» with «法人である» := false }
#vector «第三号該当» «基準日» «在外個人_代理人なし»
#vector «電子決済等代行業» [«指図伝達»]
#vector «電子決済等代行業» [«除外された指図伝達»]
#vector «電子決済等代行業» []
#vector «登録義務を満たす» «未登録業者»
#vector «登録義務を満たす» «登録業者»
#vector «第一号行為» «指図伝達»
#vector «第二号行為» «指図伝達»
#vector «ハ_五年内の登録取消し» «基準日» [⟨.«銀行法の登録の取消し», ⟨2022, 1, 1⟩⟩]
#vector «ハ_五年内の登録取消し» «基準日» [⟨.«外国法令による同種の登録の取消し», ⟨2021, 12, 4⟩⟩]
def «完全な法人申請書» : «登録申請書» := {
  «法人である» := true
  «商号名称又は氏名を記載» := true
  «役員の氏名を記載» := true
  «営業所又は事務所の名称及び所在地を記載» := true
  «内閣府令で定める事項を記載» := true
  «欠格事由非該当の誓約書を添付» := true
  «定款及び登記事項証明書を添付» := true
  «業務の内容及び方法を記載した書類を添付» := true
  «内閣府令で定める書類を添付» := true }

#vector «登録申請書が要件を満たす» «完全な法人申請書»
#vector «登録申請書が要件を満たす» { «完全な法人申請書» with «役員の氏名を記載» := false }
#vector «登録申請書が要件を満たす» { «完全な法人申請書» with «法人である» := false, «役員の氏名を記載» := false, «定款及び登記事項証明書を添付» := false }
#vector «登録申請書が要件を満たす» { «完全な法人申請書» with «内閣府令で定める書類を添付» := false }

#check_axioms
#check_decidable
#export_corpus ".lake/build/corpus.json"
