import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art13_3_2
import Law.L357CO0000000040.Art4_2
import Law.L357CO0000000040.Art16_8

/-! # 銀行法施行令 第四条の二の二（親金融機関等及び子金融機関等の範囲）

銀行法第十三条の三の二第二項（親金融機関等）・第三項（子金融機関等）の「政令で定める者」「政令で定める金融業を
行う者」を定める第一項〜第四項を符号化する。銀行法第十三条の三の二の委任の入力（PLACEHOLDER）に答える
（`defines` 属性）。

* 銀行、銀行代理業、銀行代理業者、所属銀行、議決権の保有は銀行法第二条による。親法人等・子法人等・関連法人等、
  会社・組合その他これらに準ずる事業体（法人等）、イ・ロの議決権保有の法人等は前条（第四条の二）の定義
  （`«親法人等»`・`«子法人等»`・`«関連法人等»`・`«イ_過半数保有の法人等とその子法人等及び関連法人等»`・
  `«ロ_百分の二十以上百分の五十以下保有の法人等»`）を用いる。
* 「当該銀行のために銀行代理業を営む者」は、その営業として行う代理又は媒介のうちに当該銀行を本人とする第二条
  第十四項各号の行為がある者とする。
* 第二項第一号〜第八号の法人の種類は第十六条の八の定義と共有の人の事実 `«民法».«人の事実».«金融機関としての種類»`
  （同条の各法の事業の PLACEHOLDER を含む。）を用い、第四項第二号は第十六条の八第一項各号の定義を呼ぶ。
  金融商品取引業者・保険会社・長期信用銀行は銀行法第十六条の二の定義による。
* 特例業務届出者（金融商品取引法第六十三条第五項）、海外投資家等特例業務届出者（同法第六十三条の九第四項）は
  未符号化の他の法律の定義であり、一つの入力を読む PLACEHOLDER とする。第十一号（貸付け等を業として行う者）、
  第十二号（外国の法令に準拠して外国において銀行業等を行う者）は人の事実とする。

関係による符号化（`Horei.Relation`）:
* 当該銀行と相手方の者は人（`Ref «民法».«人»`）であり、規定は状況、`«当該銀行»` と相手方を受け取る。状況
  `«第四条の二の二の事実»` は前条の `«特定関係者の判断の事実»` と第十六条の八の `«第十六条の八第一項の事実»` を拡張
  し、第二項の金融業の事実（第九号〜第十二号）を人の事実として加える。参照符号化の `«主体»`・`«関係者»`（番号に
  よる参照）、`«第四条の二の二の金融業の事実»`（一の者の金融業の記録。法人の種類の列挙と会社の事実の記録を含む。）
  は廃した。
* 第一項第二号・第三号・第四号の「当該銀行の親法人等」「特定個人株主」は、この状況の人
  （`«民法».«人の事実».«この状況の人»`）から探す（前条と同じ。）。
* 第一項第四号の「特定個人株主」は、当該銀行の総株主の議決権の百分の五十を超える議決権を保有する個人であり、
  前条第一項第十号の特定個人銀行主要株主と異なり銀行主要株主であることを要しない。
-/

open Horei «銀行法»

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 事実 -/

/-- 第四条の二の二の判断に必要な事実（前条と第十六条の八の事実に、第二項第九号〜第十二号の人の事実を加える。）。 -/
@[provision "4_2_2/2", situation]
structure «第四条の二の二の事実» extends «特定関係者の判断の事実», «第十六条の八第一項の事実» where
  /-- 第二項第九号: その者が金融商品取引法第六十三条第五項に規定する特例業務届出者であるか。 -/
  «第四条の二の二_特例業務届出者である» : Ref «民法».«人» → Bool
  /-- 第二項第十号: その者が金融商品取引法第六十三条の九第四項に規定する海外投資家等特例業務届出者であるか。 -/
  «第四条の二の二_海外投資家等特例業務届出者である» : Ref «民法».«人» → Bool
  /-- 第二項第十一号: その者が金銭の貸付け又は金銭の貸借の媒介（手形の割引、売渡担保その他これらに類する方法に
  よつてする金銭の交付又は当該方法によつてする金銭の授受の媒介を含む。）を業として行うか。 -/
  «第四条の二の二_金銭の貸付け又は金銭の貸借の媒介を業として行う» : Ref «民法».«人» → Bool
  /-- 第二項第十二号イ: その者が外国の法令に準拠して外国において銀行業を行うか。 -/
  «第四条の二の二_外国の法令に準拠して外国において銀行業を行う» : Ref «民法».«人» → Bool
  /-- 第二項第十二号ロ: その者が外国の法令に準拠して外国において金融商品取引業（金融商品取引法第二条第八項）を
  行うか。 -/
  «第四条の二の二_外国の法令に準拠して外国において金融商品取引業を行う» : Ref «民法».«人» → Bool
  /-- 第二項第十二号ハ: その者が外国の法令に準拠して外国において保険業（保険業法第二条第一項）を行うか。 -/
  «第四条の二の二_外国の法令に準拠して外国において保険業を行う» : Ref «民法».«人» → Bool
