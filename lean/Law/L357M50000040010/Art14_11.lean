import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art13_2

/-! # 銀行法施行規則 第十四条の十一（特定関係者の顧客との間の取引等）

法第十三条の二第二号の「内閣府令で定める取引又は行為」（第一号〜第三号）を符号化する。

* 特定関係者であるかは法第十三条の二の `«特定関係者»` で判断する。
* 第一号の「同様であると認められる…者との間で…同様の状況の下で行つた場合に成立することとなる取引の
  条件と比べて…不利な条件」、第二号の「不当に不利益を与えるものと認められる」、第三号の「禁止を免れる」は
  判断を要する事項（`status "open"`）とする。
* 本条の柱書の定義は法の委任事項
  `«銀行法».«第十三条の二第二号の内閣府令で定める取引又は行為»` に答える（`defines`）。

読み方（関係による符号化。`Horei.Relation`）:

* 銀行、特定関係者とその顧客は人（`Ref «民法».«人»`）であり、一の取引又は行為は法第十三条の二の実体
  `«第十三条の二の取引又は行為»` である。本条の状況 `«第十四条の十一の事実»` は法第十三条の二の状況を拡張し、
  各号の判断に要する事実をその取引又は行為の事実として加える。
* 旧符号化は相手方が特定関係者自身かその顧客かの別と特定関係者の番号を入力としていたが、相手方その人を問い、
  相手方が当該銀行の特定関係者であるか（第二号）、この状況の人のうち当該銀行の特定関係者である者の顧客であるか
  （第一号）で判断する。
* 第一号括弧書の「当該特定関係者と当該特定関係者の顧客が当該特定関係者が営む事業に係る契約を締結することを
  その取引の条件にしている」は、取引とその特定関係者との事実（`«第十四条の十一_特定関係者の営む事業に係る
  契約の締結を取引の条件にしている»`）とし、相手方を顧客とする同じ特定関係者について問う（旧符号化は取引ごとの
  一の真偽値で、どの特定関係者の事業かを区別しなかつた。）。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一号〜第三号: 銀行がする取引又は行為に関する事実（法第十三条の二の状況を拡張する。）。 -/
@[provision "14_11/1", situation]
structure «第十四条の十一の事実» extends «第十三条の二の取引又は行為の事実» where
  /-- 第一号: 当該銀行が、その営む業務の種類、規模及び信用度等に照らして当該特定関係者の顧客と同様である
  と認められる当該特定関係者の顧客以外の者との間で、同種及び同量の取引を同様の状況の下で行つた場合に成立
  することとなる取引の条件と比べて、当該銀行に不利な条件で行われるか（判断を要する事項）。 -/
  «第十四条の十一_同様の者との取引の条件と比べて銀行に不利な条件で行われる» :
    Ref «第十三条の二の取引又は行為» → Bool
  /-- 第一号括弧書: 当該特定関係者と当該特定関係者の顧客が当該特定関係者が営む事業に係る契約を締結すること
  をその取引の条件にしているか（相手方を顧客とする特定関係者について問う。）。 -/
  «第十四条の十一_特定関係者の営む事業に係る契約の締結を取引の条件にしている» :
    («取引又は行為» : Ref «第十三条の二の取引又は行為») → («特定関係者» : Ref «民法».«人») → Bool
  /-- 第二号: その条件が当該銀行の取引の通常の条件に照らして当該特定関係者に不当に不利益を与えるものと
  認められるか（判断を要する事項）。 -/
  «第十四条の十一_通常の条件に照らして特定関係者に不当に不利益を与える» :
    Ref «第十三条の二の取引又は行為» → Bool
  /-- 第三号: 何らの名義によつてするかを問わず、法第十三条の二の規定による禁止を免れる取引又は行為で
  あるか（判断を要する事項）。 -/
  «第十四条の十一_法第十三条の二の規定による禁止を免れる» : Ref «第十三条の二の取引又は行為» → Bool
