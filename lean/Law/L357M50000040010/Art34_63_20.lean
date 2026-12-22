import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_60_11

/-! # 銀行法施行規則 第三十四条の六十三の二十（委託業務の的確な遂行を確保するための措置）

電子決済等取扱業者がその業務の一部を第三者に委託する場合に、委託する業務の内容に応じて講ずべき措置
（第一号〜第五号）を符号化する。法第五十二条の六十の十一第二項の「委託する場合における当該業務の的確な
遂行…を確保するための措置」（内閣府令への委任）を具体化する規定である。

* 電子決済等取扱業者は法第二条第十八項の `«銀行法».«電子決済等取扱業者»` で判断する。業務の一部を第三者に
  委託しているかは、法第五十二条の六十の十一の状況 `«取扱業者の運営確保措置の事実»` の事実
  （`«取扱業の業務の一部を第三者に委託している»`）を用いる。
* 各号の措置は「適正かつ確実に」「必要かつ適切な」「適切かつ迅速に」など判断を要する語から成り、
  委託する業務の内容に応じたものであるかも判断を要するので、各号の措置を講じているかを
  `status "open"` の入力とする。
* 措置を講ずる義務には期限の定めがないので `.continuing` とし、特定の者に対して負うものではない
  （`owedTo := .none`）。

読み方（関係による符号化。`Horei.Relation`）:

* 電子決済等取扱業者は人（`Ref «民法».«人»`）であり、規定はこれを `«電子決済等取扱業者»` として受け取る。
  旧符号化は法第五十二条の六十の十一の事実の記録（取扱業者の記録を含む。）を本条の事実に持たせていたが、
  本条の状況 `«第三十四条の六十三の二十の事実»` はその状況を拡張し、各号の措置を講じているかをその取扱業者に
  ついての事実とする。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第三十四条の六十三の二十: 電子決済等取扱業者が業務の一部を第三者に委託する場合に講じている措置に関する
事実（法第五十二条の六十の十一第二項の事実を拡張する。）。 -/
@[provision "34_63_20/1", situation]
structure «第三十四条の六十三の二十の事実» extends «取扱業者の運営確保措置の事実» where
  /-- 第一号: 当該業務を適正かつ確実に遂行することができる能力を有する者に委託するための措置を講じているか。 -/
  «能力を有する者に委託するための措置を講じている» : Ref «民法».«人» → Bool
  /-- 第二号: 委託先における当該業務の実施状況を定期的に又は必要に応じて確認すること等により、委託先が当該
  業務を適正かつ確実に遂行しているかを検証し、必要に応じ改善させる等、委託先に対する必要かつ適切な監督等を
  行うための措置を講じているか。 -/
  «委託先に対する必要かつ適切な監督等を行うための措置を講じている» : Ref «民法».«人» → Bool
  /-- 第三号: 委託先が行う電子決済等取扱業の顧客からの苦情を適切かつ迅速に処理するために必要な措置を講じて
  いるか。 -/
  «委託先が行う業務の顧客からの苦情を処理するために必要な措置を講じている» : Ref «民法».«人» → Bool
  /-- 第四号: 委託先が当該業務を適切に行うことができない事態が生じた場合には、他の適切な第三者に当該業務を
  速やかに委託する等、電子決済等取扱業の顧客の保護に支障が生じること等を防止するための措置を講じているか。 -/
  «委託先が業務を行えない事態における顧客の保護のための措置を講じている» : Ref «民法».«人» → Bool
  /-- 第五号: 業務の適正かつ確実な遂行を確保し、顧客の保護を図るため必要がある場合には、当該業務の委託に
  係る契約の変更又は解除をする等の必要な措置を講ずるための措置を講じているか。 -/
  «委託に係る契約の変更又は解除をする等の措置を講ずるための措置を講じている» : Ref «民法».«人» → Bool
