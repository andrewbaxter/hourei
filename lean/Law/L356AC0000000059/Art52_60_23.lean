import Horei
import Law.L129AC0000000089.Art141
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_60_6
import Law.L356AC0000000059.Art52_60_8
import Law.L356AC0000000059.Art52_84

/-! # 銀行法 第五十二条の六十の二十三（登録の取消し等）

第一項（電子決済等取扱業者が第一号〜第三号のいずれかに該当するときの登録の取消し又は六月以内の期間を定めた
電子決済等取扱業の全部若しくは一部の停止の命令）、第二項（電子決済等代行業を営む電子決済等取扱業者に対する
電子決済等代行業の廃止の命令）、第三項（営業所の所在地又は代表役員の所在を確知できない場合の公告と登録の
取消し）、第四項（前項の処分への行政手続法第三章の適用除外）を符号化する。いずれも内閣総理大臣の裁量
（「できる」）であり、処分をすることができる場合を定める。第五十二条の六十一の十七（電子決済等代行業者の登録の
取消し等）と同じ形である。

読み方（関係による符号化。`Horei.Relation`）:

* 電子決済等取扱業者は人（`Ref «民法».«人»`、規定の引数 `«電子決済等取扱業者»`）であり、電子決済等取扱業者で
  あるかは第二条第十八項の `«電子決済等取扱業者»` でその者について判定する（参照符号化は第二条の旧い記録
  `«主体»`・`«関係者»` を本条の事実に持ち、対象の者と関係者を置き換えていた。）。状況
  `«第五十二条の六十の二十三の事実»` は、第五十二条の六十の八の `«第五十二条の六十の八の事実»`（第二条の
  `«電子決済等取扱業の事実»` と第五十九条の `«権限の委任の事実»` を含む。）と第五十二条の六十の六の
  `«第五十二条の六十の六の登録申請者の事実»` を拡張する。
* 処分又は命令の一つ一つは実体（`«第五十二条の六十の二十三の処分又は命令»`）であり、その相手方、内容
  （`«第五十二条の六十の二十三の処分»`。停止の範囲は第五十二条の八十四の `«停止の範囲»`）と、処分又は命令をする日は
  その処分又は命令の事実とする。参照符号化の第三項の取消しの構成子が持つ取り消す日は、この日に一つになる（構成子
  `«第三項の登録の取消し»` は日を持たなくなつた。）。
* 第一項第一号の「第五十二条の六十の六第一項各号のいずれかに該当する」は、同条の登録申請者の事実を当該
  電子決済等取扱業者について問い、処分をする日を判断の日として `«第五十二条の六十の六第一項各号のいずれかに該当する»`
  で判断する。第二項の「第五十二条の六十の八第一項の規定により電子決済等代行業を営む」も、同条の事実を当該
  電子決済等取扱業者について問い、処分をする日を欠格事由の基準日として
  `«第五十二条の六十の八第一項の規定により電子決済等代行業を営む»` で判断する。
* 第一項第二号・第三号、第二項の違反の事実は人についての事実とし、「著しく不適当な行為をしたと認められる」は
  判断を要する事項（`status "open"`）とする。第二項の「同条第二項の規定により適用するこの法律の規定又は当該規定に
  基づく内閣総理大臣の処分に違反した」は過去の違反行為の有無であり、適用される三十余りの規定それぞれの事実と日付を
  本条は持たない。第一項第三号の「この法律…に違反したとき」と同様に一つの事実として問う。
* 「六月以内の期間」は第五十二条の八十四の `«六月以内の期間»`（停止の始期から起算し、始期を含む。）による。
* 第三項の公告（公告の日、内閣府令で定めるところによるか、申出の日）は、参照符号化の公告の記録に代えて、当該
  電子決済等取扱業者についての事実とする。「三十日を経過しても申出がない」は、公告の日の翌日から起算した三十日の
  期間（民法第百四十条）の末日の翌日以後に取り消し、その末日までに申出がなかつたこととする。公告が「内閣府令で
  定めるところにより」されたかは委任事項（`status "delegated"`）の入力とする。
* 第四項は、第三項による登録の取消しに行政手続法第三章（不利益処分）の規定が適用されないことを、処分又は命令の
  内容で判定する。行政手続法は未符号化であり、同章の内容は符号化しない。
* 登録の取消し・停止の命令・廃止の命令は内閣総理大臣の権限（定数）であり、処分又は命令をする行政機関は第五十九条の
  `«権限を行う行政機関»` による。
* 処分又は命令をすることができる場合は項ごとの定義（`«第五十二条の六十の二十三第一項の処分をすることができる»`、
  `«第五十二条の六十の二十三第二項の命令をすることができる»`、`«第五十二条の六十の二十三第三項の処分をすることができる»`）
  とし、それぞれ相手方、内容とその項の事由を問う。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 権限 -/

