import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art10

/-! # 銀行法施行規則 第十三条の二の五（地域の活性化等に資する業務）

法第十条第二項第二十一号の「内閣府令で定めるもの」（銀行の経営資源を主として活用して営む業務であつて、
地域の活性化、産業の生産性の向上その他の持続可能な社会の構築に資する業務）を定める。法第十条の委任の入力
`«銀行法».«経営資源活用業務として内閣府令で定めるもの»` に答える（`defines` 属性）。

* 業務を営む銀行はその業務の `«業務を営む者»`（法第二条第二十五項の事実）であり、法第二条の `«銀行»` で判断する。
* 「事業者等」（法人その他の団体及び事業を行う個人（当該事業の利益のためにする行為を行う場合に限る。））は
  第一号で定義され、以下この府令で用いられる（`«第十三条の二の五_事業者等»`）。法人・個人は民法の
  `«民法».«法人»`・`«民法».«個人»` による。法人でない団体は民法上の人でないが、業務の相手方として人
  （`Ref «民法».«人»`）で表し、その者の形態（民法上の人か法人でない団体か）を先に問う（施行規則第十四条の十一の
  三十と同じ扱い）。民法上の人であるときに限り、その者の別（`«人としての事実»`）を問う。
* 第一号の業務を「経営相談等業務」と定義する（`«第十三条の二の五_経営相談等業務»`）。
* 第二号の労働者派遣事業・派遣労働者・労働者派遣は労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に
  関する法律第二条第一号〜第三号の定義であり、未符号化なので一つの入力を読む PLACEHOLDER とする。
  「高度の専門的な能力を有する人材その他の…経営の改善に寄与する人材」かは判断（`status "open"`）とする。
* 柱書括弧書（新たに経営資源を取得する場合の限定）の「支障を及ぼすおそれがない」は判断（`status "open"`）であり、
  新たに経営資源を取得する場合に限つて問う。

関係による符号化（`Horei.Relation`）:

* 一の業務は法第二条の実体 `«銀行法».«業務»` であり、いずれの号の業務か（`«第十三条の二の五_業務の号である»`）、
  その号の内容、業務の相手方（他の事業者等、派遣先又は巡回訪問を受ける者。人）をその業務の事実とする。旧符号化では
  各号の構成子が相手方の記録を値として持つていた。
* 「当該銀行の利用者である」は、相手方と当該銀行の間の関係（`«第十三条の二の五_当該銀行の利用者である»`）とし、
  第二号（派遣先）と第五号（巡回訪問を受ける者）で同じ事実として問う。
* 事業を行う個人であるかはその人の事実、当該事業の利益のためにする行為を行う場合であるかは、その業務における
  その人の事実とする。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一号括弧書: 業務の相手方の形態（民法上の人であるか、法人でない団体であるか）。 -/
@[provision "13_2_5/1/1"]
inductive «第十三条の二の五_相手方の形態» where
  /-- 民法上の人（個人又は法人）。 -/
  | «民法上の人»
  /-- 法人でない団体。 -/
  | «法人でない団体»
  deriving Repr, DecidableEq
attribute [provision "13_2_5/1/1", term "法人その他の団体及び事業を行う個人" en "corporations and other organizations, and individuals conducting a business"] «銀行法施行規則».«第十三条の二の五_相手方の形態»
attribute [provision "13_2_5/1/1", term "法人" "事業を行う個人" en "corporation or individual conducting a business"] «銀行法施行規則».«第十三条の二の五_相手方の形態».«民法上の人»
attribute [provision "13_2_5/1/1", term "その他の団体" en "other organization"] «銀行法施行規則».«第十三条の二の五_相手方の形態».«法人でない団体»

/-- 業務がいずれの号の業務か。 -/
@[provision "13_2_5/1"]
inductive «第十三条の二の五_業務の類型» where
  /-- 第一号: 他の事業者等に対する経営相談等。 -/
  | «経営相談等»
  /-- 第二号: 労働者派遣事業。 -/
  | «労働者派遣事業»
  /-- 第三号: 他の事業者等のためのシステム又はプログラムに係る業務。 -/
  | «システム等の業務»
  /-- 第四号: 他の事業者等の業務に関する広告等。 -/
  | «広告等»
  /-- 第五号: 巡回訪問。 -/
  | «巡回訪問»
  deriving Repr, DecidableEq