attribute [provision "4_2_2/2/9", term "金融商品取引法（昭和二十三年法律第二十五号）第六十三条第五項に規定する特例業務届出者" en "notifier of specially permitted business prescribed in Article 63(5) of the Financial Instruments and Exchange Act"] «銀行法施行令».«第四条の二の二の事実».«第四条の二の二_特例業務届出者である»
attribute [provision "4_2_2/2/10", term "金融商品取引法第六十三条の九第四項に規定する海外投資家等特例業務届出者" en "notifier of specially permitted business for foreign investors, etc. prescribed in Article 63-9(4) of the Financial Instruments and Exchange Act"] «銀行法施行令».«第四条の二の二の事実».«第四条の二の二_海外投資家等特例業務届出者である»
attribute [provision "4_2_2/2/11", term "金銭の貸付け又は金銭の貸借の媒介（手形の割引、売渡担保その他これらに類する方法によつてする金銭の交付又は当該方法によつてする金銭の授受の媒介を含む。）を業として行う" en "engages in the business of lending money or intermediating loans of money (including delivery of money by discounting bills, sale by way of security or similar methods, or intermediating such delivery)"] «銀行法施行令».«第四条の二の二の事実».«第四条の二の二_金銭の貸付け又は金銭の貸借の媒介を業として行う»
attribute [provision "4_2_2/2/12/1", term "銀行業" en "banking business"] «銀行法施行令».«第四条の二の二の事実».«第四条の二の二_外国の法令に準拠して外国において銀行業を行う»
attribute [provision "4_2_2/2/12/2", term "金融商品取引法第二条第八項に規定する金融商品取引業" en "financial instruments business prescribed in Article 2(8) of the Financial Instruments and Exchange Act"] «銀行法施行令».«第四条の二の二の事実».«第四条の二の二_外国の法令に準拠して外国において金融商品取引業を行う»
attribute [provision "4_2_2/2/12/3", term "保険業法第二条第一項に規定する保険業" en "insurance business prescribed in Article 2(1) of the Insurance Business Act"] «銀行法施行令».«第四条の二の二の事実».«第四条の二の二_外国の法令に準拠して外国において保険業を行う»

/-! ## 第一項（親金融機関等となる密接な関係を有する者） -/

/-- 第一項柱書・第三項第三号: 者 q が、当該銀行のために銀行代理業（法第二条第十四項）を営む者である。 -/
@[provision "4_2_2/3/3", term "当該銀行のために銀行代理業を営む者" en "person who conducts bank agency business for the bank"]
def «第四条の二の二_当該銀行のために銀行代理業を営む者» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») :
    Prop :=
  ∃ a ∈ w.«営業として行う代理又は媒介» q,
    w.«代理又は媒介の本人» a = «当該銀行» ∧ «銀行のために行う第十四項各号の行為» w.«to銀行代理業の事実» a

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») :
    Decidable («第四条の二の二_当該銀行のために銀行代理業を営む者» w b q) := by
  unfold «第四条の二の二_当該銀行のために銀行代理業を営む者»; infer_instance

/-- 第三項第一号: 当該銀行の子法人等。 -/
@[provision "4_2_2/3/1", term "当該銀行の子法人等" en "subsidiary corporation, etc. of the bank"]
def «第四条の二の二第三項第一号の者» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «子法人等» w.«to法人等の支配の事実» «当該銀行» q

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») : Decidable («第四条の二の二第三項第一号の者» w b q) := by
  unfold «第四条の二の二第三項第一号の者»; infer_instance

