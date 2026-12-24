import Horei
import Law.L129AC0000000089.Art141
import Law.L336AC0000000159.Art35_4
import Law.L336AC0000000159.Art35_5
import Law.L336AC0000000159.Art35_13

/-!
# 割賦販売法 第三十五条の十四（指定の取消し等） — 受託事業の不開始・休止による取消し（第一項）、法令違反等による取消し又は受託事業の停止命令（第二項）

* 第二項第二号「第三十五条の五第一号、第六号又は第七号の規定に該当することとなつたとき」は、
  基準日（処分をする日）の事実でそれらの号に該当することとする。
* 第二項第三号「前条の規定による命令」は第三十五条の十三の命令（`«第三十五条の十三の命令に違反した»`）。
* 本条による取消しを受けた者・その役員の欠格（第三十五条の五第五号・第七号ニ）は、第三十五条の五が
  取消しの根拠（第一項又は第二項）と取消しの日を問う実体 `«受託機関の指定の取消し»` で表す（循環を
  避けるため同条は本条を import しない。）。

読み方（関係による符号化。`Horei.Relation`）:
* 指定受託機関は人（`Ref «民法».«人»`）であり、規定は判断の日（`«基準日»`）、状況とその人（`«指定受託機関»`）を
  受け取る。指定受託機関であること・指定を受けた日は第十八条の三の事実、第三十五条の五各号はその人についての
  同条の定義、受けた第三十五条の十三の命令とその違反は同条の事実による。状況 `«第三十五条の十四の事実»` は
  第三十五条の十三の状況を拡張する。参照符号化の `«受託機関の事実»` の記録と、命令の記録の一覧は廃した。
* 受託事業を開始した日、受託事業を休止した日、その日から引き続き期間（六月）受託事業を休止したか、この法律の規定に違反したか、第三十五条の十三の
  命令に違反したか、他の処分に違反したか、不正の手段により指定を受けたかは指定受託機関の事実とする。
* 取消し・停止命令は経済産業大臣の権限であり、権限は定数（第一項の取消し、第二項の取消し、第二項の停止の命令）、
  その権限を行う行政機関は第四十八条の `«第四十八条_行使者»` による。
* 第一項「指定を受けた日から六月以内に受託事業を開始しないとき」: 指定を受けた日の翌日から起算
  する六月の期間（民法第百四十条）の末日までに受託事業を開始せず、その末日を過ぎた。
* 第一項「引き続き六月以上受託事業を休止したとき」: 受託事業を休止した日（休止という行為の日）と、その日から
  期間（定数「六月」、民法第百四十条により初日を算入しない。）引き続き受託事業を休止したかを指定受託機関の事実と
  して問う（期間を含んだ Bool を問わず、期間は定数のまま置く。）。期間の末日は民法第百四十一条の定義による。
* 第二項「六月以内の期間を定めて」: 停止の初日から起算する六月の期間の末日以前に停止の末日がある。
* 第二項第四号「前号に掲げるもののほか」: 第三号に該当しない場合の、この法律の規定に基づく経済産業
  大臣の他の処分への違反。
-/

open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 事実 -/

/-- 第三十五条の十四の判断に要する、指定受託機関に関する事実（第三十五条の十三の事実を拡張する。）。 -/
@[provision "35_14", situation]
structure «第三十五条の十四の事実» extends «第三十五条の十三の事実» where
  /-- 第一項: その者が受託事業を開始した日。開始していなければ none。 -/
  «第三十五条の十四_受託事業を開始した日» : Ref «民法».«人» → Option Date
  /-- 第一項: その者が受託事業を休止した日（休止していなければ none）。 -/
  «第三十五条の十四_受託事業を休止した日» : Ref «民法».«人» → Option Date
  /-- 第一項: その者が、休止の初日から期間（民法の期間計算により初日を算入しない。）引き続き受託事業を休止したか。 -/
  «第三十五条の十四_引き続き受託事業を休止した» :
    Ref «民法».«人» → («休止の初日» : Date) → («期間» : Period) → Bool
  /-- 第二項第一号: その者がこの法律の規定に違反したか。 -/
  «第三十五条の十四_この法律の規定に違反した» : Ref «民法».«人» → Bool
  /-- 第二項第三号: その者が受けた前条（第三十五条の十三）の命令のうち、当該指定受託機関が違反したもの。 -/
  «第三十五条の十四_前条の規定による命令に違反した» : Ref «第三十五条の十三の命令» → Bool
  /-- 第二項第四号: その者がこの法律の規定に基づく経済産業大臣の処分（第三十五条の十三の命令を除く。）に
  違反したか。 -/
  «第三十五条の十四_経済産業大臣の他の処分に違反した» : Ref «民法».«人» → Bool
  /-- 第二項第五号: その者が不正の手段により指定を受けたか。 -/
  «第三十五条の十四_不正の手段により指定を受けた» : Ref «民法».«人» → Bool
