import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_44

/-! # 銀行法施行規則 第三十四条の四十三（明示事項）

法第五十二条の四十四第一項第三号（銀行代理業者が銀行代理行為を行うときにあらかじめ顧客に明らかにすべき
「その他内閣府令で定める事項」）を定める第一項（第一号〜第四号）と、第一項第二号から第四号までの「所属銀行」に
他の法律による所属金融機関を含める第二項を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 一の銀行代理行為は法第五十二条の四十四の実体 `«第五十二条の四十四の銀行代理行為»` であり、行う者（銀行代理業者）と
  その行為の類型（本人は法第二条の `«代理又は媒介の本人»`）は同条の事実による。各号の要件（財産の交付を受けるか、
  手数料が異なるか、他の所属銀行のために同種の契約の代理等を行つているか）と、それを明らかにしたかは、その銀行
  代理行為の事実とする。参照符号化は法第五十二条の四十四の記録と第二項の記録を値として持つ記録を受け取つていた。
* 所属銀行（法第二条第十六項、`«銀行法».«所属銀行»`）と第二項により含む所属金融機関はいずれも人であり、「所属銀行が
  二以上ある場合」は、この状況の人のうち、その銀行代理業者の所属銀行であるか第二項により所属銀行に含まれる者の数で
  判断する（同じ者を二度数えない。参照符号化は他の法律による所属金融機関を数の入力として受け取つていた。）。
* 第二項の他の法律による代理業者の所属金融機関（長期信用銀行法、信用金庫法、労働金庫法、協同組合による金融
  事業に関する法律、農業協同組合法、水産業協同組合法、農林中央金庫法、農林中央金庫及び特定農水産業協同組合等
  による信用事業の再編及び強化に関する法律）は、いずれも未符号化であり、代理業者とその者の間の一つの事実を読む
  定義（PLACEHOLDER）とする。第二項は第一号を除くので、これらは第二号から第四号までの「所属銀行が二以上ある場合」
  にだけ加える。
* 本条は法第五十二条の四十四の委任された語 `«銀行法».«第五十二条の四十四第一項第三号の事項を明らかにした»` に答える
  （`defines`）。
* 「同種の契約」に当たるかは判断を要するが、手数料が異なるか、他の所属銀行のために同種の契約の締結の代理又は
  媒介を行つているかの事実として問う。 -/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第三十四条の四十三の判断に必要な、銀行代理行為について顧客に明らかにしたことと、他の法律による所属金融機関に