/-- 第一項: 第五十二条の六十の三の登録を取り消す権限。 -/
@[provision "52_60_23/1", term "当該電子決済等取扱業者に対し、第五十二条の六十の三の登録を取り消し"
    en "revoke, against that electronic payment handling service provider, the registration under Article 52-60-3"]
def «第五十二条の六十の二十三第一項の登録の取消しの権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十の二十三第一項の登録の取消し"

/-- 第一項: 六月以内の期間を定めて電子決済等取扱業の全部又は一部の停止を命ずる権限。 -/
@[provision "52_60_23/1", term "六月以内の期間を定めて電子決済等取扱業の全部若しくは一部の停止を命ずる"
    en "order suspension of all or part of the electronic payment handling services for a fixed period of up to six months"]
def «第五十二条の六十の二十三第一項の停止の命令の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十の二十三第一項の停止の命令"

/-- 第二項: 電子決済等代行業の廃止を命ずる権限。 -/
@[provision "52_60_23/2", term "当該電子決済等取扱業者に対し、電子決済等代行業の廃止を命ずる"
    en "order that electronic payment handling service provider to discontinue its electronic payment agency services"]
def «第五十二条の六十の二十三第二項の廃止の命令の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十の二十三第二項の廃止の命令"

/-- 第三項: 公告の後、第五十二条の六十の三の登録を取り消す権限。 -/
@[provision "52_60_23/3", term "当該電子決済等取扱業者の第五十二条の六十の三の登録を取り消す"
    en "revoke the registration under Article 52-60-3 of that electronic payment handling service provider"]
def «第五十二条の六十の二十三第三項の登録の取消しの権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十の二十三第三項の登録の取消し"

/-! ## 事実 -/

/-- 内閣総理大臣がする処分又は命令の内容。 -/
@[provision "52_60_23/1", term "当該電子決済等取扱業者に対し、第五十二条の六十の三の登録を取り消し、又は六月以内の期間を定めて電子決済等取扱業の全部若しくは一部の停止を命ずる"
    en "revoking the registration or ordering suspension of the services (content of the disposition or order)"]
inductive «第五十二条の六十の二十三の処分» where
  /-- 第一項: 第五十二条の六十の三の登録を取り消すこと。 -/
  | «第一項の登録の取消し»
  /-- 第一項: 期間（始期から終期まで）を定めて電子決済等取扱業の全部又は一部の停止を命ずること。 -/
  | «電子決済等取扱業の停止の命令» («電子決済等取扱業の停止の範囲» : «停止の範囲»)
      («電子決済等取扱業の停止の始期» : Date) («電子決済等取扱業の停止の終期» : Date)
  /-- 第二項: 電子決済等代行業の廃止を命ずること。 -/
  | «電子決済等代行業の廃止の命令»
  /-- 第三項: 公告の後、第五十二条の六十の三の登録を取り消すこと（取り消す日は処分又は命令をする日）。 -/
  | «第三項の登録の取消し»
  deriving Repr, DecidableEq
attribute [provision "52_60_23/1", term "第五十二条の六十の三の登録を取り消し" en "revoking the registration under Article 52-60-3"] «銀行法».«第五十二条の六十の二十三の処分».«第一項の登録の取消し»
attribute [provision "52_60_23/1", term "電子決済等取扱業の全部若しくは一部の停止" en "suspension of all or part of the electronic payment handling services"] «銀行法».«第五十二条の六十の二十三の処分».«電子決済等取扱業の停止の命令»
attribute [provision "52_60_23/2", term "電子決済等代行業の廃止" en "discontinuance of the electronic payment agency services"] «銀行法».«第五十二条の六十の二十三の処分».«電子決済等代行業の廃止の命令»
attribute [provision "52_60_23/3", term "第五十二条の六十の三の登録を取り消す" en "revoking the registration under Article 52-60-3 (after the public notice)"] «銀行法».«第五十二条の六十の二十三の処分».«第三項の登録の取消し»

/-- 第一項〜第三項: 内閣総理大臣が電子決済等取扱業者に対してし、又はしようとする一の処分又は命令。 -/
@[provision "52_60_23/1", term "当該電子決済等取扱業者に対し、第五十二条の六十の三の登録を取り消し、又は六月以内の期間を定めて電子決済等取扱業の全部若しくは一部の停止を命ずることができる"
    en "a disposition or order the Prime Minister may make against the provider (revoking the registration or ordering suspension)", entity]
structure «第五十二条の六十の二十三の処分又は命令» where
  deriving Repr, DecidableEq

