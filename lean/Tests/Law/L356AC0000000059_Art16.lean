import Law.L356AC0000000059.Art16
import Tests.Law.L356AC0000000059_Art2

open Horei «銀行法» «第二条のテスト»

namespace «Tests_Art16»

/-! # 銀行法 第十六条 のテスト

人は第二条のテストの人（銀行A ⟨1⟩、会社C ⟨4⟩）を用いる。銀行A は本店と無人の出張所を置き、会社C は事務所を
置く。 -/

def «本店» : Ref «商法».«営業所» := ⟨0⟩
def «無人出張所» : Ref «商法».«営業所» := ⟨1⟩
def «Cの事務所» : Ref «商法».«営業所» := ⟨2⟩

/-- 一の休止又は再開。 -/
def «休業» : Ref «第十六条の休止又は再開» := ⟨0⟩

/-- 権限はすべて金融庁長官に委任され、再委任されていない。 -/
def «委任例» : «権限の委任の事実» where
  «政令で定める委任除外の権限に該当する» := fun _ => false
  «政令で定めるところにより財務局長等に委任された» := fun _ _ => false
  «権限の委任を受けた財務局長等» := fun _ _ => ⟨0⟩

/-- 銀行A は日刊新聞紙に掲載する方法を公告方法として定めている。銀行A が台風により本店で臨時に業務の全部を
休止し、直ちに届出・公告・掲示・閲覧をした。 -/
def «台風休業» : «第十六条の臨時休業等の事実» := { «全関係».«to持株会社の事実», «委任例» with
  «定款で定めた公告方法» := fun p => if p = «銀行A» then [.«新聞紙に掲載する方法» true] else []
  «置く営業所» := fun p =>
    if p = «銀行A» then [«本店», «無人出張所»] else if p = «会社C» then [«Cの事務所»] else []
  «第十六条_無人の営業所である» := fun o => o == «無人出張所»
  «第十六条_休止又は再開をする営業所» := fun _ => «本店»
  «第十六条_休止又は再開の別» := fun _ => .«臨時の休止»
  «第十六条_業務の範囲» := fun _ => .«全部»
  «第十六条_天災その他のやむを得ない理由による» := fun _ => true
  «第十六条第一項_内閣府令で定める場合に当たる» := fun _ => false
  «第十六条第三項_その他の内閣府令で定める場合に当たる» := fun _ => false
  «第十六条第四項_その他の内閣府令で定める場合に当たる» := fun _ => false
  «第十六条_届出の日» := fun _ => some ⟨2026, 9, 1⟩
  «第十六条_直ちに届け出た» := fun _ => true
  «第十六条_届出に理由を付した» := fun _ => true
  «第十六条_公告の日» := fun _ => some ⟨2026, 9, 1⟩
  «第十六条_直ちに公告した» := fun _ => true
  «第十六条_店頭に掲示した日» := fun _ => some ⟨2026, 9, 1⟩
  «第十六条_直ちに掲示した» := fun _ => true
  «第十六条_掲示が内閣府令で定めるところによる» := fun _ => true
  «第十六条_掲示の内容を自動公衆送信により閲覧に供した» := fun _ => true
  «第十六条_閲覧が内閣府令で定めるところによる» := fun _ => true }

/-- 無人の出張所での休止。 -/
def «無人休業» : «第十六条の臨時休業等の事実» :=
  { «台風休業» with «第十六条_休止又は再開をする営業所» := fun _ => «無人出張所» }

-- 第一項
example : «第十六条第一項の届出義務» «台風休業» «銀行A» «休業» =
    some { obligor := .person «銀行A», owedTo := .organ «金融庁設置法».«金融庁長官», deadline := .immediately } := by
  decide
example : «第十六条第一項の公告義務» «台風休業» «銀行A» «休業» =
    some { obligor := .person «銀行A», owedTo := .none, deadline := .immediately } := by decide
