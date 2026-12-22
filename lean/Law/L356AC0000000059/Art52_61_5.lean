import Horei
import Law.L356AC0000000059.Art52_61

/-! # 銀行法 第五十二条の六十一の五（登録の拒否） — Art52_61 の符号化を補う部分

本条の本体（第一項各号イ〜ホ・第二号・第三号の判断、`«登録拒否事由»`、拒否義務と第二項の通知義務）は
`Law/L356AC0000000059/Art52_61.lean` が既に符号化しており、その名前を他の条文（施行規則第三十四条の六十四の二、
別表第四、法第四十四条、第五十二条の十九、第五十二条の六十一の三十 など）が用いている。本モジュールはそれを
変更せず、次のものだけを加える。

* `«第五十二条の六十一の五第一項各号のいずれかに該当する»`: 第一項各号（第一号〜第三号）のいずれかに該当する
  登録申請者。虚偽記載等を除いた各号該当だけを、登録の取消し（第五十二条の六十一の十七。未符号化）など
  「第五十二条の六十一の五第一項各号のいずれかに該当する」を参照する規定が呼べるようにする。
* 柱書の「重要な事項」「重要な事実」（判断を要する事項、`status "open"`）の定義
  `«第五十二条の六十一の五_登録申請書等の重要な虚偽記載等»` は、Art52_61 の `«登録拒否事由»` が呼ぶので Art52_61 に置く。
* 第一号ホの「その他政令で定める法律」（委任事項、`status "delegated"`）と、罰金の刑が第一号ホに掲げるもの
  （列挙された法律・政令で定める法律・これらに相当する外国の法令の規定に違反したもの）であるかの判断。
  Art52_61 の `«罰金刑»` の一覧（`«受けた罰金刑»`）は、この判断に当たる罰金の刑だけを入れるものである。
  違反した規定の法令は、三つの別（列挙された法律・その他政令で定める法律・これらに相当する外国の法令）の
  それぞれに当たるかを真偽値で問う（本文が挙げるのはこの三つだけである。）。

第二号ロ（４）・（５）の「処分（命令）の日前三十日以内にその法人の役員であつた」は、Art52_61 の `«自然人»` の
欄（その範囲の処分・命令だけを挙げる一覧）と `«処分を受けた法人の役員であった»`・`«命令を受けた法人の役員であった»`
が符号化する（旧符号化が本モジュールに置いていた、本文の述べない「役員を退いた日」から計算する重複の定義は廃した。）。

第一号ハ（１）〜（９）・ニ（１）〜（１０）の処分・命令の種類は Art52_61 の `«登録取消しの種類»`・
`«廃止命令の種類»` の構成子として符号化されている。

Source: e-Gov law 356AC0000000059, revision 356AC0000000059_20260812_508AC0000000064.
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第一項 各号該当 -/

/-- 第一項: 登録申請者が次の各号（第一号〜第三号）のいずれかに該当する。 -/
@[provision "52_61_5/1", term "登録申請者が次の各号のいずれかに該当する"
    en "the applicant for registration falls under any of the following items"]
