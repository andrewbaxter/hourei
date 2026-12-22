import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_3

/-! # 銀行法施行規則 第十七条の五の三（銀行による銀行グループの経営管理の内容等）

法第十六条の三第二項第一号（方針）、第三号（体制）及び第四号（その他のもの）の「内閣府令で定める」ものを
定める。関係による符号化（`Horei.Relation`）で符号化する。

読み方:

* 規定は経営管理を行う銀行を `Ref «民法».«人»` として受け取る。銀行グループは法第十六条の三第一項の
  `«銀行グループに属する»`（当該銀行及びその子会社）で、その銀行を通じて特定する。事実は法第十六条の三の
  `«第十六条の三の事実»` を拡張し、銀行ごと（第二項は銀行と会社の組ごと）の事実とする。
* 法第十六条の三の `«第十六条の三第二項第一号_基本方針等の策定及び適正な実施の確保»`、
  `«第十六条の三第二項第三号_法令適合確保の体制の整備»`、
  `«第十六条の三第二項第四号_健全かつ適切な運営の確保に資するもの»` は入力（委任事項）のままであり、本条の
  `«第十七条の五の三第一項の方針の策定及び適正な実施の確保»`、`«第十七条の五の三第二項の体制の整備»`、
  `«第十七条の五の三第三項の再建計画の策定及び適正な実施の確保»` がそれぞれ `defines` で答える。
* 第一項各号の方針は、法第十六条の三第二項第一号の文言どおり、その策定及びその適正な実施の確保を銀行が
  行つているかを方針ごとの銀行の事実とする。
* 第二項の体制は、当該銀行と当該銀行グループに属する会社の組ごとの事実（当該銀行が、その会社の取締役、
  執行役、業務を執行する社員、会社法第五百九十八条第一項の職務を行うべき者その他これらの者に相当する者及び
  使用人の職務の執行が法令に適合することを確保するための体制を整備しているか）とする。銀行グループに属する
  会社は、当該銀行及び法第二条第八項の子会社の一覧のうち会社であるものである（旧符号化では関係者の主体の
  一覧と会社の番号の一覧によつていた。）。体制の対象となる者（取締役等）は体制の内容であつて、だれがそれに
  当たるかは問わない。
* 第三項の再建計画は、金融庁長官が指定した銀行グループに限り要する。指定を受けたかを当該銀行の事実とする。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第十七条の五の三の判断に必要な、銀行による銀行グループの経営管理の内容に関する事実（銀行ごと）。銀行・
子会社・銀行グループの判断は法第十六条の三の事実による。 -/
@[provision "17_5_3", situation]
structure «第十七条の五の三の事実» extends «銀行法».«第十六条の三の事実» where
  /-- 第一項第一号: その銀行が、銀行グループの収支、資本の分配及び自己資本の充実に係る方針その他のリスク管理に
  係る方針の策定及びその適正な実施の確保を行つているか。 -/
  «銀行グループのリスク管理に係る方針の策定及び適正な実施の確保を行つている» : Ref «民法».«人» → Bool
  /-- 第一項第二号: その銀行が、災害その他の事象が発生した場合における銀行グループの危機管理に係る体制の整備に
  係る方針の策定及びその適正な実施の確保を行つているか。 -/
  «銀行グループの危機管理に係る体制の整備に係る方針の策定及び適正な実施の確保を行つている» :
    Ref «民法».«人» → Bool
  /-- 第二項: 当該銀行が、その銀行グループに属する会社の取締役、執行役、業務を執行する社員、会社法第五百九十八条
  第一項の職務を行うべき者その他これらの者に相当する者及び使用人の職務の執行が法令に適合することを確保する
  ための体制を整備しているか。 -/
  «銀行グループに属する会社の職務の執行の法令適合を確保する体制を整備している» :
    («当該銀行» : Ref «民法».«人») → («銀行グループに属する会社» : Ref «民法».«人») → Bool
  /-- 第三項括弧書: その銀行の属する銀行グループが、再建計画の策定が必要なものとして金融庁長官が指定したもので
  あるか。 -/
  «再建計画の策定が必要なものとして金融庁長官が指定した銀行グループである» : Ref «民法».«人» → Bool
  /-- 第三項: その銀行が、当該銀行グループの再建計画を策定し、その適正な実施を確保しているか。指定を受けた場合に
  限つて問う。 -/
  «銀行グループの再建計画を策定しその適正な実施を確保している» : Ref «民法».«人» → Bool