example : «第十六条第一項の掲示義務» «台風休業» «銀行A» «休業» =
    some { obligor := .person «銀行A», owedTo := .none, deadline := .immediately } := by decide
example : «第十六条第一項の届出義務を満たす» «台風休業» «銀行A» «休業» := by decide
example : «第十六条第一項の公告義務を満たす» «台風休業» «銀行A» «休業» := by decide
example : «第十六条第一項の掲示義務を満たす» «台風休業» «銀行A» «休業» := by decide
example : ¬ «第十六条第一項の届出義務を満たす» { «台風休業» with «第十六条_届出に理由を付した» := fun _ => false }
    «銀行A» «休業» := by decide
example : ¬ «第十六条第一項の届出義務を満たす» { «台風休業» with «第十六条_直ちに届け出た» := fun _ => false }
    «銀行A» «休業» := by decide
example : ¬ «第十六条第一項の公告義務を満たす» { «台風休業» with «第十六条_公告の日» := fun _ => none }
    «銀行A» «休業» := by decide
example : ¬ «第十六条第一項の掲示義務を満たす»
    { «台風休業» with «第十六条_掲示が内閣府令で定めるところによる» := fun _ => false } «銀行A» «休業» := by decide
-- 後段: 再開も同様。
example : «第十六条第一項の届出義務»
    { «台風休業» with «第十六条_休止又は再開の別» := fun _ => .«臨時に休止した業務の再開» } «銀行A» «休業» =
    some { obligor := .person «銀行A», owedTo := .organ «金融庁設置法».«金融庁長官», deadline := .immediately } := by
  decide
-- 臨時でない休止、やむを得ない理由によらない休止、内閣府令で定める場合、銀行でない者には生じない。
example : «第十六条第一項の届出義務»
    { «台風休業» with «第十六条_休止又は再開の別» := fun _ => .«臨時でない休止又は再開» } «銀行A» «休業» = none := by
  decide
example : «第十六条第一項の届出義務»
    { «台風休業» with «第十六条_天災その他のやむを得ない理由による» := fun _ => false } «銀行A» «休業» = none := by
  decide
example : «第十六条第一項の届出義務»
    { «台風休業» with «第十六条第一項_内閣府令で定める場合に当たる» := fun _ => true } «銀行A» «休業» = none := by
  decide
example : «第十六条第一項の届出義務»
    { «台風休業» with «第十六条_休止又は再開をする営業所» := fun _ => «Cの事務所» } «会社C» «休業» = none := by decide
/-- 「その営業所」: 銀行A も、他の者（会社C）の事務所での休止については届出義務を負わない。同じ休止が、
営業所を置く者との関係で判断される。 -/
example : «第十六条第一項の届出義務»
    { «台風休業» with «第十六条_休止又は再開をする営業所» := fun _ => «Cの事務所» } «銀行A» «休業» = none := by decide
/-- 届出の相手方は第五十九条による: 再委任されていれば委任を受けた財務局長等（⟨7⟩ とする）。 -/
example : «第十六条第一項の届出義務»
    { «台風休業» with
      «政令で定めるところにより財務局長等に委任された» := fun _ _ => true
      «権限の委任を受けた財務局長等» := fun _ _ => ⟨7⟩ } «銀行A» «休業» =
    some { obligor := .person «銀行A», owedTo := .organ ⟨7⟩, deadline := .immediately } := by decide

-- 第二項
example : «第十六条第二項の閲覧義務» «台風休業» «銀行A» «休業» =
    some { obligor := .person «銀行A», owedTo := .none, deadline := .continuing } := by decide
example : «第十六条第二項の閲覧義務を満たす» «台風休業» «銀行A» «休業» := by decide
example : ¬ «第十六条第二項の閲覧義務を満たす»
    { «台風休業» with «第十六条_掲示の内容を自動公衆送信により閲覧に供した» := fun _ => false } «銀行A» «休業» := by
  decide
