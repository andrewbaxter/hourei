import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art13_3_2
import Law.L356AC0000000059.Art47
import Law.L357CO0000000040.Art4_2
import Law.L357CO0000000040.Art4_2_2
import Law.L357CO0000000040.Art9
import Law.L357CO0000000040.Art12_2
import Law.L357CO0000000040.Art16_8

/-! # 銀行法施行令 第十二条の三（親金融機関等及び子金融機関等の範囲・外国銀行支店）

第九条第一項の規定により読み替えられた法第十三条の三の二第二項（親金融機関等）・第三項（子金融機関等）の
「政令で定める者」「政令で定める金融業を行う者」を、外国銀行支店について定める第一項〜第四項を符号化する。
第九条の委任の入力（PLACEHOLDER）に答える（`defines` 属性）。

* 外国銀行支店に対する法の適用であるかは第九条の `«第九条_外国銀行支店に対する法の適用»`、一の銀行とみなされる
  外国銀行支店は第九条の `«第九条_外国銀行支店»`（法第四十七条第二項）による。
* 親法人等・子法人等・関連法人等、第一項第四号イ・ロの法人等は第四条の二の定義（`«親法人等»`・`«子法人等»`・
  `«関連法人等»`・`«イ_過半数保有の法人等とその子法人等及び関連法人等»`・
  `«ロ_百分の二十以上百分の五十以下保有の法人等»`）を用いる。
* 「当該外国銀行支店のために銀行代理業を営む者」は第四条の二の二の `«第四条の二の二_当該銀行のために銀行代理業を営む者»`、
  一の銀行とみなされる外国銀行支店について呼ぶ。「当該外国銀行支店を所属銀行とする銀行代理業者」は第十二条の二の
  `«第十二条の二_当該外国銀行支店を所属銀行とする銀行代理業者»` を呼ぶ（第十二条の二の事実は本条の事実から組み立てる。）。
* 第二項・第四項の金融業は第四条の二の二の事実（第十一号・第十二号の人の事実）と定義（長期信用銀行、特例業務届出者・
  海外投資家等特例業務届出者の PLACEHOLDER、銀行・金融商品取引業者・保険会社）を用い、第四項第二号は第十六条の八
  第一項各号の定義を呼ぶ。

関係による符号化（`Horei.Relation`）:
* 外国銀行と相手方の者は人（`Ref «民法».«人»`）であり、一の銀行とみなされる外国銀行支店は外国銀行とは別の人
  （`«第九条_外国銀行支店» w «外国銀行»`）である。「当該外国銀行支店に係る外国銀行」は外国銀行そのものについて問い、
  「当該外国銀行支店」は外国銀行支店の人について問う。状況 `«第十二条の三の事実»` は第四条の二の二の事実と法第四十七条の
  事実を拡張する（新たな事実はない。）。参照符号化の `«主体»`・`«関係者»`（番号による参照）、
  `«第四条の二の二の金融業の事実»` は廃した。
* 第一項第二号・第三号の「親法人等」、第四号の「特定個人株主等」はこの状況の人（`«民法».«人の事実».«この状況の人»`）
  から探す（第四条の二の二と同じ。）。
* 第一項・第三項の定義は外国銀行と相手方をとり、外国銀行支店に対する法の適用の場合に限る。第二項・第四項の定義は
  第九条の委任の入力と同じく相手方の者だけをとる（どの外国銀行についても同じ者である。）。参照符号化は第二項・第四項
  を外国銀行支店に対する法の適用の場合に限っていたが、第九条の読み替えた法第十三条の三の二の定義がその場合に限るので、
  ここでは限らない。
* 第二項第四号・第五号の「前三号」「前各号」は本項の号であり、第四条の二の二第二項の号ではない。
-/

-- lint: allow party 12_3/2/5 「前各号に掲げる者」は本条第二項第一号から第四号までの者であり、«第十二条の三第二項第五号» がそれらの号の定義で除外している（第四条の二の二第二項の各号ではない。）。

open Horei «銀行法»

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 事実 -/