attribute [provision "13_2_5/1", term "次に掲げる業務" en "the following business"] «銀行法施行規則».«第十三条の二の五_業務の類型»
attribute [provision "13_2_5/1/1", term "経営相談等業務" en "business consultation services"] «銀行法施行規則».«第十三条の二の五_業務の類型».«経営相談等»
attribute [provision "13_2_5/1/2", term "労働者派遣事業" context "第二条第三号に規定する労働者派遣事業（" en "worker dispatching business"] «銀行法施行規則».«第十三条の二の五_業務の類型».«労働者派遣事業»
attribute [provision "13_2_5/1/3", term "行う業務" en "business conducting (the system or program services)"] «銀行法施行規則».«第十三条の二の五_業務の類型».«システム等の業務»
attribute [provision "13_2_5/1/4", term "行う業務" en "business conducting (advertising, etc.)"] «銀行法施行規則».«第十三条の二の五_業務の類型».«広告等»
attribute [provision "13_2_5/1/5", term "巡回訪問を行う業務" en "business of making patrol visits"] «銀行法施行規則».«第十三条の二の五_業務の類型».«巡回訪問»

/-- 第一号: 経営相談等業務の内容。 -/
@[provision "13_2_5/1/1"]
inductive «第十三条の二の五_経営相談等の内容» where
  /-- 他の事業者等の経営に関する相談の実施。 -/
  | «経営に関する相談の実施»
  /-- 当該他の事業者等の業務に関連する事業者等又は顧客の紹介その他の必要な情報の提供及び助言（当該他の事業者等の
  業務に関連するものであることを含めて、この内容とする。）。 -/
  | «紹介その他の必要な情報の提供及び助言»
  /-- これらに関連する事務の受託。 -/
  | «これらに関連する事務の受託»
  deriving Repr, DecidableEq
attribute [provision "13_2_5/1/1", term "経営に関する相談の実施、当該他の事業者等の業務に関連する事業者等又は顧客の紹介その他の必要な情報の提供及び助言並びにこれらに関連する事務の受託" en "consultation on management, introduction of business operators or customers and other provision of necessary information and advice, and entrustment of related affairs"] «銀行法施行規則».«第十三条の二の五_経営相談等の内容»
attribute [provision "13_2_5/1/1", term "経営に関する相談の実施" en "consultation on management"] «銀行法施行規則».«第十三条の二の五_経営相談等の内容».«経営に関する相談の実施»
attribute [provision "13_2_5/1/1", term "当該他の事業者等の業務に関連する事業者等又は顧客の紹介その他の必要な情報の提供及び助言" en "introduction of business operators or customers related to the business of that other business operator and other provision of necessary information and advice"] «銀行法施行規則».«第十三条の二の五_経営相談等の内容».«紹介その他の必要な情報の提供及び助言»
attribute [provision "13_2_5/1/1", term "これらに関連する事務の受託" en "entrustment of affairs related to these"] «銀行法施行規則».«第十三条の二の五_経営相談等の内容».«これらに関連する事務の受託»

/-- 第三号: システム又はプログラムに係る業務の内容。 -/
@[provision "13_2_5/1/3"]
inductive «第十三条の二の五_システム等の業務の内容» where
  /-- 電子計算機を使用することにより機能するシステムの設計、開発又は保守（当該銀行が単独で若しくは他の事業者等と
  共同して設計し、若しくは開発したシステム又はこれに準ずるものに係るものに限る。限定を含めてこの内容とする。）。 -/
  | «システムの設計開発又は保守»
  /-- プログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）又は保守（当該銀行が
  単独で若しくは他の事業者等と共同して設計し、若しくは作成したプログラム又はこれに準ずるものに係るものに限る。
  限定を含めてこの内容とする。）。 -/
  | «プログラムの設計作成販売又は保守»
  deriving Repr, DecidableEq
