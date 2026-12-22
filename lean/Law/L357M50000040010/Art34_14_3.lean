import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_21

/-! # 銀行法施行規則 第三十四条の十四の三（銀行持株会社による銀行持株会社グループの経営管理の内容等）

法第五十二条の二十一第四項第一号（方針）、第三号（体制）及び第四号（その他のもの）の「内閣府令で定める」
ものを定める。銀行についての第十七条の五の三と同じ構成である。

* 銀行持株会社・銀行持株会社グループは法第五十二条の二十一の状況 `«第五十二条の二十一の事実»` を拡張して、
  同条の `«銀行持株会社グループに属する»` と法第二条の `«会社»` で判断する。
* 同条の `«第四項第一号_基本方針等の策定及び適正な実施の確保»`、`«第四項第三号_法令適合確保の体制の整備»`、
  `«第四項第四号_健全かつ適切な運営の確保に資するもの»` は入力（委任事項）のままである。本条の
  `«第三十四条の十四の三第一項の方針の策定及び適正な実施の確保»`、
  `«第三十四条の十四の三第二項の体制の整備»`、
  `«第三十四条の十四の三第三項の再建計画の策定及び適正な実施の確保»` がそれぞれに答える（`defines`）。
* 第一項各号の方針は、法第五十二条の二十一第四項第一号の文言どおり、その策定及びその適正な実施の確保を
  行つているかを方針ごとの入力とする。
* 第二項の体制は、銀行持株会社グループに属する会社ごとに、その取締役、執行役、業務を執行する社員、会社法
  第五百九十八条第一項の職務を行うべき者（法人が業務を執行する社員である場合に選任される者）その他これらの
  者に相当する者及び使用人の職務の執行が法令に適合することを確保するための体制を当該銀行持株会社が整備して
  いるかを問う。
* 第三項の再建計画は、金融庁長官が指定した銀行持株会社グループに限り要する。指定を受けたかを入力とする。

関係による符号化（`Horei.Relation`）:

* 規定は銀行持株会社を `Ref «民法».«人»`（引数 `«銀行持株会社»`）として受け取る（旧符号化は業務の状況の記録と
  事実の記録を受け取つていた。）。方針の策定等、再建計画の指定と策定は、その銀行持株会社（その属する銀行持株
  会社グループ）についての事実である。
* 第二項の体制を整備しているかは、銀行持株会社とグループに属する会社との間の事実
  （`«職務の執行の法令適合を確保する体制を整備している»`）である（旧符号化は会社の番号の一覧で受け取つていた。）。
  グループに属する会社は、この状況の人（`«この状況の人»`）のうち、法第二条の会社であつて当該銀行持株会社の
  属する銀行持株会社グループに属するものである。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第三十四条の十四の三の判断に必要な、銀行持株会社による銀行持株会社グループの経営管理の内容に関する事実
