import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_3

/-! # 銀行法 第五十二条の二十一（銀行持株会社の業務範囲等）

第一項（最上位の銀行持株会社の経営管理の義務）、第二項（業務範囲の制限）、第三項（子会社である
銀行の業務の健全かつ適切な運営の確保に努める義務）、第四項（「経営管理」の定義）を、関係による符号化
（`Horei.Relation`）で符号化する。

読み方:

* 規定は銀行持株会社を `Ref «民法».«人»` として受け取る。銀行持株会社・子会社・銀行は第二条の定義で、
  その人について判断する（第二条の `«持株会社の事実»` を拡張する。）。
* 第一項括弧書の「他の銀行又は銀行持株会社の子会社でないもの」は、第十六条の三第一項の同じ文言の定義
  `«第十六条の三_他の銀行又は銀行持株会社の子会社でない»`（この状況の人のうち当該者を子会社とする他の銀行又は
  銀行持株会社がない。）を呼ぶ（本条に置いていた同じ定義の写しは削除した。）。
* 銀行持株会社が営む一の業務は第二条第二十五項の実体 `«業務»` であり、銀行持株会社ごとに営む業務の一覧
  （すべてを挙げたもの）を問う。業務の区分（経営管理、附帯する業務、その他の業務）は業務の事実
  `«銀行持株会社の業務の別»` で、経営管理の対象とする会社は業務の事実 `«経営管理の対象とする会社»`
  （人を指す。経営管理である場合に限つて問う。）で問う（旧符号化は会社の番号を区分の値に持たせていた。）。
* 「銀行持株会社グループ」は第十二条の二第三項第一号が「銀行持株会社及びその子会社の集団」と定義する
  語であり、第十二条の二が本条を参照するので、その文言どおり第二条の子会社から組み立てる（PLACEHOLDER）。
  第十二条の二の «第十二条の二第三項の銀行持株会社グループに属する» と組み立て方が同じであるにとどまり、
  本来の定義は本モジュールを import するので呼べない（循環）。第十六条の三の「銀行グループ」とは別の用語であり、
  組み立て方が同じであるにとどまる（duplicate-definition の allow を置く。）。
* 第四項第一号・第三号・第四号の内閣府令で定めるものは委任事項、第二号の「必要な調整」は判断を
  要する事項であり、それぞれ銀行持株会社が行つているかをその人の事実とする。
* 第二項の「附帯する業務」に当たるかは判断を要するので、業務の区分の一つとして問う。
* 第一項・第三項の義務は銀行持株会社が負い、特定の者に対して負うものではなく（`.none`）、期限の定めが
  ないので `.continuing` とする。第三項は努力義務である。
-/

-- lint: allow duplicate-definition 52_21/2 「銀行持株会社グループ」（銀行持株会社及びその子会社の集団。第十二条の二第三項第一号）と第十六条の三の「銀行グループ」（銀行及びその子会社の集団）は別の法定の用語で、組み立て方が同じであるにとどまる。

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第二項: 銀行持株会社が営む一の業務の区分。 -/
@[provision "52_21/2", term "当該銀行持株会社の属する銀行持株会社グループの経営管理（当該銀行持株会社及びその子会社に係るものに限る。次条第一項において同じ。）及びこれに附帯する業務のほか、他の業務"
    en "the business management of the group, business incidental to it, and other business"]
inductive «銀行持株会社の営む業務の区分» where
  /-- 経営管理（第四項各号のいずれか）。対象とする会社は業務の事実 `«経営管理の対象とする会社»` で問う。 -/
  | «経営管理»
  /-- 経営管理に附帯する業務（附帯するかは判断を要する。）。 -/
  | «経営管理に附帯する業務»
  /-- 他の業務。 -/
  | «他の業務»
  deriving Repr, DecidableEq
attribute [provision "52_21/2", term "経営管理" en "business management"] «銀行法».«銀行持株会社の営む業務の区分».«経営管理»
attribute [provision "52_21/2", term "これに附帯する業務" en "business incidental to it"] «銀行法».«銀行持株会社の営む業務の区分».«経営管理に附帯する業務»
attribute [provision "52_21/2", term "他の業務" en "other business"] «銀行法».«銀行持株会社の営む業務の区分».«他の業務»