/-- 第十二条の三の判断に必要な事実（第四条の二の二の事実と法第四十七条の外国銀行の事実）。 -/
@[provision "12_3", situation]
structure «第十二条の三の事実» extends «第四条の二の二の事実», «第四十七条の外国銀行の事実»

/-! ## 共通 -/

/-- 第一項〜第四項柱書: 第九条第一項の規定により読み替えられた法第十三条の三の二の適用の場合（外国銀行
支店に対する法の適用）である。 -/
@[provision "12_3/1", term "第九条第一項の規定により読み替えられた"
    en "as applied with the reading of Article 9(1) (to a foreign bank branch)"]
def «第十二条の三_外国銀行支店について判断する» (w : «第十二条の三の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行»

instance (w : «第十二条の三の事実») (f : Ref «民法».«人») :
    Decidable («第十二条の三_外国銀行支店について判断する» w f) := by
  unfold «第十二条の三_外国銀行支店について判断する»; infer_instance

/-- 第一項柱書: 者 q が当該外国銀行支店（一の銀行とみなされる外国銀行支店）のために銀行代理業を営む者である。 -/
@[provision "12_3/1", term "当該外国銀行支店のために銀行代理業を営む者"
    en "person conducting bank agency service for the foreign bank branch"]
def «第十二条の三_当該外国銀行支店のために銀行代理業を営む者» (w : «第十二条の三の事実»)
    («外国銀行» q : Ref «民法».«人») : Prop :=
  «第四条の二の二_当該銀行のために銀行代理業を営む者» w.«to第四条の二の二の事実»
    («第九条_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行») q

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三_当該外国銀行支店のために銀行代理業を営む者» w f q) := by
  unfold «第十二条の三_当該外国銀行支店のために銀行代理業を営む者»; infer_instance

/-! ## 第三項第一号・第二号（第一項の除外に用いる） -/

/-- 第三項第一号: 当該外国銀行支店に係る外国銀行の子法人等。 -/
@[provision "12_3/3/1", term "当該外国銀行支店に係る外国銀行の子法人等"
    en "subsidiary corporation, etc. of the foreign bank of the branch"]
def «第十二条の三第三項第一号の者» (w : «第十二条の三の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  «子法人等» w.«to法人等の支配の事実» «外国銀行» q

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三第三項第一号の者» w f q) := by
  unfold «第十二条の三第三項第一号の者»; infer_instance

/-- 第三項第二号: 当該外国銀行支店に係る外国銀行の関連法人等。 -/
@[provision "12_3/3/2", term "当該外国銀行支店に係る外国銀行の関連法人等"
    en "affiliated corporation, etc. of the foreign bank of the branch"]
def «第十二条の三第三項第二号の者» (w : «第十二条の三の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  «関連法人等» w.«to法人等の支配の事実» «外国銀行» q

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三第三項第二号の者» w f q) := by
  unfold «第十二条の三第三項第二号の者»; infer_instance

/-! ## 第一項（親金融機関等となる密接な関係を有する者） -/

/-- 第一項第一号: 当該外国銀行支店に係る外国銀行の親法人等。 -/
@[provision "12_3/1/1", term "当該外国銀行支店に係る外国銀行の親法人等"
    en "parent corporation, etc. of the foreign bank of the branch"]
def «第十二条の三第一項第一号の者» (w : «第十二条の三の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  «親法人等» w.«to法人等の支配の事実» q «外国銀行»

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三第一項第一号の者» w f q) := by
  unfold «第十二条の三第一項第一号の者»; infer_instance

/-- 第一項第二号: 当該外国銀行支店に係る外国銀行の親法人等の子法人等（当該外国銀行並びに前号並びに第三項第一号
及び第二号に掲げる者を除く。）。親法人等はこの状況の人から探す。 -/
@[provision "12_3/1/2", term "当該外国銀行支店に係る外国銀行の親法人等の子法人等（当該外国銀行支店に係る外国銀行並びに前号並びに第三項第一号及び第二号に掲げる者を除く。）"
    en "subsidiary corporation, etc. of a parent corporation, etc. of the foreign bank of the branch (excluding the foreign bank and persons in the preceding item and paragraph (3)(i) and (ii))"]