（法第五十二条の二十一の事実を拡張する。）。 -/
@[provision "34_14_3", situation]
structure «第三十四条の十四の三の事実» extends «第五十二条の二十一の事実» where
  /-- 第一項第一号: その者が、その属する銀行持株会社グループの収支、資本の分配及び自己資本の充実に係る方針
  その他のリスク管理に係る方針の策定及びその適正な実施の確保を行つているか。 -/
  «銀行持株会社グループのリスク管理に係る方針の策定及び適正な実施の確保を行つている» : Ref «民法».«人» → Bool
  /-- 第一項第二号: その者が、災害その他の事象が発生した場合における銀行持株会社グループの危機管理に係る体制の
  整備に係る方針の策定及びその適正な実施の確保を行つているか。 -/
  «銀行持株会社グループの危機管理に係る体制の整備に係る方針の策定及び適正な実施の確保を行つている» :
    Ref «民法».«人» → Bool
  /-- 第二項: 当該銀行持株会社が、その会社の取締役、執行役、業務を執行する社員、会社法第五百九十八条第一項の
  職務を行うべき者その他これらの者に相当する者及び使用人の職務の執行が法令に適合することを確保するための体制を
  整備しているか。 -/
  «職務の執行の法令適合を確保する体制を整備している» :
    («銀行持株会社» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 第三項括弧書: その者の属する銀行持株会社グループが、再建計画の策定が必要なものとして金融庁長官が指定した
  ものであるか。 -/
  «再建計画の策定が必要なものとして金融庁長官が指定した銀行持株会社グループである» : Ref «民法».«人» → Bool
  /-- 第三項: その者が、その属する銀行持株会社グループの再建計画を策定し、その適正な実施を確保しているか。
  指定を受けた場合に限つて問う。 -/
  «銀行持株会社グループの再建計画を策定しその適正な実施を確保している» : Ref «民法».«人» → Bool
attribute [provision "34_14_3/1/1", term "銀行持株会社グループの収支、資本の分配及び自己資本の充実に係る方針その他のリスク管理に係る方針" en "policy on the income and expenditure, capital allocation and enhancement of capital adequacy of the bank holding company group and other risk management policies"] «銀行法施行規則».«第三十四条の十四の三の事実».«銀行持株会社グループのリスク管理に係る方針の策定及び適正な実施の確保を行つている»
attribute [provision "34_14_3/1/2", term "災害その他の事象が発生した場合における銀行持株会社グループの危機管理に係る体制の整備に係る方針" en "policy on developing the bank holding company group's crisis management system in the event of a disaster or other event"] «銀行法施行規則».«第三十四条の十四の三の事実».«銀行持株会社グループの危機管理に係る体制の整備に係る方針の策定及び適正な実施の確保を行つている»
attribute [provision "34_14_3/2", term "当該銀行持株会社における当該銀行持株会社グループに属する会社の取締役、執行役、業務を執行する社員、会社法第五百九十八条第一項の職務を行うべき者その他これらの者に相当する者及び使用人の職務の執行が法令に適合することを確保するための体制" en "system at the bank holding company for ensuring that the execution of duties by directors, executive officers, members executing business, persons to perform duties under Article 598(1) of the Companies Act, other equivalent persons and employees of companies belonging to the bank holding company group complies with laws and regulations"] «銀行法施行規則».«第三十四条の十四の三の事実».«職務の執行の法令適合を確保する体制を整備している»
attribute [provision "34_14_3/3", term "再建計画（業務の運営又は財産の状況に関し改善が必要な場合における銀行持株会社グループの経営の再建のための計画をいう。以下この項において同じ。）の策定が必要なものとして金融庁長官が指定した" actor "金融庁長官" en "designated by the Commissioner of the FSA as one requiring the formulation of a recovery plan (a plan for rebuilding the management of the bank holding company group where improvement is needed in its business operation or financial condition)"] «銀行法施行規則».«第三十四条の十四の三の事実».«再建計画の策定が必要なものとして金融庁長官が指定した銀行持株会社グループである»
attribute [provision "34_14_3/3", term "再建計画を策定し、その適正な実施を確保する" en "formulate the recovery plan and ensure its proper implementation"] «銀行法施行規則».«第三十四条の十四の三の事実».«銀行持株会社グループの再建計画を策定しその適正な実施を確保している»

/-! ## 第一項 方針 -/

/-- 第一項第一号: 銀行持株会社グループの収支、資本の分配及び自己資本の充実に係る方針その他のリスク管理に
係る方針（の策定及びその適正な実施の確保）。 -/
@[provision "34_14_3/1/1", term "銀行持株会社グループの収支、資本の分配及び自己資本の充実に係る方針その他のリスク管理に係る方針"
    en "policy on the income and expenditure, capital allocation and enhancement of capital adequacy of the bank holding company group and other risk management policies"]
def «第三十四条の十四の三第一項第一号_リスク管理に係る方針» (w : «第三十四条の十四の三の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«銀行持株会社グループのリスク管理に係る方針の策定及び適正な実施の確保を行つている» «銀行持株会社» = true

instance (w : «第三十四条の十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の十四の三第一項第一号_リスク管理に係る方針» w p) := by
  unfold «第三十四条の十四の三第一項第一号_リスク管理に係る方針»; infer_instance

/-- 第一項第二号: 災害その他の事象が発生した場合における銀行持株会社グループの危機管理に係る体制の整備に
係る方針（の策定及びその適正な実施の確保）。 -/
@[provision "34_14_3/1/2", term "災害その他の事象が発生した場合における銀行持株会社グループの危機管理に係る体制の整備に係る方針"
    en "policy on developing the bank holding company group's crisis management system in the event of a disaster or other event"]
def «第三十四条の十四の三第一項第二号_危機管理に係る体制の整備に係る方針» (w : «第三十四条の十四の三の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«銀行持株会社グループの危機管理に係る体制の整備に係る方針の策定及び適正な実施の確保を行つている»
    «銀行持株会社» = true

instance (w : «第三十四条の十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の十四の三第一項第二号_危機管理に係る体制の整備に係る方針» w p) := by
  unfold «第三十四条の十四の三第一項第二号_危機管理に係る体制の整備に係る方針»; infer_instance

/-- 第一項: 法第五十二条の二十一第四項第一号に規定する方針として内閣府令で定めるものは、次に掲げる方針と
する。その全部について策定及びその適正な実施の確保を行つている。 -/
@[provision "34_14_3/1",
  term "法第五十二条の二十一第四項第一号に規定する方針として内閣府令で定めるものは、次に掲げる方針とする"
    en "the policies specified by Cabinet Office Ordinance referred to in Article 52-21(4)(i) of the Act are the following policies",
  defines «銀行法».«第四項第一号_基本方針等の策定及び適正な実施の確保»]
def «第三十四条の十四の三第一項の方針の策定及び適正な実施の確保» (w : «第三十四条の十四の三の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  «第三十四条の十四の三第一項第一号_リスク管理に係る方針» w «銀行持株会社» ∧
  «第三十四条の十四の三第一項第二号_危機管理に係る体制の整備に係る方針» w «銀行持株会社»

instance (w : «第三十四条の十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の十四の三第一項の方針の策定及び適正な実施の確保» w p) := by
  unfold «第三十四条の十四の三第一項の方針の策定及び適正な実施の確保»; infer_instance

/-! ## 第二項 体制 -/

/-- 第二項: 法第五十二条の二十一第四項第三号に規定する内閣府令で定める体制は、当該銀行持株会社における当該
銀行持株会社グループに属する会社の取締役、執行役、業務を執行する社員、会社法第五百九十八条第一項の職務を
行うべき者その他これらの者に相当する者及び使用人の職務の執行が法令に適合することを確保するための体制と
する。当該銀行持株会社グループに属するすべての会社（この状況の人のうち、会社であつてグループに属するもの）に
ついてその体制を整備している。 -/
@[provision "34_14_3/2", term "法第五十二条の二十一第四項第三号に規定する内閣府令で定める体制は、当該銀行持株会社における当該銀行持株会社グループに属する会社の取締役、執行役、業務を執行する社員、会社法第五百九十八条第一項の職務を行うべき者その他これらの者に相当する者及び使用人の職務の執行が法令に適合することを確保するための体制とする"
    en "the system specified by Cabinet Office Ordinance referred to in Article 52-21(4)(iii) of the Act is the system at the bank holding company for ensuring that the execution of duties by the officers and employees of companies belonging to the bank holding company group complies with laws and regulations",
  defines «銀行法».«第四項第三号_法令適合確保の体制の整備»]
def «第三十四条の十四の三第二項の体制の整備» (w : «第三十四条の十四の三の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  ∀ c ∈ w.«この状況の人»,
    («会社» w.«to人及び法人の事実» c ∧
      «銀行持株会社グループに属する» w.«to子会社の事実» «銀行持株会社» c) →
    w.«職務の執行の法令適合を確保する体制を整備している» «銀行持株会社» c = true

instance (w : «第三十四条の十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の十四の三第二項の体制の整備» w p) := by
  unfold «第三十四条の十四の三第二項の体制の整備»; infer_instance

/-! ## 第三項 再建計画 -/

/-- 第三項: 法第五十二条の二十一第四項第四号に規定する内閣府令で定めるものは、当該銀行持株会社グループ（金融庁
長官が指定したものに限る。）の再建計画を策定し、その適正な実施を確保することとする。指定を受けていない銀行
持株会社グループについては求めるものはない。 -/
@[provision "34_14_3/3",
  term "法第五十二条の二十一第四項第四号に規定する内閣府令で定めるものは、当該銀行持株会社グループ（再建計画（業務の運営又は財産の状況に関し改善が必要な場合における銀行持株会社グループの経営の再建のための計画をいう。以下この項において同じ。）の策定が必要なものとして金融庁長官が指定したものに限る。）の再建計画を策定し、その適正な実施を確保することとする"
    en "the matters specified by Cabinet Office Ordinance referred to in Article 52-21(4)(iv) of the Act are to formulate a recovery plan for the bank holding company group (limited to one designated by the Commissioner of the FSA as requiring a recovery plan) and to ensure its proper implementation",
  defines «銀行法».«第四項第四号_健全かつ適切な運営の確保に資するもの»]
def «第三十四条の十四の三第三項の再建計画の策定及び適正な実施の確保» (w : «第三十四条の十四の三の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«再建計画の策定が必要なものとして金融庁長官が指定した銀行持株会社グループである» «銀行持株会社» = true →
    w.«銀行持株会社グループの再建計画を策定しその適正な実施を確保している» «銀行持株会社» = true

instance (w : «第三十四条の十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の十四の三第三項の再建計画の策定及び適正な実施の確保» w p) := by
  unfold «第三十四条の十四の三第三項の再建計画の策定及び適正な実施の確保»; infer_instance

end «銀行法施行規則»