attribute [provision "35_14/1", term "受託事業を開始" en "commence the trust business (date it was commenced)"] «割賦販売法».«第三十五条の十四の事実».«第三十五条の十四_受託事業を開始した日»
attribute [provision "35_14/1", term "受託事業を休止" en "suspend the trust business (date the suspension began)"] «割賦販売法».«第三十五条の十四の事実».«第三十五条の十四_受託事業を休止した日»
attribute [provision "35_14/1", term "引き続き六月以上受託事業を休止した" en "has suspended the trust business continuously for the period (six months) from the first day of the suspension"] «割賦販売法».«第三十五条の十四の事実».«第三十五条の十四_引き続き受託事業を休止した»
attribute [provision "35_14/2/3", term "命令に違反した" en "has violated the order"] «割賦販売法».«第三十五条の十四の事実».«第三十五条の十四_前条の規定による命令に違反した»
attribute [provision "35_14/2/1", term "この法律の規定に違反した" en "has violated a provision of this Act"] «割賦販売法».«第三十五条の十四の事実».«第三十五条の十四_この法律の規定に違反した»
attribute [provision "35_14/2/4", term "この法律の規定に基づく経済産業大臣の処分に違反した" en "has violated another disposition of the Minister of Economy, Trade and Industry under this Act"] «割賦販売法».«第三十五条の十四の事実».«第三十五条の十四_経済産業大臣の他の処分に違反した»
attribute [provision "35_14/2/5", term "不正の手段により指定を受けた" en "has obtained the designation by wrongful means"] «割賦販売法».«第三十五条の十四の事実».«第三十五条の十四_不正の手段により指定を受けた»

/-! ## 第一項 -/

/-- 第一項: 指定を受けた日から六月以内に受託事業を開始しない（その期間の末日までに開始せず、
基準日にその末日を過ぎている。）。 -/
@[provision "35_14/1", term "指定を受けた日から六月以内に受託事業を開始しないとき"
    en "when it fails to commence the trust business within six months from the date of designation"]
def «六月以内に受託事業を開始しない» («基準日» : Date) (w : «第三十五条の十四の事実»)
    («指定受託機関» : Ref «民法».«人») : Prop :=
  ∃ d ∈ (w.«第十八条の三_経済産業大臣の指定を受けた日» «指定受託機関»).toList,
    «民法».«期間の末日» { «期間» := .months 6, «期間の初日» := d, «午前零時から始まる» := false } < «基準日» ∧
    ∀ s ∈ (w.«第三十五条の十四_受託事業を開始した日» «指定受託機関»).toList,
      «民法».«期間の末日» { «期間» := .months 6, «期間の初日» := d, «午前零時から始まる» := false } < s

instance («基準日» : Date) (w : «第三十五条の十四の事実») (p : Ref «民法».«人») :
    Decidable («六月以内に受託事業を開始しない» «基準日» w p) := by
  unfold «六月以内に受託事業を開始しない»; infer_instance

/-- 第一項: 引き続き受託事業を休止したことが取消しの事由となる期間（六月）。 -/
@[provision "35_14/1", term "六月" context "引き続き六月以上" en "six months (period of continuous suspension)"]
def «受託事業の休止の期間» : Period := .months 6