attribute [provision "34_63_20/1/1", term "当該業務を適正かつ確実に遂行することができる能力を有する者に委託するための措置" en "measures to entrust the business to a person capable of performing it properly and reliably"] «銀行法施行規則».«第三十四条の六十三の二十の事実».«能力を有する者に委託するための措置を講じている»
attribute [provision "34_63_20/1/2", term "委託先における当該業務の実施状況を、定期的に又は必要に応じて確認すること等により、委託先が当該業務を適正かつ確実に遂行しているかを検証し、必要に応じ改善させる等、委託先に対する必要かつ適切な監督等を行うための措置" en "measures for necessary and appropriate supervision of the entrustee, such as verifying, by checking periodically or as needed how the entrustee performs the business, whether it performs the business properly and reliably, and having it improve as needed"] «銀行法施行規則».«第三十四条の六十三の二十の事実».«委託先に対する必要かつ適切な監督等を行うための措置を講じている»
attribute [provision "34_63_20/1/3", term "委託先が行う電子決済等取扱業の顧客からの苦情を適切かつ迅速に処理するために必要な措置" en "measures necessary to handle appropriately and promptly complaints from customers of the electronic payment handling services performed by the entrustee"] «銀行法施行規則».«第三十四条の六十三の二十の事実».«委託先が行う業務の顧客からの苦情を処理するために必要な措置を講じている»
attribute [provision "34_63_20/1/4", term "委託先が当該業務を適切に行うことができない事態が生じた場合には、他の適切な第三者に当該業務を速やかに委託する等、電子決済等取扱業の顧客の保護に支障が生じること等を防止するための措置" en "measures to prevent impairment of the protection of customers of the electronic payment handling services, such as promptly entrusting the business to another appropriate third party where the entrustee becomes unable to perform it appropriately"] «銀行法施行規則».«第三十四条の六十三の二十の事実».«委託先が業務を行えない事態における顧客の保護のための措置を講じている»
attribute [provision "34_63_20/1/5", term "電子決済等取扱業者の業務の適正かつ確実な遂行を確保し、当該業務に係る顧客の保護を図るため必要がある場合には、当該業務の委託に係る契約の変更又は解除をする等の必要な措置を講ずるための措置" en "measures enabling necessary measures such as amending or terminating the outsourcing contract where necessary to ensure proper and reliable performance of the business and protect its customers"] «銀行法施行規則».«第三十四条の六十三の二十の事実».«委託に係る契約の変更又は解除をする等の措置を講ずるための措置を講じている»

/-! ## 柱書 -/