-- 電子公告を公告方法とする銀行には生じない。
example : «第十六条第二項の閲覧義務»
    { «台風休業» with «定款で定めた公告方法» := fun _ =>
        [.«電磁的方法により情報の提供を受けることができる状態に置く措置» true] } «銀行A» «休業» = none := by decide
-- 時事に関する事項を掲載する日刊新聞紙でない新聞紙では生じない。
example : «第十六条第二項の閲覧義務»
    { «台風休業» with «定款で定めた公告方法» := fun _ => [.«新聞紙に掲載する方法» false] } «銀行A» «休業» = none := by
  decide

-- 第三項: 無人の営業所での臨時の休止は公告・閲覧を要しない（届出・掲示は要する）。
example : «第十六条第一項の公告義務» «無人休業» «銀行A» «休業» = none := by decide
example : «第十六条第二項の閲覧義務» «無人休業» «銀行A» «休業» = none := by decide
example : «第十六条第一項の届出義務» «無人休業» «銀行A» «休業» =
    some { obligor := .person «銀行A», owedTo := .organ «金融庁設置法».«金融庁長官», deadline := .immediately } := by
  decide
example : «第十六条第一項の公告義務»
    { «台風休業» with «第十六条第三項_その他の内閣府令で定める場合に当たる» := fun _ => true } «銀行A» «休業» = none := by
  decide
-- 無人の営業所でも再開の公告は要する。
example : «第十六条第一項の公告義務»
    { «無人休業» with «第十六条_休止又は再開の別» := fun _ => .«臨時に休止した業務の再開» } «銀行A» «休業» =
    some { obligor := .person «銀行A», owedTo := .none, deadline := .immediately } := by decide

-- 第四項: 無人の営業所での業務の一部の休止は掲示を要しない。全部の休止は要する。
example : «第十六条第一項の掲示義務» { «無人休業» with «第十六条_業務の範囲» := fun _ => .«一部» } «銀行A» «休業» =
    none := by decide
example : «第十六条第一項の掲示義務» «無人休業» «銀行A» «休業» =
    some { obligor := .person «銀行A», owedTo := .none, deadline := .immediately } := by decide
/-- 有人の本店での業務の一部の休止は掲示を要する。 -/
example : «第十六条第一項の掲示義務» { «台風休業» with «第十六条_業務の範囲» := fun _ => .«一部» } «銀行A» «休業» =
    some { obligor := .person «銀行A», owedTo := .none, deadline := .immediately } := by decide
example : «第十六条第一項の掲示義務»
    { «台風休業» with «第十六条第四項_その他の内閣府令で定める場合に当たる» := fun _ => true } «銀行A» «休業» = none := by
  decide

#vector «第十六条第一項の届出義務» «台風休業» «銀行A» «休業»
#vector «第十六条第一項の届出義務» { «台風休業» with «第十六条_天災その他のやむを得ない理由による» := fun _ => false }
  «銀行A» «休業»
#vector «第十六条第一項の届出義務を満たす» «台風休業» «銀行A» «休業»
#vector «第十六条第一項の公告義務» «無人休業» «銀行A» «休業»
#vector «第十六条第一項の掲示義務» { «無人休業» with «第十六条_業務の範囲» := fun _ => .«一部» } «銀行A» «休業»
#vector «第十六条第一項の掲示義務を満たす» «台風休業» «銀行A» «休業»
#vector «第十六条第二項の閲覧義務» «台風休業» «銀行A» «休業»
#vector «第十六条第二項の閲覧義務を満たす»
  { «台風休業» with «第十六条_掲示の内容を自動公衆送信により閲覧に供した» := fun _ => false } «銀行A» «休業»
#vector «第十六条第一項の届出義務» { «台風休業» with «第十六条_休止又は再開をする営業所» := fun _ => «Cの事務所» }
  «銀行A» «休業»

end «Tests_Art16»