attribute [provision "13_2_5/1/3", term "電子計算機を使用することにより機能するシステムの設計、開発若しくは保守（当該銀行が単独で若しくは他の事業者等と共同して設計し、若しくは開発したシステム又はこれに準ずるものに係るものに限る。）又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守（当該銀行が単独で若しくは他の事業者等と共同して設計し、若しくは作成したプログラム又はこれに準ずるものに係るものに限る。）" en "design, development or maintenance of systems, or design, creation, sale or maintenance of programs"] «銀行法施行規則».«第十三条の二の五_システム等の業務の内容»
attribute [provision "13_2_5/1/3", term "電子計算機を使用することにより機能するシステムの設計、開発若しくは保守（当該銀行が単独で若しくは他の事業者等と共同して設計し、若しくは開発したシステム又はこれに準ずるものに係るものに限る。）" en "design, development or maintenance of a system functioning by use of computers (limited to systems designed or developed by the bank alone or jointly with other business operators, or equivalents)"] «銀行法施行規則».«第十三条の二の五_システム等の業務の内容».«システムの設計開発又は保守»
attribute [provision "13_2_5/1/3", term "プログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守（当該銀行が単独で若しくは他の事業者等と共同して設計し、若しくは作成したプログラム又はこれに準ずるものに係るものに限る。）" en "design, creation, sale (including sale of accessory equipment needed with the program) or maintenance of a program (limited to programs designed or created by the bank alone or jointly with other business operators, or equivalents)"] «銀行法施行規則».«第十三条の二の五_システム等の業務の内容».«プログラムの設計作成販売又は保守»

/-- 第五号: 巡回訪問の態様。 -/
@[provision "13_2_5/1/5"]
inductive «第十三条の二の五_巡回訪問の態様» where
  /-- 定期的に行う。 -/
  | «定期的»
  /-- 随時通報を受けて行う。 -/
  | «随時通報を受けて»
  deriving Repr, DecidableEq
attribute [provision "13_2_5/1/5", term "定期的に又は随時通報を受けて" en "periodically or upon notification at any time"] «銀行法施行規則».«第十三条の二の五_巡回訪問の態様»
attribute [provision "13_2_5/1/5", term "定期的" en "periodically"] «銀行法施行規則».«第十三条の二の五_巡回訪問の態様».«定期的»
attribute [provision "13_2_5/1/5", term "随時通報を受けて" en "upon notification at any time"] «銀行法施行規則».«第十三条の二の五_巡回訪問の態様».«随時通報を受けて»

/-- 第十三条の二の五の判断に必要な、銀行が営む業務と、その相手方に関する事実。 -/
@[provision "13_2_5/1", situation]
structure «第十三条の二の五の事実» extends «銀行業務等の事実», «民法».«人の事実» where
  /-- 第一号括弧書: その者の形態（民法上の人又は法人でない団体）。 -/
  «第十三条の二の五_相手方の形態の別» : Ref «民法».«人» → «第十三条の二の五_相手方の形態»
  /-- 第一号括弧書: その者が事業を行う個人であるか（個人である場合に限つて問う。）。 -/
  «事業を行う個人である» : Ref «民法».«人» → Bool
  /-- 第一号括弧書: その業務において、その者（事業を行う個人）が当該事業の利益のためにする行為を行う場合で
  あるか（事業を行う個人である場合に限つて問う。）。 -/
  «当該事業の利益のためにする行為を行う場合である» :
    («業務» : Ref «銀行法».«業務») → («個人» : Ref «民法».«人») → Bool
  /-- 第二号・第五号: その者（第一引数）がその銀行（第二引数）の利用者であるか。 -/
  «第十三条の二の五_当該銀行の利用者である» :
    («利用者» : Ref «民法».«人») → («銀行» : Ref «民法».«人») → Bool
  /-- 業務がその号の業務であるか（いずれの号の業務でもなければ、どの号についても false。）。 -/
  «第十三条の二の五_業務の号である» : Ref «銀行法».«業務» → «第十三条の二の五_業務の類型» → Bool
  /-- 第一号〜第五号: 業務の相手方（第一号・第三号・第四号の他の事業者等、第二号の派遣先、第五号の巡回訪問を
  受ける者）。いずれの号の業務でもない場合は問わない。 -/
  «第十三条の二の五_業務の相手方» : Ref «銀行法».«業務» → Ref «民法».«人»
  /-- 第一号: 経営相談等としてその内容を行うか（第一号の業務である場合に限つて問う。）。 -/
  «第十三条の二の五_経営相談等として行う内容である» :
    Ref «銀行法».«業務» → «第十三条の二の五_経営相談等の内容» → Bool
  /-- 第二号: 労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律第二条第三号: 労働者派遣（自己の
  雇用する労働者を、当該雇用関係の下に、かつ、他人の指揮命令を受けて、当該他人のために労働に従事させること）を
  業として行うものであるか（第二号の業務である場合に限つて問う。）。 -/
  «労働者派遣を業として行う» : Ref «銀行法».«業務» → Bool
  /-- 第二号: 派遣する人材が、高度の専門的な能力を有する人材その他の派遣先の経営の改善に寄与する人材であるか
  （判断）。 -/
  «高度の専門的な能力を有する人材その他の経営の改善に寄与する人材である» : Ref «銀行法».«業務» → Bool
  /-- 第二号: 経営相談等業務その他の当該銀行の営む業務に関連して行うものであるか。 -/
  «第十三条の二の五_当該銀行の営む業務に関連して行う» : Ref «銀行法».«業務» → Bool
  /-- 第二号: その事業の派遣労働者（業として行われる労働者派遣の対象となるものに限る。）が常時雇用される労働者で
  ないか。 -/
  «派遣労働者が常時雇用される労働者でない» : Ref «銀行法».«業務» → Bool
  /-- 第三号: システム又はプログラムについてその内容を行うか（第三号の業務である場合に限つて問う。）。 -/
  «第十三条の二の五_システム等について行う内容である» :
    Ref «銀行法».«業務» → «第十三条の二の五_システム等の業務の内容» → Bool
  /-- 第四号: 相手方の業務に関するものであるか。 -/
  «第十三条の二の五_相手方の業務に関するものである» : Ref «銀行法».«業務» → Bool
  /-- 第四号: 広告、宣伝、調査、情報の分析又は情報の提供を行うものであるか。 -/
  «第十三条の二の五_広告宣伝調査情報の分析又は情報の提供を行う» : Ref «銀行法».«業務» → Bool
  /-- 第五号: 巡回訪問をその態様で行うか。 -/
  «第十三条の二の五_巡回訪問を行う態様である» : Ref «銀行法».«業務» → «第十三条の二の五_巡回訪問の態様» → Bool
  /-- 柱書括弧書: 当該銀行の保有する経営資源に加えて、当該業務の遂行のために新たに経営資源を取得するか。 -/
  «業務の遂行のために新たに経営資源を取得する» : Ref «銀行法».«業務» → Bool
  /-- 柱書括弧書: 新たに取得する経営資源の相当部分が需要の状況により活用されないときにおいても、当該銀行の業務の
  健全かつ適切な遂行に支障を及ぼすおそれがないか（判断）。新たに経営資源を取得する場合に限つて問う。 -/
  «相当部分が活用されないときにおいても業務の健全かつ適切な遂行に支障を及ぼすおそれがない» :
    Ref «銀行法».«業務» → Bool