def «第十二条の三第一項第二号の者» (w : «第十二条の三の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  q ≠ «外国銀行» ∧
  (∃ m ∈ w.«この状況の人», «第十二条の三第一項第一号の者» w «外国銀行» m ∧ «子法人等» w.«to法人等の支配の事実» m q) ∧
  ¬ «第十二条の三第一項第一号の者» w «外国銀行» q ∧
  ¬ «第十二条の三第三項第一号の者» w «外国銀行» q ∧ ¬ «第十二条の三第三項第二号の者» w «外国銀行» q

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三第一項第二号の者» w f q) := by
  unfold «第十二条の三第一項第二号の者»; infer_instance

/-- 第一項第三号: 当該外国銀行支店に係る外国銀行の親法人等の関連法人等（第三項第二号に掲げる者を除く。）。 -/
@[provision "12_3/1/3", term "当該外国銀行支店に係る外国銀行の親法人等の関連法人等（第三項第二号に掲げる者を除く。）"
    en "affiliated corporation, etc. of a parent corporation, etc. of the foreign bank of the branch (excluding persons in paragraph (3)(ii))"]
def «第十二条の三第一項第三号の者» (w : «第十二条の三の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  (∃ m ∈ w.«この状況の人», «第十二条の三第一項第一号の者» w «外国銀行» m ∧ «関連法人等» w.«to法人等の支配の事実» m q) ∧
  ¬ «第十二条の三第三項第二号の者» w «外国銀行» q

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三第一項第三号の者» w f q) := by
  unfold «第十二条の三第一項第三号の者»; infer_instance

/-- 第一項第四号: 当該外国銀行支店に係る外国銀行の総株主等の議決権の百分の五十を超える議決権を保有する個人
（「特定個人株主等」。第十六条の二の二第一項第四号でも用いる。）。 -/
@[provision "12_3/1/4", term "当該外国銀行支店に係る外国銀行の総株主等の議決権の百分の五十を超える議決権を保有する個人（以下この号及び第十六条の二の二第一項第四号において「特定個人株主等」という"
    en "individual holding more than 50% of all shareholders' voting rights of the foreign bank of the branch (hereinafter \"specified individual shareholder\")"]
def «第十二条の三_特定個人株主等» (w : «第十二条の三の事実») («外国銀行» «特定個人株主等» : Ref «民法».«人») : Prop :=
  «第四条の二の二_特定個人株主» w.«to第四条の二の二の事実» «外国銀行» «特定個人株主等»

instance (w : «第十二条の三の事実») (f s : Ref «民法».«人») :
    Decidable («第十二条の三_特定個人株主等» w f s) := by
  unfold «第十二条の三_特定個人株主等»; infer_instance

/-- 第一項第四号イ: 当該特定個人株主等が総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該法人等の
子法人等及び関連法人等を含む。）。特定個人株主等はこの状況の人から探す。 -/
@[provision "12_3/1/4/1", term "当該特定個人株主等が総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該法人等の子法人等及び関連法人等を含む。）"
    en "corporation, etc. in which the specified individual shareholder holds more than 50% of all shareholders' voting rights (including its subsidiary and affiliated corporations, etc.)"]
def «第十二条の三第一項第四号イの法人等» (w : «第十二条の三の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  ∃ s ∈ w.«この状況の人», «第十二条の三_特定個人株主等» w «外国銀行» s ∧
    «イ_過半数保有の法人等とその子法人等及び関連法人等» w.«to特定関係者の判断の事実» «外国銀行» s q

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三第一項第四号イの法人等» w f q) := by
  unfold «第十二条の三第一項第四号イの法人等»; infer_instance

/-- 第一項第四号ロ: 当該特定個人株主等が総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する法人等。 -/
@[provision "12_3/1/4/2", term "当該特定個人株主等が総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する法人等"
    en "corporation, etc. in which the specified individual shareholder holds 20% to 50% of all shareholders' voting rights"]