def «第五十二条の六十一の五第一項各号のいずれかに該当する» («基準日» : Date) (w : «登録の申請に関する事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  «第一号該当» «基準日» w «登録申請者» ∨ «第二号該当» «基準日» w «登録申請者» ∨
    «第三号該当» «基準日» w «登録申請者»

instance («基準日» : Date) (w : «登録の申請に関する事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の五第一項各号のいずれかに該当する» «基準日» w p) := by
  unfold «第五十二条の六十一の五第一項各号のいずれかに該当する»; infer_instance

/-! ## 第一項第一号ホ 罰金の刑に係る法令 -/

/-- 第一号ホ: 処せられた罰金の刑（これに相当する外国の法令による刑を含む。）一件と、それが違反した規定の法令。
法令は、列挙された法律、その他政令で定める法律、これらに相当する外国の法令のそれぞれに当たるかを問う（いずれにも
当たらなければ、第一号ホに掲げる罰金の刑ではない。）。 -/
@[provision "52_61_5/1/1/5", term "規定に違反し" en "violation of provisions"]
structure «第五十二条の六十一の五の罰金の刑に係る違反» where
  /-- 罰金の刑（刑の執行を終わり、又は刑の執行を受けることがなくなつた日）。 -/
  «第五十二条の六十一の五_罰金の刑» : «罰金刑»
  /-- 違反した規定が、この法律、…株式会社商工組合中央金庫法の規定であるか。 -/
  «第五十二条の六十一の五_列挙された法律の規定に違反した» : Bool
  /-- 違反した規定が、その他政令で定める法律の規定であるか（委任事項）。 -/
  «第五十二条の六十一の五_違反した法律が政令で定める法律に該当する» : Bool
  /-- 違反した規定が、これらに相当する外国の法令の規定であるか。 -/
  «第五十二条の六十一の五_相当する外国の法令の規定に違反した» : Bool
  deriving Repr, DecidableEq
attribute [provision "52_61_5/1/1/5", term "罰金の刑（これに相当する外国の法令による刑を含む。）" en "criminal fine (including an equivalent penalty under foreign laws and regulations)"] «銀行法».«第五十二条の六十一の五の罰金の刑に係る違反».«第五十二条の六十一の五_罰金の刑»
attribute [provision "52_61_5/1/1/5", term "この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、労働金庫法、金融サービスの提供及び利用環境の整備等に関する法律、農林中央金庫法、株式会社商工組合中央金庫法" en "this Act, the Agricultural Cooperatives Act, the Fishery Cooperatives Act, the Act on Financial Businesses by Cooperatives, the Shinkin Bank Act, the Labor Bank Act, the Act on the Provision of Financial Services and the Improvement of the Usage Environment, the Norinchukin Bank Act, the Shoko Chukin Bank Limited Act (whether the provision violated is theirs)"] «銀行法».«第五十二条の六十一の五の罰金の刑に係る違反».«第五十二条の六十一の五_列挙された法律の規定に違反した»
attribute [provision "52_61_5/1/1/5", term "その他政令で定める法律" en "other Acts specified by Cabinet Order (whether the provision violated is theirs)" status "delegated"] «銀行法».«第五十二条の六十一の五の罰金の刑に係る違反».«第五十二条の六十一の五_違反した法律が政令で定める法律に該当する»
attribute [provision "52_61_5/1/1/5", term "これらに相当する外国の法令" en "equivalent foreign laws and regulations (whether the provision violated is theirs)"] «銀行法».«第五十二条の六十一の五の罰金の刑に係る違反».«第五十二条の六十一の五_相当する外国の法令の規定に違反した»

/-- 第一号ホ: その他政令で定める法律（委任事項。政令が符号化されるまでは入力とする。）。 -/
@[provision "52_61_5/1/1/5", term "その他政令で定める法律"
    en "other Acts specified by Cabinet Order (refusal of registration, electronic payment intermediate service)"
    status "delegated"]
def «第五十二条の六十一の五_その他政令で定める法律» (k : «第五十二条の六十一の五の罰金の刑に係る違反») : Prop :=
  k.«第五十二条の六十一の五_違反した法律が政令で定める法律に該当する» = true

instance (k : «第五十二条の六十一の五の罰金の刑に係る違反») :
    Decidable («第五十二条の六十一の五_その他政令で定める法律» k) := by
  unfold «第五十二条の六十一の五_その他政令で定める法律»; infer_instance

/-- 第一号ホ: この法律、…株式会社商工組合中央金庫法その他政令で定める法律又はこれらに相当する外国の法令の規定に
違反したもの（その違反による罰金の刑）。 -/
@[provision "52_61_5/1/1/5",
  term "この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、労働金庫法、金融サービスの提供及び利用環境の整備等に関する法律、農林中央金庫法、株式会社商工組合中央金庫法その他政令で定める法律又はこれらに相当する外国の法令の規定に違反し"
    en "violated the provisions of this Act, the Agricultural Cooperatives Act, the Fishery Cooperatives Act, the Act on Financial Businesses by Cooperatives, the Shinkin Bank Act, the Labor Bank Act, the Act on the Provision of Financial Services and the Improvement of the Usage Environment, the Norinchukin Bank Act, the Shoko Chukin Bank Limited Act, other Acts specified by Cabinet Order, or equivalent foreign laws and regulations"]
def «第五十二条の六十一の五_第一号ホに掲げる罰金の刑» (k : «第五十二条の六十一の五の罰金の刑に係る違反») : Prop :=
  k.«第五十二条の六十一の五_列挙された法律の規定に違反した» = true ∨
  «第五十二条の六十一の五_その他政令で定める法律» k ∨
  k.«第五十二条の六十一の五_相当する外国の法令の規定に違反した» = true

instance (k : «第五十二条の六十一の五の罰金の刑に係る違反») :
    Decidable («第五十二条の六十一の五_第一号ホに掲げる罰金の刑» k) := by
  unfold «第五十二条の六十一の五_第一号ホに掲げる罰金の刑»; infer_instance

/-- 第一号ホ: 第一号ホに掲げる罰金の刑に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた
日から五年を経過しない（`«ホ_五年内の罰金刑»` を、その罰金の刑に掲げるものに限つて呼ぶ。）。 -/
@[provision "52_61_5/1/1/5",
  term "この法律、農業協同組合法、水産業協同組合法、協同組合による金融事業に関する法律、信用金庫法、労働金庫法、金融サービスの提供及び利用環境の整備等に関する法律、農林中央金庫法、株式会社商工組合中央金庫法その他政令で定める法律又はこれらに相当する外国の法令の規定に違反し、罰金の刑（これに相当する外国の法令による刑を含む。）に処せられ、その刑の執行を終わり、又はその刑の執行を受けることがなくなつた日から五年を経過しない者"
    en "person who violated the provisions of the listed Acts, other Acts specified by Cabinet Order or equivalent foreign laws and regulations, was sentenced to a fine (including an equivalent penalty under foreign laws), and for whom five years have not passed since the sentence was served or ceased to be enforced"]
def «第五十二条の六十一の五第一項第一号ホ» («基準日» : Date)
    (ks : List «第五十二条の六十一の五の罰金の刑に係る違反») : Prop :=
  «ホ_五年内の罰金刑» «基準日»
    ((ks.filter (fun k => decide («第五十二条の六十一の五_第一号ホに掲げる罰金の刑» k))).map
      (·.«第五十二条の六十一の五_罰金の刑»))

instance («基準日» : Date) (ks : List «第五十二条の六十一の五の罰金の刑に係る違反») :
    Decidable («第五十二条の六十一の五第一項第一号ホ» «基準日» ks) := by
  unfold «第五十二条の六十一の五第一項第一号ホ»; infer_instance

end «銀行法»
