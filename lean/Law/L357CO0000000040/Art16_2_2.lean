import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_21_3
import Law.L357CO0000000040.Art4_2
import Law.L357CO0000000040.Art4_2_2

/-! # 銀行法施行令 第十六条の二の二（親金融機関等及び子金融機関等の範囲）

銀行法第五十二条の二十一の三第二項（銀行持株会社の親金融機関等）・第三項（子金融機関等）の「政令で定める
者」「政令で定める金融業を行う者」を定める第一項〜第四項を符号化する。同条の委任の入力（PLACEHOLDER）に
答える（`defines` 属性）。

* 銀行、子会社、銀行代理業、銀行代理業者、所属銀行、議決権の保有は銀行法第二条による。
* 親法人等・子法人等・関連法人等、会社・組合その他これらに準ずる事業体（法人等）、第四号イ・ロの議決権
  保有の法人等は第四条の二の定義を用いる。
* 「当該銀行持株会社の子会社である銀行のために銀行代理業を営む者」は、当該銀行持株会社の子会社である銀行の
  いずれかについて第四条の二の二の `«第四条の二の二_当該銀行のために銀行代理業を営む者»` に当たる者とする。
  「子会社である銀行を所属銀行とする銀行代理業者」も同様に第四条の二の `«当該銀行を所属銀行とする銀行代理業者»`
  による。
* 第一項第四号の「特定個人株主等」は第十二条の三第一項第四号（未符号化）が定義する語で、本号では当該銀行持株
  会社の総株主等の議決権の百分の五十を超える議決権を保有する個人をいう。第四条の二の二の
  `«第四条の二の二_特定個人株主»`（同じ要件の一般的な定義）を当該銀行持株会社について呼ぶ。
* 第二項・第四項は第四条の二の二第二項・第四項の定義をそのまま呼ぶ。

関係による符号化（`Horei.Relation`）:
* 当該銀行持株会社と相手方の者は人（`Ref «民法».«人»`）であり、規定は状況、`«当該銀行持株会社»` と相手方を
  受け取る。本条に固有の事実はないので、状況は第四条の二の二の `«第四条の二の二の事実»`（第四条の二の
  `«特定関係者の判断の事実»` と第十六条の八の事実を拡張する。）とする。参照符号化の `«主体»`・`«関係者»`（番号に
  よる参照）、`«特定関係者の判断の事実»` の別引数と `«第四条の二の二の金融業の事実»`（一の者の金融業の記録）は
  廃した。
* 子会社である銀行、親法人等、特定個人株主等は、この状況の人（`«民法».«人の事実».«この状況の人»`）から探す。
-/

open Horei «銀行法»

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

/-! ## 共通 -/

/-- 第一項柱書・第三項第三号: 者 q が、当該銀行持株会社の子会社である銀行のために銀行代理業を営む者である
（子会社である銀行はこの状況の人から探す。）。 -/
@[provision "16_2_2/1", term "当該銀行持株会社の子会社である銀行のために銀行代理業を営む者"
    en "person conducting bank agency business for a bank that is a subsidiary of the bank holding company"]
def «第十六条の二の二_子会社である銀行のために銀行代理業を営む者» (w : «第四条の二の二の事実»)
    («当該銀行持株会社» q : Ref «民法».«人») : Prop :=
  ∃ b ∈ w.«この状況の人», «銀行» w.«to銀行の事実» b ∧ «子会社» w.«to子会社の事実» «当該銀行持株会社» b ∧
    «第四条の二の二_当該銀行のために銀行代理業を営む者» w b q

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二_子会社である銀行のために銀行代理業を営む者» w h q) := by
  unfold «第十六条の二の二_子会社である銀行のために銀行代理業を営む者»; infer_instance

/-! ## 第三項各号（第一項の除外に用いる） -/

/-- 第三項第一号: 当該銀行持株会社の子法人等。 -/
@[provision "16_2_2/3/1", term "当該銀行持株会社の子法人等" en "subsidiary corporation, etc. of the bank holding company"]
def «第十六条の二の二第三項第一号の者» (w : «第四条の二の二の事実») («当該銀行持株会社» q : Ref «民法».«人») :
    Prop :=
  «子法人等» w.«to法人等の支配の事実» «当該銀行持株会社» q

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二第三項第一号の者» w h q) := by
  unfold «第十六条の二の二第三項第一号の者»; infer_instance

