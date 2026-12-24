import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2

/-! # 銀行法 第十六条の三（銀行による銀行グループの経営管理）

第一項（子会社対象会社又は外国特定金融関連業務会社を子会社とする銀行であつて、他の銀行又は銀行持株会社の
子会社でないものの、銀行グループの経営管理の義務）と第二項（「経営管理」の定義、第一号〜第四号）を、関係に
よる符号化（`Horei.Relation`）で符号化する。

読み方:

* 規定は銀行を `Ref «民法».«人»` として受け取る。銀行・子会社・銀行持株会社は第二条の定義で、子会社対象会社は
  第十六条の二第一項の `«子会社対象会社»`、外国特定金融関連業務会社は同条第六項第一号の
  `«外国特定金融関連業務会社»` で、その人について判断する（同条の `«第十六条の二の事実»` を拡張する。）。
* 「子会社対象会社又は外国特定金融関連業務会社を子会社としている」は、第二条の子会社の一覧
  （`«子会社の一覧»`）のうちにそのいずれかに当たる会社があることをいう。
* 「他の銀行又は銀行持株会社の子会社でないもの」は、この状況の人（`«この状況の人»`）のうち当該銀行を子会社と
  する他の銀行又は銀行持株会社を探す（旧符号化では関係者の主体の一覧から探していた。）。
* 「銀行グループ」（銀行及びその子会社の集団）は本条第一項の定義であり、第二条の子会社から組み立てる。
* 第二項第一号・第三号・第四号の内閣府令で定めるものは委任事項、第二号の「必要な調整」は判断を要する
  事項であり、それぞれ銀行が行つているかをその人の事実とする（第五十二条の二十一第四項と同じ方法）。
* 第一項の義務は銀行が負い、特定の者に対して負うものではなく（`.none`）、期限の定めがないので `.continuing`
  とする。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第十六条の三の判断に必要な、銀行とその銀行グループの経営管理に関する事実。銀行・子会社・子会社対象会社等の
判断は第十六条の二の事実による。 -/
@[provision "16_3/2", situation]
structure «第十六条の三の事実» extends «第十六条の二の事実» where
  /-- 第二項第一号: その銀行が、銀行グループの経営の基本方針その他これに準ずる方針として内閣府令で定めるものの
  策定及びその適正な実施の確保を行つているか（委任事項）。 -/
  «銀行グループの経営の基本方針等の策定及び適正な実施の確保を行つている» : Ref «民法».«人» → Bool
  /-- 第二項第二号: その銀行が、銀行グループに属する会社相互の利益が相反する場合における必要な調整を行つて
  いるか（判断を要する事項）。 -/
  «銀行グループに属する会社相互の利益相反の必要な調整を行つている» : Ref «民法».«人» → Bool
  /-- 第二項第三号: その銀行が、銀行グループの業務の執行が法令に適合することを確保するために必要なものとして
  内閣府令で定める体制の整備を行つているか（委任事項）。 -/
  «銀行グループの業務の執行の法令適合を確保する内閣府令で定める体制の整備を行つている» : Ref «民法».«人» → Bool
  /-- 第二項第四号: その銀行が、銀行グループの業務の健全かつ適切な運営の確保に資するものとして内閣府令で定める
  ものを行つているか（委任事項）。 -/
  «銀行グループの健全かつ適切な運営の確保に資する内閣府令で定めるものを行つている» : Ref «民法».«人» → Bool