/-- 第五十二条の二十一の判断に必要な、銀行持株会社の業務と経営管理の状況に関する事実。 -/
@[provision "52_21", situation]
structure «第五十二条の二十一の事実» extends «持株会社の事実» where
  /-- 第四項第一号: その者が、その属する銀行持株会社グループの経営の基本方針その他これに準ずる方針として
  内閣府令で定めるものの策定及びその適正な実施の確保を行つているか（委任事項）。 -/
  «グループの経営の基本方針等の策定及び適正な実施の確保を行つている» : Ref «民法».«人» → Bool
  /-- 第四項第二号: その者が、その属する銀行持株会社グループに属する会社相互の利益が相反する場合における
  必要な調整を行つているか（判断を要する事項）。 -/
  «グループに属する会社相互の利益相反の必要な調整を行つている» : Ref «民法».«人» → Bool
  /-- 第四項第三号: その者が、その属する銀行持株会社グループの業務の執行が法令に適合することを確保する
  ために必要なものとして内閣府令で定める体制の整備を行つているか（委任事項）。 -/
  «グループの業務の執行の法令適合を確保する内閣府令で定める体制の整備を行つている» :
    Ref «民法».«人» → Bool
  /-- 第四項第四号: その者が、その属する銀行持株会社グループの業務の健全かつ適切な運営の確保に資する
  ものとして内閣府令で定めるものを行つているか（委任事項）。 -/
  «グループの健全かつ適切な運営の確保に資する内閣府令で定めるものを行つている» : Ref «民法».«人» → Bool
  /-- 第三項（第二項の判断に用いる。）: その者が営む業務（すべてを挙げる。）。 -/
  «銀行持株会社が営む業務» : Ref «民法».«人» → List (Ref «業務»)
  /-- 第二項: その業務の区分（経営管理、これに附帯する業務、その他の業務）。 -/
  «銀行持株会社の業務の別» : Ref «業務» → «銀行持株会社の営む業務の区分»
  /-- 第二項: 経営管理である業務の対象とする会社（経営管理である場合に限つて問う。）。 -/
  «経営管理の対象とする会社» : Ref «業務» → Ref «民法».«人»
  /-- 第三項: その者が、その子会社である銀行の業務の健全かつ適切な運営の確保に努めているか
  （努力の内容は判断を要する。）。 -/
  «子会社である銀行の業務の健全かつ適切な運営の確保に努めている» : Ref «民法».«人» → Bool
attribute [provision "52_21/4/1", term "銀行持株会社グループの経営の基本方針その他これに準ずる方針として内閣府令で定めるものの策定及びその適正な実施の確保" en "formulation of the basic management policy of the bank holding company group and other policies specified by Cabinet Office Ordinance, and ensuring their proper implementation"] «銀行法».«第五十二条の二十一の事実».«グループの経営の基本方針等の策定及び適正な実施の確保を行つている»
attribute [provision "52_21/4/2", term "銀行持株会社グループに属する会社相互の利益が相反する場合における必要な調整" en "necessary coordination in case of conflicts of interest among companies belonging to the bank holding company group"] «銀行法».«第五十二条の二十一の事実».«グループに属する会社相互の利益相反の必要な調整を行つている»
attribute [provision "52_21/4/3", term "銀行持株会社グループの業務の執行が法令に適合することを確保するために必要なものとして内閣府令で定める体制の整備" en "establishment of the system specified by Cabinet Office Ordinance as necessary to ensure that the business of the bank holding company group complies with laws and regulations"] «銀行法».«第五十二条の二十一の事実».«グループの業務の執行の法令適合を確保する内閣府令で定める体制の整備を行つている»
attribute [provision "52_21/4/4", term "前三号に掲げるもののほか、銀行持株会社グループの業務の健全かつ適切な運営の確保に資するものとして内閣府令で定めるもの" en "beyond the preceding three items, matters specified by Cabinet Office Ordinance as conducive to ensuring sound and appropriate operation of the business of the bank holding company group"] «銀行法».«第五十二条の二十一の事実».«グループの健全かつ適切な運営の確保に資する内閣府令で定めるものを行つている»
attribute [provision "52_21/3", term "その業務を営む" en "conducts its business"] «銀行法».«第五十二条の二十一の事実».«銀行持株会社が営む業務»
attribute [provision "52_21/2", term "当該銀行持株会社の属する銀行持株会社グループの経営管理（当該銀行持株会社及びその子会社に係るものに限る。次条第一項において同じ。）及びこれに附帯する業務のほか、他の業務" en "the business management of the group, business incidental to it, and other business"] «銀行法».«第五十二条の二十一の事実».«銀行持株会社の業務の別»
attribute [provision "52_21/2", term "当該銀行持株会社及びその子会社に係るもの" en "company to which the business management relates"] «銀行法».«第五十二条の二十一の事実».«経営管理の対象とする会社»
attribute [provision "52_21/3", term "その子会社である銀行の業務の健全かつ適切な運営の確保に努め" en "endeavours to ensure the sound and appropriate operation of the business of its subsidiary banks"] «銀行法».«第五十二条の二十一の事実».«子会社である銀行の業務の健全かつ適切な運営の確保に努めている»