/-- 第五十二条の六十の二十三の判断に必要な、電子決済等取扱業者とこれに対する処分又は命令に関する事実。
第一項第一号の第五十二条の六十の六第一項各号の該当は同条の事実で、第二項の電子決済等代行業を営むかは第五十二条の
六十の八の事実で、同じ者について判断する。 -/
@[provision "52_60_23", situation]
structure «第五十二条の六十の二十三の事実» extends «第五十二条の六十の八の事実»,
    «第五十二条の六十の六の登録申請者の事実» where
  /-- その処分又は命令の相手方。 -/
  «第五十二条の六十の二十三_処分又は命令の相手方» :
    Ref «第五十二条の六十の二十三の処分又は命令» → Ref «民法».«人»
  /-- その処分又は命令の内容。 -/
  «第五十二条の六十の二十三_処分又は命令の内容» :
    Ref «第五十二条の六十の二十三の処分又は命令» → «第五十二条の六十の二十三の処分»
  /-- 内閣総理大臣がその処分又は命令をする日（第一項第一号・第二項の該当を判断する日。第三項の取消しにあつては
  取り消す日）。 -/
  «第五十二条の六十の二十三_処分をする日» : Ref «第五十二条の六十の二十三の処分又は命令» → Date
  /-- 第一項第二号: その者が不正の手段により第五十二条の六十の三の登録を受けたか。 -/
  «第五十二条の六十の二十三_不正の手段により登録を受けた» : Ref «民法».«人» → Bool
  /-- 第一項第三号: その者がこの法律又はこの法律に基づく内閣総理大臣の処分に違反したか。 -/
  «第五十二条の六十の二十三_この法律又はこの法律に基づく処分に違反した» : Ref «民法».«人» → Bool
  /-- 第一項第三号: その者が電子決済等取扱業の業務に関し著しく不適当な行為をしたと認められるか（判断を要する。）。 -/
  «第五十二条の六十の二十三_電子決済等取扱業の業務に関し著しく不適当な行為をした» : Ref «民法».«人» → Bool
  /-- 第二項: その者が第五十二条の六十の八第二項の規定により適用するこの法律の規定又は当該規定に基づく内閣総理大臣の
  処分に違反したか。電子決済等代行業を営む場合に限つて問う。 -/
  «第五十二条の六十の二十三_第五十二条の六十の八第二項により適用する規定等に違反した» : Ref «民法».«人» → Bool
  /-- 第二項: その者が電子決済等代行業の業務に関し著しく不適当な行為をしたと認められるか（判断を要する。）。
  電子決済等代行業を営む場合に限つて問う。 -/
  «第五十二条の六十の二十三_電子決済等代行業の業務に関し著しく不適当な行為をした» : Ref «民法».«人» → Bool
  /-- 第三項: その者の営業所の所在地を確知できないか。 -/
  «第五十二条の六十の二十三_営業所の所在地を確知できない» : Ref «民法».«人» → Bool
  /-- 第三項: その者を代表する役員の所在を確知できないか。 -/
  «第五十二条の六十の二十三_代表する役員の所在を確知できない» : Ref «民法».«人» → Bool
  /-- 第三項: 内閣総理大臣がその者について所在を確知できない事実を公告した日（公告していなければ none）。 -/
  «第五十二条の六十の二十三第三項の公告の日» : Ref «民法».«人» → Option Date
  /-- 第三項: その公告が内閣府令で定めるところによりされたか（委任事項。公告した場合に限つて問う。）。 -/
  «第五十二条の六十の二十三第三項の公告が内閣府令で定めるところによる» : Ref «民法».«人» → Bool
  /-- 第三項: 公告の後、その者から申出があつた日（申出がなければ none。公告した場合に限つて問う。）。 -/
  «第五十二条の六十の二十三第三項の申出の日» : Ref «民法».«人» → Option Date