attribute [provision "13_2_5/1/1", term "法人その他の団体及び事業を行う個人" en "form of the counterparty (corporations and other organizations, and individuals conducting a business)"] «銀行法施行規則».«第十三条の二の五の事実».«第十三条の二の五_相手方の形態の別»
attribute [provision "13_2_5/1/1", term "事業を行う個人" en "individual conducting a business"] «銀行法施行規則».«第十三条の二の五の事実».«事業を行う個人である»
attribute [provision "13_2_5/1/1", term "当該事業の利益のためにする行為を行う場合" en "case of acting for the benefit of the business"] «銀行法施行規則».«第十三条の二の五の事実».«当該事業の利益のためにする行為を行う場合である»
attribute [provision "13_2_5/1/2", term "当該銀行の利用者である事業者等" en "business operator who is a user of the bank"] «銀行法施行規則».«第十三条の二の五の事実».«第十三条の二の五_当該銀行の利用者である»
attribute [provision "13_2_5/1", term "次に掲げる業務" en "which of the following business it is"] «銀行法施行規則».«第十三条の二の五の事実».«第十三条の二の五_業務の号である»
attribute [provision "13_2_5/1/3", term "他の事業者等のために" en "for other business operators, etc."] «銀行法施行規則».«第十三条の二の五の事実».«第十三条の二の五_業務の相手方»
attribute [provision "13_2_5/1/1", term "経営に関する相談の実施、当該他の事業者等の業務に関連する事業者等又は顧客の紹介その他の必要な情報の提供及び助言並びにこれらに関連する事務の受託" en "content of the business consultation services"] «銀行法施行規則».«第十三条の二の五の事実».«第十三条の二の五_経営相談等として行う内容である»
attribute [provision "13_2_5/1/2", term "労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律（昭和六十年法律第八十八号）第二条第三号に規定する労働者派遣事業" en "worker dispatching business under Article 2(iii) of the Worker Dispatching Act"] «銀行法施行規則».«第十三条の二の五の事実».«労働者派遣を業として行う»
attribute [provision "13_2_5/1/2", term "高度の専門的な能力を有する人材その他の当該銀行の利用者である事業者等の経営の改善に寄与する人材" en "highly professional personnel or other personnel contributing to management improvement of a business operator that is a user of the bank"] «銀行法施行規則».«第十三条の二の五の事実».«高度の専門的な能力を有する人材その他の経営の改善に寄与する人材である»
attribute [provision "13_2_5/1/2", term "経営相談等業務その他の当該銀行の営む業務に関連して行う" en "is conducted in connection with management consultation services or other business of the bank"] «銀行法施行規則».«第十三条の二の五の事実».«第十三条の二の五_当該銀行の営む業務に関連して行う»
attribute [provision "13_2_5/1/2", term "その事業の派遣労働者（同条第二号に規定する派遣労働者をいい、業として行われる同条第一号に規定する労働者派遣の対象となるものに限る。第十七条の四の三第三号、第三十四条の十八の二第三号及び第三十四条の十九の六第三号において同じ。）が常時雇用される労働者でない" en "its dispatched workers are not regularly employed workers"] «銀行法施行規則».«第十三条の二の五の事実».«派遣労働者が常時雇用される労働者でない»
attribute [provision "13_2_5/1/3", term "電子計算機を使用することにより機能するシステムの設計、開発若しくは保守（当該銀行が単独で若しくは他の事業者等と共同して設計し、若しくは開発したシステム又はこれに準ずるものに係るものに限る。）又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守（当該銀行が単独で若しくは他の事業者等と共同して設計し、若しくは作成したプログラム又はこれに準ずるものに係るものに限る。）" en "content of the system or program services"] «銀行法施行規則».«第十三条の二の五の事実».«第十三条の二の五_システム等について行う内容である»
attribute [provision "13_2_5/1/4", term "他の事業者等の業務に関する" en "relating to the business of other business operators, etc."] «銀行法施行規則».«第十三条の二の五の事実».«第十三条の二の五_相手方の業務に関するものである»
attribute [provision "13_2_5/1/4", term "広告、宣伝、調査、情報の分析又は情報の提供" en "advertising, publicity, research, analysis of information or provision of information"] «銀行法施行規則».«第十三条の二の五の事実».«第十三条の二の五_広告宣伝調査情報の分析又は情報の提供を行う»
attribute [provision "13_2_5/1/5", term "定期的に又は随時通報を受けて" en "manner of the patrol visits"] «銀行法施行規則».«第十三条の二の五の事実».«第十三条の二の五_巡回訪問を行う態様である»
attribute [provision "13_2_5/1", term "当該業務の遂行のために新たに経営資源を取得する" en "acquires new management resources to carry out the business"] «銀行法施行規則».«第十三条の二の五の事実».«業務の遂行のために新たに経営資源を取得する»
attribute [provision "13_2_5/1", term "需要の状況によりその相当部分が活用されないときにおいても、当該銀行の業務の健全かつ適切な遂行に支障を及ぼすおそれがない" en "no risk of hindering sound and appropriate business operation even if a substantial part goes unused"] «銀行法施行規則».«第十三条の二の五の事実».«相当部分が活用されないときにおいても業務の健全かつ適切な遂行に支障を及ぼすおそれがない»

