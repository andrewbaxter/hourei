import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_61
import Law.L357M50000040010.Art1_3_3
import Law.L357M50000040010.Art34_64_2

/-! # 銀行法施行規則 第三十四条の六十四の三（電子決済等代行業に係る業務の内容及び方法）

法第五十二条の六十一の三第二項第三号（電子決済等代行業の登録申請書に添付する「業務の内容及び方法として内閣府令
で定めるものを記載した書類」）の「内閣府令で定めるもの」（第一項第一号〜第三号）と、第三号の実施体制に含むべき
事項（第二項第一号〜第三号）を定める。

読み方（関係による符号化。`Horei.Relation`）:

* 登録申請者は人（`Ref «民法».«人»`）であり、規定はこれを `«登録申請者»` として受け取る。書類はその者の登録の
  申請に添付する一の書類なので、記載の事実は登録申請者の事実とする（第三十四条の六十四の二と同じ。参照符号化は
  書類の記録に行為の記録の一覧を持たせていた。）。
* 登録申請者が行う行為は、その者の営む行為（法第二条第二十一項の `«営む行為»`）である。「法第二条第二十一項各号に
  掲げる行為（第一条の三の三に定める行為を除く。）」は、法第二条の `«第一号行為»`・`«第二号行為»` に当たり、
  第一条の三の三の `«第一条の三の三_内閣府令で定める行為»` に当たらないものとする（第三十四条の六十四の二ただし書と
  同じ。）。第二項第二号括弧書の「法第二条第二十一項第二号に掲げる行為のみを行おうとする場合」には同条の行為を除く
  括弧書がないので、除かずに数える。
* 第一号の「いずれを行うかの別」と括弧書の「その旨」は、それぞれ書類に記載したかを登録申請者の事実とし、その旨は
  行う行為から求まる「いずれも行う」（`«第三十四条の六十四の三_いずれも行う»`）場合に限つて記載を要する。
* 第二号・第三号と第二項各号の事項を記載したかは登録申請者の事実とする。第二項第二号の業務の委託は第三十四条の
  六十四の二の委託の実体（`«第三十四条の六十三の三の業務の委託»`。登録申請者のする委託のすべてを
  `«第三十四条の六十四の二_電子決済等代行業の業務の一部の委託»` が挙げる。）であり、委託する業務が利用者に関する
  情報の適正な取扱い及び安全管理に係る業務であるかはその委託の事実とする（参照符号化は書類ごとの真偽値であつた。）。
  委託体制は、業務を第三者に委託する場合（法第二条第二十一項第二号に掲げる行為のみを行おうとする場合は、情報の適正な
  取扱い及び安全管理に係る業務を委託する場合）に限つて記載を要する。状況は第三十四条の六十四の二の状況を拡張する。
* 本条は法第五十二条の六十一の三の `«登録申請書»` の入力 `«業務の内容及び方法を記載した書類を添付»` に答えるが、
  同条はこれを読む委任の定義を置いていないので `defines` 属性は置かない
  （`«第三十四条の六十四の三_内閣府令で定めるものを記載している»` がその内容である。）。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 業務の内容及び方法を記載した書類の記載に関する、登録申請者とその業務の委託についての事実（第三十四条の六十四の二