/-- 第一項: 指定受託機関の指定を取り消す経済産業大臣の権限。 -/
@[provision "35_14/1", term "その指定を取り消す" actor "経済産業大臣"
    en "revoke the designation (failure to commence or suspension of trust business)"]
def «第三十五条の十四第一項の取消しの権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の十四第一項の指定の取消し"

/-- 第一項: 経済産業大臣は、指定受託機関が指定を受けた日から六月以内に受託事業を開始しないとき、
又は引き続き六月以上受託事業を休止したときは、その指定を取り消すことができる。 -/
@[provision "35_14/1", term "経済産業大臣は、指定受託機関が指定を受けた日から六月以内に受託事業を開始しないとき、又は引き続き六月以上受託事業を休止したときは、その指定を取り消すことができる"
    en "where a designated trust institution fails to commence the trust business within six months from the date of designation, or has suspended it continuously for six months or more, the Minister of Economy, Trade and Industry may revoke the designation"]
def «第三十五条の十四第一項の取消しをすることができる» («基準日» : Date)
    (w : «第三十五条の十四の事実») («指定受託機関» : Ref «民法».«人») : Prop :=
  «割賦販売法».«指定受託機関» w.«to第十八条の三の事実» «指定受託機関» ∧
  («六月以内に受託事業を開始しない» «基準日» w «指定受託機関» ∨
    ∃ s ∈ (w.«第三十五条の十四_受託事業を休止した日» «指定受託機関»).toList,
      w.«第三十五条の十四_引き続き受託事業を休止した» «指定受託機関» s «受託事業の休止の期間» = true)

instance («基準日» : Date) (w : «第三十五条の十四の事実») (p : Ref «民法».«人») :
    Decidable («第三十五条の十四第一項の取消しをすることができる» «基準日» w p) := by
  unfold «第三十五条の十四第一項の取消しをすることができる»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号: この法律の規定に違反したとき。 -/
@[provision "35_14/2/1", term "この法律の規定に違反したとき" en "when it has violated a provision of this Act"]
def «第三十五条の十四第二項第一号» (w : «第三十五条の十四の事実») («指定受託機関» : Ref «民法».«人») : Prop :=
  w.«第三十五条の十四_この法律の規定に違反した» «指定受託機関» = true

instance (w : «第三十五条の十四の事実») (p : Ref «民法».«人») : Decidable («第三十五条の十四第二項第一号» w p) := by
  unfold «第三十五条の十四第二項第一号»; infer_instance

/-- 第二項第二号: 第三十五条の五第一号、第六号又は第七号の規定に該当することとなつたとき。 -/
@[provision "35_14/2/2", term "第三十五条の五第一号、第六号又は第七号の規定に該当することとなつたとき"
    en "when it has come to fall under Article 35-5(i), (vi) or (vii)"]
def «第三十五条の十四第二項第二号» («基準日» : Date) (w : «第三十五条の十四の事実»)
    («指定受託機関» : Ref «民法».«人») : Prop :=
  «第三十五条の五第一号» w.«to第三十五条の五の事実» «指定受託機関» ∨
  «第三十五条の五第六号» «基準日» w.«to第三十五条の五の事実» «指定受託機関» ∨
  «第三十五条の五第七号» «基準日» w.«to第三十五条の五の事実» «指定受託機関»

instance («基準日» : Date) (w : «第三十五条の十四の事実») (p : Ref «民法».«人») :
    Decidable («第三十五条の十四第二項第二号» «基準日» w p) := by
  unfold «第三十五条の十四第二項第二号»; infer_instance

/-- 第二項第三号: 前条（第三十五条の十三）の規定による命令に違反したとき（その者が受けた命令のいずれかに違反した。）。 -/
@[provision "35_14/2/3", term "前条の規定による命令に違反したとき" en "when it has violated an order under the preceding Article"]
def «第三十五条の十四第二項第三号» (w : «第三十五条の十四の事実») («指定受託機関» : Ref «民法».«人») : Prop :=
  ∃ o ∈ w.«第三十五条の十三_受けた命令» «指定受託機関», w.«第三十五条の十四_前条の規定による命令に違反した» o = true