/-- 第三項第二号: 当該銀行の関連法人等。 -/
@[provision "4_2_2/3/2", term "当該銀行の関連法人等" en "affiliated corporation, etc. of the bank"]
def «第四条の二の二第三項第二号の者» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «関連法人等» w.«to法人等の支配の事実» «当該銀行» q

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») : Decidable («第四条の二の二第三項第二号の者» w b q) := by
  unfold «第四条の二の二第三項第二号の者»; infer_instance

/-- 第一項第一号: 当該銀行の親法人等（前条第二項）。 -/
@[provision "4_2_2/1/1", term "当該銀行の親法人等（前条第二項に規定する親法人等をいう。以下この項、第十二条の二、第十二条の三第一項及び第十六条の二の二第一項において同じ。）" en "parent corporation, etc. of the bank (meaning the parent corporation, etc. prescribed in paragraph (2) of the preceding Article; the same applies hereinafter in this paragraph, Article 12-2, Article 12-3(1) and Article 16-2-2(1))"]
def «第四条の二の二第一項第一号の者» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «親法人等» w.«to法人等の支配の事実» q «当該銀行»

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») : Decidable («第四条の二の二第一項第一号の者» w b q) := by
  unfold «第四条の二の二第一項第一号の者»; infer_instance

/-- 第一項第二号: 当該銀行の親法人等の子法人等（当該銀行並びに前号並びに第三項第一号及び第二号に掲げる者を
除く。）。親法人等はこの状況の人から探す。 -/
@[provision "4_2_2/1/2", term "当該銀行の親法人等の子法人等（当該銀行並びに前号並びに第三項第一号及び第二号に掲げる者を除く。）" en "subsidiary corporation, etc. of the parent corporation, etc. of the bank (excluding the bank and the persons listed in the preceding item and paragraph (3), items (i) and (ii))"]
def «第四条の二の二第一項第二号の者» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  q ≠ «当該銀行» ∧
  (∃ m ∈ w.«この状況の人», «第四条の二の二第一項第一号の者» w «当該銀行» m ∧ «子法人等» w.«to法人等の支配の事実» m q) ∧
  ¬ «第四条の二の二第一項第一号の者» w «当該銀行» q ∧
  ¬ «第四条の二の二第三項第一号の者» w «当該銀行» q ∧ ¬ «第四条の二の二第三項第二号の者» w «当該銀行» q

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») : Decidable («第四条の二の二第一項第二号の者» w b q) := by
  unfold «第四条の二の二第一項第二号の者»; infer_instance

/-- 第一項第三号: 当該銀行の親法人等の関連法人等（前条第三項。第三項第二号に掲げる者を除く。）。 -/
@[provision "4_2_2/1/3", term "当該銀行の親法人等の前条第三項に規定する関連法人等（第三項第二号に掲げる者を除く。）" en "affiliated corporation, etc. prescribed in paragraph (3) of the preceding Article of the parent corporation, etc. of the bank (excluding the persons listed in paragraph (3), item (ii))"]
def «第四条の二の二第一項第三号の者» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  (∃ m ∈ w.«この状況の人», «第四条の二の二第一項第一号の者» w «当該銀行» m ∧ «関連法人等» w.«to法人等の支配の事実» m q) ∧
  ¬ «第四条の二の二第三項第二号の者» w «当該銀行» q

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») : Decidable («第四条の二の二第一項第三号の者» w b q) := by
  unfold «第四条の二の二第一項第三号の者»; infer_instance

/-- 第一項第四号: 当該銀行の総株主の議決権の百分の五十を超える議決権を保有する個人（「特定個人株主」）。 -/
@[provision "4_2_2/1/4", term "当該銀行の総株主の議決権の百分の五十を超える議決権を保有する個人（以下この号において「特定個人株主」という" en "an individual holding more than 50% of the voting rights of all shareholders of the bank (hereinafter in this item referred to as the specified individual shareholder)"]
def «第四条の二の二_特定個人株主» (w : «第四条の二の二の事実») («当該銀行» «特定個人株主» : Ref «民法».«人») : Prop :=
  «民法».«個人» (w.«人としての事実» «特定個人株主») ∧
  «過半数の議決権を保有する» w.«to子会社の事実» [«特定個人株主»] «当該銀行»

instance (w : «第四条の二の二の事実») (b s : Ref «民法».«人») : Decidable («第四条の二の二_特定個人株主» w b s) := by
  unfold «第四条の二の二_特定個人株主»; infer_instance