/-! ## 事業者等（第一号括弧書） -/

/-- 第一号括弧書: 「事業者等」とは、法人その他の団体及び事業を行う個人（当該事業の利益のためにする行為を行う
場合における個人に限る。）をいう（その業務においてその者が事業者等である。）。 -/
@[provision "13_2_5/1/1", term "事業者等（法人その他の団体及び事業を行う個人（当該事業の利益のためにする行為を行う場合における個人に限る。）をいう" en "business operators, etc. (corporations and other organizations, and individuals conducting a business, limited to when acting for the benefit of the business)"]
def «第十三条の二の五_事業者等» (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務»)
    («事業者等» : Ref «民法».«人») : Prop :=
  w.«第十三条の二の五_相手方の形態の別» «事業者等» = .«法人でない団体» ∨
  (w.«第十三条の二の五_相手方の形態の別» «事業者等» = .«民法上の人» ∧
    («民法».«法人» (w.«人としての事実» «事業者等») ∨
      («民法».«個人» (w.«人としての事実» «事業者等») ∧ w.«事業を行う個人である» «事業者等» = true ∧
        w.«当該事業の利益のためにする行為を行う場合である» u «事業者等» = true)))

instance (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») (p : Ref «民法».«人») :
    Decidable («第十三条の二の五_事業者等» w u p) := by
  unfold «第十三条の二の五_事業者等»; infer_instance

