import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_61
import Law.L356AC0000000059.Art52_61_5
import Law.L356AC0000000059.Art52_84

/-! # 銀行法 第五十二条の六十一の十七（登録の取消し等）

第一項（電子決済等代行業者が第一号〜第三号のいずれかに該当するときの登録の取消し又は六月以内の期間を定めた
業務の全部若しくは一部の停止の命令）、第二項（営業所若しくは事務所の所在地又は電子決済等代行業者（法人にあつては
代表する役員）の所在を確知できない場合の公告と登録の取消し）、第三項（前項の処分への行政手続法第三章の適用除外）
を符号化する。いずれも内閣総理大臣の裁量（「できる」）であり、処分をすることができる場合を定める。
第五十二条の六十の二十三（電子決済等取扱業者の登録の取消し等）と同じ形である。

読み方（関係による符号化。`Horei.Relation`）:

* 電子決済等代行業者は人（`Ref «民法».«人»`、規定の引数 `«電子決済等代行業者»`）であり、電子決済等代行業者で
  あるかは第二条第二十二項の `«電子決済等代行業者»` でその者について判定する（参照符号化は第二条の旧い記録
  `«者»` を人ごとの事実としていた。）。状況 `«第五十二条の六十一の十七の事実»` は、第二条の `«電子決済等代行業の事実»`、
  第五十二条の六十一の五の `«登録の申請に関する事実»` と第五十九条の `«権限の委任の事実»` を拡張する。
* 処分又は命令の一つ一つは実体（`«第五十二条の六十一の十七の処分又は命令»`）であり、その内容
  （`«第五十二条の六十一の十七の処分»`。停止の範囲は第五十二条の八十四の `«停止の範囲»`）と、処分又は命令をする日は
  その処分又は命令の事実とする。参照符号化が人ごとの事実とした「処分をする日」と、第二項の取消しの構成子が持つ
  取り消す日は、この日に一つになる。
* 第一項第一号の「第五十二条の六十一の五第一項各号のいずれかに該当する」は、同条の登録申請者の事実を当該
  電子決済等代行業者について問い、処分をする日を基準日として `«第五十二条の六十一の五第一項各号のいずれかに該当する»`
  で判断する。第二項の「法人である場合」もその者について `«民法».«法人»` で判断する。
* 第一項第二号・第三号の違反の事実は人についての事実とし、「著しく不適当な行為をしたと認められる」は判断を要する事項
  （`status "open"`）とする。
* 「六月以内の期間」は第五十二条の八十四の `«六月以内の期間»`（六月）により、停止の始期から起算し
  始期を含む期間の末日までに終期があることとする。
* 第二項の公告（公告の日、内閣府令で定めるところによるか、申出の日）は、参照符号化の公告の記録に代えて、当該
  電子決済等代行業者についての事実とする。「三十日を経過しても申出がない」は、公告の日の翌日から起算した三十日の
  期間（民法第百四十条）の末日の翌日以後に取り消し、その末日までに申出がなかつたこととする。公告が「内閣府令で
  定めるところにより」されたかは委任事項（`status "delegated"`）の入力とする。
* 第三項は、第二項による登録の取消しに行政手続法第三章（不利益処分）の規定が適用されないことを、処分又は命令の内容で
  判定する。行政手続法は未符号化であり、同章の内容は符号化しない。
* 登録の取消し・業務の停止の命令は内閣総理大臣の権限（定数）であり、処分又は命令をする行政機関は第五十九条の
  `«権限を行う行政機関»` による。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 権限 -/

/-- 第一項: 第五十二条の六十一の二の登録を取り消す権限。 -/
@[provision "52_61_17/1", term "第五十二条の六十一の二の登録を取り消し"
    en "revoke the registration under Article 52-61-2"]
def «第五十二条の六十一の十七第一項の登録の取消しの権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十一の十七第一項の登録の取消し"

/-- 第一項: 六月以内の期間を定めて業務の全部又は一部の停止を命ずる権限。 -/
@[provision "52_61_17/1", term "六月以内の期間を定めて業務の全部若しくは一部の停止を命ずる"
    en "order suspension of all or part of the business for a fixed period of up to six months"]
def «第五十二条の六十一の十七第一項の業務の停止の命令の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十一の十七第一項の業務の停止の命令"