/-- 第一項第四号イ: 特定個人株主が総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該法人等の
子法人等及び関連法人等を含む。）。特定個人株主はこの状況の人から探す。 -/
@[provision "4_2_2/1/4/1", term "当該特定個人株主が総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該法人等の子法人等及び関連法人等（前条第三項に規定する関連法人等をいう。以下この条、第十二条の三及び第十六条の二の二において同じ。）を含む。）" en "corporation, etc. in which the specified individual shareholder holds more than 50% of the voting rights of all shareholders, etc. (including its subsidiary and affiliated corporations, etc.)"]
def «第四条の二の二第一項第四号イの法人等» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ∃ s ∈ w.«この状況の人», «第四条の二の二_特定個人株主» w «当該銀行» s ∧
    «イ_過半数保有の法人等とその子法人等及び関連法人等» w.«to特定関係者の判断の事実» «当該銀行» s q

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») :
    Decidable («第四条の二の二第一項第四号イの法人等» w b q) := by
  unfold «第四条の二の二第一項第四号イの法人等»; infer_instance

/-- 第一項第四号ロ: 特定個人株主が総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する法人等。 -/
@[provision "4_2_2/1/4/2", term "当該特定個人株主が総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する法人等" en "corporation, etc. in which the specified individual shareholder holds not less than 20% and not more than 50% of the voting rights of all shareholders, etc."]
def «第四条の二の二第一項第四号ロの法人等» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ∃ s ∈ w.«この状況の人», «第四条の二の二_特定個人株主» w «当該銀行» s ∧
    «ロ_百分の二十以上百分の五十以下保有の法人等» w.«to特定関係者の判断の事実» «当該銀行» s q

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») :
    Decidable («第四条の二の二第一項第四号ロの法人等» w b q) := by
  unfold «第四条の二の二第一項第四号ロの法人等»; infer_instance

/-- 第一項第四号: 特定個人株主に係るイ又はロに掲げる会社、組合その他これらに準ずる事業体（外国におけるこれらに
相当するものを含み、当該銀行並びに前三号並びに第三項第一号及び第二号に掲げる者を除く。）。 -/
@[provision "4_2_2/1/4", term "当該銀行の総株主の議決権の百分の五十を超える議決権を保有する個人（以下この号において「特定個人株主」という。）に係る次に掲げる会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含み、当該銀行並びに前三号並びに第三項第一号及び第二号に掲げる者を除く。以下この号において「法人等」という。）" en "companies, partnerships and other equivalent entities listed below relating to an individual holding more than 50% of the bank's voting rights (the specified individual shareholder), including foreign equivalents and excluding the bank and the persons in the preceding three items and paragraph (3), items (i) and (ii) (the corporations, etc.)"]
def «第四条の二の二第一項第四号の者» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  q ≠ «当該銀行» ∧
  («第四条の二の二第一項第四号イの法人等» w «当該銀行» q ∨ «第四条の二の二第一項第四号ロの法人等» w «当該銀行» q) ∧
  ¬ «第四条の二の二第一項第一号の者» w «当該銀行» q ∧ ¬ «第四条の二の二第一項第二号の者» w «当該銀行» q ∧
  ¬ «第四条の二の二第一項第三号の者» w «当該銀行» q ∧
  ¬ «第四条の二の二第三項第一号の者» w «当該銀行» q ∧ ¬ «第四条の二の二第三項第二号の者» w «当該銀行» q

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») : Decidable («第四条の二の二第一項第四号の者» w b q) := by
  unfold «第四条の二の二第一項第四号の者»; infer_instance

/-- 第一項: 法第十三条の三の二第二項に規定する政令で定める者は、当該銀行について、各号に掲げる者（当該銀行の
ために銀行代理業を営む者を除く。）とする。 -/
@[provision "4_2_2/1", term "法第十三条の三の二第二項に規定する政令で定める者は、次に掲げる者（当該銀行のために銀行代理業（法第二条第十四項に規定する銀行代理業をいう。第三項第三号、第十二条の三及び第十六条の二の二において同じ。）を営む者を除く。）とする" en "the persons specified by Cabinet Order prescribed in Article 13-3-2(2) of the Act are the following persons (excluding persons conducting bank agency business for the bank)", defines «銀行法».«第十三条の三の二第二項の政令で定める者»]
def «第四条の二の二第一項_政令で定める者» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ¬ «第四条の二の二_当該銀行のために銀行代理業を営む者» w «当該銀行» q ∧
  («第四条の二の二第一項第一号の者» w «当該銀行» q ∨ «第四条の二の二第一項第二号の者» w «当該銀行» q ∨
    «第四条の二の二第一項第三号の者» w «当該銀行» q ∨ «第四条の二の二第一項第四号の者» w «当該銀行» q)

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») :
    Decidable («第四条の二の二第一項_政令で定める者» w b q) := by
  unfold «第四条の二の二第一項_政令で定める者»; infer_instance