def «第十二条の三第一項第四号ロの法人等» (w : «第十二条の三の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  ∃ s ∈ w.«この状況の人», «第十二条の三_特定個人株主等» w «外国銀行» s ∧
    «ロ_百分の二十以上百分の五十以下保有の法人等» w.«to特定関係者の判断の事実» «外国銀行» s q

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三第一項第四号ロの法人等» w f q) := by
  unfold «第十二条の三第一項第四号ロの法人等»; infer_instance

/-- 第一項第四号: 特定個人株主等に係るイ又はロに掲げる会社、組合その他これらに準ずる事業体（外国におけるこれらに
相当するものを含み、当該外国銀行支店に係る外国銀行並びに前三号並びに第三項第一号及び第二号に掲げる者を除く。）。 -/
@[provision "12_3/1/4", term "当該外国銀行支店に係る外国銀行の総株主等の議決権の百分の五十を超える議決権を保有する個人（以下この号及び第十六条の二の二第一項第四号において「特定個人株主等」という。）に係る次に掲げる会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含み、当該外国銀行支店に係る外国銀行並びに前三号並びに第三項第一号及び第二号に掲げる者を除く。以下この号において「法人等」という。）"
    en "companies, partnerships and similar entities listed below related to the individual holding more than 50% of the voting rights of the foreign bank of the branch (the \"specified individual shareholder\"), excluding the foreign bank and persons in the preceding three items and paragraph (3)(i) and (ii) (\"corporations, etc.\")"]
def «第十二条の三第一項第四号の者» (w : «第十二条の三の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  q ≠ «外国銀行» ∧
  («第十二条の三第一項第四号イの法人等» w «外国銀行» q ∨ «第十二条の三第一項第四号ロの法人等» w «外国銀行» q) ∧
  ¬ «第十二条の三第一項第一号の者» w «外国銀行» q ∧ ¬ «第十二条の三第一項第二号の者» w «外国銀行» q ∧
  ¬ «第十二条の三第一項第三号の者» w «外国銀行» q ∧
  ¬ «第十二条の三第三項第一号の者» w «外国銀行» q ∧ ¬ «第十二条の三第三項第二号の者» w «外国銀行» q

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三第一項第四号の者» w f q) := by
  unfold «第十二条の三第一項第四号の者»; infer_instance

/-- 第一項: 第九条第一項の規定により読み替えられた法第十三条の三の二第二項に規定する政令で定める者は、各号に掲げる者
（当該外国銀行支店のために銀行代理業を営む者を除く。）とする。 -/
@[provision "12_3/1", term "第九条第一項の規定により読み替えられた法第十三条の三の二第二項に規定する政令で定める者は、次に掲げる者（当該外国銀行支店のために銀行代理業を営む者を除く。）とする。" en "the persons specified by Cabinet Order under Article 13-3-2(2) of the Act as read under Article 9(1) are those listed below (excluding persons conducting bank agency service for the foreign bank branch)", defines «銀行法施行令».«第九条_親金融機関等の政令で定める者»]
def «第十二条の三第一項_政令で定める者» (w : «第十二条の三の事実») («外国銀行» «者» : Ref «民法».«人») : Prop :=
  «第十二条の三_外国銀行支店について判断する» w «外国銀行» ∧
  ¬ «第十二条の三_当該外国銀行支店のために銀行代理業を営む者» w «外国銀行» «者» ∧
  («第十二条の三第一項第一号の者» w «外国銀行» «者» ∨ «第十二条の三第一項第二号の者» w «外国銀行» «者» ∨
    «第十二条の三第一項第三号の者» w «外国銀行» «者» ∨ «第十二条の三第一項第四号の者» w «外国銀行» «者»)

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三第一項_政令で定める者» w f q) := by
  unfold «第十二条の三第一項_政令で定める者»; infer_instance

/-! ## 第三項（子金融機関等となる密接な関係を有する者） -/

/-- 第三項第三号: 当該外国銀行支店のために銀行代理業を営む者（前二号に掲げる者を除く。）。 -/
@[provision "12_3/3/3", term "当該外国銀行支店のために銀行代理業を営む者（前二号に掲げる者を除く。）"
    en "person conducting bank agency service for the foreign bank branch (excluding persons in the preceding two items)"]