/-! ## 各号 -/

/-- 第一号: 他の事業者等の経営に関する相談の実施、当該他の事業者等の業務に関連する事業者等又は顧客の紹介その他の
必要な情報の提供及び助言並びにこれらに関連する事務の受託（「経営相談等業務」）。 -/
@[provision "13_2_5/1/1", term "他の事業者等（法人その他の団体及び事業を行う個人（当該事業の利益のためにする行為を行う場合における個人に限る。）をいう。以下同じ。）の経営に関する相談の実施、当該他の事業者等の業務に関連する事業者等又は顧客の紹介その他の必要な情報の提供及び助言並びにこれらに関連する事務の受託（以下「経営相談等業務」という" en "consultation on management of other business operators, etc., introduction and provision of information and advice, and entrustment of related affairs (business consultation services)"]
def «第十三条の二の五_経営相談等業務» (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») : Prop :=
  w.«第十三条の二の五_業務の号である» u (.«経営相談等») = true ∧
  «第十三条の二の五_事業者等» w u (w.«第十三条の二の五_業務の相手方» u) ∧
  (w.«第十三条の二の五_経営相談等として行う内容である» u (.«経営に関する相談の実施») = true ∨
    w.«第十三条の二の五_経営相談等として行う内容である» u .«紹介その他の必要な情報の提供及び助言» = true ∨
    w.«第十三条の二の五_経営相談等として行う内容である» u (.«これらに関連する事務の受託») = true)

instance (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十三条の二の五_経営相談等業務» w u) := by
  unfold «第十三条の二の五_経営相談等業務»; infer_instance

-- PLACEHOLDER 360AC0000000088:2/3 «第十三条の二の五_労働者派遣事業»
/-- 労働者派遣事業（労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律第二条第三号: 労働者派遣を
業として行うこと）。同法が符号化されるまでは入力とする。 -/
@[provision "13_2_5/1/2", term "労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律（昭和六十年法律第八十八号）第二条第三号に規定する労働者派遣事業" en "worker dispatching business under Article 2(iii) of the Worker Dispatching Act" status "external"]
def «第十三条の二の五_労働者派遣事業» (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») : Prop :=
  w.«労働者派遣を業として行う» u = true

instance (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十三条の二の五_労働者派遣事業» w u) := by
  unfold «第十三条の二の五_労働者派遣事業»; infer_instance

/-- 第二号: 高度の専門的な能力を有する人材その他の当該銀行の利用者である事業者等の経営の改善に寄与する人材（判断）。 -/
@[provision "13_2_5/1/2", term "高度の専門的な能力を有する人材その他の当該銀行の利用者である事業者等の経営の改善に寄与する人材" en "highly professional personnel or other personnel contributing to management improvement of a business operator that is a user of the bank"
    status "open"]
def «第十三条の二の五_経営の改善に寄与する人材» (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») : Prop :=
  w.«高度の専門的な能力を有する人材その他の経営の改善に寄与する人材である» u = true

instance (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十三条の二の五_経営の改善に寄与する人材» w u) := by
  unfold «第十三条の二の五_経営の改善に寄与する人材»; infer_instance

/-- 第二号: 高度の専門的な能力を有する人材その他の当該銀行の利用者である事業者等の経営の改善に寄与する人材に係る
労働者派遣事業（経営相談等業務その他の当該銀行の営む業務に関連して行うものであつて、その事業の派遣労働者が常時
雇用される労働者でないものに限る。）。派遣先は当該銀行の利用者である事業者等である。 -/
@[provision "13_2_5/1/2", term "高度の専門的な能力を有する人材その他の当該銀行の利用者である事業者等の経営の改善に寄与する人材に係る労働者派遣事業の適正な運営の確保及び派遣労働者の保護等に関する法律（昭和六十年法律第八十八号）第二条第三号に規定する労働者派遣事業（経営相談等業務その他の当該銀行の営む業務に関連して行うものであつて、その事業の派遣労働者（同条第二号に規定する派遣労働者をいい、業として行われる同条第一号に規定する労働者派遣の対象となるものに限る。第十七条の四の三第三号、第三十四条の十八の二第三号及び第三十四条の十九の六第三号において同じ。）が常時雇用される労働者でないものに限る。）" en "worker dispatching business for personnel contributing to management improvement of users of the bank (item 2)"]
def «第十三条の二の五第二号の業務» (w : «第十三条の二の五の事実») («当該銀行» : Ref «民法».«人»)
    (u : Ref «銀行法».«業務») : Prop :=
  w.«第十三条の二の五_業務の号である» u (.«労働者派遣事業») = true ∧
  «第十三条の二の五_労働者派遣事業» w u ∧
  «第十三条の二の五_事業者等» w u (w.«第十三条の二の五_業務の相手方» u) ∧
  w.«第十三条の二の五_当該銀行の利用者である» (w.«第十三条の二の五_業務の相手方» u) «当該銀行» = true ∧
  «第十三条の二の五_経営の改善に寄与する人材» w u ∧
  w.«第十三条の二の五_当該銀行の営む業務に関連して行う» u = true ∧
  w.«派遣労働者が常時雇用される労働者でない» u = true