instance (w : «第三十五条の十四の事実») (p : Ref «民法».«人») : Decidable («第三十五条の十四第二項第三号» w p) := by
  unfold «第三十五条の十四第二項第三号»; infer_instance

/-- 第二項第四号: 前号に掲げるもののほか、この法律の規定に基づく経済産業大臣の処分に違反したとき。 -/
@[provision "35_14/2/4", term "前号に掲げるもののほか、この法律の規定に基づく経済産業大臣の処分に違反したとき"
    en "when, besides the case in the preceding item, it has violated a disposition of the Minister of Economy, Trade and Industry under this Act"]
def «第三十五条の十四第二項第四号» (w : «第三十五条の十四の事実») («指定受託機関» : Ref «民法».«人») : Prop :=
  ¬ «第三十五条の十四第二項第三号» w «指定受託機関» ∧
  w.«第三十五条の十四_経済産業大臣の他の処分に違反した» «指定受託機関» = true

instance (w : «第三十五条の十四の事実») (p : Ref «民法».«人») : Decidable («第三十五条の十四第二項第四号» w p) := by
  unfold «第三十五条の十四第二項第四号»; infer_instance

/-- 第二項第五号: 不正の手段により指定を受けたとき。 -/
@[provision "35_14/2/5", term "不正の手段により指定を受けたとき" en "when it has obtained the designation by wrongful means"]
def «第三十五条の十四第二項第五号» (w : «第三十五条の十四の事実») («指定受託機関» : Ref «民法».«人») : Prop :=
  w.«第三十五条の十四_不正の手段により指定を受けた» «指定受託機関» = true

instance (w : «第三十五条の十四の事実») (p : Ref «民法».«人») : Decidable («第三十五条の十四第二項第五号» w p) := by
  unfold «第三十五条の十四第二項第五号»; infer_instance

/-- 第二項: 指定受託機関が次の各号（第一号〜第五号）の一に該当する。 -/
@[provision "35_14/2", term "指定受託機関が次の各号の一に該当するとき"
    en "when a designated trust institution falls under any of the following items"]
def «第三十五条の十四第二項各号の一に該当する» («基準日» : Date) (w : «第三十五条の十四の事実»)
    («指定受託機関» : Ref «民法».«人») : Prop :=
  «第三十五条の十四第二項第一号» w «指定受託機関» ∨ «第三十五条の十四第二項第二号» «基準日» w «指定受託機関» ∨
  «第三十五条の十四第二項第三号» w «指定受託機関» ∨ «第三十五条の十四第二項第四号» w «指定受託機関» ∨
  «第三十五条の十四第二項第五号» w «指定受託機関»

instance («基準日» : Date) (w : «第三十五条の十四の事実») (p : Ref «民法».«人») :
    Decidable («第三十五条の十四第二項各号の一に該当する» «基準日» w p) := by
  unfold «第三十五条の十四第二項各号の一に該当する»; infer_instance

/-- 第二項: 停止を命ずる受託事業の範囲。 -/
@[provision "35_14/2", term "全部若しくは一部" en "all or part"]
inductive «受託事業の停止の範囲» where
  /-- 受託事業の全部。 -/
  | «全部»
  /-- 受託事業の一部。 -/
  | «一部»
  deriving Repr, DecidableEq
attribute [provision "35_14/2", term "全部" en "all"] «割賦販売法».«受託事業の停止の範囲».«全部»
attribute [provision "35_14/2", term "一部" en "part"] «割賦販売法».«受託事業の停止の範囲».«一部»

/-- 第二項: 経済産業大臣がする処分。 -/
@[provision "35_14/2", term "その指定を取り消し、又は六月以内の期間を定めて受託事業の全部若しくは一部の停止を命ずる"
    en "revoke the designation, or order suspension of all or part of the trust business for a set period of no more than six months"]