attribute [provision "17_5_3/1/1", term "銀行グループ（法第十六条の三第一項に規定する銀行グループをいう。以下同じ。）の収支、資本の分配及び自己資本の充実に係る方針その他のリスク管理に係る方針" en "policy on the income and expenditure, capital allocation and enhancement of capital adequacy of the bank group (as defined in Article 16-3(1) of the Act) and other risk management policies"] «銀行法施行規則».«第十七条の五の三の事実».«銀行グループのリスク管理に係る方針の策定及び適正な実施の確保を行つている»
attribute [provision "17_5_3/1/2", term "災害その他の事象が発生した場合における銀行グループの危機管理に係る体制の整備に係る方針" en "policy on developing the bank group's crisis management system in the event of a disaster or other event"] «銀行法施行規則».«第十七条の五の三の事実».«銀行グループの危機管理に係る体制の整備に係る方針の策定及び適正な実施の確保を行つている»
attribute [provision "17_5_3/2", term "当該銀行における当該銀行グループに属する会社の取締役、執行役、業務を執行する社員、会社法第五百九十八条第一項の職務を行うべき者その他これらの者に相当する者及び使用人の職務の執行が法令に適合することを確保するための体制" en "system at the bank for ensuring that the execution of duties by directors, executive officers, members executing business, persons to perform duties under Article 598(1) of the Companies Act, other equivalent persons and employees of companies belonging to the bank group complies with laws and regulations"] «銀行法施行規則».«第十七条の五の三の事実».«銀行グループに属する会社の職務の執行の法令適合を確保する体制を整備している»
attribute [provision "17_5_3/3", term "再建計画（業務の運営又は財産の状況に関し改善が必要な場合における銀行グループの経営の再建のための計画をいう。以下この項において同じ。）の策定が必要なものとして金融庁長官が指定した" actor "金融庁長官" en "designated by the Commissioner of the FSA as one requiring the formulation of a recovery plan (a plan for rebuilding the management of the bank group where improvement is needed in its business operation or financial condition)"] «銀行法施行規則».«第十七条の五の三の事実».«再建計画の策定が必要なものとして金融庁長官が指定した銀行グループである»
attribute [provision "17_5_3/3", term "再建計画を策定し、その適正な実施を確保する" en "formulate a recovery plan and ensure its proper implementation"] «銀行法施行規則».«第十七条の五の三の事実».«銀行グループの再建計画を策定しその適正な実施を確保している»

/-! ## 第一項 方針 -/

/-- 第一項第一号: 銀行グループ（法第十六条の三第一項に規定する銀行グループ）の収支、資本の分配及び自己資本の
充実に係る方針その他のリスク管理に係る方針（の策定及びその適正な実施の確保）。 -/
@[provision "17_5_3/1/1", term "銀行グループ（法第十六条の三第一項に規定する銀行グループをいう。以下同じ。）の収支、資本の分配及び自己資本の充実に係る方針その他のリスク管理に係る方針"
    en "policy on the income and expenditure, capital allocation and enhancement of capital adequacy of the bank group and other risk management policies"]