instance (w : «第十三条の二の五の事実») (b : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第十三条の二の五第二号の業務» w b u) := by
  unfold «第十三条の二の五第二号の業務»; infer_instance

/-- 第三号: 他の事業者等のために電子計算機を使用することにより機能するシステムの設計、開発若しくは保守（当該銀行が
単独で若しくは他の事業者等と共同して設計し、若しくは開発したシステム又はこれに準ずるものに係るものに限る。）又は
プログラムの設計、作成、販売（附属機器の販売を含む。）若しくは保守（当該銀行が単独で若しくは他の事業者等と共同して
設計し、若しくは作成したプログラム又はこれに準ずるものに係るものに限る。）を行う業務。 -/
@[provision "13_2_5/1/3", term "他の事業者等のために電子計算機を使用することにより機能するシステムの設計、開発若しくは保守（当該銀行が単独で若しくは他の事業者等と共同して設計し、若しくは開発したシステム又はこれに準ずるものに係るものに限る。）又はプログラムの設計、作成、販売（プログラムの販売に伴い必要となる附属機器の販売を含む。）若しくは保守（当該銀行が単独で若しくは他の事業者等と共同して設計し、若しくは作成したプログラム又はこれに準ずるものに係るものに限る。）を行う業務" en "business of system or program services for other business operators, etc. (item 3)"]
def «第十三条の二の五第三号の業務» (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») : Prop :=
  w.«第十三条の二の五_業務の号である» u (.«システム等の業務») = true ∧
  «第十三条の二の五_事業者等» w u (w.«第十三条の二の五_業務の相手方» u) ∧
  (w.«第十三条の二の五_システム等について行う内容である» u .«システムの設計開発又は保守» = true ∨
    w.«第十三条の二の五_システム等について行う内容である» u .«プログラムの設計作成販売又は保守» = true)

instance (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十三条の二の五第三号の業務» w u) := by
  unfold «第十三条の二の五第三号の業務»; infer_instance

/-- 第四号: 他の事業者等の業務に関する広告、宣伝、調査、情報の分析又は情報の提供を行う業務。 -/
@[provision "13_2_5/1/4", term "他の事業者等の業務に関する広告、宣伝、調査、情報の分析又は情報の提供を行う業務" en "business of advertising, publicity, research, analysis or provision of information relating to the business of other business operators, etc. (item 4)"]
def «第十三条の二の五第四号の業務» (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») : Prop :=
  w.«第十三条の二の五_業務の号である» u (.«広告等») = true ∧
  «第十三条の二の五_事業者等» w u (w.«第十三条の二の五_業務の相手方» u) ∧
  w.«第十三条の二の五_相手方の業務に関するものである» u = true ∧
  w.«第十三条の二の五_広告宣伝調査情報の分析又は情報の提供を行う» u = true

instance (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十三条の二の五第四号の業務» w u) := by
  unfold «第十三条の二の五第四号の業務»; infer_instance

/-- 第五号: 当該銀行の利用者について定期的に又は随時通報を受けて巡回訪問を行う業務。 -/
@[provision "13_2_5/1/5", term "当該銀行の利用者について定期的に又は随時通報を受けて巡回訪問を行う業務" en "business of patrol visits to users of the bank, periodically or upon notification (item 5)"]
def «第十三条の二の五第五号の業務» (w : «第十三条の二の五の事実») («当該銀行» : Ref «民法».«人»)
    (u : Ref «銀行法».«業務») : Prop :=
  w.«第十三条の二の五_業務の号である» u (.«巡回訪問») = true ∧
  w.«第十三条の二の五_当該銀行の利用者である» (w.«第十三条の二の五_業務の相手方» u) «当該銀行» = true ∧
  (w.«第十三条の二の五_巡回訪問を行う態様である» u (.«定期的») = true ∨
    w.«第十三条の二の五_巡回訪問を行う態様である» u (.«随時通報を受けて») = true)