attribute [provision "16_3/2/1", term "銀行グループの経営の基本方針その他これに準ずる方針として内閣府令で定めるものの策定及びその適正な実施の確保" en "formulation of the basic management policy of the bank group and other policies specified by Cabinet Office Ordinance, and ensuring their proper implementation"] «銀行法».«第十六条の三の事実».«銀行グループの経営の基本方針等の策定及び適正な実施の確保を行つている»
attribute [provision "16_3/2/2", term "銀行グループに属する会社相互の利益が相反する場合における必要な調整" en "carries out necessary coordination in case of conflicts of interest among bank group companies"] «銀行法».«第十六条の三の事実».«銀行グループに属する会社相互の利益相反の必要な調整を行つている»
attribute [provision "16_3/2/3", term "銀行グループの業務の執行が法令に適合することを確保するために必要なものとして内閣府令で定める体制の整備" en "establishment of the system specified by Cabinet Office Ordinance as necessary to ensure that the business of the bank group complies with laws and regulations"] «銀行法».«第十六条の三の事実».«銀行グループの業務の執行の法令適合を確保する内閣府令で定める体制の整備を行つている»
attribute [provision "16_3/2/4", term "前三号に掲げるもののほか、銀行グループの業務の健全かつ適切な運営の確保に資するものとして内閣府令で定めるもの" en "beyond the preceding three items, matters specified by Cabinet Office Ordinance as conducive to ensuring sound and appropriate operation of the bank group's business"] «銀行法».«第十六条の三の事実».«銀行グループの健全かつ適切な運営の確保に資する内閣府令で定めるものを行つている»

/-! ## 銀行グループ -/

/-- 第一項括弧書: 「銀行グループ」とは、銀行及びその子会社の集団をいう。会社 c が当該銀行の属する銀行グループに
属する: 当該銀行が銀行（第二条第一項）であり、c がその銀行自身又はその子会社である（銀行持株会社グループ
（第五十二条の二十一）が銀行持株会社とその子会社の集団であるのに対し、銀行グループは銀行の集団なので、
銀行であることも読む。）。 -/
@[provision "16_3/1", term "当該銀行の属する銀行グループ（銀行及びその子会社の集団をいう。次項において同じ。）"
    en "the bank group to which the bank belongs (the group of a bank and its subsidiaries; the same applies in the next paragraph)"]