-- Kept as a placeholder: import cycle (Art12_2 imports this module), so the definition there cannot be called from here.
-- PLACEHOLDER 356AC0000000059:12_2/3/1 «銀行持株会社グループに属する»
/-- 第十二条の二第三項第一号（同条は本条を参照する）: 「銀行持株会社グループ」とは、銀行持株会社及びその子会社の
集団をいう。会社 c が当該銀行持株会社の属する銀行持株会社グループに属する。 -/
@[provision "52_21/2", term "銀行持株会社グループ" en "bank holding company group"]
def «銀行持株会社グループに属する» (w : «子会社の事実») («当該銀行持株会社» c : Ref «民法».«人») : Prop :=
  c = «当該銀行持株会社» ∨ «子会社» w «当該銀行持株会社» c

instance (w : «子会社の事実») (p c : Ref «民法».«人») : Decidable («銀行持株会社グループに属する» w p c) := by
  unfold «銀行持株会社グループに属する»; infer_instance

/-! ## 第四項 経営管理 -/

/-- 第四項第一号: 銀行持株会社グループの経営の基本方針その他これに準ずる方針として内閣府令で定める
ものの策定及びその適正な実施の確保。 -/
@[provision "52_21/4/1", term "銀行持株会社グループの経営の基本方針その他これに準ずる方針として内閣府令で定めるものの策定及びその適正な実施の確保"
    en "basic management policy and other policies specified by Cabinet Office Ordinance"
    status "delegated"]