def «第十二条の三第三項第三号の者» (w : «第十二条の三の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  «第十二条の三_当該外国銀行支店のために銀行代理業を営む者» w «外国銀行» q ∧
  ¬ «第十二条の三第三項第一号の者» w «外国銀行» q ∧ ¬ «第十二条の三第三項第二号の者» w «外国銀行» q

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三第三項第三号の者» w f q) := by
  unfold «第十二条の三第三項第三号の者»; infer_instance

/-- 第三項: 第九条第一項の規定により読み替えられた法第十三条の三の二第三項に規定する政令で定める者は、各号に掲げる者
（当該外国銀行支店を所属銀行とする銀行代理業者を除く。）とする。 -/
@[provision "12_3/3", term "第九条第一項の規定により読み替えられた法第十三条の三の二第三項に規定する政令で定める者は、次に掲げる者（当該外国銀行支店を所属銀行とする銀行代理業者を除く。）とする。" en "the persons specified by Cabinet Order under Article 13-3-2(3) of the Act as read under Article 9(1) are those listed below (excluding bank agents whose principal bank is the foreign bank branch)", defines «銀行法施行令».«第九条_子金融機関等の政令で定める者»]
def «第十二条の三第三項_政令で定める者» (w : «第十二条の三の事実») («外国銀行» «者» : Ref «民法».«人») : Prop :=
  «第十二条の三_外国銀行支店について判断する» w «外国銀行» ∧
  ¬ «第十二条の二_当該外国銀行支店を所属銀行とする銀行代理業者»
    { w.«to特定関係者の判断の事実», w.«to第四十七条の外国銀行の事実» with } «外国銀行» «者» ∧
  («第十二条の三第三項第一号の者» w «外国銀行» «者» ∨ «第十二条の三第三項第二号の者» w «外国銀行» «者» ∨
    «第十二条の三第三項第三号の者» w «外国銀行» «者»)

instance (w : «第十二条の三の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の三第三項_政令で定める者» w f q) := by
  unfold «第十二条の三第三項_政令で定める者»; infer_instance

/-! ## 第二項（親金融機関等に係る政令で定める金融業を行う者） -/

/-- 第二項第一号: 長期信用銀行（第四条の二の二第二項第一号と同じ者）。 -/
@[provision "12_3/2/1", term "長期信用銀行"
    en "long-term credit bank"]
def «第十二条の三第二項第一号» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  «第四条の二の二第二項第一号» w.«to第四条の二の二の事実» «者»

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») : Decidable («第十二条の三第二項第一号» w p) := by
  unfold «第十二条の三第二項第一号»; infer_instance

/-- 第二項第二号: 特例業務届出者（金融商品取引法第六十三条第五項）。 -/
@[provision "12_3/2/2", term "特例業務届出者"
    en "notifier of specially permitted business"]
def «第十二条の三第二項第二号» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  «第四条の二の二_特例業務届出者» w.«to第四条の二の二の事実» «者»

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») : Decidable («第十二条の三第二項第二号» w p) := by
  unfold «第十二条の三第二項第二号»; infer_instance

/-- 第二項第三号: 海外投資家等特例業務届出者（金融商品取引法第六十三条の九第四項）。 -/
@[provision "12_3/2/3", term "海外投資家等特例業務届出者"
    en "notifier of specially permitted business for foreign investors, etc."]
def «第十二条の三第二項第三号» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  «第四条の二の二_海外投資家等特例業務届出者» w.«to第四条の二の二の事実» «者»

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») : Decidable («第十二条の三第二項第三号» w p) := by
  unfold «第十二条の三第二項第三号»; infer_instance

/-- 第二項第四号: 金銭の貸付け又は金銭の貸借の媒介（手形の割引、売渡担保その他これらに類する方法によつてする金銭の
交付又は当該方法によつてする金銭の授受の媒介を含む。）を業として行う者（銀行、金融商品取引業者、保険会社及び
前三号に掲げる者を除く。）。 -/
@[provision "12_3/2/4", term "金銭の貸付け又は金銭の貸借の媒介（手形の割引、売渡担保その他これらに類する方法によつてする金銭の交付又は当該方法によつてする金銭の授受の媒介を含む。）を業として行う者（銀行、金融商品取引業者、保険会社及び前三号に掲げる者を除く。）"
    en "person engaged in the business of lending money or intermediating loans of money (including discounting bills, security by transfer and similar methods), excluding banks, financial instruments business operators, insurance companies and persons in the preceding three items"]