/-- 第二項: 公告の後、第五十二条の六十一の二の登録を取り消す権限。 -/
@[provision "52_61_17/2", term "当該電子決済等代行業者の第五十二条の六十一の二の登録を取り消す"
    en "revoke the registration under Article 52-61-2 of that electronic payment intermediary service provider"]
def «第五十二条の六十一の十七第二項の登録の取消しの権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十一の十七第二項の登録の取消し"

/-! ## 事実 -/

/-- 内閣総理大臣がする処分又は命令の内容。 -/
@[provision "52_61_17/1", term "第五十二条の六十一の二の登録を取り消し、又は六月以内の期間を定めて業務の全部若しくは一部の停止を命ずる"
    en "revoking the registration or ordering suspension of the business (content of the disposition or order)"]
inductive «第五十二条の六十一の十七の処分» where
  /-- 第一項: 第五十二条の六十一の二の登録を取り消すこと。 -/
  | «第一項の電子決済等代行業者の登録の取消し»
  /-- 第一項: 期間（始期から終期まで）を定めて業務の全部又は一部の停止を命ずること。 -/
  | «電子決済等代行業者の業務の停止の命令» («電子決済等代行業者の業務の停止の範囲» : «停止の範囲»)
      («電子決済等代行業者の業務の停止の始期» : Date) («電子決済等代行業者の業務の停止の終期» : Date)
  /-- 第二項: 公告の後、第五十二条の六十一の二の登録を取り消すこと（取り消す日は処分又は命令の日）。 -/
  | «第二項の電子決済等代行業者の登録の取消し»
  deriving Repr, DecidableEq
attribute [provision "52_61_17/1", term "登録を取り消し" en "revoking the registration"] «銀行法».«第五十二条の六十一の十七の処分».«第一項の電子決済等代行業者の登録の取消し»
attribute [provision "52_61_17/1", term "業務の全部若しくは一部の停止" en "suspension of all or part of the business"] «銀行法».«第五十二条の六十一の十七の処分».«電子決済等代行業者の業務の停止の命令»
attribute [provision "52_61_17/2", term "第五十二条の六十一の二の登録を取り消す" en "revoking the registration under Article 52-61-2 (after the public notice)"] «銀行法».«第五十二条の六十一の十七の処分».«第二項の電子決済等代行業者の登録の取消し»

/-- 第一項・第二項: 内閣総理大臣が電子決済等代行業者に対してし、又はしようとする一の処分又は命令。 -/
@[provision "52_61_17/1", term "第五十二条の六十一の二の登録を取り消し、又は六月以内の期間を定めて業務の全部若しくは一部の停止を命ずることができる"
    en "a disposition or order the Prime Minister may make (revoking the registration or ordering suspension)", entity]
structure «第五十二条の六十一の十七の処分又は命令» where
  deriving Repr, DecidableEq

/-- 第五十二条の六十一の十七の判断に必要な、電子決済等代行業者とこれに対する処分又は命令に関する事実。
第一項第一号の第五十二条の六十一の五第一項各号の該当と第二項の個人・法人の別は、同じ者について
`«登録の申請に関する事実»` で、電子決済等代行業者であるかは `«電子決済等代行業の事実»` で判断する。 -/
@[provision "52_61_17", situation]
structure «第五十二条の六十一の十七の事実» extends «電子決済等代行業の事実», «登録の申請に関する事実»,
    «権限の委任の事実» where
  /-- 第一項・第二項: その処分又は命令の内容。 -/
  «第五十二条の六十一の十七_処分又は命令の内容» :
    Ref «第五十二条の六十一の十七の処分又は命令» → «第五十二条の六十一の十七の処分»
  /-- 第一項・第二項: 内閣総理大臣がその処分又は命令をする日（第一項第一号の該当を判断する日。第二項の取消しに
  あつては取り消す日）。 -/
  «第五十二条の六十一の十七_処分をする日» : Ref «第五十二条の六十一の十七の処分又は命令» → Date
  /-- 第一項第二号: その者が不正の手段により第五十二条の六十一の二の登録を受けたか。 -/
  «第五十二条の六十一の十七_不正の手段により登録を受けた» : Ref «民法».«人» → Bool
  /-- 第一項第三号: その者がこの法律又はこの法律に基づく内閣総理大臣の処分に違反したか。 -/
  «第五十二条の六十一の十七_この法律又はこの法律に基づく処分に違反した» : Ref «民法».«人» → Bool
  /-- 第一項第三号: その者が電子決済等代行業の業務に関し著しく不適当な行為をしたと認められるか（判断を要する。）。 -/
  «第五十二条の六十一の十七_電子決済等代行業の業務に関し著しく不適当な行為をした» : Ref «民法».«人» → Bool
  /-- 第二項: その者の営業所若しくは事務所の所在地を確知できないか。 -/
  «第五十二条の六十一の十七_営業所若しくは事務所の所在地を確知できない» : Ref «民法».«人» → Bool
  /-- 第二項: その者（個人）の所在を確知できないか。個人である場合に限つて問う。 -/
  «第五十二条の六十一の十七_個人である電子決済等代行業者の所在を確知できない» : Ref «民法».«人» → Bool
  /-- 第二項: その者（法人）を代表する役員の所在を確知できないか。法人である場合に限つて問う。 -/
  «第五十二条の六十一の十七_法人を代表する役員の所在を確知できない» : Ref «民法».«人» → Bool
  /-- 第二項: 内閣総理大臣がその者について所在を確知できない事実を公告した日（公告していなければ none）。 -/
  «第五十二条の六十一の十七第二項の公告の日» : Ref «民法».«人» → Option Date
  /-- 第二項: その公告が内閣府令で定めるところによりされたか（委任事項。公告した場合に限つて問う。）。 -/
  «第五十二条の六十一の十七第二項の公告が内閣府令で定めるところによる» : Ref «民法».«人» → Bool
  /-- 第二項: 公告の後、その者から申出があつた日（申出がなければ none。公告した場合に限つて問う。）。 -/
  «第五十二条の六十一の十七第二項の申出の日» : Ref «民法».«人» → Option Date