/-! ## 第三項（子金融機関等となる密接な関係を有する者） -/

/-- 第三項第三号: 当該銀行のために銀行代理業を営む者（前二号に掲げる者を除く。）。 -/
@[provision "4_2_2/3/3", term "当該銀行のために銀行代理業を営む者（前二号に掲げる者を除く。）" en "person who conducts bank agency business for the bank (excluding the persons listed in the preceding two items)"]
def «第四条の二の二第三項第三号の者» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  «第四条の二の二_当該銀行のために銀行代理業を営む者» w «当該銀行» q ∧
  ¬ «第四条の二の二第三項第一号の者» w «当該銀行» q ∧ ¬ «第四条の二の二第三項第二号の者» w «当該銀行» q

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») : Decidable («第四条の二の二第三項第三号の者» w b q) := by
  unfold «第四条の二の二第三項第三号の者»; infer_instance

/-- 第三項: 法第十三条の三の二第三項に規定する政令で定める者は、当該銀行について、各号に掲げる者（当該銀行を
所属銀行とする銀行代理業者を除く。）とする。 -/
@[provision "4_2_2/3", term "法第十三条の三の二第三項に規定する政令で定める者は、次に掲げる者（当該銀行を所属銀行とする銀行代理業者を除く。）とする" en "the persons specified by Cabinet Order prescribed in Article 13-3-2(3) of the Act are the following persons (excluding bank agents whose principal bank is the bank)", defines «銀行法».«第十三条の三の二第三項の政令で定める者»]
def «第四条の二の二第三項_政令で定める者» (w : «第四条の二の二の事実») («当該銀行» q : Ref «民法».«人») : Prop :=
  ¬ «当該銀行を所属銀行とする銀行代理業者» w.«to特定関係者の判断の事実» «当該銀行» q ∧
  («第四条の二の二第三項第一号の者» w «当該銀行» q ∨ «第四条の二の二第三項第二号の者» w «当該銀行» q ∨
    «第四条の二の二第三項第三号の者» w «当該銀行» q)

instance (w : «第四条の二の二の事実») (b q : Ref «民法».«人») :
    Decidable («第四条の二の二第三項_政令で定める者» w b q) := by
  unfold «第四条の二の二第三項_政令で定める者»; infer_instance

/-! ## 第二項・第四項（政令で定める金融業を行う者） -/

/-- 第二項第一号: 長期信用銀行（長期信用銀行法第二条）。 -/
@[provision "4_2_2/2/1", term "長期信用銀行（長期信用銀行法（昭和二十七年法律第百八十七号）第二条に規定する長期信用銀行をいう。第十二条の三第二項第一号及び第十六条の八第一項第一号において同じ。）" en "long-term credit bank (meaning a long-term credit bank prescribed in Article 2 of the Long-Term Credit Bank Act; the same applies in Article 12-3(2)(i) and Article 16-8(1)(i))"]
def «第四条の二の二第二項第一号» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  «第十六条の八第一項第一号_長期信用銀行» w.«to第十六条の八第一項の事実» «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二第二項第一号» w p) := by
  unfold «第四条の二の二第二項第一号»; infer_instance

/-- 第二項第二号: 信用金庫連合会。 -/
@[provision "4_2_2/2/2", term "信用金庫連合会" en "federation of shinkin banks"]
def «第四条の二の二第二項第二号» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  w.«金融機関としての種類» «者» = .«信用金庫連合会»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二第二項第二号» w p) := by
  unfold «第四条の二の二第二項第二号»; infer_instance

/-- 第二項第三号: 中小企業等協同組合法第九条の九第一項第一号の事業を行う協同組合連合会。 -/
@[provision "4_2_2/2/3", term "中小企業等協同組合法（昭和二十四年法律第百八十一号）第九条の九第一項第一号の事業を行う協同組合連合会" en "federation of cooperatives conducting the business in Article 9-9(1)(i) of the Small and Medium-Sized Enterprise Cooperatives Act"]
def «第四条の二の二第二項第三号» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  «中小企業等協同組合法第九条の九第一項第一号の事業を行う» w.«to第十六条の八第一項の事実» «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二第二項第三号» w p) := by
  unfold «第四条の二の二第二項第三号»; infer_instance