inductive «第三十五条の十四第二項の処分» where
  /-- 指定の取消し。 -/
  | «指定の取消し»
  /-- 期間を定めた受託事業の全部又は一部の停止の命令。停止の範囲、停止期間の初日と末日を伴う。 -/
  | «受託事業の停止の命令» («範囲» : «受託事業の停止の範囲») («停止の初日» : Date) («停止の末日» : Date)
  deriving Repr, DecidableEq
attribute [provision "35_14/2", term "その指定を取り消し" en "revoke the designation"] «割賦販売法».«第三十五条の十四第二項の処分».«指定の取消し»
attribute [provision "35_14/2", term "受託事業の全部若しくは一部の停止" en "suspension of all or part of the trust business"] «割賦販売法».«第三十五条の十四第二項の処分».«受託事業の停止の命令»

/-- 第二項: 受託事業の停止を命ずることができる期間の上限（六月以内の期間）。 -/
@[provision "35_14/2", term "六月以内の期間"
    en "period not exceeding six months"]
def «受託事業の停止の期間の上限» : Period := .months 6

/-- 第二項: 定めた停止の期間が六月以内である（停止の初日から起算する六月の期間の末日以前に停止の
末日がある。）。 -/
@[provision "35_14/2", term "六月以内の期間を定めて" en "setting a period of no more than six months"]
def «六月以内の期間を定めた» («初日» «末日» : Date) : Prop :=
  «初日» ≤ «末日» ∧
  «末日» ≤ «民法».«期間の末日» { «期間» := «受託事業の停止の期間の上限», «期間の初日» := «初日», «午前零時から始まる» := true }

instance («初日» «末日» : Date) : Decidable («六月以内の期間を定めた» «初日» «末日») := by
  unfold «六月以内の期間を定めた»; infer_instance

/-- 第二項: 指定を取り消す経済産業大臣の権限。 -/
@[provision "35_14/2", term "その指定を取り消し" "ことができる" actor "経済産業大臣"
    en "may revoke the designation"]
def «第三十五条の十四第二項の取消しの権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の十四第二項の指定の取消し"

/-- 第二項: 受託事業の全部又は一部の停止を命ずる経済産業大臣の権限。 -/
@[provision "35_14/2", term "六月以内の期間を定めて受託事業の全部若しくは一部の停止を命ずる" "ことができる" actor "経済産業大臣"
    en "may order suspension of all or part of the trust business"]
def «第三十五条の十四第二項の停止の命令の権限» : Ref «第四十八条の権限» :=
  named% "割賦販売法第三十五条の十四第二項の受託事業の停止の命令"

/-- 第二項: 経済産業大臣は、指定受託機関が次の各号の一に該当するときは、その指定を取り消し、又は
六月以内の期間を定めて受託事業の全部若しくは一部の停止を命ずることができる。 -/
@[provision "35_14/2", term "経済産業大臣は、指定受託機関が次の各号の一に該当するときは、その指定を取り消し、又は六月以内の期間を定めて受託事業の全部若しくは一部の停止を命ずることができる"
    en "where a designated trust institution falls under any of the following items, the Minister of Economy, Trade and Industry may revoke the designation, or order suspension of all or part of the trust business for a set period of no more than six months"]
def «第三十五条の十四第二項の処分をすることができる» («基準日» : Date)
    (w : «第三十五条の十四の事実») («指定受託機関» : Ref «民法».«人») (d : «第三十五条の十四第二項の処分») : Prop :=
  «割賦販売法».«指定受託機関» w.«to第十八条の三の事実» «指定受託機関» ∧
  «第三十五条の十四第二項各号の一に該当する» «基準日» w «指定受託機関» ∧
  match d with
  | .«指定の取消し» => True
  | .«受託事業の停止の命令» _ f l => «六月以内の期間を定めた» f l

instance («基準日» : Date) (w : «第三十五条の十四の事実») (p : Ref «民法».«人») (d : «第三十五条の十四第二項の処分») :
    Decidable («第三十五条の十四第二項の処分をすることができる» «基準日» w p d) := by
  unfold «第三十五条の十四第二項の処分をすることができる»; split <;> infer_instance

end «割賦販売法»