の状況を拡張する。）。 -/
@[provision "34_64_3", situation]
structure «第三十四条の六十四の三の事実» extends «第三十四条の六十四の二の事実» where
  /-- 第一項第一号: 書類に、法第二条第二十一項各号に掲げる行為のいずれを行うかの別を記載したか。 -/
  «第三十四条の六十四の三_いずれを行うかの別を記載した» : Ref «民法».«人» → Bool
  /-- 第一項第一号括弧書: 書類に、いずれも行う旨を記載したか。 -/
  «第三十四条の六十四の三_いずれも行う旨を記載した» : Ref «民法».«人» → Bool
  /-- 第一項第二号: 取り扱う電子決済等代行業に係る業務の概要を記載したか。 -/
  «第三十四条の六十四の三_業務の概要を記載した» : Ref «民法».«人» → Bool
  /-- 第一項第三号: 電子決済等代行業の実施体制を記載したか。 -/
  «第三十四条の六十四の三_実施体制を記載した» : Ref «民法».«人» → Bool
  /-- 第二項第一号: 電子決済等代行業に関して取得した利用者に関する情報の適正な取扱い及び安全管理のための体制を
  記載したか。 -/
  «第三十四条の六十四の三_利用者に関する情報の適正な取扱い及び安全管理のための体制を記載した» : Ref «民法».«人» → Bool
  /-- 第二項第二号括弧書: その委託に係る業務が、電子決済等代行業に関して取得した利用者に関する情報の適正な取扱い
  及び安全管理に係る業務であるか。 -/
  «第三十四条の六十四の三_情報の適正な取扱い及び安全管理に係る業務» :
    Ref «第三十四条の六十三の三の業務の委託» → Bool
  /-- 第二項第二号: 第三者に委託する場合における当該業務の的確な遂行のための体制を記載したか。 -/
  «第三十四条の六十四の三_委託する業務の的確な遂行のための体制を記載した» : Ref «民法».«人» → Bool
  /-- 第二項第三号: 電子決済等代行業を管理する責任者の氏名及び役職名を記載したか。 -/
  «第三十四条の六十四の三_管理する責任者の氏名及び役職名を記載した» : Ref «民法».«人» → Bool
attribute [provision "34_64_3/1/1", term "法第二条第二十一項各号に掲げる行為（第一条の三の三に定める行為を除く。）のいずれを行うかの別" en "which of the acts listed in the items of Article 2, paragraph (21) of the Act (excluding the acts specified in Article 1-3-3) it performs (stated in the document)"] «銀行法施行規則».«第三十四条の六十四の三の事実».«第三十四条の六十四の三_いずれを行うかの別を記載した»
attribute [provision "34_64_3/1/1", term "同項各号に掲げる行為（第一条の三の三に定める行為を除く。）のいずれも行う場合は、その旨" en "where it performs both of the acts listed in the items of that paragraph (excluding the acts specified in Article 1-3-3), that fact (stated in the document)"] «銀行法施行規則».«第三十四条の六十四の三の事実».«第三十四条の六十四の三_いずれも行う旨を記載した»
attribute [provision "34_64_3/1/2", term "取り扱う電子決済等代行業に係る業務の概要" en "an outline of the electronic payment intermediary business it handles (stated in the document)"] «銀行法施行規則».«第三十四条の六十四の三の事実».«第三十四条の六十四の三_業務の概要を記載した»
attribute [provision "34_64_3/1/3", term "電子決済等代行業の実施体制" en "the framework for conducting electronic payment intermediary services (stated in the document)"] «銀行法施行規則».«第三十四条の六十四の三の事実».«第三十四条の六十四の三_実施体制を記載した»
attribute [provision "34_64_3/2/1", term "電子決済等代行業に関して取得した利用者に関する情報の適正な取扱い及び安全管理のための体制" en "the framework for proper handling and security management of user information acquired in relation to electronic payment intermediary services (stated in the document)"] «銀行法施行規則».«第三十四条の六十四の三の事実».«第三十四条の六十四の三_利用者に関する情報の適正な取扱い及び安全管理のための体制を記載した»
attribute [provision "34_64_3/2/2", term "電子決済等代行業に関して取得した利用者に関する情報の適正な取扱い及び安全管理に係る業務" en "business concerning the proper handling and security management of user information acquired in relation to electronic payment intermediary services"] «銀行法施行規則».«第三十四条の六十四の三の事実».«第三十四条の六十四の三_情報の適正な取扱い及び安全管理に係る業務»
attribute [provision "34_64_3/2/2", term "当該業務の的確な遂行のための体制" en "the framework for the proper performance of that business (stated in the document)"] «銀行法施行規則».«第三十四条の六十四の三の事実».«第三十四条の六十四の三_委託する業務の的確な遂行のための体制を記載した»
attribute [provision "34_64_3/2/3", term "電子決済等代行業を管理する責任者の氏名及び役職名" en "the name and title of the person responsible for managing the electronic payment intermediary services (stated in the document)"] «銀行法施行規則».«第三十四条の六十四の三の事実».«第三十四条の六十四の三_管理する責任者の氏名及び役職名を記載した»