def «第十二条の三第二項第四号» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  w.«第四条の二の二_金銭の貸付け又は金銭の貸借の媒介を業として行う» «者» = true ∧
  ¬ «第四条の二の二_銀行金融商品取引業者又は保険会社» w.«to第四条の二の二の事実» «者» ∧
  ¬ «第十二条の三第二項第一号» w «者» ∧ ¬ «第十二条の三第二項第二号» w «者» ∧ ¬ «第十二条の三第二項第三号» w «者»

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») : Decidable («第十二条の三第二項第四号» w p) := by
  unfold «第十二条の三第二項第四号»; infer_instance

/-- 第二項第五号イ: 銀行業（外国の法令に準拠して外国において行う）。 -/
@[provision "12_3/2/5/1", term "銀行業"
    en "banking business"]
def «第十二条の三第二項第五号イ» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  w.«第四条の二の二_外国の法令に準拠して外国において銀行業を行う» «者» = true

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») : Decidable («第十二条の三第二項第五号イ» w p) := by
  unfold «第十二条の三第二項第五号イ»; infer_instance

/-- 第二項第五号ロ: 金融商品取引法第二条第八項に規定する金融商品取引業（外国の法令に準拠して外国において行う）。 -/
@[provision "12_3/2/5/2", term "金融商品取引法第二条第八項に規定する金融商品取引業"
    en "financial instruments business prescribed in Article 2(8) of the Financial Instruments and Exchange Act"]
def «第十二条の三第二項第五号ロ» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  w.«第四条の二の二_外国の法令に準拠して外国において金融商品取引業を行う» «者» = true

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») : Decidable («第十二条の三第二項第五号ロ» w p) := by
  unfold «第十二条の三第二項第五号ロ»; infer_instance

/-- 第二項第五号ハ: 保険業法第二条第一項に規定する保険業（外国の法令に準拠して外国において行う）。 -/
@[provision "12_3/2/5/3", term "保険業法第二条第一項に規定する保険業"
    en "insurance business prescribed in Article 2(1) of the Insurance Business Act"]
def «第十二条の三第二項第五号ハ» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  w.«第四条の二の二_外国の法令に準拠して外国において保険業を行う» «者» = true

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») : Decidable («第十二条の三第二項第五号ハ» w p) := by
  unfold «第十二条の三第二項第五号ハ»; infer_instance

/-- 第二項第五号: 外国の法令に準拠して外国においてイ〜ハに掲げる事業を行う。 -/
@[provision "12_3/2/5", term "外国の法令に準拠して外国において次に掲げる事業を行う"
    en "engages in a foreign country, under foreign laws and regulations, in a business listed below"]
def «第十二条の三第二項第五号イからハまでの事業を行う» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  «第十二条の三第二項第五号イ» w «者» ∨ «第十二条の三第二項第五号ロ» w «者» ∨ «第十二条の三第二項第五号ハ» w «者»

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») :
    Decidable («第十二条の三第二項第五号イからハまでの事業を行う» w p) := by
  unfold «第十二条の三第二項第五号イからハまでの事業を行う»; infer_instance

/-- 第二項第五号: 外国の法令に準拠して外国においてイ〜ハに掲げる事業を行う者（銀行、金融商品取引業者、保険会社及び
前各号に掲げる者を除く。）。 -/
@[provision "12_3/2/5", term "外国の法令に準拠して外国において次に掲げる事業を行う者（銀行、金融商品取引業者、保険会社及び前各号に掲げる者を除く。）"
    en "person engaged in a foreign country, under foreign laws and regulations, in a business listed below (excluding banks, financial instruments business operators, insurance companies and persons in the preceding items)"]