/-- 第三項第二号: 当該銀行持株会社の関連法人等。 -/
@[provision "16_2_2/3/2", term "当該銀行持株会社の関連法人等" en "affiliated corporation, etc. of the bank holding company"]
def «第十六条の二の二第三項第二号の者» (w : «第四条の二の二の事実») («当該銀行持株会社» q : Ref «民法».«人») :
    Prop :=
  «関連法人等» w.«to法人等の支配の事実» «当該銀行持株会社» q

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二第三項第二号の者» w h q) := by
  unfold «第十六条の二の二第三項第二号の者»; infer_instance

/-! ## 第一項（親金融機関等となる密接な関係を有する者） -/

/-- 第一項第一号: 当該銀行持株会社の親法人等（第四条の二第二項）。 -/
@[provision "16_2_2/1/1", term "当該銀行持株会社の親法人等" en "parent corporation, etc. of the bank holding company"]
def «第十六条の二の二第一項第一号の者» (w : «第四条の二の二の事実») («当該銀行持株会社» q : Ref «民法».«人») :
    Prop :=
  «親法人等» w.«to法人等の支配の事実» q «当該銀行持株会社»

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二第一項第一号の者» w h q) := by
  unfold «第十六条の二の二第一項第一号の者»; infer_instance

/-- 第一項第二号: 当該銀行持株会社の親法人等の子法人等（当該銀行持株会社並びに前号並びに第三項第一号及び
第二号に掲げる者を除く。）。親法人等はこの状況の人から探す。 -/
@[provision "16_2_2/1/2", term "当該銀行持株会社の親法人等の子法人等（当該銀行持株会社並びに前号並びに第三項第一号及び第二号に掲げる者を除く。）"
    en "subsidiary corporation, etc. of the parent corporation, etc. of the bank holding company (excluding the bank holding company and the persons listed in the preceding item and paragraph (3)(i) and (ii))"]
def «第十六条の二の二第一項第二号の者» (w : «第四条の二の二の事実») («当該銀行持株会社» q : Ref «民法».«人») :
    Prop :=
  q ≠ «当該銀行持株会社» ∧
  (∃ m ∈ w.«この状況の人», «第十六条の二の二第一項第一号の者» w «当該銀行持株会社» m ∧
    «子法人等» w.«to法人等の支配の事実» m q) ∧
  ¬ «第十六条の二の二第一項第一号の者» w «当該銀行持株会社» q ∧
  ¬ «第十六条の二の二第三項第一号の者» w «当該銀行持株会社» q ∧
  ¬ «第十六条の二の二第三項第二号の者» w «当該銀行持株会社» q

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二第一項第二号の者» w h q) := by
  unfold «第十六条の二の二第一項第二号の者»; infer_instance

/-- 第一項第三号: 当該銀行持株会社の親法人等の関連法人等（第四条の二第三項。第三項第二号に掲げる者を
除く。）。 -/
@[provision "16_2_2/1/3", term "当該銀行持株会社の親法人等の関連法人等（第三項第二号に掲げる者を除く。）"
    en "affiliated corporation, etc. of the parent corporation, etc. of the bank holding company (excluding the persons listed in paragraph (3)(ii))"]
def «第十六条の二の二第一項第三号の者» (w : «第四条の二の二の事実») («当該銀行持株会社» q : Ref «民法».«人») :
    Prop :=
  (∃ m ∈ w.«この状況の人», «第十六条の二の二第一項第一号の者» w «当該銀行持株会社» m ∧
    «関連法人等» w.«to法人等の支配の事実» m q) ∧
  ¬ «第十六条の二の二第三項第二号の者» w «当該銀行持株会社» q

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二第一項第三号の者» w h q) := by
  unfold «第十六条の二の二第一項第三号の者»; infer_instance