attribute [provision "52_60_23/1", term "当該電子決済等取扱業者に対し" en "against that electronic payment handling service provider (addressee)"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三_処分又は命令の相手方»
attribute [provision "52_60_23/1", term "当該電子決済等取扱業者に対し、第五十二条の六十の三の登録を取り消し、又は六月以内の期間を定めて電子決済等取扱業の全部若しくは一部の停止を命ずる" en "revoking the registration or ordering suspension (content of the disposition or order)"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三_処分又は命令の内容»
attribute [provision "52_60_23/1", term "当該電子決済等取扱業者に対し、第五十二条の六十の三の登録を取り消し、又は六月以内の期間を定めて電子決済等取扱業の全部若しくは一部の停止を命ずることができる" actor "内閣総理大臣" en "revoking the registration or ordering suspension (date on which it is done)"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三_処分をする日»
attribute [provision "52_60_23/1/2", term "不正の手段により第五十二条の六十の三の登録を受けた" en "has obtained the registration under Article 52-60-3 by wrongful means"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三_不正の手段により登録を受けた»
attribute [provision "52_60_23/1/3", term "この法律又はこの法律に基づく内閣総理大臣の処分に違反した" en "has violated this Act or a disposition of the Prime Minister under this Act"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三_この法律又はこの法律に基づく処分に違反した»
attribute [provision "52_60_23/1/3", term "電子決済等取扱業の業務に関し著しく不適当な行為をしたと認められる" en "is found to have committed grossly inappropriate conduct in electronic payment handling services"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三_電子決済等取扱業の業務に関し著しく不適当な行為をした»
attribute [provision "52_60_23/2", term "同条第二項の規定により適用するこの法律の規定又は当該規定に基づく内閣総理大臣の処分に違反した" en "has violated the provisions of this Act applied under paragraph 2 of Article 52-60-8 or a disposition of the Prime Minister under them"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三_第五十二条の六十の八第二項により適用する規定等に違反した»
attribute [provision "52_60_23/2", term "電子決済等代行業の業務に関し著しく不適当な行為をしたと認められる" en "is found to have committed grossly inappropriate conduct in electronic payment agency services"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三_電子決済等代行業の業務に関し著しく不適当な行為をした»
attribute [provision "52_60_23/3", term "営業所の所在地を確知できない" actor "内閣総理大臣" en "has a business office whose location cannot be ascertained"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三_営業所の所在地を確知できない»
attribute [provision "52_60_23/3", term "代表する役員の所在を確知できない" actor "内閣総理大臣" en "has a representative officer whose whereabouts cannot be ascertained"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三_代表する役員の所在を確知できない»
attribute [provision "52_60_23/3", term "公告の日" actor "内閣総理大臣" en "date of the public notice"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三第三項の公告の日»
attribute [provision "52_60_23/3", term "内閣府令で定めるところにより、その事実を公告し" actor "内閣総理大臣" en "gives public notice of that fact as prescribed by Cabinet Office Order (whether it was so given)"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三第三項の公告が内閣府令で定めるところによる»
attribute [provision "52_60_23/3", term "当該電子決済等取扱業者から申出" en "the provider's coming forward (date)"] «銀行法».«第五十二条の六十の二十三の事実».«第五十二条の六十の二十三第三項の申出の日»

/-- 第一項〜第三項: 処分又は命令をする行政機関（第五十九条により、その内容に応じた権限を当該電子決済等取扱業者に
ついて行う行政機関）。 -/
@[provision "52_60_23/1", term "内閣総理大臣" context "内閣総理大臣は、電子決済等取扱業者が次の各号" en "the Prime Minister (the organ exercising the power under Article 59)"]
def «第五十二条の六十の二十三の処分又は命令をする行政機関» (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») («処分又は命令» : Ref «第五十二条の六十の二十三の処分又は命令») :
    Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実»
    (match w.«第五十二条の六十の二十三_処分又は命令の内容» «処分又は命令» with
      | .«第一項の登録の取消し» => «第五十二条の六十の二十三第一項の登録の取消しの権限»
      | .«電子決済等取扱業の停止の命令» _ _ _ => «第五十二条の六十の二十三第一項の停止の命令の権限»
      | .«電子決済等代行業の廃止の命令» => «第五十二条の六十の二十三第二項の廃止の命令の権限»
      | .«第三項の登録の取消し» => «第五十二条の六十の二十三第三項の登録の取消しの権限»)
    «電子決済等取扱業者»

/-- 当該者が電子決済等取扱業者である（第二条第十八項）。 -/
@[provision "52_60_23/1", term "電子決済等取扱業者" context "電子決済等取扱業者が次の各号のいずれかに該当するときは" en "an electronic payment handling service provider"]
def «第五十二条の六十の二十三_電子決済等取扱業者である» (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者»

instance (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二十三_電子決済等取扱業者である» w p) := by
  unfold «第五十二条の六十の二十三_電子決済等取扱業者である»; infer_instance

/-! ## 第一項 -/

/-- 第一号: 電子決済等取扱業者が第五十二条の六十の六第一項各号のいずれかに該当することとなつたとき（処分をする日に
おいて該当する。）。 -/
@[provision "52_60_23/1/1", term "電子決済等取扱業者が第五十二条の六十の六第一項各号のいずれかに該当することとなつたとき"
    en "when the provider has come to fall under any of the items of Article 52-60-6(1)"]
def «第五十二条の六十の二十三第一項第一号» («処分をする日» : Date) (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の六第一項各号のいずれかに該当する» «処分をする日» w.«to第五十二条の六十の六の登録申請者の事実»
    «電子決済等取扱業者»

instance (d : Date) (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二十三第一項第一号» d w p) := by
  unfold «第五十二条の六十の二十三第一項第一号»; infer_instance

/-- 第二号: 不正の手段により第五十二条の六十の三の登録を受けたとき。 -/
@[provision "52_60_23/1/2", term "不正の手段により第五十二条の六十の三の登録を受けたとき"
    en "when it has obtained the registration under Article 52-60-3 by wrongful means"]
def «第五十二条の六十の二十三第一項第二号» (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の二十三_不正の手段により登録を受けた» «電子決済等取扱業者» = true

instance (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二十三第一項第二号» w p) := by
  unfold «第五十二条の六十の二十三第一項第二号»; infer_instance

/-- 第三号: 電子決済等取扱業の業務に関し著しく不適当な行為をしたと認められる（判断を要する。）。 -/
@[provision "52_60_23/1/3", term "電子決済等取扱業の業務に関し著しく不適当な行為をしたと認められる"
    en "is found to have committed grossly inappropriate conduct in electronic payment handling services" status "open"]
def «第五十二条の六十の二十三第一項第三号_著しく不適当な行為» (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の二十三_電子決済等取扱業の業務に関し著しく不適当な行為をした» «電子決済等取扱業者» = true

instance (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二十三第一項第三号_著しく不適当な行為» w p) := by
  unfold «第五十二条の六十の二十三第一項第三号_著しく不適当な行為»; infer_instance

/-- 第三号: この法律又はこの法律に基づく内閣総理大臣の処分に違反したとき、その他電子決済等取扱業の業務に関し
著しく不適当な行為をしたと認められるとき。 -/
@[provision "52_60_23/1/3", term "この法律又はこの法律に基づく内閣総理大臣の処分に違反したとき、その他電子決済等取扱業の業務に関し著しく不適当な行為をしたと認められるとき"
    en "when it has violated this Act or a disposition of the Prime Minister under this Act, or is otherwise found to have committed grossly inappropriate conduct in electronic payment handling services"]
def «第五十二条の六十の二十三第一項第三号» (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の二十三_この法律又はこの法律に基づく処分に違反した» «電子決済等取扱業者» = true ∨
  «第五十二条の六十の二十三第一項第三号_著しく不適当な行為» w «電子決済等取扱業者»

instance (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二十三第一項第三号» w p) := by
  unfold «第五十二条の六十の二十三第一項第三号»; infer_instance

/-- 第一項: 電子決済等取扱業者が次の各号のいずれかに該当する（第一号は処分をする日において判断する。）。 -/
@[provision "52_60_23/1", term "電子決済等取扱業者が次の各号のいずれかに該当する"
    en "the electronic payment handling service provider falls under any of the following items"]
def «第五十二条の六十の二十三第一項の事由» («処分をする日» : Date) (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の二十三_電子決済等取扱業者である» w «電子決済等取扱業者» ∧
  («第五十二条の六十の二十三第一項第一号» «処分をする日» w «電子決済等取扱業者» ∨
    «第五十二条の六十の二十三第一項第二号» w «電子決済等取扱業者» ∨
    «第五十二条の六十の二十三第一項第三号» w «電子決済等取扱業者»)

instance (d : Date) (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二十三第一項の事由» d w p) := by
  unfold «第五十二条の六十の二十三第一項の事由»; infer_instance

/-- 第一項: 内閣総理大臣は、電子決済等取扱業者が次の各号のいずれかに該当するときは、当該電子決済等取扱業者に対し、
第五十二条の六十の三の登録を取り消し、又は六月以内の期間を定めて電子決済等取扱業の全部若しくは一部の停止を命ずる
ことができる。この処分又は命令について（相手方が当該電子決済等取扱業者であり、内容が登録の取消し又は六月以内の
期間を定めた停止の命令であり、処分をする日に第一項の事由がある。）。 -/
@[provision "52_60_23/1", term "内閣総理大臣は、電子決済等取扱業者が次の各号のいずれかに該当するときは、当該電子決済等取扱業者に対し、第五十二条の六十の三の登録を取り消し、又は六月以内の期間を定めて電子決済等取扱業の全部若しくは一部の停止を命ずることができる"
    en "When an electronic payment handling service provider falls under any of the following items, the Prime Minister may revoke its registration under Article 52-60-3 or order it to suspend all or part of its electronic payment handling services for a fixed period of up to six months"]
def «第五十二条の六十の二十三第一項の処分をすることができる» (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») («処分又は命令» : Ref «第五十二条の六十の二十三の処分又は命令») : Prop :=
  w.«第五十二条の六十の二十三_処分又は命令の相手方» «処分又は命令» = «電子決済等取扱業者» ∧
  match w.«第五十二条の六十の二十三_処分又は命令の内容» «処分又は命令» with
  | .«第一項の登録の取消し» =>
      «第五十二条の六十の二十三第一項の事由» (w.«第五十二条の六十の二十三_処分をする日» «処分又は命令») w
        «電子決済等取扱業者»
  | .«電子決済等取扱業の停止の命令» _ a b =>
      «第五十二条の六十の二十三第一項の事由» (w.«第五十二条の六十の二十三_処分をする日» «処分又は命令») w
        «電子決済等取扱業者» ∧ «六月以内の期間» a b
  | _ => False

instance (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人»)
    (o : Ref «第五十二条の六十の二十三の処分又は命令») :
    Decidable («第五十二条の六十の二十三第一項の処分をすることができる» w p o) := by
  unfold «第五十二条の六十の二十三第一項の処分をすることができる»; split <;> infer_instance

/-! ## 第二項 -/

/-- 第二項: 当該電子決済等取扱業者が第五十二条の六十の八第一項の規定により電子決済等代行業を営む（処分をする日を
同項の欠格事由の基準日とする。）。 -/
@[provision "52_60_23/2", term "第五十二条の六十の八第一項の規定により電子決済等代行業を営む"
    en "conducts electronic payment agency services under Article 52-60-8(1)"]
def «第五十二条の六十の二十三_第五十二条の六十の八第一項の規定により電子決済等代行業を営む»
    («処分をする日» : Date) (w : «第五十二条の六十の二十三の事実») («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の八第一項の規定により電子決済等代行業を営む» «処分をする日» w.«to第五十二条の六十の八の事実»
    «電子決済等取扱業者»

instance (d : Date) (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二十三_第五十二条の六十の八第一項の規定により電子決済等代行業を営む» d w p) := by
  unfold «第五十二条の六十の二十三_第五十二条の六十の八第一項の規定により電子決済等代行業を営む»; infer_instance

/-- 第二項: 電子決済等代行業の業務に関し著しく不適当な行為をしたと認められる（判断を要する。）。 -/
@[provision "52_60_23/2", term "電子決済等代行業の業務に関し著しく不適当な行為をしたと認められる"
    en "is found to have committed grossly inappropriate conduct in electronic payment agency services"
    status "open"]
def «第五十二条の六十の二十三第二項_著しく不適当な行為» (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の二十三_電子決済等代行業の業務に関し著しく不適当な行為をした» «電子決済等取扱業者» = true

instance (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二十三第二項_著しく不適当な行為» w p) := by
  unfold «第五十二条の六十の二十三第二項_著しく不適当な行為»; infer_instance

/-- 第二項: 第五十二条の六十の八第一項の規定により電子決済等代行業を営む電子決済等取扱業者が、同条第二項の規定に
より適用するこの法律の規定又は当該規定に基づく内閣総理大臣の処分に違反した場合その他電子決済等代行業の業務に関し
著しく不適当な行為をしたと認められる場合。 -/
@[provision "52_60_23/2", term "第五十二条の六十の八第一項の規定により電子決済等代行業を営む電子決済等取扱業者が、同条第二項の規定により適用するこの法律の規定又は当該規定に基づく内閣総理大臣の処分に違反した場合その他電子決済等代行業の業務に関し著しく不適当な行為をしたと認められる場合"
    en "where an electronic payment handling service provider conducting electronic payment agency services under Article 52-60-8(1) has violated the provisions of this Act applied under paragraph 2 of that Article or a disposition of the Prime Minister under them, or is otherwise found to have committed grossly inappropriate conduct in electronic payment agency services"]
def «第五十二条の六十の二十三第二項の事由» («処分をする日» : Date) (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の二十三_電子決済等取扱業者である» w «電子決済等取扱業者» ∧
  «第五十二条の六十の二十三_第五十二条の六十の八第一項の規定により電子決済等代行業を営む» «処分をする日» w
    «電子決済等取扱業者» ∧
  (w.«第五十二条の六十の二十三_第五十二条の六十の八第二項により適用する規定等に違反した» «電子決済等取扱業者» = true ∨
    «第五十二条の六十の二十三第二項_著しく不適当な行為» w «電子決済等取扱業者»)

instance (d : Date) (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二十三第二項の事由» d w p) := by
  unfold «第五十二条の六十の二十三第二項の事由»; infer_instance

/-- 第二項: 内閣総理大臣は、第二項の事由がある場合には、当該電子決済等取扱業者に対し、電子決済等代行業の廃止を
命ずることができる。この命令について（相手方が当該電子決済等取扱業者であり、内容が廃止の命令であり、処分をする日に
第二項の事由がある。）。 -/
@[provision "52_60_23/2", term "内閣総理大臣は、第五十二条の六十の八第一項の規定により電子決済等代行業を営む電子決済等取扱業者が、同条第二項の規定により適用するこの法律の規定又は当該規定に基づく内閣総理大臣の処分に違反した場合その他電子決済等代行業の業務に関し著しく不適当な行為をしたと認められる場合には、当該電子決済等取扱業者に対し、電子決済等代行業の廃止を命ずることができる"
    en "Where an electronic payment handling service provider conducting electronic payment agency services under Article 52-60-8(1) has violated the applied provisions or a disposition under them, or is otherwise found to have committed grossly inappropriate conduct in those services, the Prime Minister may order it to discontinue its electronic payment agency services"]
def «第五十二条の六十の二十三第二項の命令をすることができる» (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») («処分又は命令» : Ref «第五十二条の六十の二十三の処分又は命令») : Prop :=
  w.«第五十二条の六十の二十三_処分又は命令の相手方» «処分又は命令» = «電子決済等取扱業者» ∧
  w.«第五十二条の六十の二十三_処分又は命令の内容» «処分又は命令» = .«電子決済等代行業の廃止の命令» ∧
  «第五十二条の六十の二十三第二項の事由» (w.«第五十二条の六十の二十三_処分をする日» «処分又は命令») w
    «電子決済等取扱業者»

instance (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人»)
    (o : Ref «第五十二条の六十の二十三の処分又は命令») :
    Decidable («第五十二条の六十の二十三第二項の命令をすることができる» w p o) := by
  unfold «第五十二条の六十の二十三第二項の命令をすることができる»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 電子決済等取扱業者の営業所の所在地を確知できないとき、又は電子決済等取扱業者を代表する役員の所在を
確知できないとき。 -/
@[provision "52_60_23/3", term "電子決済等取扱業者の営業所の所在地を確知できないとき、又は電子決済等取扱業者を代表する役員の所在を確知できない"
    en "the location of a business office of the provider cannot be ascertained, or the whereabouts of its representative officer cannot be ascertained"]
def «第五十二条の六十の二十三第三項_所在を確知できない» (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の二十三_電子決済等取扱業者である» w «電子決済等取扱業者» ∧
  (w.«第五十二条の六十の二十三_営業所の所在地を確知できない» «電子決済等取扱業者» = true ∨
    w.«第五十二条の六十の二十三_代表する役員の所在を確知できない» «電子決済等取扱業者» = true)

instance (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二十三第三項_所在を確知できない» w p) := by
  unfold «第五十二条の六十の二十三第三項_所在を確知できない»; infer_instance

/-- 第三項: 内閣府令で定めるところによる公告（委任事項）。 -/
@[provision "52_60_23/3", term "内閣府令で定めるところにより、その事実を公告し"
    en "gives public notice of that fact as prescribed by Cabinet Office Order" status "delegated"]
def «第五十二条の六十の二十三第三項_内閣府令で定めるところによる公告» (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十の二十三第三項の公告が内閣府令で定めるところによる» «電子決済等取扱業者» = true

instance (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十の二十三第三項_内閣府令で定めるところによる公告» w p) := by
  unfold «第五十二条の六十の二十三第三項_内閣府令で定めるところによる公告»; infer_instance

/-- 第三項: 公告の日から三十日の期間。 -/
@[provision "52_60_23/3", term "公告の日から三十日"
    en "thirty days from the date of the public notice"]
def «第五十二条の六十の二十三第三項の申出の期間» : Period := .days 30

/-- 第三項: 公告の日 g から三十日を経過しても申出がなく、日 d が三十日を経過した後である（期間の末日までに申出が
なく、d が末日の翌日以後である。）。 -/
@[provision "52_60_23/3", term "その公告の日から三十日を経過しても当該電子決済等取扱業者から申出がない"
    en "no offer has been made by the provider even after thirty days have elapsed from the date of the public notice"]
def «第五十二条の六十の二十三第三項_三十日を経過しても申出がない» («公告の日» : Date) («申出の日» : Option Date)
    (d : Date) : Prop :=
  let «末日» := «民法».«期間の末日»
    { «期間» := «第五十二条の六十の二十三第三項の申出の期間», «期間の初日» := «公告の日», «午前零時から始まる» := false }
  «末日» < d ∧ ∀ m ∈ «申出の日».toList, «末日» < m

instance (g : Date) (m : Option Date) (d : Date) :
    Decidable («第五十二条の六十の二十三第三項_三十日を経過しても申出がない» g m d) := by
  unfold «第五十二条の六十の二十三第三項_三十日を経過しても申出がない»; infer_instance

/-- 第三項: 所在を確知できないときに、内閣府令で定めるところにより、その事実を公告し、その公告の日から三十日を
経過しても当該電子決済等取扱業者から申出がない（日 d に取り消す。）。 -/
@[provision "52_60_23/3", term "電子決済等取扱業者の営業所の所在地を確知できないとき、又は電子決済等取扱業者を代表する役員の所在を確知できないときは、内閣府令で定めるところにより、その事実を公告し、その公告の日から三十日を経過しても当該電子決済等取扱業者から申出がない"
    en "the location or whereabouts cannot be ascertained, public notice has been given as prescribed by Cabinet Office Order, and no offer has been made by the provider even after thirty days from that notice"]
def «第五十二条の六十の二十三第三項の事由» (w : «第五十二条の六十の二十三の事実») («電子決済等取扱業者» : Ref «民法».«人»)
    (d : Date) : Prop :=
  «第五十二条の六十の二十三第三項_所在を確知できない» w «電子決済等取扱業者» ∧
  ∃ g ∈ (w.«第五十二条の六十の二十三第三項の公告の日» «電子決済等取扱業者»).toList,
    «第五十二条の六十の二十三第三項_内閣府令で定めるところによる公告» w «電子決済等取扱業者» ∧
    «第五十二条の六十の二十三第三項_三十日を経過しても申出がない» g
      (w.«第五十二条の六十の二十三第三項の申出の日» «電子決済等取扱業者») d

instance (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人») (d : Date) :
    Decidable («第五十二条の六十の二十三第三項の事由» w p d) := by
  unfold «第五十二条の六十の二十三第三項の事由»; infer_instance

/-- 第三項: 内閣総理大臣は、所在を確知できないときは、内閣府令で定めるところにより、その事実を公告し、その公告の日
から三十日を経過しても当該電子決済等取扱業者から申出がないときは、当該電子決済等取扱業者の第五十二条の六十の三の
登録を取り消すことができる。この取消しについて（相手方が当該電子決済等取扱業者であり、内容が第三項の取消しであり、
取り消す日に第三項の事由がある。）。 -/
@[provision "52_60_23/3", term "内閣総理大臣は、電子決済等取扱業者の営業所の所在地を確知できないとき、又は電子決済等取扱業者を代表する役員の所在を確知できないときは、内閣府令で定めるところにより、その事実を公告し、その公告の日から三十日を経過しても当該電子決済等取扱業者から申出がないときは、当該電子決済等取扱業者の第五十二条の六十の三の登録を取り消すことができる"
    en "When the location of a business office of an electronic payment handling service provider or the whereabouts of its representative officer cannot be ascertained, the Prime Minister may give public notice of that fact as prescribed by Cabinet Office Order and, if no offer is made by the provider within thirty days from the date of the notice, revoke its registration under Article 52-60-3"]
def «第五十二条の六十の二十三第三項の処分をすることができる» (w : «第五十二条の六十の二十三の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») («処分又は命令» : Ref «第五十二条の六十の二十三の処分又は命令») : Prop :=
  w.«第五十二条の六十の二十三_処分又は命令の相手方» «処分又は命令» = «電子決済等取扱業者» ∧
  w.«第五十二条の六十の二十三_処分又は命令の内容» «処分又は命令» = .«第三項の登録の取消し» ∧
  «第五十二条の六十の二十三第三項の事由» w «電子決済等取扱業者» (w.«第五十二条の六十の二十三_処分をする日» «処分又は命令»)

instance (w : «第五十二条の六十の二十三の事実») (p : Ref «民法».«人»)
    (o : Ref «第五十二条の六十の二十三の処分又は命令») :
    Decidable («第五十二条の六十の二十三第三項の処分をすることができる» w p o) := by
  unfold «第五十二条の六十の二十三第三項の処分をすることができる»; infer_instance

/-! ## 第四項 -/

/-- 第四項: 前項の規定による処分については、行政手続法第三章（不利益処分）の規定は、適用しない。その処分又は命令に
同章の規定が適用されない（第三項による登録の取消しである。）。 -/
@[provision "52_60_23/4", term "前項の規定による処分については、行政手続法第三章（不利益処分）の規定は、適用しない"
    en "Chapter III (Adverse Dispositions) of the Administrative Procedure Act does not apply to a disposition under the preceding paragraph"]
def «第五十二条の六十の二十三第四項_行政手続法第三章の規定を適用しない処分» (w : «第五十二条の六十の二十三の事実»)
    («処分又は命令» : Ref «第五十二条の六十の二十三の処分又は命令») : Prop :=
  match w.«第五十二条の六十の二十三_処分又は命令の内容» «処分又は命令» with
  | .«第三項の登録の取消し» => True
  | _ => False

instance (w : «第五十二条の六十の二十三の事実») (o : Ref «第五十二条の六十の二十三の処分又は命令») :
    Decidable («第五十二条の六十の二十三第四項_行政手続法第三章の規定を適用しない処分» w o) := by
  unfold «第五十二条の六十の二十三第四項_行政手続法第三章の規定を適用しない処分»; split <;> infer_instance

end «銀行法»