/-- 柱書: 電子決済等取扱業者が、その業務の一部を第三者に委託する場合。 -/
@[provision "34_63_20/1", term "その業務の一部を第三者に委託する場合" en "where it entrusts part of its business to a third party"]
def «取扱業者が業務の一部を第三者に委託する場合» (w : «第三十四条の六十三の二十の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  «銀行法».«電子決済等取扱業者» w.«to電子決済等取扱業の事実» «電子決済等取扱業者» ∧
  w.«取扱業の業務の一部を第三者に委託している» «電子決済等取扱業者» = true

instance (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») :
    Decidable («取扱業者が業務の一部を第三者に委託する場合» w p) := by
  unfold «取扱業者が業務の一部を第三者に委託する場合»; infer_instance

/-! ## 各号 -/

/-- 第一号: 当該業務を適正かつ確実に遂行することができる能力を有する者に委託するための措置（判断を要する）。 -/
@[provision "34_63_20/1/1", term "当該業務を適正かつ確実に遂行することができる能力を有する者に委託するための措置" en "measures to entrust the business to a person capable of performing it properly and reliably" status "open"]
def «第三十四条の六十三の二十第一号の措置» (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») : Prop :=
  w.«能力を有する者に委託するための措置を講じている» p = true

instance (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十三の二十第一号の措置» w p) := by
  unfold «第三十四条の六十三の二十第一号の措置»; infer_instance

/-- 第二号: 委託先に対する必要かつ適切な監督等を行うための措置（判断を要する）。 -/
@[provision "34_63_20/1/2", term "委託先における当該業務の実施状況を、定期的に又は必要に応じて確認すること等により、委託先が当該業務を適正かつ確実に遂行しているかを検証し、必要に応じ改善させる等、委託先に対する必要かつ適切な監督等を行うための措置" en "measures for necessary and appropriate supervision of the entrustee, such as verifying, by checking periodically or as needed how the entrustee performs the business, whether it performs the business properly and reliably, and having it improve as needed" status "open"]
def «第三十四条の六十三の二十第二号の措置» (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») : Prop :=
  w.«委託先に対する必要かつ適切な監督等を行うための措置を講じている» p = true

instance (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十三の二十第二号の措置» w p) := by
  unfold «第三十四条の六十三の二十第二号の措置»; infer_instance

/-- 第三号: 委託先が行う電子決済等取扱業の顧客からの苦情を適切かつ迅速に処理するために必要な措置（判断を
要する）。 -/
@[provision "34_63_20/1/3", term "委託先が行う電子決済等取扱業の顧客からの苦情を適切かつ迅速に処理するために必要な措置" en "measures necessary to handle appropriately and promptly complaints from customers of the electronic payment handling services performed by the entrustee" status "open"]
def «第三十四条の六十三の二十第三号の措置» (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») : Prop :=
  w.«委託先が行う業務の顧客からの苦情を処理するために必要な措置を講じている» p = true

instance (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十三の二十第三号の措置» w p) := by
  unfold «第三十四条の六十三の二十第三号の措置»; infer_instance

/-- 第四号: 委託先が当該業務を適切に行うことができない事態が生じた場合に、電子決済等取扱業の顧客の保護に
支障が生じること等を防止するための措置（判断を要する）。 -/
@[provision "34_63_20/1/4", term "委託先が当該業務を適切に行うことができない事態が生じた場合には、他の適切な第三者に当該業務を速やかに委託する等、電子決済等取扱業の顧客の保護に支障が生じること等を防止するための措置" en "measures to prevent impairment of the protection of customers of the electronic payment handling services, such as promptly entrusting the business to another appropriate third party where the entrustee becomes unable to perform it appropriately" status "open"]
def «第三十四条の六十三の二十第四号の措置» (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») : Prop :=
  w.«委託先が業務を行えない事態における顧客の保護のための措置を講じている» p = true

instance (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十三の二十第四号の措置» w p) := by
  unfold «第三十四条の六十三の二十第四号の措置»; infer_instance

/-- 第五号: 必要がある場合に、当該業務の委託に係る契約の変更又は解除をする等の必要な措置を講ずるための
措置（判断を要する）。 -/
@[provision "34_63_20/1/5", term "電子決済等取扱業者の業務の適正かつ確実な遂行を確保し、当該業務に係る顧客の保護を図るため必要がある場合には、当該業務の委託に係る契約の変更又は解除をする等の必要な措置を講ずるための措置" en "measures enabling necessary measures such as amending or terminating the outsourcing contract where necessary to ensure proper and reliable performance of the business and protect its customers" status "open"]
def «第三十四条の六十三の二十第五号の措置» (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») : Prop :=
  w.«委託に係る契約の変更又は解除をする等の措置を講ずるための措置を講じている» p = true

instance (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十三の二十第五号の措置» w p) := by
  unfold «第三十四条の六十三の二十第五号の措置»; infer_instance

/-! ## 措置を講ずる義務 -/

/-- 柱書: 第一号から第五号までの措置をすべて講じている。 -/
@[provision "34_63_20/1", term "次に掲げる措置" en "the following measures"]
def «第三十四条の六十三の二十各号の措置を講じている» (w : «第三十四条の六十三の二十の事実»)
    (p : Ref «民法».«人») : Prop :=
  «第三十四条の六十三の二十第一号の措置» w p ∧
  «第三十四条の六十三の二十第二号の措置» w p ∧
  «第三十四条の六十三の二十第三号の措置» w p ∧
  «第三十四条の六十三の二十第四号の措置» w p ∧
  «第三十四条の六十三の二十第五号の措置» w p

instance (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の六十三の二十各号の措置を講じている» w p) := by
  unfold «第三十四条の六十三の二十各号の措置を講じている»; infer_instance

/-- 柱書: 電子決済等取扱業者は、その業務の一部を第三者に委託する場合には、委託する業務の内容に応じ、
次に掲げる措置を講じなければならない。期限の定めのない継続的な義務で、取扱業者が負い、特定の者に対して
負うものではない。 -/
@[provision "34_63_20/1", term "電子決済等取扱業者は、その業務の一部を第三者に委託する場合には、委託する業務の内容に応じ、次に掲げる措置を講じなければならない" en "where an electronic payment handling service provider entrusts part of its business to a third party, it must take the following measures according to the content of the entrusted business"]
def «取扱業者の委託業務の措置義務» (w : «第三十四条の六十三の二十の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «取扱業者が業務の一部を第三者に委託する場合» w «電子決済等取扱業者» then
    some { obligor := .person «電子決済等取扱業者», owedTo := .none, deadline := .continuing }
  else none

/-- 柱書: 措置義務が果たされている（義務が生じない場合を含む。）。 -/
@[provision "34_63_20/1"]
def «取扱業者の委託業務の措置義務を満たす» (w : «第三十四条の六十三の二十の事実»)
    («電子決済等取扱業者» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («取扱業者の委託業務の措置義務» w «電子決済等取扱業者»).toList,
    «第三十四条の六十三の二十各号の措置を講じている» w «電子決済等取扱業者»

instance (w : «第三十四条の六十三の二十の事実») (p : Ref «民法».«人») :
    Decidable («取扱業者の委託業務の措置義務を満たす» w p) := by
  unfold «取扱業者の委託業務の措置義務を満たす»; infer_instance

end «銀行法施行規則»