def «第四項第一号_基本方針等の策定及び適正な実施の確保» (w : «第五十二条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«グループの経営の基本方針等の策定及び適正な実施の確保を行つている» «銀行持株会社» = true

instance (w : «第五十二条の二十一の事実») (p : Ref «民法».«人») :
    Decidable («第四項第一号_基本方針等の策定及び適正な実施の確保» w p) := by
  unfold «第四項第一号_基本方針等の策定及び適正な実施の確保»; infer_instance

/-- 第四項第二号: 銀行持株会社グループに属する会社相互の利益が相反する場合における必要な調整。 -/
@[provision "52_21/4/2", term "銀行持株会社グループに属する会社相互の利益が相反する場合における必要な調整"
    en "necessary coordination in case of conflicts of interest" status "open"]
def «第四項第二号_利益相反の必要な調整» (w : «第五十二条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«グループに属する会社相互の利益相反の必要な調整を行つている» «銀行持株会社» = true

instance (w : «第五十二条の二十一の事実») (p : Ref «民法».«人») :
    Decidable («第四項第二号_利益相反の必要な調整» w p) := by
  unfold «第四項第二号_利益相反の必要な調整»; infer_instance

/-- 第四項第三号: 銀行持株会社グループの業務の執行が法令に適合することを確保するために必要なものと
して内閣府令で定める体制の整備。 -/
@[provision "52_21/4/3", term "銀行持株会社グループの業務の執行が法令に適合することを確保するために必要なものとして内閣府令で定める体制の整備" en "system for ensuring legal compliance specified by Cabinet Office Ordinance" status "delegated"]
def «第四項第三号_法令適合確保の体制の整備» (w : «第五十二条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«グループの業務の執行の法令適合を確保する内閣府令で定める体制の整備を行つている» «銀行持株会社» = true

instance (w : «第五十二条の二十一の事実») (p : Ref «民法».«人») :
    Decidable («第四項第三号_法令適合確保の体制の整備» w p) := by
  unfold «第四項第三号_法令適合確保の体制の整備»; infer_instance

/-- 第四項第四号: 前三号に掲げるもののほか、銀行持株会社グループの業務の健全かつ適切な運営の確保に
資するものとして内閣府令で定めるもの。 -/
@[provision "52_21/4/4", term "前三号に掲げるもののほか、銀行持株会社グループの業務の健全かつ適切な運営の確保に資するものとして内閣府令で定めるもの"
    en "matters conducive to sound and appropriate operation specified by Cabinet Office Ordinance"
    status "delegated"]
def «第四項第四号_健全かつ適切な運営の確保に資するもの» (w : «第五十二条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«グループの健全かつ適切な運営の確保に資する内閣府令で定めるものを行つている» «銀行持株会社» = true

instance (w : «第五十二条の二十一の事実») (p : Ref «民法».«人») :
    Decidable («第四項第四号_健全かつ適切な運営の確保に資するもの» w p) := by
  unfold «第四項第四号_健全かつ適切な運営の確保に資するもの»; infer_instance

/-- 第四項: 第一項及び第二項の「経営管理」とは、次に掲げるものをいう。その全部を行つている。 -/
@[provision "52_21/4", term "第一項及び第二項の「経営管理」とは、次に掲げるものをいう"
    en "\"business management\" in paragraphs (1) and (2) means the following"]
def «経営管理を行つている» (w : «第五十二条の二十一の事実») («銀行持株会社» : Ref «民法».«人») : Prop :=
  «第四項第一号_基本方針等の策定及び適正な実施の確保» w «銀行持株会社» ∧
  «第四項第二号_利益相反の必要な調整» w «銀行持株会社» ∧
  «第四項第三号_法令適合確保の体制の整備» w «銀行持株会社» ∧
  «第四項第四号_健全かつ適切な運営の確保に資するもの» w «銀行持株会社»

instance (w : «第五十二条の二十一の事実») (p : Ref «民法».«人») : Decidable («経営管理を行つている» w p) := by
  unfold «経営管理を行つている»; infer_instance

/-! ## 第一項 経営管理の義務 -/

/-- 第一項: 銀行持株会社（他の銀行又は銀行持株会社の子会社でないものに限る。）は、当該銀行持株会社の
属する銀行持株会社グループの経営管理を行わなければならない（期限の定めはなく、特定の者に対して負う
義務ではない。）。 -/
@[provision "52_21/1", term "銀行持株会社（他の銀行又は銀行持株会社の子会社でないものに限る。）は、当該銀行持株会社の属する銀行持株会社グループの経営管理を行わなければならない"
    en "a bank holding company (limited to one that is not a subsidiary of another bank or bank holding company) must carry out business management of the bank holding company group to which it belongs"]
def «第一項の経営管理の義務» (w : «第五十二条の二十一の事実») («銀行持株会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
      «第十六条の三_他の銀行又は銀行持株会社の子会社でない» w.«to持株会社の事実» «銀行持株会社» then
    some { obligor := .person «銀行持株会社», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 経営管理の義務を履行している（義務が生じない場合を含む。）。 -/
@[provision "52_21/1", term "当該銀行持株会社の属する銀行持株会社グループの経営管理を行わ"
    en "carries out business management of the bank holding company group to which it belongs"]
def «第一項の経営管理の義務を履行している» (w : «第五十二条の二十一の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第一項の経営管理の義務» w «銀行持株会社»).toList, «経営管理を行つている» w «銀行持株会社»

instance (w : «第五十二条の二十一の事実») (p : Ref «民法».«人») :
    Decidable («第一項の経営管理の義務を履行している» w p) := by
  unfold «第一項の経営管理の義務を履行している»; infer_instance

/-! ## 第二項 業務範囲 -/

/-- 第二項: 一の業務が、当該銀行持株会社の属する銀行持株会社グループの経営管理（当該銀行持株会社及び
その子会社に係るものに限る。）又はこれに附帯する業務である。 -/
@[provision "52_21/2", term "当該銀行持株会社の属する銀行持株会社グループの経営管理（当該銀行持株会社及びその子会社に係るものに限る。次条第一項において同じ。）及びこれに附帯する業務"
    en "business management of the bank holding company group to which the bank holding company belongs (limited to that relating to the bank holding company and its subsidiaries) and business incidental to it"]
def «第二項の営むことができる業務» (w : «第五十二条の二十一の事実») («銀行持株会社» : Ref «民法».«人»)
    (u : Ref «業務») : Prop :=
  match w.«銀行持株会社の業務の別» u with
  | .«経営管理» =>
    «銀行持株会社グループに属する» w.«to子会社の事実» «銀行持株会社» (w.«経営管理の対象とする会社» u)
  | .«経営管理に附帯する業務» => True
  | .«他の業務» => False

instance (w : «第五十二条の二十一の事実») (p : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第二項の営むことができる業務» w p u) := by
  unfold «第二項の営むことができる業務»; split <;> infer_instance

/-- 第二項: 銀行持株会社は、経営管理及びこれに附帯する業務のほか、他の業務を営むことができない。
銀行持株会社であるときは、営む業務がすべてこれらに当たる。 -/
@[provision "52_21/2", term "銀行持株会社は、当該銀行持株会社の属する銀行持株会社グループの経営管理（当該銀行持株会社及びその子会社に係るものに限る。次条第一項において同じ。）及びこれに附帯する業務のほか、他の業務を営むことができない"
    en "a bank holding company may not conduct any business other than the business management of the bank holding company group to which it belongs and business incidental to it"]
def «第二項の業務範囲に適合する» (w : «第五十二条の二十一の事実») («銀行持株会社» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» →
    ∀ u ∈ w.«銀行持株会社が営む業務» «銀行持株会社», «第二項の営むことができる業務» w «銀行持株会社» u

instance (w : «第五十二条の二十一の事実») (p : Ref «民法».«人») :
    Decidable («第二項の業務範囲に適合する» w p) := by
  unfold «第二項の業務範囲に適合する»; infer_instance

/-! ## 第三項 子会社である銀行の健全かつ適切な運営の確保 -/

/-- 第三項: その子会社である銀行がある。 -/
@[provision "52_21/3", term "その子会社である銀行" en "its subsidiary bank"]
def «子会社である銀行がある» (w : «持株会社の事実») («銀行持株会社» : Ref «民法».«人») : Prop :=
  ∃ b ∈ «子会社の一覧» w.«to子会社の事実» «銀行持株会社», «銀行» w.«to銀行の事実» b

instance (w : «持株会社の事実») (p : Ref «民法».«人») : Decidable («子会社である銀行がある» w p) := by
  unfold «子会社である銀行がある»; infer_instance

/-- 第三項: 銀行持株会社は、その業務を営むに当たつては、その子会社である銀行の業務の健全かつ適切な
運営の確保に努めなければならない（努力義務。期限の定めはなく、特定の者に対して負う義務ではない。）。 -/
@[provision "52_21/3", term "銀行持株会社は、その業務を営むに当たつては、その子会社である銀行の業務の健全かつ適切な運営の確保に努めなければならない"
    en "a bank holding company, in conducting its business, must endeavour to ensure the sound and appropriate operation of the business of its subsidiary banks"]
def «第三項の努力義務» (w : «第五十二条の二十一の事実») («銀行持株会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
      «子会社である銀行がある» w.«to持株会社の事実» «銀行持株会社» then
    some { obligor := .person «銀行持株会社», owedTo := .none, deadline := .continuing }
  else none

/-- 第三項: 努力義務を履行している（努めているかは判断を要する。）。 -/
@[provision "52_21/3", term "その子会社である銀行の業務の健全かつ適切な運営の確保に努め"
    en "endeavours to ensure the sound and appropriate operation of the business of its subsidiary banks"]
def «第三項の努力義務を履行している» (w : «第五十二条の二十一の事実») («銀行持株会社» : Ref «民法».«人») :
    Prop :=
  ∀ _d ∈ («第三項の努力義務» w «銀行持株会社»).toList,
    w.«子会社である銀行の業務の健全かつ適切な運営の確保に努めている» «銀行持株会社» = true

instance (w : «第五十二条の二十一の事実») (p : Ref «民法».«人») :
    Decidable («第三項の努力義務を履行している» w p) := by
  unfold «第三項の努力義務を履行している»; infer_instance

end «銀行法»