attribute [provision "52_61_17/1", term "第五十二条の六十一の二の登録を取り消し、又は六月以内の期間を定めて業務の全部若しくは一部の停止を命ずる" en "revoking the registration or ordering suspension (content of the disposition or order)"] «銀行法».«第五十二条の六十一の十七の事実».«第五十二条の六十一の十七_処分又は命令の内容»
attribute [provision "52_61_17/1", term "第五十二条の六十一の二の登録を取り消し、又は六月以内の期間を定めて業務の全部若しくは一部の停止を命ずることができる" actor "内閣総理大臣" en "revoking the registration or ordering suspension (date on which it is done)"] «銀行法».«第五十二条の六十一の十七の事実».«第五十二条の六十一の十七_処分をする日»
attribute [provision "52_61_17/1/2", term "不正の手段により第五十二条の六十一の二の登録を受けた" en "has obtained the registration under Article 52-61-2 by wrongful means"] «銀行法».«第五十二条の六十一の十七の事実».«第五十二条の六十一の十七_不正の手段により登録を受けた»
attribute [provision "52_61_17/1/3", term "この法律又はこの法律に基づく内閣総理大臣の処分に違反した" en "has violated this Act or a disposition by the Prime Minister under this Act"] «銀行法».«第五十二条の六十一の十七の事実».«第五十二条の六十一の十七_この法律又はこの法律に基づく処分に違反した»
attribute [provision "52_61_17/1/3", term "電子決済等代行業の業務に関し著しく不適当な行為をしたと認められる" en "is found to have committed grossly inappropriate conduct in electronic payment intermediary services"] «銀行法».«第五十二条の六十一の十七の事実».«第五十二条の六十一の十七_電子決済等代行業の業務に関し著しく不適当な行為をした»
attribute [provision "52_61_17/2", term "営業所若しくは事務所の所在地を確知できない" actor "内閣総理大臣" en "has a business office or office whose location cannot be ascertained"] «銀行法».«第五十二条の六十一の十七の事実».«第五十二条の六十一の十七_営業所若しくは事務所の所在地を確知できない»
attribute [provision "52_61_17/2", term "電子決済等代行業者の所在" actor "内閣総理大臣" en "the whereabouts of the electronic payment intermediary service provider cannot be ascertained"] «銀行法».«第五十二条の六十一の十七の事実».«第五十二条の六十一の十七_個人である電子決済等代行業者の所在を確知できない»
attribute [provision "52_61_17/2", term "その法人を代表する役員の所在" actor "内閣総理大臣" en "the whereabouts of the officer representing that juridical person (cannot be ascertained)"] «銀行法».«第五十二条の六十一の十七の事実».«第五十二条の六十一の十七_法人を代表する役員の所在を確知できない»
attribute [provision "52_61_17/2", term "公告の日" actor "内閣総理大臣" en "date of the public notice"] «銀行法».«第五十二条の六十一の十七の事実».«第五十二条の六十一の十七第二項の公告の日»
attribute [provision "52_61_17/2", term "内閣府令で定めるところにより、その事実を公告し" actor "内閣総理大臣" en "gives public notice of that fact as prescribed by Cabinet Office Order (whether it was so given)"] «銀行法».«第五十二条の六十一の十七の事実».«第五十二条の六十一の十七第二項の公告が内閣府令で定めるところによる»
attribute [provision "52_61_17/2", term "当該電子決済等代行業者から申出" en "the provider's coming forward (date)"] «銀行法».«第五十二条の六十一の十七の事実».«第五十二条の六十一の十七第二項の申出の日»