/-- 第一項第四号: 当該銀行持株会社の特定個人株主等（第十二条の三第一項第四号の定義により、当該銀行持株
会社の総株主等の議決権の百分の五十を超える議決権を保有する個人）。第四条の二の二の同じ要件の定義を当該銀行
持株会社について用いる。 -/
@[provision "16_2_2/1/4", term "特定個人株主等"
    en "specified individual shareholder, etc. (of a bank holding company)"]
def «第十六条の二の二_特定個人株主等» (w : «第四条の二の二の事実») («当該銀行持株会社» «特定個人株主等» : Ref «民法».«人») :
    Prop :=
  «第四条の二の二_特定個人株主» w «当該銀行持株会社» «特定個人株主等»

instance (w : «第四条の二の二の事実») (h s : Ref «民法».«人») : Decidable («第十六条の二の二_特定個人株主等» w h s) := by
  unfold «第十六条の二の二_特定個人株主等»; infer_instance

/-- 第一項第四号イ: 当該特定個人株主等が総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該
法人等の子法人等及び関連法人等を含む。）。特定個人株主等はこの状況の人から探す。 -/
@[provision "16_2_2/1/4/1", term "当該特定個人株主等が総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該法人等の子法人等及び関連法人等を含む。）"
    en "corporation, etc. in which the specified individual shareholder, etc. holds more than 50% of all shareholders' voting rights (including its subsidiary and affiliated corporations, etc.)"]
def «第十六条の二の二第一項第四号イの法人等» (w : «第四条の二の二の事実») («当該銀行持株会社» q : Ref «民法».«人») :
    Prop :=
  ∃ s ∈ w.«この状況の人», «第十六条の二の二_特定個人株主等» w «当該銀行持株会社» s ∧
    «イ_過半数保有の法人等とその子法人等及び関連法人等» w.«to特定関係者の判断の事実» «当該銀行持株会社» s q

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二第一項第四号イの法人等» w h q) := by
  unfold «第十六条の二の二第一項第四号イの法人等»; infer_instance

/-- 第一項第四号ロ: 当該特定個人株主等が総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する
法人等。 -/
@[provision "16_2_2/1/4/2", term "当該特定個人株主等が総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する法人等"
    en "corporation, etc. in which the specified individual shareholder, etc. holds not less than 20% and not more than 50% of all shareholders' voting rights"]
def «第十六条の二の二第一項第四号ロの法人等» (w : «第四条の二の二の事実») («当該銀行持株会社» q : Ref «民法».«人») :
    Prop :=
  ∃ s ∈ w.«この状況の人», «第十六条の二の二_特定個人株主等» w «当該銀行持株会社» s ∧
    «ロ_百分の二十以上百分の五十以下保有の法人等» w.«to特定関係者の判断の事実» «当該銀行持株会社» s q

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二第一項第四号ロの法人等» w h q) := by
  unfold «第十六条の二の二第一項第四号ロの法人等»; infer_instance

/-- 第一項第四号: 当該銀行持株会社の特定個人株主等に係るイ又はロに掲げる会社、組合その他これらに準ずる
事業体（外国におけるこれらに相当するものを含み、当該銀行持株会社並びに前三号並びに第三項第一号及び第二号に
掲げる者を除く。）。 -/
@[provision "16_2_2/1/4", term "当該銀行持株会社の特定個人株主等に係る次に掲げる会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含み、当該銀行持株会社並びに前三号並びに第三項第一号及び第二号に掲げる者を除く。以下この号において「法人等」という。）"
    en "the following companies, partnerships or other equivalent entities relating to the specified individual shareholder, etc. of the bank holding company (including foreign equivalents, excluding the bank holding company and the persons listed in the preceding three items and paragraph (3)(i) and (ii); \"corporations, etc.\" in this item)"]
def «第十六条の二の二第一項第四号の者» (w : «第四条の二の二の事実») («当該銀行持株会社» q : Ref «民法».«人») :
    Prop :=
  q ≠ «当該銀行持株会社» ∧
  («第十六条の二の二第一項第四号イの法人等» w «当該銀行持株会社» q ∨
    «第十六条の二の二第一項第四号ロの法人等» w «当該銀行持株会社» q) ∧
  ¬ «第十六条の二の二第一項第一号の者» w «当該銀行持株会社» q ∧
  ¬ «第十六条の二の二第一項第二号の者» w «当該銀行持株会社» q ∧
  ¬ «第十六条の二の二第一項第三号の者» w «当該銀行持株会社» q ∧
  ¬ «第十六条の二の二第三項第一号の者» w «当該銀行持株会社» q ∧
  ¬ «第十六条の二の二第三項第二号の者» w «当該銀行持株会社» q

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二第一項第四号の者» w h q) := by
  unfold «第十六条の二の二第一項第四号の者»; infer_instance