/-- 第二項第四号: 労働金庫連合会。 -/
@[provision "4_2_2/2/4", term "労働金庫連合会" en "federation of labor banks"]
def «第四条の二の二第二項第四号» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  w.«金融機関としての種類» «者» = .«労働金庫連合会»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二第二項第四号» w p) := by
  unfold «第四条の二の二第二項第四号»; infer_instance

/-- 第二項第五号: 農業協同組合法第十条第一項第三号の事業を行う農業協同組合連合会。 -/
@[provision "4_2_2/2/5", term "農業協同組合法（昭和二十二年法律第百三十二号）第十条第一項第三号の事業を行う農業協同組合連合会" en "federation of agricultural cooperatives conducting the business in Article 10(1)(iii) of the Agricultural Cooperatives Act"]
def «第四条の二の二第二項第五号» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  w.«金融機関としての種類» «者» = .«農業協同組合連合会» ∧
  «農業協同組合法第十条第一項第三号の事業を行う» w.«to第十六条の八第一項の事実» «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二第二項第五号» w p) := by
  unfold «第四条の二の二第二項第五号»; infer_instance

/-- 第二項第六号: 水産業協同組合法第八十七条第一項第四号の事業を行う漁業協同組合連合会。 -/
@[provision "4_2_2/2/6", term "水産業協同組合法（昭和二十三年法律第二百四十二号）第八十七条第一項第四号の事業を行う漁業協同組合連合会" en "federation of fishery cooperatives conducting the business in Article 87(1)(iv) of the Fishery Cooperatives Act"]
def «第四条の二の二第二項第六号» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  w.«金融機関としての種類» «者» = .«漁業協同組合連合会» ∧
  «水産業協同組合法第八十七条第一項第四号の事業を行う» w.«to第十六条の八第一項の事実» «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二第二項第六号» w p) := by
  unfold «第四条の二の二第二項第六号»; infer_instance

/-- 第二項第七号: 水産業協同組合法第九十七条第一項第二号の事業を行う水産加工業協同組合連合会。 -/
@[provision "4_2_2/2/7", term "水産業協同組合法第九十七条第一項第二号の事業を行う水産加工業協同組合連合会" en "federation of fishery processing cooperatives conducting the business in Article 97(1)(ii) of the Fishery Cooperatives Act"]
def «第四条の二の二第二項第七号» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  w.«金融機関としての種類» «者» = .«水産加工業協同組合連合会» ∧
  «水産業協同組合法第九十七条第一項第二号の事業を行う» w.«to第十六条の八第一項の事実» «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二第二項第七号» w p) := by
  unfold «第四条の二の二第二項第七号»; infer_instance

/-- 第二項第八号: 農林中央金庫。 -/
@[provision "4_2_2/2/8", term "農林中央金庫" en "the Norinchukin Bank"]
def «第四条の二の二第二項第八号» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  «第十六条の八第一項第七号_農林中央金庫» w.«to第十六条の八第一項の事実» «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二第二項第八号» w p) := by
  unfold «第四条の二の二第二項第八号»; infer_instance

-- PLACEHOLDER 323AC0000000025:63/5 «第四条の二の二_特例業務届出者»
/-- 第二項第九号: 特例業務届出者（金融商品取引法第六十三条第五項）。同法が符号化されるまでは入力とする。 -/
@[provision "4_2_2/2/9", term "特例業務届出者（金融商品取引法（昭和二十三年法律第二十五号）第六十三条第五項に規定する特例業務届出者をいう。第十二条の三第二項第二号において同じ。）" en "notifier of specially permitted business (meaning one prescribed in Article 63(5) of the Financial Instruments and Exchange Act; the same applies in Article 12-3(2)(ii))"
    status "external"]
def «第四条の二の二_特例業務届出者» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  w.«第四条の二の二_特例業務届出者である» «者» = true

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二_特例業務届出者» w p) := by
  unfold «第四条の二の二_特例業務届出者»; infer_instance