def «第十七条の五の三第一項第一号_リスク管理に係る方針» (w : «第十七条の五の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«銀行グループのリスク管理に係る方針の策定及び適正な実施の確保を行つている» «銀行» = true

instance (w : «第十七条の五の三の事実») (p : Ref «民法».«人») :
    Decidable («第十七条の五の三第一項第一号_リスク管理に係る方針» w p) := by
  unfold «第十七条の五の三第一項第一号_リスク管理に係る方針»; infer_instance

/-- 第一項第二号: 災害その他の事象が発生した場合における銀行グループの危機管理に係る体制の整備に係る方針
（の策定及びその適正な実施の確保）。 -/
@[provision "17_5_3/1/2", term "災害その他の事象が発生した場合における銀行グループの危機管理に係る体制の整備に係る方針"
    en "policy on developing the bank group's crisis management system in the event of a disaster or other event"]
def «第十七条の五の三第一項第二号_危機管理に係る体制の整備に係る方針» (w : «第十七条の五の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«銀行グループの危機管理に係る体制の整備に係る方針の策定及び適正な実施の確保を行つている» «銀行» = true

instance (w : «第十七条の五の三の事実») (p : Ref «民法».«人») :
    Decidable («第十七条の五の三第一項第二号_危機管理に係る体制の整備に係る方針» w p) := by
  unfold «第十七条の五の三第一項第二号_危機管理に係る体制の整備に係る方針»; infer_instance

/-- 第一項: 法第十六条の三第二項第一号に規定する方針として内閣府令で定めるものは、次に掲げる方針とする。
その全部について策定及びその適正な実施の確保を行つている。 -/
@[provision "17_5_3/1",
  term "法第十六条の三第二項第一号に規定する方針として内閣府令で定めるものは、次に掲げる方針とする"
    en "the policies specified by Cabinet Office Ordinance referred to in Article 16-3(2)(i) of the Act are the following policies",
  defines «銀行法».«第十六条の三第二項第一号_基本方針等の策定及び適正な実施の確保»]
def «第十七条の五の三第一項の方針の策定及び適正な実施の確保» (w : «第十七条の五の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  «第十七条の五の三第一項第一号_リスク管理に係る方針» w «銀行» ∧
  «第十七条の五の三第一項第二号_危機管理に係る体制の整備に係る方針» w «銀行»

instance (w : «第十七条の五の三の事実») (p : Ref «民法».«人») :
    Decidable («第十七条の五の三第一項の方針の策定及び適正な実施の確保» w p) := by
  unfold «第十七条の五の三第一項の方針の策定及び適正な実施の確保»; infer_instance

/-! ## 第二項 体制 -/

/-- 第二項: 法第十六条の三第二項第三号に規定する内閣府令で定める体制は、当該銀行における当該銀行グループに
属する会社の取締役、執行役、業務を執行する社員、会社法第五百九十八条第一項の職務を行うべき者その他これらの
者に相当する者及び使用人の職務の執行が法令に適合することを確保するための体制とする。当該銀行グループに
属するすべての会社（当該銀行及びその子会社のうち会社であるもの）についてその体制を整備している。 -/
@[provision "17_5_3/2", term "法第十六条の三第二項第三号に規定する内閣府令で定める体制は、当該銀行における当該銀行グループに属する会社の取締役、執行役、業務を執行する社員、会社法第五百九十八条第一項の職務を行うべき者その他これらの者に相当する者及び使用人の職務の執行が法令に適合することを確保するための体制とする"
    en "the system specified by Cabinet Office Ordinance referred to in Article 16-3(2)(iii) of the Act is the system at the bank for ensuring that the execution of duties by the officers and employees of companies belonging to the bank group complies with laws and regulations",
  defines «銀行法».«第十六条の三第二項第三号_法令適合確保の体制の整備»]
def «第十七条の五の三第二項の体制の整備» (w : «第十七条の五の三の事実») («当該銀行» : Ref «民法».«人») :
    Prop :=
  ∀ c ∈ «当該銀行» :: «子会社の一覧» w.«to子会社の事実» «当該銀行»,
    («会社» w.«to人及び法人の事実» c ∧ «銀行グループに属する» w.«to持株会社の事実» «当該銀行» c) →
    w.«銀行グループに属する会社の職務の執行の法令適合を確保する体制を整備している» «当該銀行» c = true

instance (w : «第十七条の五の三の事実») (p : Ref «民法».«人») :
    Decidable («第十七条の五の三第二項の体制の整備» w p) := by
  unfold «第十七条の五の三第二項の体制の整備»; infer_instance

/-! ## 第三項 再建計画 -/

/-- 第三項: 法第十六条の三第二項第四号に規定する内閣府令で定めるものは、当該銀行グループ（金融庁長官が指定
したものに限る。）の再建計画を策定し、その適正な実施を確保することとする。指定を受けていない銀行グループ
については求めるものはない。 -/
@[provision "17_5_3/3",
  term "法第十六条の三第二項第四号に規定する内閣府令で定めるものは、当該銀行グループ（再建計画（業務の運営又は財産の状況に関し改善が必要な場合における銀行グループの経営の再建のための計画をいう。以下この項において同じ。）の策定が必要なものとして金融庁長官が指定したものに限る。）の再建計画を策定し、その適正な実施を確保することとする"
    en "the matters specified by Cabinet Office Ordinance referred to in Article 16-3(2)(iv) of the Act are to formulate a recovery plan for the bank group (limited to one designated by the Commissioner of the FSA as requiring a recovery plan) and to ensure its proper implementation",
  defines «銀行法».«第十六条の三第二項第四号_健全かつ適切な運営の確保に資するもの»]
def «第十七条の五の三第三項の再建計画の策定及び適正な実施の確保» (w : «第十七条の五の三の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  w.«再建計画の策定が必要なものとして金融庁長官が指定した銀行グループである» «銀行» = true →
    w.«銀行グループの再建計画を策定しその適正な実施を確保している» «銀行» = true

instance (w : «第十七条の五の三の事実») (p : Ref «民法».«人») :
    Decidable («第十七条の五の三第三項の再建計画の策定及び適正な実施の確保» w p) := by
  unfold «第十七条の五の三第三項の再建計画の策定及び適正な実施の確保»; infer_instance

end «銀行法施行規則»