instance (w : «第十三条の二の五の事実») (b : Ref «民法».«人») (u : Ref «銀行法».«業務») :
    Decidable («第十三条の二の五第五号の業務» w b u) := by
  unfold «第十三条の二の五第五号の業務»; infer_instance

/-! ## 柱書 -/

/-- 柱書括弧書: 需要の状況によりその相当部分が活用されないときにおいても、当該銀行の業務の健全かつ適切な遂行に
支障を及ぼすおそれがない（判断）。 -/
@[provision "13_2_5/1", term "需要の状況によりその相当部分が活用されないときにおいても、当該銀行の業務の健全かつ適切な遂行に支障を及ぼすおそれがない"
    en "no risk of hindering sound and appropriate business operation even if a substantial part goes unused" status "open"]
def «第十三条の二の五_支障を及ぼすおそれがない» (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») : Prop :=
  w.«相当部分が活用されないときにおいても業務の健全かつ適切な遂行に支障を及ぼすおそれがない» u = true

instance (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十三条の二の五_支障を及ぼすおそれがない» w u) := by
  unfold «第十三条の二の五_支障を及ぼすおそれがない»; infer_instance

/-- 柱書括弧書: 当該業務の遂行のために新たに経営資源を取得する場合にあつては、需要の状況によりその相当部分が活用
されないときにおいても、当該銀行の業務の健全かつ適切な遂行に支障を及ぼすおそれがないものに限る。 -/
@[provision "13_2_5/1", term "当該銀行の保有する人材、情報通信技術、設備その他の当該銀行の営む銀行業に係る経営資源に加えて、当該業務の遂行のために新たに経営資源を取得する場合にあつては、需要の状況によりその相当部分が活用されないときにおいても、当該銀行の業務の健全かつ適切な遂行に支障を及ぼすおそれがないものに限る" en "limited, where new management resources are acquired in addition to the bank's own, to business with no risk of hindrance even if a substantial part goes unused"]
def «第十三条の二の五_経営資源の取得に係る限定を満たす» (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») :
    Prop :=
  w.«業務の遂行のために新たに経営資源を取得する» u = true → «第十三条の二の五_支障を及ぼすおそれがない» w u

instance (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十三条の二の五_経営資源の取得に係る限定を満たす» w u) := by
  unfold «第十三条の二の五_経営資源の取得に係る限定を満たす»; infer_instance

/-- 第十三条の二の五: 法第十条第二項第二十一号に規定する内閣府令で定めるものは、銀行が営む次に掲げる業務（新たに
経営資源を取得する場合にあつては、柱書括弧書の限定を満たすものに限る。）とする。 -/
@[provision "13_2_5/1", term "法第十条第二項第二十一号に規定する内閣府令で定めるものは、次に掲げる業務（当該銀行の保有する人材、情報通信技術、設備その他の当該銀行の営む銀行業に係る経営資源に加えて、当該業務の遂行のために新たに経営資源を取得する場合にあつては、需要の状況によりその相当部分が活用されないときにおいても、当該銀行の業務の健全かつ適切な遂行に支障を及ぼすおそれがないものに限る。）とする" en "what is specified by Cabinet Office Order under Article 10(2)(xxi) of the Act is the following business (limited as stated where new management resources are acquired)", defines «銀行法».«経営資源活用業務として内閣府令で定めるもの»]
def «第十三条の二の五_地域の活性化等に資する業務» (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») : Prop :=
  let «当該銀行» := w.«業務を営む者» u
  «銀行» w.«to銀行の事実» «当該銀行» ∧
  («第十三条の二の五_経営相談等業務» w u ∨ «第十三条の二の五第二号の業務» w «当該銀行» u ∨
    «第十三条の二の五第三号の業務» w u ∨ «第十三条の二の五第四号の業務» w u ∨
    «第十三条の二の五第五号の業務» w «当該銀行» u) ∧
  «第十三条の二の五_経営資源の取得に係る限定を満たす» w u

instance (w : «第十三条の二の五の事実») (u : Ref «銀行法».«業務») :
    Decidable («第十三条の二の五_地域の活性化等に資する業務» w u) := by
  unfold «第十三条の二の五_地域の活性化等に資する業務»; infer_instance

end «銀行法施行規則»