関する事実（法第五十二条の四十四の事実を拡張する。）。 -/
@[provision "34_43", situation]
structure «第三十四条の四十三の事実» extends «第五十二条の四十四の事実», «民法».«人の事実» where
  /-- 第一号: 当該銀行代理行為に関して顧客から金銭その他の財産の交付を受けるか。 -/
  «第三十四条の四十三_銀行代理行為に関して顧客から金銭その他の財産の交付を受ける» :
    Ref «第五十二条の四十四の銀行代理行為» → Bool
  /-- 第一号: 当該交付を受けることについての所属銀行からの権限の付与がある旨を顧客に明らかにしたか。 -/
  «第三十四条の四十三_財産の交付を受けることについての所属銀行からの権限の付与がある旨を明らかにした» :
    Ref «第五十二条の四十四の銀行代理行為» → Bool
  /-- 第二号: 顧客が締結しようとする銀行代理行為に係る契約につき顧客が支払うべき手数料と、当該契約と同種の契約に
  つき他の所属銀行に支払うべき手数料が異なるか。 -/
  «第三十四条の四十三_顧客が支払うべき手数料と同種の契約につき他の所属銀行に支払うべき手数料が異なる» :
    Ref «第五十二条の四十四の銀行代理行為» → Bool
  /-- 第二号: 手数料が異なる旨を顧客に明らかにしたか。 -/
  «第三十四条の四十三_所属銀行間で手数料が異なる旨を明らかにした» : Ref «第五十二条の四十四の銀行代理行為» → Bool
  /-- 第三号: 顧客が締結しようとする銀行代理行為に係る契約と同種の契約の締結の代理又は媒介を他の所属銀行のために
  行つているか。 -/
  «第三十四条の四十三_同種の契約の締結の代理又は媒介を他の所属銀行のために行つている» :
    Ref «第五十二条の四十四の銀行代理行為» → Bool
  /-- 第三号: その旨を顧客に明らかにしたか。 -/
  «第三十四条の四十三_他の所属銀行のために同種の契約の締結の代理又は媒介を行つている旨を明らかにした» :
    Ref «第五十二条の四十四の銀行代理行為» → Bool
  /-- 第四号: 顧客の取引の相手方となる所属銀行の商号又は名称を顧客に明らかにしたか。 -/
  «第三十四条の四十三_取引の相手方となる所属銀行の商号又は名称を明らかにした» :
    Ref «第五十二条の四十四の銀行代理行為» → Bool
  /-- 第二項: その者（第一引数）が長期信用銀行法第十六条の五第三項に規定する長期信用銀行代理業者であり、その者
  （第二引数）が同項に規定する所属長期信用銀行であるか。 -/
  «第三十四条の四十三_所属長期信用銀行である» : («代理業者» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第二項: 信用金庫法第八十五条の二第三項に規定する信用金庫代理業者とその所属信用金庫であるか。 -/
  «第三十四条の四十三_所属信用金庫である» : («代理業者» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第二項: 労働金庫法第八十九条の三第三項に規定する労働金庫代理業者とその所属労働金庫であるか。 -/
  «第三十四条の四十三_所属労働金庫である» : («代理業者» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第二項: 協同組合による金融事業に関する法律第六条の三第三項に規定する信用協同組合代理業者とその所属信用協同
  組合であるか。 -/
  «第三十四条の四十三_所属信用協同組合である» : («代理業者» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第二項: 農業協同組合法第九十二条の二第三項に規定する特定信用事業代理業者とその所属組合であるか。 -/
  «第三十四条の四十三_農業協同組合法の所属組合である» :
    («代理業者» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第二項: 水産業協同組合法第百六条第三項に規定する特定信用事業代理業者とその所属組合であるか。 -/
  «第三十四条の四十三_水産業協同組合法の所属組合である» :
    («代理業者» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第二項: その者（第一引数）が農林中央金庫法第九十五条の二第三項に規定する農林中央金庫代理業者であり、その者
  （第二引数）が農林中央金庫であるか。 -/
  «第三十四条の四十三_農林中央金庫代理業者の農林中央金庫である» :
    («代理業者» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
  /-- 第二項: その者（第一引数）が農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律
  第四十二条第三項の認可に係る業務の代理を行う農業協同組合であり、その者（第二引数）が同項の認可を受けた農林中央
  金庫又は同法第二条第一項第二号に規定する信用農業協同組合連合会であるか。 -/
  «第三十四条の四十三_再編強化法第四十二条第三項の認可を受けた者である» :
    («代理業者» : Ref «民法».«人») → («者» : Ref «民法».«人») → Bool
attribute [provision "34_43/1/1", term "銀行代理行為に関して顧客から金銭その他の財産の交付を受ける" en "receives money or other property from the customer in connection with the bank agency act"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_銀行代理行為に関して顧客から金銭その他の財産の交付を受ける»
attribute [provision "34_43/1/1", term "当該交付を受けることについての所属銀行からの権限の付与がある旨" en "that authority to receive it has been granted by the principal bank (made clear)"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_財産の交付を受けることについての所属銀行からの権限の付与がある旨を明らかにした»
attribute [provision "34_43/1/2", term "顧客が締結しようとする銀行代理行為に係る契約につき顧客が支払うべき手数料と、当該契約と同種の契約につき他の所属銀行に支払うべき手数料が異なる" en "the fee payable by the customer under the contract differs from the fee payable to another principal bank for a similar contract"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_顧客が支払うべき手数料と同種の契約につき他の所属銀行に支払うべき手数料が異なる»
attribute [provision "34_43/1/2", term "所属銀行が二以上ある場合において、顧客が締結しようとする銀行代理行為に係る契約につき顧客が支払うべき手数料と、当該契約と同種の契約につき他の所属銀行に支払うべき手数料が異なるときは、その旨" en "where there are two or more principal banks and the fee payable by the customer differs from that payable to another principal bank for the same type of contract, that fact (made clear)"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_所属銀行間で手数料が異なる旨を明らかにした»
attribute [provision "34_43/1/3", term "顧客が締結しようとする銀行代理行為に係る契約と同種の契約の締結の代理又は媒介を他の所属銀行のために行つている" en "acts as agent or intermediary for similar contracts on behalf of another principal bank"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_同種の契約の締結の代理又は媒介を他の所属銀行のために行つている»
attribute [provision "34_43/1/3", term "所属銀行が二以上ある場合において、顧客が締結しようとする銀行代理行為に係る契約と同種の契約の締結の代理又は媒介を他の所属銀行のために行つているときは、その旨" en "where there are two or more principal banks and it acts as agent or intermediary for another of them in the same type of contract, that fact (made clear)"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_他の所属銀行のために同種の契約の締結の代理又は媒介を行つている旨を明らかにした»
attribute [provision "34_43/1/4", term "顧客の取引の相手方となる所属銀行の商号又は名称" en "the trade name or name of the principal bank that is the customer's counterparty (made clear)"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_取引の相手方となる所属銀行の商号又は名称を明らかにした»
attribute [provision "34_43/2", term "長期信用銀行法第十六条の五第三項に規定する長期信用銀行代理業者である場合にあつては同項に規定する所属長期信用銀行" en "where the bank agent is a long-term credit bank agent under Art. 16-5(3) of the Long-Term Credit Bank Act, the principal long-term credit bank under that paragraph"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_所属長期信用銀行である»
attribute [provision "34_43/2", term "信用金庫法第八十五条の二第三項に規定する信用金庫代理業者である場合にあつては同項に規定する所属信用金庫" en "where it is a shinkin bank agent under Art. 85-2(3) of the Shinkin Bank Act, the principal shinkin bank under that paragraph"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_所属信用金庫である»
attribute [provision "34_43/2", term "労働金庫法第八十九条の三第三項に規定する労働金庫代理業者である場合にあつては同項に規定する所属労働金庫" en "where it is a labour bank agent under Art. 89-3(3) of the Labour Bank Act, the principal labour bank under that paragraph"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_所属労働金庫である»
attribute [provision "34_43/2", term "協同組合による金融事業に関する法律第六条の三第三項に規定する信用協同組合代理業者である場合にあつては同項に規定する所属信用協同組合" en "where it is a credit cooperative agent under Art. 6-3(3) of the Act on Financial Businesses by Cooperatives, the principal credit cooperative under that paragraph"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_所属信用協同組合である»
attribute [provision "34_43/2", term "農業協同組合法第九十二条の二第三項に規定する特定信用事業代理業者である場合にあつては同項に規定する所属組合" en "where it is a specified credit business agent under Art. 92-2(3) of the Agricultural Cooperatives Act, the principal cooperative under that paragraph"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_農業協同組合法の所属組合である»
attribute [provision "34_43/2", term "水産業協同組合法第百六条第三項に規定する特定信用事業代理業者である場合にあつては同項に規定する所属組合" en "where it is a specified credit business agent under Art. 106(3) of the Fisheries Cooperatives Act, the principal cooperative under that paragraph"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_水産業協同組合法の所属組合である»
attribute [provision "34_43/2", term "農林中央金庫法第九十五条の二第三項に規定する農林中央金庫代理業者である場合にあつては農林中央金庫" en "where it is a Norinchukin Bank agent under Art. 95-2(3) of the Norinchukin Bank Act, the Norinchukin Bank"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_農林中央金庫代理業者の農林中央金庫である»
attribute [provision "34_43/2", term "農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律（平成八年法律第百十八号）第四十二条第三項の認可に係る業務の代理を行う農業協同組合である場合にあつては同項の認可を受けた農林中央金庫又は同法第二条第一項第二号に規定する信用農業協同組合連合会" en "where it is an agricultural cooperative acting as agent for business authorized under Art. 42(3) of the Act on Reorganization and Strengthening of Credit Business, the authorized Norinchukin Bank or credit federation of agricultural cooperatives"] «銀行法施行規則».«第三十四条の四十三の事実».«第三十四条の四十三_再編強化法第四十二条第三項の認可を受けた者である»

/-! ## 第二項 所属銀行に含まれるもの -/

-- PLACEHOLDER 327AC0000000187:16_5/3 «第三十四条の四十三_所属長期信用銀行»
/-- 第二項: 長期信用銀行法第十六条の五第三項に規定する所属長期信用銀行（同法は未符号化であり入力とする。）。 -/
@[provision "34_43/2", term "長期信用銀行法第十六条の五第三項に規定する長期信用銀行代理業者である場合にあつては同項に規定する所属長期信用銀行" en "where the bank agent is a long-term credit bank agent under Art. 16-5(3) of the Long-Term Credit Bank Act, the principal long-term credit bank under that paragraph" status "external"]
def «第三十四条の四十三_所属長期信用銀行» (w : «第三十四条の四十三の事実») («代理業者» «者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の四十三_所属長期信用銀行である» «代理業者» «者» = true

instance (w : «第三十四条の四十三の事実») (p q : Ref «民法».«人») :
    Decidable («第三十四条の四十三_所属長期信用銀行» w p q) := by
  unfold «第三十四条の四十三_所属長期信用銀行»; infer_instance

-- PLACEHOLDER 326AC1000000238:85_2/3 «第三十四条の四十三_所属信用金庫»
/-- 第二項: 信用金庫法第八十五条の二第三項に規定する所属信用金庫（同法は未符号化であり入力とする。）。 -/
@[provision "34_43/2", term "信用金庫法第八十五条の二第三項に規定する信用金庫代理業者である場合にあつては同項に規定する所属信用金庫" en "where it is a shinkin bank agent under Art. 85-2(3) of the Shinkin Bank Act, the principal shinkin bank under that paragraph" status "external"]
def «第三十四条の四十三_所属信用金庫» (w : «第三十四条の四十三の事実») («代理業者» «者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の四十三_所属信用金庫である» «代理業者» «者» = true

instance (w : «第三十四条の四十三の事実») (p q : Ref «民法».«人») :
    Decidable («第三十四条の四十三_所属信用金庫» w p q) := by
  unfold «第三十四条の四十三_所属信用金庫»; infer_instance

-- PLACEHOLDER 328AC0100000227:89_3/3 «第三十四条の四十三_所属労働金庫»
/-- 第二項: 労働金庫法第八十九条の三第三項に規定する所属労働金庫（同法は未符号化であり入力とする。）。 -/
@[provision "34_43/2", term "労働金庫法第八十九条の三第三項に規定する労働金庫代理業者である場合にあつては同項に規定する所属労働金庫" en "where it is a labour bank agent under Art. 89-3(3) of the Labour Bank Act, the principal labour bank under that paragraph" status "external"]
def «第三十四条の四十三_所属労働金庫» (w : «第三十四条の四十三の事実») («代理業者» «者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の四十三_所属労働金庫である» «代理業者» «者» = true

instance (w : «第三十四条の四十三の事実») (p q : Ref «民法».«人») :
    Decidable («第三十四条の四十三_所属労働金庫» w p q) := by
  unfold «第三十四条の四十三_所属労働金庫»; infer_instance

-- PLACEHOLDER 324AC0000000183:6_3/3 «第三十四条の四十三_所属信用協同組合»
/-- 第二項: 協同組合による金融事業に関する法律第六条の三第三項に規定する所属信用協同組合（同法は未符号化であり
入力とする。）。 -/
@[provision "34_43/2", term "協同組合による金融事業に関する法律第六条の三第三項に規定する信用協同組合代理業者である場合にあつては同項に規定する所属信用協同組合" en "where it is a credit cooperative agent under Art. 6-3(3) of the Act on Financial Businesses by Cooperatives, the principal credit cooperative under that paragraph" status "external"]
def «第三十四条の四十三_所属信用協同組合» (w : «第三十四条の四十三の事実») («代理業者» «者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の四十三_所属信用協同組合である» «代理業者» «者» = true

instance (w : «第三十四条の四十三の事実») (p q : Ref «民法».«人») :
    Decidable («第三十四条の四十三_所属信用協同組合» w p q) := by
  unfold «第三十四条の四十三_所属信用協同組合»; infer_instance

-- PLACEHOLDER 322AC0000000132:92_2/3 «第三十四条の四十三_農業協同組合法の所属組合»
/-- 第二項: 農業協同組合法第九十二条の二第三項に規定する所属組合（同法は未符号化であり入力とする。）。 -/
@[provision "34_43/2", term "農業協同組合法第九十二条の二第三項に規定する特定信用事業代理業者である場合にあつては同項に規定する所属組合" en "where it is a specified credit business agent under Art. 92-2(3) of the Agricultural Cooperatives Act, the principal cooperative under that paragraph" status "external"]
def «第三十四条の四十三_農業協同組合法の所属組合» (w : «第三十四条の四十三の事実») («代理業者» «者» : Ref «民法».«人») :
    Prop :=
  w.«第三十四条の四十三_農業協同組合法の所属組合である» «代理業者» «者» = true

instance (w : «第三十四条の四十三の事実») (p q : Ref «民法».«人») :
    Decidable («第三十四条の四十三_農業協同組合法の所属組合» w p q) := by
  unfold «第三十四条の四十三_農業協同組合法の所属組合»; infer_instance

-- PLACEHOLDER 323AC0000000242:106/3 «第三十四条の四十三_水産業協同組合法の所属組合»
/-- 第二項: 水産業協同組合法第百六条第三項に規定する所属組合（同法は未符号化であり入力とする。）。 -/
@[provision "34_43/2", term "水産業協同組合法第百六条第三項に規定する特定信用事業代理業者である場合にあつては同項に規定する所属組合" en "where it is a specified credit business agent under Art. 106(3) of the Fisheries Cooperatives Act, the principal cooperative under that paragraph" status "external"]
def «第三十四条の四十三_水産業協同組合法の所属組合» (w : «第三十四条の四十三の事実») («代理業者» «者» : Ref «民法».«人») :
    Prop :=
  w.«第三十四条の四十三_水産業協同組合法の所属組合である» «代理業者» «者» = true

instance (w : «第三十四条の四十三の事実») (p q : Ref «民法».«人») :
    Decidable («第三十四条の四十三_水産業協同組合法の所属組合» w p q) := by
  unfold «第三十四条の四十三_水産業協同組合法の所属組合»; infer_instance

-- PLACEHOLDER 413AC0000000093:95_2/3 «第三十四条の四十三_農林中央金庫代理業者»
/-- 第二項: 農林中央金庫法第九十五条の二第三項に規定する農林中央金庫代理業者である場合の農林中央金庫（同法は
未符号化であり入力とする。）。 -/
@[provision "34_43/2", term "農林中央金庫法第九十五条の二第三項に規定する農林中央金庫代理業者である場合にあつては農林中央金庫" en "where it is a Norinchukin Bank agent under Art. 95-2(3) of the Norinchukin Bank Act, the Norinchukin Bank" status "external"]
def «第三十四条の四十三_農林中央金庫代理業者» (w : «第三十四条の四十三の事実») («代理業者» «者» : Ref «民法».«人») :
    Prop :=
  w.«第三十四条の四十三_農林中央金庫代理業者の農林中央金庫である» «代理業者» «者» = true

instance (w : «第三十四条の四十三の事実») (p q : Ref «民法».«人») :
    Decidable («第三十四条の四十三_農林中央金庫代理業者» w p q) := by
  unfold «第三十四条の四十三_農林中央金庫代理業者»; infer_instance

-- PLACEHOLDER 408AC0000000118:42/3 «第三十四条の四十三_再編強化法第四十二条第三項の認可を受けた者»
/-- 第二項: 農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律第四十二条第三項の
認可に係る業務の代理を行う農業協同組合である場合の、同項の認可を受けた農林中央金庫又は同法第二条第一項第二号に
規定する信用農業協同組合連合会（同法は未符号化であり入力とする。）。 -/
@[provision "34_43/2", term "農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律（平成八年法律第百十八号）第四十二条第三項の認可に係る業務の代理を行う農業協同組合である場合にあつては同項の認可を受けた農林中央金庫又は同法第二条第一項第二号に規定する信用農業協同組合連合会" en "where it is an agricultural cooperative acting as agent for business authorized under Art. 42(3) of the Act on Reorganization and Strengthening of Credit Business, the authorized Norinchukin Bank or credit federation of agricultural cooperatives" status "external"]
def «第三十四条の四十三_再編強化法第四十二条第三項の認可を受けた者» (w : «第三十四条の四十三の事実»)
    («代理業者» «者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の四十三_再編強化法第四十二条第三項の認可を受けた者である» «代理業者» «者» = true

instance (w : «第三十四条の四十三の事実») (p q : Ref «民法».«人») :
    Decidable («第三十四条の四十三_再編強化法第四十二条第三項の認可を受けた者» w p q) := by
  unfold «第三十四条の四十三_再編強化法第四十二条第三項の認可を受けた者»; infer_instance

/-- 第二項: その者が、前項各号（第一号を除く。）の所属銀行に含むもの（銀行代理業者が他の法律による代理業者である
場合のその所属金融機関）である。 -/
@[provision "34_43/2", term "前項各号（第一号を除く。）の所属銀行には、銀行代理業者が長期信用銀行法第十六条の五第三項に規定する長期信用銀行代理業者である場合にあつては同項に規定する所属長期信用銀行、信用金庫法第八十五条の二第三項に規定する信用金庫代理業者である場合にあつては同項に規定する所属信用金庫、労働金庫法第八十九条の三第三項に規定する労働金庫代理業者である場合にあつては同項に規定する所属労働金庫、協同組合による金融事業に関する法律第六条の三第三項に規定する信用協同組合代理業者である場合にあつては同項に規定する所属信用協同組合、農業協同組合法第九十二条の二第三項に規定する特定信用事業代理業者である場合にあつては同項に規定する所属組合、水産業協同組合法第百六条第三項に規定する特定信用事業代理業者である場合にあつては同項に規定する所属組合、農林中央金庫法第九十五条の二第三項に規定する農林中央金庫代理業者である場合にあつては農林中央金庫、農林中央金庫及び特定農水産業協同組合等による信用事業の再編及び強化に関する法律（平成八年法律第百十八号）第四十二条第三項の認可に係る業務の代理を行う農業協同組合である場合にあつては同項の認可を受けた農林中央金庫又は同法第二条第一項第二号に規定する信用農業協同組合連合会を含むものとする" en "the principal banks in the items of the preceding paragraph (other than item 1) include, depending on the kind of agent, the following principal institutions"]
def «第三十四条の四十三_第二項により所属銀行に含む» (w : «第三十四条の四十三の事実») («代理業者» «者» : Ref «民法».«人») :
    Prop :=
  «銀行代理業者» w.«to銀行代理業の事実» «代理業者» ∧
  («第三十四条の四十三_所属長期信用銀行» w «代理業者» «者» ∨
   «第三十四条の四十三_所属信用金庫» w «代理業者» «者» ∨
   «第三十四条の四十三_所属労働金庫» w «代理業者» «者» ∨
   «第三十四条の四十三_所属信用協同組合» w «代理業者» «者» ∨
   «第三十四条の四十三_農業協同組合法の所属組合» w «代理業者» «者» ∨
   «第三十四条の四十三_水産業協同組合法の所属組合» w «代理業者» «者» ∨
   «第三十四条の四十三_農林中央金庫代理業者» w «代理業者» «者» ∨
   «第三十四条の四十三_再編強化法第四十二条第三項の認可を受けた者» w «代理業者» «者»)

instance (w : «第三十四条の四十三の事実») (p q : Ref «民法».«人») :
    Decidable («第三十四条の四十三_第二項により所属銀行に含む» w p q) := by
  unfold «第三十四条の四十三_第二項により所属銀行に含む»; infer_instance

/-! ## 所属銀行が二以上ある場合 -/

/-- 第一項第二号から第四号まで・第二項: 所属銀行（第二項により含むものを含む。この状況の人のうち、同じ者は一度だけ
数える。）が二以上ある場合。 -/
@[provision "34_43/1/2", term "所属銀行が二以上ある" en "there are two or more principal banks"]
def «第三十四条の四十三_所属銀行が二以上ある» (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Prop :=
  (w.«この状況の人».countP fun b =>
    decide («所属銀行» w.«to銀行代理業の事実» (w.«第五十二条の四十四_銀行代理行為を行う者» x) b ∨
      «第三十四条の四十三_第二項により所属銀行に含む» w (w.«第五十二条の四十四_銀行代理行為を行う者» x) b)) ≥ 2

instance (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Decidable («第三十四条の四十三_所属銀行が二以上ある» w x) := by
  unfold «第三十四条の四十三_所属銀行が二以上ある»; infer_instance

/-! ## 各号の事項 -/

/-- 第一号: 銀行代理行為に関して顧客から金銭その他の財産の交付を受けるときは、当該交付を受けることについての
所属銀行（当該銀行代理行為をその者のために行う所属銀行）からの権限の付与がある旨が明示事項となる。 -/
@[provision "34_43/1/1", term "銀行代理行為に関して顧客から金銭その他の財産の交付を受けるときは" en "when money or other property is received from the customer in connection with the bank agency act"]
def «第三十四条の四十三第一号の事項がある» (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Prop :=
  w.«第三十四条の四十三_銀行代理行為に関して顧客から金銭その他の財産の交付を受ける» x = true ∧
  «所属銀行» w.«to銀行代理業の事実» (w.«第五十二条の四十四_銀行代理行為を行う者» x)
    (w.«代理又は媒介の本人» (w.«第五十二条の四十四_行為» x))

instance (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Decidable («第三十四条の四十三第一号の事項がある» w x) := by
  unfold «第三十四条の四十三第一号の事項がある»; infer_instance

/-- 第一号: 第一号の事項があるときは、権限の付与がある旨を明らかにした。 -/
@[provision "34_43/1/1", term "銀行代理行為に関して顧客から金銭その他の財産の交付を受けるときは、当該交付を受けることについての所属銀行からの権限の付与がある旨" en "when property is received, that authority to receive it has been granted by the principal bank (made clear)"]
def «第三十四条の四十三第一号の事項を明らかにした» (w : «第三十四条の四十三の事実»)
    (x : Ref «第五十二条の四十四の銀行代理行為») : Prop :=
  «第三十四条の四十三第一号の事項がある» w x →
    w.«第三十四条の四十三_財産の交付を受けることについての所属銀行からの権限の付与がある旨を明らかにした» x = true

instance (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Decidable («第三十四条の四十三第一号の事項を明らかにした» w x) := by
  unfold «第三十四条の四十三第一号の事項を明らかにした»; infer_instance

/-- 第二号: 所属銀行が二以上ある場合において、顧客が締結しようとする銀行代理行為に係る契約につき顧客が支払う
べき手数料と、当該契約と同種の契約につき他の所属銀行に支払うべき手数料が異なるときは、その旨が明示事項となる。 -/
@[provision "34_43/1/2", term "所属銀行が二以上ある場合において、顧客が締結しようとする銀行代理行為に係る契約につき顧客が支払うべき手数料と、当該契約と同種の契約につき他の所属銀行に支払うべき手数料が異なるときは" en "where there are two or more principal banks and the fees differ"]
def «第三十四条の四十三第二号の事項がある» (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Prop :=
  «第三十四条の四十三_所属銀行が二以上ある» w x ∧
    w.«第三十四条の四十三_顧客が支払うべき手数料と同種の契約につき他の所属銀行に支払うべき手数料が異なる» x = true

instance (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Decidable («第三十四条の四十三第二号の事項がある» w x) := by
  unfold «第三十四条の四十三第二号の事項がある»; infer_instance

/-- 第二号: 第二号の事項があるときは、手数料が異なる旨を明らかにした。 -/
@[provision "34_43/1/2", term "所属銀行が二以上ある場合において、顧客が締結しようとする銀行代理行為に係る契約につき顧客が支払うべき手数料と、当該契約と同種の契約につき他の所属銀行に支払うべき手数料が異なるときは、その旨" en "where there are two or more principal banks and the fees differ, that fact (made clear)"]
def «第三十四条の四十三第二号の事項を明らかにした» (w : «第三十四条の四十三の事実»)
    (x : Ref «第五十二条の四十四の銀行代理行為») : Prop :=
  «第三十四条の四十三第二号の事項がある» w x →
    w.«第三十四条の四十三_所属銀行間で手数料が異なる旨を明らかにした» x = true

instance (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Decidable («第三十四条の四十三第二号の事項を明らかにした» w x) := by
  unfold «第三十四条の四十三第二号の事項を明らかにした»; infer_instance

/-- 第三号: 所属銀行が二以上ある場合において、顧客が締結しようとする銀行代理行為に係る契約と同種の契約の締結の
代理又は媒介を他の所属銀行のために行つているときは、その旨が明示事項となる。 -/
@[provision "34_43/1/3", term "所属銀行が二以上ある場合において、顧客が締結しようとする銀行代理行為に係る契約と同種の契約の締結の代理又は媒介を他の所属銀行のために行つているときは" en "where there are two or more principal banks and it acts as agent or intermediary for another of them in the same type of contract"]
def «第三十四条の四十三第三号の事項がある» (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Prop :=
  «第三十四条の四十三_所属銀行が二以上ある» w x ∧
    w.«第三十四条の四十三_同種の契約の締結の代理又は媒介を他の所属銀行のために行つている» x = true

instance (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Decidable («第三十四条の四十三第三号の事項がある» w x) := by
  unfold «第三十四条の四十三第三号の事項がある»; infer_instance

/-- 第三号: 第三号の事項があるときは、その旨を明らかにした。 -/
@[provision "34_43/1/3", term "所属銀行が二以上ある場合において、顧客が締結しようとする銀行代理行為に係る契約と同種の契約の締結の代理又は媒介を他の所属銀行のために行つているときは、その旨" en "where it acts for another principal bank in the same type of contract, that fact (made clear)"]
def «第三十四条の四十三第三号の事項を明らかにした» (w : «第三十四条の四十三の事実»)
    (x : Ref «第五十二条の四十四の銀行代理行為») : Prop :=
  «第三十四条の四十三第三号の事項がある» w x →
    w.«第三十四条の四十三_他の所属銀行のために同種の契約の締結の代理又は媒介を行つている旨を明らかにした» x = true

instance (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Decidable («第三十四条の四十三第三号の事項を明らかにした» w x) := by
  unfold «第三十四条の四十三第三号の事項を明らかにした»; infer_instance

/-- 第四号: 所属銀行が二以上ある場合は、顧客の取引の相手方となる所属銀行の商号又は名称が明示事項となる。 -/
@[provision "34_43/1/4", term "所属銀行が二以上ある場合は" en "where there are two or more principal banks"]
def «第三十四条の四十三第四号の事項がある» (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Prop :=
  «第三十四条の四十三_所属銀行が二以上ある» w x

instance (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Decidable («第三十四条の四十三第四号の事項がある» w x) := by
  unfold «第三十四条の四十三第四号の事項がある»; infer_instance

/-- 第四号: 第四号の事項があるときは、取引の相手方となる所属銀行の商号又は名称を明らかにした。 -/
@[provision "34_43/1/4", term "所属銀行が二以上ある場合は、顧客の取引の相手方となる所属銀行の商号又は名称" en "where there are two or more principal banks, the trade name or name of the counterparty principal bank (made clear)"]
def «第三十四条の四十三第四号の事項を明らかにした» (w : «第三十四条の四十三の事実»)
    (x : Ref «第五十二条の四十四の銀行代理行為») : Prop :=
  «第三十四条の四十三第四号の事項がある» w x →
    w.«第三十四条の四十三_取引の相手方となる所属銀行の商号又は名称を明らかにした» x = true

instance (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Decidable («第三十四条の四十三第四号の事項を明らかにした» w x) := by
  unfold «第三十四条の四十三第四号の事項を明らかにした»; infer_instance

/-! ## 第一項 明示事項 -/

/-- 第一項: 法第五十二条の四十四第一項第三号に規定する内閣府令で定める事項は、次に掲げる事項とする。各号の事項の
うち要件に該当するもののすべてを顧客に明らかにした。 -/
@[provision "34_43/1", term "法第五十二条の四十四第一項第三号に規定する内閣府令で定める事項は、次に掲げる事項とする" en "the matters specified by Cabinet Office Ordinance under Art. 52-44(1)(iii) of the Act are the following", defines «銀行法».«第五十二条の四十四第一項第三号の事項を明らかにした»]
def «第三十四条の四十三の明示事項をすべて明らかにした» (w : «第三十四条の四十三の事実»)
    (x : Ref «第五十二条の四十四の銀行代理行為») : Prop :=
  «第三十四条の四十三第一号の事項を明らかにした» w x ∧
  «第三十四条の四十三第二号の事項を明らかにした» w x ∧
  «第三十四条の四十三第三号の事項を明らかにした» w x ∧
  «第三十四条の四十三第四号の事項を明らかにした» w x

instance (w : «第三十四条の四十三の事実») (x : Ref «第五十二条の四十四の銀行代理行為») :
    Decidable («第三十四条の四十三の明示事項をすべて明らかにした» w x) := by
  unfold «第三十四条の四十三の明示事項をすべて明らかにした»; infer_instance

end «銀行法施行規則»