/-- 第一項: 法第五十二条の二十一の三第二項に規定する政令で定める者は、当該銀行持株会社について、各号に
掲げる者（当該銀行持株会社の子会社である銀行のために銀行代理業を営む者を除く。）とする。 -/
@[provision "16_2_2/1", term "法第五十二条の二十一の三第二項に規定する政令で定める者は、次に掲げる者（当該銀行持株会社の子会社である銀行のために銀行代理業を営む者を除く。）とする"
    en "the persons specified by Cabinet Order under Article 52-21-3(2) of the Act are the following persons (excluding persons conducting bank agency business for a bank that is a subsidiary of the bank holding company)", defines «銀行法».«第五十二条の二十一の三第二項の政令で定める者»]
def «第十六条の二の二第一項_政令で定める者» (w : «第四条の二の二の事実») («当該銀行持株会社» q : Ref «民法».«人») :
    Prop :=
  ¬ «第十六条の二の二_子会社である銀行のために銀行代理業を営む者» w «当該銀行持株会社» q ∧
  («第十六条の二の二第一項第一号の者» w «当該銀行持株会社» q ∨
    «第十六条の二の二第一項第二号の者» w «当該銀行持株会社» q ∨
    «第十六条の二の二第一項第三号の者» w «当該銀行持株会社» q ∨
    «第十六条の二の二第一項第四号の者» w «当該銀行持株会社» q)

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二第一項_政令で定める者» w h q) := by
  unfold «第十六条の二の二第一項_政令で定める者»; infer_instance

/-! ## 第二項（親金融機関等に係る政令で定める金融業を行う者） -/

/-- 第二項: 法第五十二条の二十一の三第二項に規定する政令で定める金融業を行う者は、第四条の二の二第二項各号に
掲げる者とする。 -/
@[provision "16_2_2/2", term "法第五十二条の二十一の三第二項に規定する政令で定める金融業を行う者は、第四条の二の二第二項各号に掲げる者とする"
    en "the persons engaged in financial business specified by Cabinet Order under Article 52-21-3(2) of the Act are the persons listed in the items of Article 4-2-2(2)", defines «銀行法».«第五十二条の二十一の三第二項の政令で定める金融業を行う者»]
def «第十六条の二の二第二項_政令で定める金融業を行う者» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  «第四条の二の二第二項_政令で定める金融業を行う者» w «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») :
    Decidable («第十六条の二の二第二項_政令で定める金融業を行う者» w p) := by
  unfold «第十六条の二の二第二項_政令で定める金融業を行う者»; infer_instance

/-! ## 第三項（子金融機関等となる密接な関係を有する者） -/

/-- 第三項第三号: 当該銀行持株会社の子会社である銀行のために銀行代理業を営む者（前二号に掲げる者を
除く。）。 -/
@[provision "16_2_2/3/3", term "当該銀行持株会社の子会社である銀行のために銀行代理業を営む者（前二号に掲げる者を除く。）"
    en "person conducting bank agency business for a bank that is a subsidiary of the bank holding company (excluding the persons listed in the preceding two items)"]
def «第十六条の二の二第三項第三号の者» (w : «第四条の二の二の事実») («当該銀行持株会社» q : Ref «民法».«人») :
    Prop :=
  «第十六条の二の二_子会社である銀行のために銀行代理業を営む者» w «当該銀行持株会社» q ∧
  ¬ «第十六条の二の二第三項第一号の者» w «当該銀行持株会社» q ∧
  ¬ «第十六条の二の二第三項第二号の者» w «当該銀行持株会社» q

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二第三項第三号の者» w h q) := by
  unfold «第十六条の二の二第三項第三号の者»; infer_instance