-- PLACEHOLDER 323AC0000000025:63_9/4 «第四条の二の二_海外投資家等特例業務届出者»
/-- 第二項第十号: 海外投資家等特例業務届出者（金融商品取引法第六十三条の九第四項）。 -/
@[provision "4_2_2/2/10", term "海外投資家等特例業務届出者（金融商品取引法第六十三条の九第四項に規定する海外投資家等特例業務届出者をいう。第十二条の三第二項第三号において同じ。）"
    en "notifier of specially permitted business for foreign investors, etc. (meaning one prescribed in Article 63-9(4) of the Financial Instruments and Exchange Act; the same applies in Article 12-3(2)(iii))" status "external"]
def «第四条の二の二_海外投資家等特例業務届出者» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  w.«第四条の二の二_海外投資家等特例業務届出者である» «者» = true

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») :
    Decidable («第四条の二の二_海外投資家等特例業務届出者» w p) := by
  unfold «第四条の二の二_海外投資家等特例業務届出者»; infer_instance

/-- 第二項第一号から第十号までのいずれかに掲げる者。 -/
@[provision "4_2_2/2/11", term "前各号に掲げる者" en "persons listed in the preceding items"]
def «第四条の二の二第二項第一号から第十号まで» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  «第四条の二の二第二項第一号» w «者» ∨ «第四条の二の二第二項第二号» w «者» ∨ «第四条の二の二第二項第三号» w «者» ∨
  «第四条の二の二第二項第四号» w «者» ∨ «第四条の二の二第二項第五号» w «者» ∨ «第四条の二の二第二項第六号» w «者» ∨
  «第四条の二の二第二項第七号» w «者» ∨ «第四条の二の二第二項第八号» w «者» ∨
  «第四条の二の二_特例業務届出者» w «者» ∨ «第四条の二の二_海外投資家等特例業務届出者» w «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») :
    Decidable («第四条の二の二第二項第一号から第十号まで» w p) := by
  unfold «第四条の二の二第二項第一号から第十号まで»; infer_instance

/-- 第十一号・第十二号括弧書: 銀行、金融商品取引業者（金融商品取引法第二条第九項）又は保険会社（保険業法第二条
第二項）である。 -/
@[provision "4_2_2/2/11", term "銀行、金融商品取引業者（金融商品取引法第二条第九項に規定する金融商品取引業者をいう。次号及び第十二条の三第二項において同じ。）、保険会社（保険業法（平成七年法律第百五号）第二条第二項に規定する保険会社をいう。同号及び第十二条の三第二項において同じ。）" en "banks, financial instruments business operators (as defined in Article 2(9) of the Financial Instruments and Exchange Act) and insurance companies (as defined in Article 2(2) of the Insurance Business Act)"]
def «第四条の二の二_銀行金融商品取引業者又は保険会社» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  «銀行» w.«to銀行の事実» «者» ∨ «金融商品取引業者» w.«to第十六条の二の事実» «者» ∨
  «保険会社» w.«to第十六条の二の事実» «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») :
    Decidable («第四条の二の二_銀行金融商品取引業者又は保険会社» w p) := by
  unfold «第四条の二の二_銀行金融商品取引業者又は保険会社»; infer_instance

/-- 第二項第十一号: 金銭の貸付け又は金銭の貸借の媒介を業として行う者（銀行、金融商品取引業者、保険会社及び前各号
に掲げる者を除く。）。 -/
@[provision "4_2_2/2/11", term "金銭の貸付け又は金銭の貸借の媒介（手形の割引、売渡担保その他これらに類する方法によつてする金銭の交付又は当該方法によつてする金銭の授受の媒介を含む。）を業として行う者（銀行、金融商品取引業者（金融商品取引法第二条第九項に規定する金融商品取引業者をいう。次号及び第十二条の三第二項において同じ。）、保険会社（保険業法（平成七年法律第百五号）第二条第二項に規定する保険会社をいう。同号及び第十二条の三第二項において同じ。）及び前各号に掲げる者を除く。）" en "person engaged in the business of lending money or intermediating loans of money (including discounting bills and similar methods), excluding banks, financial instruments business operators, insurance companies and the persons listed in the preceding items"]
def «第四条の二の二第二項第十一号» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  w.«第四条の二の二_金銭の貸付け又は金銭の貸借の媒介を業として行う» «者» = true ∧
  ¬ «第四条の二の二_銀行金融商品取引業者又は保険会社» w «者» ∧
  ¬ «第四条の二の二第二項第一号から第十号まで» w «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二第二項第十一号» w p) := by
  unfold «第四条の二の二第二項第十一号»; infer_instance