def «第十二条の三第二項第五号» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  «第十二条の三第二項第五号イからハまでの事業を行う» w «者» ∧
  ¬ «第四条の二の二_銀行金融商品取引業者又は保険会社» w.«to第四条の二の二の事実» «者» ∧
  ¬ «第十二条の三第二項第一号» w «者» ∧ ¬ «第十二条の三第二項第二号» w «者» ∧ ¬ «第十二条の三第二項第三号» w «者» ∧
  ¬ «第十二条の三第二項第四号» w «者»

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») : Decidable («第十二条の三第二項第五号» w p) := by
  unfold «第十二条の三第二項第五号»; infer_instance

/-- 第二項: 第九条第一項の規定により読み替えられた法第十三条の三の二第二項に規定する政令で定める金融業を行う者は、
各号に掲げる者とする。 -/
@[provision "12_3/2", term "第九条第一項の規定により読み替えられた法第十三条の三の二第二項に規定する政令で定める金融業を行う者は、次に掲げる者とする。"
    en "the persons engaged in financial business specified by Cabinet Order under Article 13-3-2(2) of the Act as read under Article 9(1) are those listed below", defines «銀行法施行令».«第九条_親金融機関等の政令で定める金融業を行う者»]
def «第十二条の三第二項_政令で定める金融業を行う者» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  «第十二条の三第二項第一号» w «者» ∨ «第十二条の三第二項第二号» w «者» ∨ «第十二条の三第二項第三号» w «者» ∨
    «第十二条の三第二項第四号» w «者» ∨ «第十二条の三第二項第五号» w «者»

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») :
    Decidable («第十二条の三第二項_政令で定める金融業を行う者» w p) := by
  unfold «第十二条の三第二項_政令で定める金融業を行う者»; infer_instance

/-! ## 第四項（子金融機関等に係る政令で定める金融業を行う者） -/

/-- 第四項第一号: 第二項第二号から第五号までに掲げる者。 -/
@[provision "12_3/4/1", term "第二項第二号から第五号までに掲げる者"
    en "persons listed in paragraph (2)(ii) to (v)"]
def «第十二条の三第四項第一号» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  «第十二条の三第二項第二号» w «者» ∨ «第十二条の三第二項第三号» w «者» ∨ «第十二条の三第二項第四号» w «者» ∨
  «第十二条の三第二項第五号» w «者»

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») : Decidable («第十二条の三第四項第一号» w p) := by
  unfold «第十二条の三第四項第一号»; infer_instance

/-- 第四項第二号: 第十六条の八第一項各号に掲げる者。 -/
@[provision "12_3/4/2", term "第十六条の八第一項各号に掲げる者"
    en "persons listed in the items of Article 16-8(1)"]
def «第十二条の三第四項第二号» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  «第十六条の八第一項_政令で定める金融業を行う者» w.«to第十六条の八第一項の事実» «者»

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») : Decidable («第十二条の三第四項第二号» w p) := by
  unfold «第十二条の三第四項第二号»; infer_instance

/-- 第四項: 第九条第一項の規定により読み替えられた法第十三条の三の二第三項に規定する政令で定める金融業を行う者は、
各号に掲げる者とする。 -/
@[provision "12_3/4", term "第九条第一項の規定により読み替えられた法第十三条の三の二第三項に規定する政令で定める金融業を行う者は、次に掲げる者とする。"
    en "the persons engaged in financial business specified by Cabinet Order under Article 13-3-2(3) of the Act as read under Article 9(1) are those listed below", defines «銀行法施行令».«第九条_子金融機関等の政令で定める金融業を行う者»]
def «第十二条の三第四項_政令で定める金融業を行う者» (w : «第十二条の三の事実») («者» : Ref «民法».«人») : Prop :=
  «第十二条の三第四項第一号» w «者» ∨ «第十二条の三第四項第二号» w «者»

instance (w : «第十二条の三の事実») (p : Ref «民法».«人») :
    Decidable («第十二条の三第四項_政令で定める金融業を行う者» w p) := by
  unfold «第十二条の三第四項_政令で定める金融業を行う者»; infer_instance

end «銀行法施行令»