attribute [provision "14_11/1/1", term "当該銀行が、その営む業務の種類、規模及び信用度等に照らして当該特定関係者の顧客と同様であると認められる当該特定関係者の顧客以外の者との間で、当該特定関係者の顧客との間で行う取引と同種及び同量の取引を同様の状況の下で行つた場合に成立することとなる取引の条件と比べて、当該銀行に不利な条件で行われる" en "the bank carries it out on terms less favourable to the bank than those that would arise if it carried out a transaction of the same kind and amount, under similar circumstances, with a person other than the customer who is recognised as similar to the customer in light of the type and scale of its business, its creditworthiness and so on"] «銀行法施行規則».«第十四条の十一の事実».«第十四条の十一_同様の者との取引の条件と比べて銀行に不利な条件で行われる»
attribute [provision "14_11/1/2", term "その条件が当該銀行の取引の通常の条件に照らして当該特定関係者に不当に不利益を与えるものと認められる" en "its terms are recognised as unduly disadvantageous to the specified related party in light of the bank's ordinary terms of transaction"] «銀行法施行規則».«第十四条の十一の事実».«第十四条の十一_通常の条件に照らして特定関係者に不当に不利益を与える»
attribute [provision "14_11/1/3", term "法第十三条の二の規定による禁止を免れる" en "evades the prohibition under Article 13-2 of the Act"] «銀行法施行規則».«第十四条の十一の事実».«第十四条の十一_法第十三条の二の規定による禁止を免れる»
attribute [provision "14_11/1/1", term "当該特定関係者と当該特定関係者の顧客が当該特定関係者が営む事業に係る契約を締結することをその取引の条件にしている" en "makes it a condition of the transaction that the specified related party and its customer conclude a contract relating to the business the specified related party carries on"] «銀行法施行規則».«第十四条の十一の事実».«第十四条の十一_特定関係者の営む事業に係る契約の締結を取引の条件にしている»

/-! ## 判断を要する事項 -/