/-! ## 第一項第一号 行為の別 -/

/-- 第一項第一号括弧書: 法第二条第二十一項各号に掲げる行為（第一条の三の三に定める行為を除く。）のいずれも行う。 -/
@[provision "34_64_3/1/1", term "同項各号に掲げる行為（第一条の三の三に定める行為を除く。）のいずれも行う"
    en "performs both of the acts listed in the items of that paragraph (excluding the acts specified in Article 1-3-3)"]
def «第三十四条の六十四の三_いずれも行う» (w : «第三十四条の六十四の三の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  (∃ x ∈ w.«営む行為» «登録申請者»,
    «第一号行為» w.«to電子決済等代行業の事実» x ∧
    ¬ «第一条の三の三_内閣府令で定める行為» w.«to第一条の三の三の事実» x) ∧
  (∃ x ∈ w.«営む行為» «登録申請者»,
    «第二号行為» w.«to電子決済等代行業の事実» x ∧
    ¬ «第一条の三の三_内閣府令で定める行為» w.«to第一条の三の三の事実» x)

instance (w : «第三十四条の六十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十四の三_いずれも行う» w p) := by
  unfold «第三十四条の六十四の三_いずれも行う»; infer_instance

/-- 第一項第一号: 法第二条第二十一項各号に掲げる行為（第一条の三の三に定める行為を除く。）のいずれを行うかの別
（いずれも行う場合は、その旨）を記載している。 -/
@[provision "34_64_3/1/1", term "電子決済等代行業に係る行為のうち、法第二条第二十一項各号に掲げる行為（第一条の三の三に定める行為を除く。）のいずれを行うかの別（同項各号に掲げる行為（第一条の三の三に定める行為を除く。）のいずれも行う場合は、その旨）"
    en "which of the acts listed in the items of Article 2, paragraph (21) of the Act (excluding the acts specified in Article 1-3-3) it performs, among the acts relating to electronic payment intermediary services (where it performs both, that fact)"]
def «第三十四条の六十四の三第一項第一号の事項を記載している» (w : «第三十四条の六十四の三の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の六十四の三_いずれを行うかの別を記載した» «登録申請者» = true ∧
  («第三十四条の六十四の三_いずれも行う» w «登録申請者» →
    w.«第三十四条の六十四の三_いずれも行う旨を記載した» «登録申請者» = true)

instance (w : «第三十四条の六十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十四の三第一項第一号の事項を記載している» w p) := by
  unfold «第三十四条の六十四の三第一項第一号の事項を記載している»; infer_instance

/-! ## 第二項 実施体制に含む事項 -/

/-- 第二項第二号括弧書: 法第二条第二十一項第二号に掲げる行為のみを行おうとする（第一号に掲げる行為を行わない。
本号の括弧書は第一項第一号と異なり第一条の三の三に定める行為を除かないので、同条の行為も第一号に掲げる行為として
数える。）。 -/
@[provision "34_64_3/2/2", term "法第二条第二十一項第二号に掲げる行為のみを行おうとする"
    en "intends to perform only the acts listed in Article 2, paragraph (21), item (ii) of the Act"]
def «第三十四条の六十四の三_第二号に掲げる行為のみを行おうとする» (w : «第三十四条の六十四の三の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  (∃ x ∈ w.«営む行為» «登録申請者», «第二号行為» w.«to電子決済等代行業の事実» x) ∧
  ¬ (∃ x ∈ w.«営む行為» «登録申請者», «第一号行為» w.«to電子決済等代行業の事実» x)

instance (w : «第三十四条の六十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十四の三_第二号に掲げる行為のみを行おうとする» w p) := by
  unfold «第三十四条の六十四の三_第二号に掲げる行為のみを行おうとする»; infer_instance

/-- 第二項第二号: 電子決済等代行業の業務（法第二条第二十一項第二号に掲げる行為のみを行おうとする場合には、
利用者に関する情報の適正な取扱い及び安全管理に係る業務に限る。）を第三者に委託する（そのような委託がある。）。 -/
@[provision "34_64_3/2/2", term "電子決済等代行業の業務（法第二条第二十一項第二号に掲げる行為のみを行おうとする場合には、電子決済等代行業に関して取得した利用者に関する情報の適正な取扱い及び安全管理に係る業務に限る。）を第三者に委託する"
    en "entrusts the business of electronic payment intermediary services (limited, where it intends to perform only item (ii) acts, to business concerning the proper handling and security management of user information) to a third party"]
def «第三十四条の六十四の三第二項第二号の委託する» (w : «第三十四条の六十四の三の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  ∃ c ∈ w.«第三十四条の六十四の二_電子決済等代行業の業務の一部の委託» «登録申請者»,
    «第三十四条の六十四の三_第二号に掲げる行為のみを行おうとする» w «登録申請者» →
      w.«第三十四条の六十四の三_情報の適正な取扱い及び安全管理に係る業務» c = true

instance (w : «第三十四条の六十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十四の三第二項第二号の委託する» w p) := by
  unfold «第三十四条の六十四の三第二項第二号の委託する»; infer_instance

/-- 第二項第二号: 第三者に委託する場合における当該業務の的確な遂行のための体制を含めている（委託する場合に
限る。）。 -/
@[provision "34_64_3/2/2", term "電子決済等代行業の業務（法第二条第二十一項第二号に掲げる行為のみを行おうとする場合には、電子決済等代行業に関して取得した利用者に関する情報の適正な取扱い及び安全管理に係る業務に限る。）を第三者に委託する場合における当該業務の的確な遂行のための体制"
    en "the framework for the proper performance of the business where the business of electronic payment intermediary services is entrusted to a third party"]
def «第三十四条の六十四の三第二項第二号の事項を含む» (w : «第三十四条の六十四の三の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  «第三十四条の六十四の三第二項第二号の委託する» w «登録申請者» →
    w.«第三十四条の六十四の三_委託する業務の的確な遂行のための体制を記載した» «登録申請者» = true

instance (w : «第三十四条の六十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十四の三第二項第二号の事項を含む» w p) := by
  unfold «第三十四条の六十四の三第二項第二号の事項を含む»; infer_instance

/-- 第二項: 前項第三号に規定する実施体制には、次に掲げる事項を含むものとする。 -/
@[provision "34_64_3/2", term "前項第三号に規定する実施体制には、次に掲げる事項を含むものとする"
    en "the framework for conducting the business prescribed in item (iii) of the preceding paragraph includes the following matters"]
def «第三十四条の六十四の三第二項の事項を含む» (w : «第三十四条の六十四の三の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の六十四の三_利用者に関する情報の適正な取扱い及び安全管理のための体制を記載した» «登録申請者» = true ∧
  «第三十四条の六十四の三第二項第二号の事項を含む» w «登録申請者» ∧
  w.«第三十四条の六十四の三_管理する責任者の氏名及び役職名を記載した» «登録申請者» = true

instance (w : «第三十四条の六十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十四の三第二項の事項を含む» w p) := by
  unfold «第三十四条の六十四の三第二項の事項を含む»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 法第五十二条の六十一の三第二項第三号に規定する内閣府令で定めるものは、次に掲げるものとする。書類に
その全てを記載している（第三号の実施体制は第二項の事項を含む。）。 -/
@[provision "34_64_3/1", term "法第五十二条の六十一の三第二項第三号に規定する内閣府令で定めるものは、次に掲げるものとする"
    en "the matters specified by Cabinet Office Order under Article 52-61-3, paragraph (2), item (iii) of the Act are the following"]
def «第三十四条の六十四の三_内閣府令で定めるものを記載している» (w : «第三十四条の六十四の三の事実»)
    («登録申請者» : Ref «民法».«人») : Prop :=
  «第三十四条の六十四の三第一項第一号の事項を記載している» w «登録申請者» ∧
  w.«第三十四条の六十四の三_業務の概要を記載した» «登録申請者» = true ∧
  w.«第三十四条の六十四の三_実施体制を記載した» «登録申請者» = true ∧
  «第三十四条の六十四の三第二項の事項を含む» w «登録申請者»

instance (w : «第三十四条の六十四の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十四の三_内閣府令で定めるものを記載している» w p) := by
  unfold «第三十四条の六十四の三_内閣府令で定めるものを記載している»; infer_instance

end «銀行法施行規則»