-- lint: allow party 16_2_2/3 「当該銀行持株会社の子会社である銀行」であることは «第十六条の二の二_子会社である銀行を所属銀行とする銀行代理業者» が «銀行»（法第二条第一項）と «子会社»（同条第八項）で判定している。施行令第十七条の三第二項・法第五十二条の二十九の定義は同じ二つの判断をそれぞれ届出・説明書類の状況の上で行うもので、本条の状況（«第四条の二の二の事実»）からは呼べない。
/-- 第三項柱書: 者 q が、当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者である（子会社である
銀行はこの状況の人から探す。）。 -/
@[provision "16_2_2/3", term "当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者"
    en "bank agent whose principal bank is a bank that is a subsidiary of the bank holding company"]
def «第十六条の二の二_子会社である銀行を所属銀行とする銀行代理業者» (w : «第四条の二の二の事実»)
    («当該銀行持株会社» q : Ref «民法».«人») : Prop :=
  ∃ b ∈ w.«この状況の人», «銀行» w.«to銀行の事実» b ∧ «子会社» w.«to子会社の事実» «当該銀行持株会社» b ∧
    «当該銀行を所属銀行とする銀行代理業者» w.«to特定関係者の判断の事実» b q

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二_子会社である銀行を所属銀行とする銀行代理業者» w h q) := by
  unfold «第十六条の二の二_子会社である銀行を所属銀行とする銀行代理業者»; infer_instance

/-- 第三項: 法第五十二条の二十一の三第三項に規定する政令で定める者は、当該銀行持株会社について、各号に
掲げる者（当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者を除く。）とする。 -/
@[provision "16_2_2/3", term "法第五十二条の二十一の三第三項に規定する政令で定める者は、次に掲げる者（当該銀行持株会社の子会社である銀行を所属銀行とする銀行代理業者を除く。）とする"
    en "the persons specified by Cabinet Order under Article 52-21-3(3) of the Act are the following persons (excluding bank agents whose principal bank is a bank that is a subsidiary of the bank holding company)", defines «銀行法».«第五十二条の二十一の三第三項の政令で定める者»]
def «第十六条の二の二第三項_政令で定める者» (w : «第四条の二の二の事実») («当該銀行持株会社» q : Ref «民法».«人») :
    Prop :=
  ¬ «第十六条の二の二_子会社である銀行を所属銀行とする銀行代理業者» w «当該銀行持株会社» q ∧
  («第十六条の二の二第三項第一号の者» w «当該銀行持株会社» q ∨
    «第十六条の二の二第三項第二号の者» w «当該銀行持株会社» q ∨
    «第十六条の二の二第三項第三号の者» w «当該銀行持株会社» q)

instance (w : «第四条の二の二の事実») (h q : Ref «民法».«人») :
    Decidable («第十六条の二の二第三項_政令で定める者» w h q) := by
  unfold «第十六条の二の二第三項_政令で定める者»; infer_instance

/-! ## 第四項（子金融機関等に係る政令で定める金融業を行う者） -/

/-- 第四項: 法第五十二条の二十一の三第三項に規定する政令で定める金融業を行う者は、第四条の二の二第四項各号に
掲げる者とする。 -/
@[provision "16_2_2/4", term "法第五十二条の二十一の三第三項に規定する政令で定める金融業を行う者は、第四条の二の二第四項各号に掲げる者とする"
    en "the persons engaged in financial business specified by Cabinet Order under Article 52-21-3(3) of the Act are the persons listed in the items of Article 4-2-2(4)", defines «銀行法».«第五十二条の二十一の三第三項の政令で定める金融業を行う者»]
def «第十六条の二の二第四項_政令で定める金融業を行う者» (w : «第四条の二の二の事実») («者» : Ref «民法».«人») : Prop :=
  «第四条の二の二第四項_政令で定める金融業を行う者» w «者»

instance (w : «第四条の二の二の事実») (p : Ref «民法».«人») :
    Decidable («第十六条の二の二第四項_政令で定める金融業を行う者» w p) := by
  unfold «第十六条の二の二第四項_政令で定める金融業を行う者»; infer_instance

end «銀行法施行令»