/-- 第一項・第二項: 処分又は命令をする行政機関（第五十九条により、その内容に応じた権限を当該電子決済等代行業者に
ついて行う行政機関）。 -/
@[provision "52_61_17/1", term "内閣総理大臣" en "the Prime Minister (the organ exercising the power under Article 59)"]
def «第五十二条の六十一の十七の処分又は命令をする行政機関» (w : «第五十二条の六十一の十七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») («処分又は命令» : Ref «第五十二条の六十一の十七の処分又は命令») :
    Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実»
    (match w.«第五十二条の六十一の十七_処分又は命令の内容» «処分又は命令» with
      | .«第一項の電子決済等代行業者の登録の取消し» => «第五十二条の六十一の十七第一項の登録の取消しの権限»
      | .«電子決済等代行業者の業務の停止の命令» _ _ _ => «第五十二条の六十一の十七第一項の業務の停止の命令の権限»
      | .«第二項の電子決済等代行業者の登録の取消し» => «第五十二条の六十一の十七第二項の登録の取消しの権限»)
    «電子決済等代行業者»

/-- 当該者が電子決済等代行業者である（第二条第二十二項）。 -/
@[provision "52_61_17/1", term "電子決済等代行業者" en "an electronic payment intermediary service provider"]
def «第五十二条の六十一の十七_電子決済等代行業者である» (w : «第五十二条の六十一の十七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  «銀行法».«電子決済等代行業者» w.«to電子決済等代行業の事実» «電子決済等代行業者»

instance (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の十七_電子決済等代行業者である» w p) := by
  unfold «第五十二条の六十一の十七_電子決済等代行業者である»; infer_instance

/-! ## 第一項 -/

/-- 第一号: 電子決済等代行業者が第五十二条の六十一の五第一項各号のいずれかに該当することとなつたとき（処分を
する日において該当する。）。 -/
@[provision "52_61_17/1/1", term "電子決済等代行業者が第五十二条の六十一の五第一項各号のいずれかに該当することとなつたとき"
    en "when the provider has come to fall under any of the items of Article 52-61-5(1)"]
def «第五十二条の六十一の十七第一項第一号» («処分をする日» : Date) (w : «第五十二条の六十一の十七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十一の五第一項各号のいずれかに該当する» «処分をする日» w.«to登録の申請に関する事実»
    «電子決済等代行業者»

instance (d : Date) (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の十七第一項第一号» d w p) := by
  unfold «第五十二条の六十一の十七第一項第一号»; infer_instance

/-- 第二号: 不正の手段により第五十二条の六十一の二の登録を受けたとき。 -/
@[provision "52_61_17/1/2", term "不正の手段により第五十二条の六十一の二の登録を受けたとき"
    en "when it has obtained the registration under Article 52-61-2 by wrongful means"]
def «第五十二条の六十一の十七第一項第二号» (w : «第五十二条の六十一の十七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一の十七_不正の手段により登録を受けた» «電子決済等代行業者» = true

instance (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の十七第一項第二号» w p) := by
  unfold «第五十二条の六十一の十七第一項第二号»; infer_instance

/-- 第三号: 電子決済等代行業の業務に関し著しく不適当な行為をしたと認められる（判断を要する。）。 -/
@[provision "52_61_17/1/3", term "電子決済等代行業の業務に関し著しく不適当な行為をしたと認められる"
    en "is found to have committed grossly inappropriate conduct in electronic payment intermediary services"
    status "open"]
def «第五十二条の六十一の十七第一項第三号_著しく不適当な行為» (w : «第五十二条の六十一の十七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一の十七_電子決済等代行業の業務に関し著しく不適当な行為をした» «電子決済等代行業者» = true

instance (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の十七第一項第三号_著しく不適当な行為» w p) := by
  unfold «第五十二条の六十一の十七第一項第三号_著しく不適当な行為»; infer_instance

/-- 第三号: この法律又はこの法律に基づく内閣総理大臣の処分に違反したとき、その他電子決済等代行業の業務に関し
著しく不適当な行為をしたと認められるとき。 -/
@[provision "52_61_17/1/3", term "この法律又はこの法律に基づく内閣総理大臣の処分に違反したとき、その他電子決済等代行業の業務に関し著しく不適当な行為をしたと認められるとき"
    en "when it has violated this Act or a disposition of the Prime Minister under this Act, or is otherwise found to have committed grossly inappropriate conduct in electronic payment intermediary services"]
def «第五十二条の六十一の十七第一項第三号» (w : «第五十二条の六十一の十七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一の十七_この法律又はこの法律に基づく処分に違反した» «電子決済等代行業者» = true ∨
  «第五十二条の六十一の十七第一項第三号_著しく不適当な行為» w «電子決済等代行業者»

instance (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の十七第一項第三号» w p) := by
  unfold «第五十二条の六十一の十七第一項第三号»; infer_instance

/-- 第一項: 電子決済等代行業者が次の各号のいずれかに該当する（第一号は処分をする日において判断する。）。 -/
@[provision "52_61_17/1", term "電子決済等代行業者が次の各号のいずれかに該当する"
    en "the electronic payment intermediary service provider falls under any of the following items"]
def «第五十二条の六十一の十七第一項の事由» («処分をする日» : Date) (w : «第五十二条の六十一の十七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十一の十七_電子決済等代行業者である» w «電子決済等代行業者» ∧
  («第五十二条の六十一の十七第一項第一号» «処分をする日» w «電子決済等代行業者» ∨
    «第五十二条の六十一の十七第一項第二号» w «電子決済等代行業者» ∨
    «第五十二条の六十一の十七第一項第三号» w «電子決済等代行業者»)

instance (d : Date) (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の十七第一項の事由» d w p) := by
  unfold «第五十二条の六十一の十七第一項の事由»; infer_instance

/-- 第一項: 内閣総理大臣は、電子決済等代行業者が次の各号のいずれかに該当するときは、第五十二条の六十一の二の登録を
取り消し、又は六月以内の期間を定めて業務の全部若しくは一部の停止を命ずることができる。この処分又は命令について
（内容が登録の取消し又は六月以内の期間を定めた停止の命令であり、処分をする日に当該電子決済等代行業者に第一項の
事由がある。相手方は本文が名指さないので規定の引数である。）。停止の期間が六月以内であることは第五十二条の八十四の `«六月以内の期間»` による。 -/
@[provision "52_61_17/1", term "内閣総理大臣は、電子決済等代行業者が次の各号のいずれかに該当するときは、第五十二条の六十一の二の登録を取り消し、又は六月以内の期間を定めて業務の全部若しくは一部の停止を命ずることができる"
    en "When an electronic payment intermediary service provider falls under any of the following items, the Prime Minister may revoke its registration under Article 52-61-2 or order it to suspend all or part of its business for a fixed period of up to six months"]
def «第五十二条の六十一の十七第一項の処分をすることができる» (w : «第五十二条の六十一の十七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») («処分又は命令» : Ref «第五十二条の六十一の十七の処分又は命令») : Prop :=
  match w.«第五十二条の六十一の十七_処分又は命令の内容» «処分又は命令» with
  | .«第一項の電子決済等代行業者の登録の取消し» =>
      «第五十二条の六十一の十七第一項の事由» (w.«第五十二条の六十一の十七_処分をする日» «処分又は命令») w
        «電子決済等代行業者»
  | .«電子決済等代行業者の業務の停止の命令» _ a b =>
      «第五十二条の六十一の十七第一項の事由» (w.«第五十二条の六十一の十七_処分をする日» «処分又は命令») w
        «電子決済等代行業者» ∧ «六月以内の期間» a b
  | _ => False

instance (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人»)
    (o : Ref «第五十二条の六十一の十七の処分又は命令») :
    Decidable («第五十二条の六十一の十七第一項の処分をすることができる» w p o) := by
  unfold «第五十二条の六十一の十七第一項の処分をすることができる»; split <;> infer_instance

/-! ## 第二項 -/

/-- 第二項: 電子決済等代行業者の営業所若しくは事務所の所在地を確知できないとき、又は電子決済等代行業者の所在
（法人である場合にあつては、その法人を代表する役員の所在）を確知できないとき。 -/
@[provision "52_61_17/2", term "電子決済等代行業者の営業所若しくは事務所の所在地を確知できないとき、又は電子決済等代行業者の所在（法人である場合にあつては、その法人を代表する役員の所在）を確知できない"
    en "the location of a business office or office of the provider cannot be ascertained, or the whereabouts of the provider (for a juridical person, of the officer representing it) cannot be ascertained"]
def «第五十二条の六十一の十七第二項_所在を確知できない» (w : «第五十二条の六十一の十七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十一の十七_電子決済等代行業者である» w «電子決済等代行業者» ∧
  (w.«第五十二条の六十一の十七_営業所若しくは事務所の所在地を確知できない» «電子決済等代行業者» = true ∨
    (if «民法».«法人» (w.«人としての事実» «電子決済等代行業者») then
      w.«第五十二条の六十一の十七_法人を代表する役員の所在を確知できない» «電子決済等代行業者» = true
    else
      w.«第五十二条の六十一の十七_個人である電子決済等代行業者の所在を確知できない» «電子決済等代行業者» = true))

instance (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の十七第二項_所在を確知できない» w p) := by
  unfold «第五十二条の六十一の十七第二項_所在を確知できない»; infer_instance

/-- 第二項: 内閣府令で定めるところによる公告（委任事項）。 -/
@[provision "52_61_17/2", term "内閣府令で定めるところにより、その事実を公告し"
    en "gives public notice of that fact as prescribed by Cabinet Office Order" status "delegated"]
def «第五十二条の六十一の十七第二項_内閣府令で定めるところによる公告» (w : «第五十二条の六十一の十七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  w.«第五十二条の六十一の十七第二項の公告が内閣府令で定めるところによる» «電子決済等代行業者» = true

instance (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の十七第二項_内閣府令で定めるところによる公告» w p) := by
  unfold «第五十二条の六十一の十七第二項_内閣府令で定めるところによる公告»; infer_instance

/-- 第二項: 公告の日から三十日の期間。 -/
@[provision "52_61_17/2", term "公告の日から三十日"
    en "thirty days from the date of the public notice"]
def «第五十二条の六十一の十七第二項の申出の期間» : Period := .days 30

/-- 第二項: 公告の日 g から三十日を経過しても申出がなく、日 d が三十日を経過した後である（期間の末日までに申出が
なく、d が末日の翌日以後である。）。 -/
@[provision "52_61_17/2", term "その公告の日から三十日を経過しても当該電子決済等代行業者から申出がない"
    en "no offer has been made by the provider even after thirty days have elapsed from the date of the public notice"]
def «第五十二条の六十一の十七第二項_三十日を経過しても申出がない» («公告の日» : Date) («申出の日» : Option Date)
    (d : Date) : Prop :=
  Period.lastDay «公告の日» «第五十二条の六十一の十七第二項の申出の期間» < d ∧
  ∀ m ∈ «申出の日».toList, Period.lastDay «公告の日» «第五十二条の六十一の十七第二項の申出の期間» < m

instance (g : Date) (m : Option Date) (d : Date) :
    Decidable («第五十二条の六十一の十七第二項_三十日を経過しても申出がない» g m d) := by
  unfold «第五十二条の六十一の十七第二項_三十日を経過しても申出がない»; infer_instance

/-- 第二項: 所在を確知できないときに、内閣府令で定めるところにより、その事実を公告し、その公告の日から三十日を
経過しても当該電子決済等代行業者から申出がない（日 d に取り消す。）。 -/
@[provision "52_61_17/2", term "電子決済等代行業者の営業所若しくは事務所の所在地を確知できないとき、又は電子決済等代行業者の所在（法人である場合にあつては、その法人を代表する役員の所在）を確知できないときは、内閣府令で定めるところにより、その事実を公告し、その公告の日から三十日を経過しても当該電子決済等代行業者から申出がない"
    en "the location or whereabouts cannot be ascertained, public notice has been given as prescribed by Cabinet Office Order, and no offer has been made by the provider even after thirty days from that notice"]
def «第五十二条の六十一の十七第二項の事由» (w : «第五十二条の六十一の十七の事実») («電子決済等代行業者» : Ref «民法».«人»)
    (d : Date) : Prop :=
  «第五十二条の六十一の十七第二項_所在を確知できない» w «電子決済等代行業者» ∧
  ∃ g ∈ (w.«第五十二条の六十一の十七第二項の公告の日» «電子決済等代行業者»).toList,
    «第五十二条の六十一の十七第二項_内閣府令で定めるところによる公告» w «電子決済等代行業者» ∧
    «第五十二条の六十一の十七第二項_三十日を経過しても申出がない» g
      (w.«第五十二条の六十一の十七第二項の申出の日» «電子決済等代行業者») d

instance (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人») (d : Date) :
    Decidable («第五十二条の六十一の十七第二項の事由» w p d) := by
  unfold «第五十二条の六十一の十七第二項の事由»; infer_instance

/-- 第二項: 内閣総理大臣は、所在を確知できないときは、内閣府令で定めるところにより、その事実を公告し、その公告の日
から三十日を経過しても当該電子決済等代行業者から申出がないときは、当該電子決済等代行業者の第五十二条の六十一の二の
登録を取り消すことができる。この取消しについて（内容が第二項の取消しであり、取り消す日に当該電子決済等代行業者に
第二項の事由がある。）。 -/
@[provision "52_61_17/2", term "内閣総理大臣は、電子決済等代行業者の営業所若しくは事務所の所在地を確知できないとき、又は電子決済等代行業者の所在（法人である場合にあつては、その法人を代表する役員の所在）を確知できないときは、内閣府令で定めるところにより、その事実を公告し、その公告の日から三十日を経過しても当該電子決済等代行業者から申出がないときは、当該電子決済等代行業者の第五十二条の六十一の二の登録を取り消すことができる"
    en "When the location of a business office or office of an electronic payment intermediary service provider, or the whereabouts of the provider (for a juridical person, of its representative officer), cannot be ascertained, the Prime Minister may give public notice of that fact as prescribed by Cabinet Office Order and, if no offer is made by the provider within thirty days from the date of the notice, revoke its registration under Article 52-61-2"]
def «第五十二条の六十一の十七第二項の処分をすることができる» (w : «第五十二条の六十一の十七の事実»)
    («電子決済等代行業者» : Ref «民法».«人») («処分又は命令» : Ref «第五十二条の六十一の十七の処分又は命令») : Prop :=
  w.«第五十二条の六十一の十七_処分又は命令の内容» «処分又は命令» = .«第二項の電子決済等代行業者の登録の取消し» ∧
  «第五十二条の六十一の十七第二項の事由» w «電子決済等代行業者» (w.«第五十二条の六十一の十七_処分をする日» «処分又は命令»)

instance (w : «第五十二条の六十一の十七の事実») (p : Ref «民法».«人»)
    (o : Ref «第五十二条の六十一の十七の処分又は命令») :
    Decidable («第五十二条の六十一の十七第二項の処分をすることができる» w p o) := by
  unfold «第五十二条の六十一の十七第二項の処分をすることができる»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 前項の規定による処分については、行政手続法第三章（不利益処分）の規定は、適用しない。その処分又は命令に
同章の規定が適用されない（第二項による登録の取消しである。）。 -/
@[provision "52_61_17/3", term "前項の規定による処分については、行政手続法第三章（不利益処分）の規定は、適用しない"
    en "Chapter III (Adverse Dispositions) of the Administrative Procedure Act does not apply to a disposition under the preceding paragraph"]
def «第五十二条の六十一の十七第三項_行政手続法第三章の規定を適用しない処分» (w : «第五十二条の六十一の十七の事実»)
    («処分又は命令» : Ref «第五十二条の六十一の十七の処分又は命令») : Prop :=
  match w.«第五十二条の六十一の十七_処分又は命令の内容» «処分又は命令» with
  | .«第二項の電子決済等代行業者の登録の取消し» => True
  | _ => False

instance (w : «第五十二条の六十一の十七の事実») (o : Ref «第五十二条の六十一の十七の処分又は命令») :
    Decidable («第五十二条の六十一の十七第三項_行政手続法第三章の規定を適用しない処分» w o) := by
  unfold «第五十二条の六十一の十七第三項_行政手続法第三章の規定を適用しない処分»; split <;> infer_instance

end «銀行法»