def «銀行グループに属する» (w : «持株会社の事実») («当該銀行» c : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ (c = «当該銀行» ∨ «子会社» w.«to子会社の事実» «当該銀行» c)

instance (w : «持株会社の事実») (b c : Ref «民法».«人») : Decidable («銀行グループに属する» w b c) := by
  unfold «銀行グループに属する»; infer_instance

/-! ## 第二項 経営管理 -/

/-- 第二項第一号: 銀行グループの経営の基本方針その他これに準ずる方針として内閣府令で定めるものの策定
及びその適正な実施の確保。 -/
@[provision "16_3/2/1",
  term "銀行グループの経営の基本方針その他これに準ずる方針として内閣府令で定めるものの策定及びその適正な実施の確保"
    en "formulation of the basic management policy of a bank group and other policies specified by Cabinet Office Ordinance, and ensuring their proper implementation"
    status "delegated"]
def «第十六条の三第二項第一号_基本方針等の策定及び適正な実施の確保» (w : «第十六条の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«銀行グループの経営の基本方針等の策定及び適正な実施の確保を行つている» «銀行» = true

instance (w : «第十六条の三の事実») (p : Ref «民法».«人») :
    Decidable («第十六条の三第二項第一号_基本方針等の策定及び適正な実施の確保» w p) := by
  unfold «第十六条の三第二項第一号_基本方針等の策定及び適正な実施の確保»; infer_instance

/-- 第二項第二号: 銀行グループに属する会社相互の利益が相反する場合における必要な調整。 -/
@[provision "16_3/2/2", term "銀行グループに属する会社相互の利益が相反する場合における必要な調整"
    en "necessary coordination in case of conflicts of interest among bank group companies"
    status "open"]
def «第十六条の三第二項第二号_利益相反の必要な調整» (w : «第十六条の三の事実») («銀行» : Ref «民法».«人») : Prop :=
  w.«銀行グループに属する会社相互の利益相反の必要な調整を行つている» «銀行» = true

instance (w : «第十六条の三の事実») (p : Ref «民法».«人») :
    Decidable («第十六条の三第二項第二号_利益相反の必要な調整» w p) := by
  unfold «第十六条の三第二項第二号_利益相反の必要な調整»; infer_instance

/-- 第二項第三号: 銀行グループの業務の執行が法令に適合することを確保するために必要なものとして内閣府令
で定める体制の整備。 -/
@[provision "16_3/2/3",
  term "銀行グループの業務の執行が法令に適合することを確保するために必要なものとして内閣府令で定める体制の整備"
    en "establishment of the system specified by Cabinet Office Ordinance as necessary to ensure that the business of a bank group complies with laws and regulations"
    status "delegated"]
def «第十六条の三第二項第三号_法令適合確保の体制の整備» (w : «第十六条の三の事実») («銀行» : Ref «民法».«人») :
    Prop :=
  w.«銀行グループの業務の執行の法令適合を確保する内閣府令で定める体制の整備を行つている» «銀行» = true

instance (w : «第十六条の三の事実») (p : Ref «民法».«人») :
    Decidable («第十六条の三第二項第三号_法令適合確保の体制の整備» w p) := by
  unfold «第十六条の三第二項第三号_法令適合確保の体制の整備»; infer_instance

/-- 第二項第四号: 前三号に掲げるもののほか、銀行グループの業務の健全かつ適切な運営の確保に資するものと
して内閣府令で定めるもの。 -/
@[provision "16_3/2/4",
  term "前三号に掲げるもののほか、銀行グループの業務の健全かつ適切な運営の確保に資するものとして内閣府令で定めるもの"
    en "beyond the preceding three items, matters specified by Cabinet Office Ordinance as conducive to ensuring sound and appropriate operation of a bank group's business"
    status "delegated"]
def «第十六条の三第二項第四号_健全かつ適切な運営の確保に資するもの» (w : «第十六条の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«銀行グループの健全かつ適切な運営の確保に資する内閣府令で定めるものを行つている» «銀行» = true

instance (w : «第十六条の三の事実») (p : Ref «民法».«人») :
    Decidable («第十六条の三第二項第四号_健全かつ適切な運営の確保に資するもの» w p) := by
  unfold «第十六条の三第二項第四号_健全かつ適切な運営の確保に資するもの»; infer_instance

/-- 第二項: 前項の「経営管理」とは、次に掲げるものをいう。その銀行がその全部を行つている。 -/
@[provision "16_3/2", term "前項の「経営管理」とは、次に掲げるものをいう"
    en "\"business management\" in the preceding paragraph means the following"]
def «銀行グループの経営管理を行つている» (w : «第十六条の三の事実») («銀行» : Ref «民法».«人») : Prop :=
  «第十六条の三第二項第一号_基本方針等の策定及び適正な実施の確保» w «銀行» ∧
  «第十六条の三第二項第二号_利益相反の必要な調整» w «銀行» ∧
  «第十六条の三第二項第三号_法令適合確保の体制の整備» w «銀行» ∧
  «第十六条の三第二項第四号_健全かつ適切な運営の確保に資するもの» w «銀行»

instance (w : «第十六条の三の事実») (p : Ref «民法».«人») : Decidable («銀行グループの経営管理を行つている» w p) := by
  unfold «銀行グループの経営管理を行つている»; infer_instance

/-! ## 第一項 経営管理の義務 -/

/-- 第一項括弧書: 子会社対象会社又は外国特定金融関連業務会社を子会社としている。 -/
@[provision "16_3/1", term "子会社対象会社又は外国特定金融関連業務会社を子会社としている"
    en "has a company eligible to be a subsidiary or a foreign specified finance-related business company as its subsidiary"]
def «子会社対象会社又は外国特定金融関連業務会社を子会社としている» (w : «第十六条の二の事実»)
    («当該銀行» : Ref «民法».«人») («判断の日» : Date) : Prop :=
  ∃ c ∈ «子会社の一覧» w.«to子会社の事実» «当該銀行»,
    «子会社対象会社» «判断の日» w «当該銀行» c ∨ «外国特定金融関連業務会社» w «当該銀行» c

instance (w : «第十六条の二の事実») (p : Ref «民法».«人») (d : Date) :
    Decidable («子会社対象会社又は外国特定金融関連業務会社を子会社としている» w p d) := by
  unfold «子会社対象会社又は外国特定金融関連業務会社を子会社としている»; infer_instance

/-- 第一項括弧書: 他の銀行又は銀行持株会社の子会社でない（この状況の人のうちに、当該銀行を子会社とする他の銀行
又は銀行持株会社がない。）。 -/
@[provision "16_3/1", term "他の銀行又は銀行持株会社の子会社でない"
    en "is not a subsidiary of another bank or a bank holding company"]
def «第十六条の三_他の銀行又は銀行持株会社の子会社でない» (w : «持株会社の事実») («当該銀行» : Ref «民法».«人») :
    Prop :=
  ¬ ∃ q ∈ w.«この状況の人», q ≠ «当該銀行» ∧
    («銀行» w.«to銀行の事実» q ∨ «銀行持株会社» w q) ∧
    «子会社» w.«to子会社の事実» q «当該銀行»

instance (w : «持株会社の事実») (p : Ref «民法».«人») :
    Decidable («第十六条の三_他の銀行又は銀行持株会社の子会社でない» w p) := by
  unfold «第十六条の三_他の銀行又は銀行持株会社の子会社でない»; infer_instance

/-- 第一項: 銀行（子会社対象会社又は外国特定金融関連業務会社を子会社としているものであつて、他の銀行
又は銀行持株会社の子会社でないものに限る。）は、当該銀行の属する銀行グループの経営管理を行わなければ
ならない（期限の定めはなく、特定の者に対して負う義務ではない。）。 -/
@[provision "16_3/1", term "銀行（子会社対象会社又は外国特定金融関連業務会社を子会社としているものであつて、他の銀行又は銀行持株会社の子会社でないものに限る。）は、当該銀行の属する銀行グループ（銀行及びその子会社の集団をいう。次項において同じ。）の経営管理を行わなければならない"
    en "a bank (limited to one having a company eligible to be a subsidiary or a foreign specified finance-related business company as its subsidiary and not a subsidiary of another bank or a bank holding company) must carry out business management of the bank group to which it belongs"]
def «第十六条の三第一項の経営管理の義務» (w : «第十六条の三の事実») («銀行» : Ref «民法».«人») («判断の日» : Date) :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
      «子会社対象会社又は外国特定金融関連業務会社を子会社としている» w.«to第十六条の二の事実» «銀行» «判断の日» ∧
      «第十六条の三_他の銀行又は銀行持株会社の子会社でない» w.«to持株会社の事実» «銀行» then
    some { obligor := .person «銀行», owedTo := .none, deadline := .continuing }
  else none

/-- 第一項: 経営管理の義務を履行している（義務が生じない場合を含む。）。 -/
@[provision "16_3/1", term "当該銀行の属する銀行グループ（銀行及びその子会社の集団をいう。次項において同じ。）の経営管理を行わ"
    en "carries out business management of the bank group to which the bank belongs"]
def «第十六条の三第一項の経営管理の義務を履行している» (w : «第十六条の三の事実») («銀行» : Ref «民法».«人»)
    («判断の日» : Date) : Prop :=
  ∀ _d ∈ («第十六条の三第一項の経営管理の義務» w «銀行» «判断の日»).toList, «銀行グループの経営管理を行つている» w «銀行»

instance (w : «第十六条の三の事実») (p : Ref «民法».«人») (d : Date) :
    Decidable («第十六条の三第一項の経営管理の義務を履行している» w p d) := by
  unfold «第十六条の三第一項の経営管理の義務を履行している»; infer_instance

end «銀行法»