/-- 第二項第十二号: 外国の法令に準拠して外国において銀行業（イ）、金融商品取引業（ロ）又は保険業（ハ）を行う者
（銀行、金融商品取引業者、保険会社及び前各号に掲げる者を除く。）。 -/
@[provision "4_2_2/2/12", term "外国の法令に準拠して外国において次に掲げる事業を行う者（銀行、金融商品取引業者、保険会社及び前各号に掲げる者を除く。）" en "person engaged in the following business in a foreign country under foreign laws and regulations (excluding banks, financial instruments business operators, insurance companies and the persons listed in the preceding items)"]
def «第四条の二の二第二項第十二号» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  (w.«第四条の二の二_外国の法令に準拠して外国において銀行業を行う» «者» = true ∨
    w.«第四条の二の二_外国の法令に準拠して外国において金融商品取引業を行う» «者» = true ∨
    w.«第四条の二の二_外国の法令に準拠して外国において保険業を行う» «者» = true) ∧
  ¬ «第四条の二の二_銀行金融商品取引業者又は保険会社» w «者» ∧
  ¬ «第四条の二の二第二項第一号から第十号まで» w «者» ∧ ¬ «第四条の二の二第二項第十一号» w «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二第二項第十二号» w p) := by
  unfold «第四条の二の二第二項第十二号»; infer_instance

/-- 第二項第九号から第十二号までに掲げる者。 -/
@[provision "4_2_2/4/1", term "第二項第九号から第十二号までに掲げる者" en "persons listed in paragraph (2), items (ix) through (xii)"]
def «第四条の二の二第二項第九号から第十二号まで» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  «第四条の二の二_特例業務届出者» w «者» ∨ «第四条の二の二_海外投資家等特例業務届出者» w «者» ∨
  «第四条の二の二第二項第十一号» w «者» ∨ «第四条の二の二第二項第十二号» w «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») :
    Decidable («第四条の二の二第二項第九号から第十二号まで» w p) := by
  unfold «第四条の二の二第二項第九号から第十二号まで»; infer_instance

/-- 第二項: 法第十三条の三の二第二項に規定する政令で定める金融業を行う者は、各号に掲げる者とする。 -/
@[provision "4_2_2/2", term "法第十三条の三の二第二項に規定する政令で定める金融業を行う者は、次に掲げる者とする" en "the persons engaged in financial business specified by Cabinet Order prescribed in Article 13-3-2(2) of the Act are the following persons", defines «銀行法».«第十三条の三の二第二項の政令で定める金融業を行う者»]
def «第四条の二の二第二項_政令で定める金融業を行う者» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  «第四条の二の二第二項第一号から第十号まで» w «者» ∨ «第四条の二の二第二項第十一号» w «者» ∨
  «第四条の二の二第二項第十二号» w «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») :
    Decidable («第四条の二の二第二項_政令で定める金融業を行う者» w p) := by
  unfold «第四条の二の二第二項_政令で定める金融業を行う者»; infer_instance

/-- 第四項第二号: 第十六条の八第一項各号に掲げる者。 -/
@[provision "4_2_2/4/2", term "第十六条の八第一項各号に掲げる者" en "persons listed in the items of Article 16-8(1)"]
def «第四条の二の二第四項第二号» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  «第十六条の八第一項_政令で定める金融業を行う者» w.«to第十六条の八第一項の事実» «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») : Decidable («第四条の二の二第四項第二号» w p) := by
  unfold «第四条の二の二第四項第二号»; infer_instance

/-- 第四項: 法第十三条の三の二第三項に規定する政令で定める金融業を行う者は、第二項第九号から第十二号までに掲げる
者（第一号）及び第十六条の八第一項各号に掲げる者（第二号）とする。 -/
@[provision "4_2_2/4", term "法第十三条の三の二第三項に規定する政令で定める金融業を行う者は、次に掲げる者とする" en "the persons engaged in financial business specified by Cabinet Order prescribed in Article 13-3-2(3) of the Act are the following persons", defines «銀行法».«第十三条の三の二第三項の政令で定める金融業を行う者»]
def «第四条の二の二第四項_政令で定める金融業を行う者» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  «第四条の二の二第二項第九号から第十二号まで» w «者» ∨ «第四条の二の二第四項第二号» w «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») :
    Decidable («第四条の二の二第四項_政令で定める金融業を行う者» w p) := by
  unfold «第四条の二の二第四項_政令で定める金融業を行う者»; infer_instance

end «銀行法施行令»