/-- 第一号: 特定関係者の顧客と同様であると認められる者との間で同種及び同量の取引を同様の状況の下で行つた
場合に成立することとなる取引の条件と比べて、当該銀行に不利な条件で行われる。 -/
@[provision "14_11/1/1", term "当該銀行が、その営む業務の種類、規模及び信用度等に照らして当該特定関係者の顧客と同様であると認められる当該特定関係者の顧客以外の者との間で、当該特定関係者の顧客との間で行う取引と同種及び同量の取引を同様の状況の下で行つた場合に成立することとなる取引の条件と比べて、当該銀行に不利な条件で行われる" en "the bank carries it out on terms less favourable to the bank than those that would arise if it carried out a transaction of the same kind and amount, under similar circumstances, with a person other than the customer who is recognised as similar to the customer in light of the type and scale of its business, its creditworthiness and so on" status "open"]
def «第十四条の十一第一号の銀行に不利な条件» (w : «第十四条の十一の事実»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の十一_同様の者との取引の条件と比べて銀行に不利な条件で行われる» t = true

instance (w : «第十四条の十一の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の十一第一号の銀行に不利な条件» w t) := by
  unfold «第十四条の十一第一号の銀行に不利な条件»; infer_instance

/-- 第二号: その条件が当該銀行の取引の通常の条件に照らして当該特定関係者に不当に不利益を与えるものと認め
られる。 -/
@[provision "14_11/1/2", term "その条件が当該銀行の取引の通常の条件に照らして当該特定関係者に不当に不利益を与えるものと認められる" en "its terms are recognised as unduly disadvantageous to the specified related party in light of the bank's ordinary terms of transaction" status "open"]
def «第十四条の十一第二号の特定関係者に不当に不利益を与える条件» (w : «第十四条の十一の事実»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  w.«第十四条の十一_通常の条件に照らして特定関係者に不当に不利益を与える» t = true

instance (w : «第十四条の十一の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の十一第二号の特定関係者に不当に不利益を与える条件» w t) := by
  unfold «第十四条の十一第二号の特定関係者に不当に不利益を与える条件»; infer_instance

/-- 第三号: 何らの名義によつてするかを問わず、法第十三条の二の規定による禁止を免れる。 -/
@[provision "14_11/1/3", term "法第十三条の二の規定による禁止を免れる" en "evades the prohibition under Article 13-2 of the Act" status "open"]
def «第十四条の十一第三号の禁止を免れる» (w : «第十四条の十一の事実») (t : Ref «第十三条の二の取引又は行為») :
    Prop :=
  w.«第十四条の十一_法第十三条の二の規定による禁止を免れる» t = true

instance (w : «第十四条の十一の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の十一第三号の禁止を免れる» w t) := by
  unfold «第十四条の十一第三号の禁止を免れる»; infer_instance

/-! ## 第一項各号 -/

/-- 第一号: 当該特定関係者の顧客との間で行う取引で、当該銀行が…同様の状況の下で行つた場合に成立することと
なる取引の条件と比べて、当該銀行に不利な条件で行われる取引（当該特定関係者と当該特定関係者の顧客が当該
特定関係者が営む事業に係る契約を締結することをその取引の条件にしているものに限る。）。相手方を顧客とする
当該銀行の特定関係者は、この状況の人から探す。 -/
@[provision "14_11/1/1", term "当該特定関係者の顧客との間で行う取引で、当該銀行が、その営む業務の種類、規模及び信用度等に照らして当該特定関係者の顧客と同様であると認められる当該特定関係者の顧客以外の者との間で、当該特定関係者の顧客との間で行う取引と同種及び同量の取引を同様の状況の下で行つた場合に成立することとなる取引の条件と比べて、当該銀行に不利な条件で行われる取引（当該特定関係者と当該特定関係者の顧客が当該特定関係者が営む事業に係る契約を締結することをその取引の条件にしているものに限る" en "a transaction with the customer of the specified related party that the bank carries out on terms less favourable to the bank than those of a comparable transaction with a similar person (limited to one conditional on the specified related party and its customer concluding a contract relating to the business the specified related party carries on)"]
def «第十四条の十一第一項第一号» (w : «第十四条の十一の事実») («当該銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  (∃ q ∈ w.«この状況の人», «特定関係者» w.«to特定関係者の判断の事実» «当該銀行» q ∧
    w.«第十三条の二_顧客である» (w.«第十三条の二_取引又は行為の相手方» t) q = true ∧
    w.«第十四条の十一_特定関係者の営む事業に係る契約の締結を取引の条件にしている» t q = true) ∧
  «第十四条の十一第一号の銀行に不利な条件» w t

instance (w : «第十四条の十一の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の十一第一項第一号» w b t) := by
  unfold «第十四条の十一第一項第一号»; infer_instance

/-- 第二号: 当該特定関係者との間で行う取引で、その条件が当該銀行の取引の通常の条件に照らして当該特定関係者
に不当に不利益を与えるものと認められるもの。 -/
@[provision "14_11/1/2", term "当該特定関係者との間で行う取引で、その条件が当該銀行の取引の通常の条件に照らして当該特定関係者に不当に不利益を与えるものと認められるもの" en "a transaction with the specified related party whose terms are recognised as unduly disadvantageous to that party in light of the bank's ordinary terms of transaction"]
def «第十四条の十一第一項第二号» (w : «第十四条の十一の事実») («当該銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第十三条の二の相手方が特定関係者である» w.«to第十三条の二の取引又は行為の事実» «当該銀行» t ∧
  «第十四条の十一第二号の特定関係者に不当に不利益を与える条件» w t

instance (w : «第十四条の十一の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の十一第一項第二号» w b t) := by
  unfold «第十四条の十一第一項第二号»; infer_instance

/-- 第三号: 何らの名義によつてするかを問わず、法第十三条の二の規定による禁止を免れる取引又は行為（特定関係者
又はその顧客との間で行うもの）。 -/
@[provision "14_11/1/3", term "何らの名義によつてするかを問わず、法第十三条の二の規定による禁止を免れる取引又は行為" en "a transaction or act that evades the prohibition under Article 13-2 of the Act, in whatever name it is carried out"]
def «第十四条の十一第一項第三号» (w : «第十四条の十一の事実») («当該銀行» : Ref «民法».«人»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第十三条の二の相手方に係る者が特定関係者である» w.«to第十三条の二の取引又は行為の事実» «当該銀行» t ∧
  «第十四条の十一第三号の禁止を免れる» w t

instance (w : «第十四条の十一の事実») (b : Ref «民法».«人») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の十一第一項第三号» w b t) := by
  unfold «第十四条の十一第一項第三号»; infer_instance

/-- 柱書: 法第十三条の二第二号に規定する内閣府令で定める取引又は行為は、次に掲げるものとする。 -/
@[provision "14_11/1", term "法第十三条の二第二号に規定する内閣府令で定める取引又は行為は、次に掲げるものとする" en "the transactions or acts specified by Cabinet Office Order under Article 13-2, item 2 of the Act are the following",
  defines «銀行法».«第十三条の二第二号の内閣府令で定める取引又は行為»]
def «第十四条の十一の内閣府令で定める取引又は行為» (w : «第十四条の十一の事実»)
    (t : Ref «第十三条の二の取引又は行為») : Prop :=
  «第十四条の十一第一項第一号» w (w.«第十三条の二_取引又は行為をする者» t) t ∨
  «第十四条の十一第一項第二号» w (w.«第十三条の二_取引又は行為をする者» t) t ∨
  «第十四条の十一第一項第三号» w (w.«第十三条の二_取引又は行為をする者» t) t

instance (w : «第十四条の十一の事実») (t : Ref «第十三条の二の取引又は行為») :
    Decidable («第十四条の十一の内閣府令で定める取引又は行為» w t) := by
  unfold «第十四条の十一の内閣府令で定める取引又は行為»; infer_instance

end «銀行法施行規則»
