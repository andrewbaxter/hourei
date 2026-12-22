import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art47
import Law.L357CO0000000040.Art4_2
import Law.L357CO0000000040.Art9

/-! # 銀行法施行令 第十二条の二（外国銀行支店の取引等に係る特殊関係者）

第九条第一項の規定により読み替えられた法第十三条の二本文の「政令で定める特殊の関係のある者」
（外国銀行支店の特殊関係者）を定める第一項各号を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 人（外国銀行、外国銀行支店、法人等、銀行代理業者）はすべて `Ref «民法».«人»` である。規定は外国銀行
  `«外国銀行»` と判断の対象となる者をとる。状況 `«第十二条の二の事実»` は第四条の二の
  `«特定関係者の判断の事実»`（銀行法第二条の事実と法人等の支配の関係）と法第四十七条の
  `«第四十七条の外国銀行の事実»` を合わせたもので、本条が新たに問う事実はない。
* 外国銀行支店であること（一の銀行とみなすこと）は施行令第九条の `«第九条_外国銀行支店に対する法の適用»` で
  判断する。「当該外国銀行支店に係る外国銀行」は外国銀行そのもの（旧符号化の補助定義
  `«第十二条の二_当該外国銀行»` は不要となり削除した。）、「当該外国銀行支店を所属銀行とする銀行代理業者」は
  一の銀行とみなされる外国銀行支店（`«第四十七条第二項_一の銀行とみなされる外国銀行支店»`。外国銀行とは別の
  人）を所属銀行（法第二条第十六項）とする銀行代理業者とする。
* 子法人等・親法人等（施行令第四条の二第二項）及び関連法人等（同条第三項）、第八号の法人等（会社、組合その他
  これらに準ずる事業体）とイ・ロの議決権の要件は第四条の二の定義
  （`«子法人等»`・`«親法人等»`・`«関連法人等»`・`«イ_過半数保有の法人等とその子法人等及び関連法人等»`・
  `«ロ_百分の二十以上百分の五十以下保有の法人等»`）を、当該外国銀行を「当該銀行」として用いる。
* 第三号・第五号・第七号の親法人等、第六号から第八号までの銀行代理業者のように他の者を経由して定まる者は、
  この状況の人（`«民法».«人の事実».«この状況の人»`）から探す（旧符号化はすべての主体を探した。）。
* 括弧書の除外（「当該外国銀行及び前各号に掲げる者を除く」等）がある号は、除外前の要件（括弧書の前の文言）と
  除外を適用した「…に掲げる者」の二つの定義とする。前各号に掲げる者の和は前各号の除外前の要件の和と同じである
  ので、除外は前各号の定義の論理和で書く。全体の判断（「次に掲げる者」）は各号に掲げる者の論理和による。
* この条は施行令第九条の PLACEHOLDER `«第九条_外国銀行支店と政令で定める特殊の関係のある者»`（外国銀行支店と
  者についての入力）が問う者を定める（`defines`）。本条の定義は外国銀行をとる（外国銀行支店はその外国銀行に
  ついて `«第四十七条第二項_一の銀行とみなされる外国銀行支店»` で定まる。）。 -/

-- lint: allow party 12_2/1/6 「前各号に掲げる者」は本条第一号から第五号までの者であり、«第十二条の二第六号に掲げる者» がそれらの号の要件で除外している（第四条の二の二第二項の各号ではない。）。
-- lint: allow party 12_2/1/7 第六号と同じ理由による（本条第一号から第六号まで）。
-- lint: allow party 12_2/1/8 第六号と同じ理由による（本条第一号から第七号まで）。

open Horei

namespace «銀行法施行令»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"

open «銀行法»

/-! ## 第一項 共通 -/

/-- 第一項の判断に必要な事実: 第四条の二の特定関係者の判断の事実（銀行法第二条の事実と法人等の間の支配・影響の
関係）と、法第四十七条の外国銀行の事実（外国銀行支店を一の銀行とみなすこと）。 -/
@[provision "12_2/1", situation]
structure «第十二条の二の事実» extends «特定関係者の判断の事実», «第四十七条の外国銀行の事実»

/-- 第六号から第八号まで: 銀行代理業者が当該外国銀行支店（一の銀行とみなされるもの）を所属銀行とする
銀行代理業者である。 -/
@[provision "12_2/1/6", term "当該外国銀行支店を所属銀行とする銀行代理業者" en "bank agent whose principal bank is the branch of the foreign bank"]
def «第十二条の二_当該外国銀行支店を所属銀行とする銀行代理業者» (w : «第十二条の二の事実»)
    («外国銀行» «銀行代理業者» : Ref «民法».«人») : Prop :=
  «所属銀行» w.«to銀行代理業の事実» «銀行代理業者»
    («第四十七条第二項_一の銀行とみなされる外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»)

instance (w : «第十二条の二の事実») (f a : Ref «民法».«人») :
    Decidable («第十二条の二_当該外国銀行支店を所属銀行とする銀行代理業者» w f a) := by
  unfold «第十二条の二_当該外国銀行支店を所属銀行とする銀行代理業者»; infer_instance

/-! ## 第一項 各号（除外前の要件） -/

/-- 第一号: 当該外国銀行支店に係る外国銀行の子法人等。 -/
@[provision "12_2/1/1", term "当該外国銀行支店に係る外国銀行の子法人等" en "subsidiary entity, etc. of the foreign bank pertaining to the branch"]
def «第十二条の二第一号の要件» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  «子法人等» w.«to法人等の支配の事実» «外国銀行» q

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第一号の要件» w f q) := by
  unfold «第十二条の二第一号の要件»; infer_instance

-- lint: allow party 12_2/1/2 「当該外国銀行支店に係る外国銀行」であること（外国銀行支店を一の銀行とみなすこと）は、第一項の «第十二条の二_外国銀行支店と特殊の関係のある者» が «第九条_外国銀行支店に対する法の適用»（法第四十七条第二項）で判断している。施行規則第三十四条の二の定義は同じ判断を外国銀行代理業務の認可申請の状況で行うもので、施行令が施行規則の申請の状況を取り込む理由はない。
/-- 第二号: 当該外国銀行支店に係る外国銀行を子法人等とする親法人等。 -/
@[provision "12_2/1/2", term "当該外国銀行支店に係る外国銀行を子法人等とする親法人等" en "parent entity, etc. having as its subsidiary entity, etc. the foreign bank pertaining to the branch"]
def «第十二条の二第二号の要件» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  «親法人等» w.«to法人等の支配の事実» q «外国銀行»

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第二号の要件» w f q) := by
  unfold «第十二条の二第二号の要件»; infer_instance

/-- 第三号（除外前）: 前号に掲げる親法人等の子法人等（当該外国銀行及び前二号に掲げる者の除外は
`«第十二条の二第三号に掲げる者»` で行う。）。親法人等はこの状況の人から探す。 -/
@[provision "12_2/1/3", term "前号に掲げる親法人等の子法人等" en "subsidiary entities, etc. of the parent entity, etc. in the preceding item"]
def «第十二条の二第三号の要件» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«この状況の人», «第十二条の二第二号の要件» w «外国銀行» m ∧
    «子法人等» w.«to法人等の支配の事実» m q

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第三号の要件» w f q) := by
  unfold «第十二条の二第三号の要件»; infer_instance

/-- 第四号: 当該外国銀行支店に係る外国銀行の関連法人等（第四条の二第三項に規定する関連法人等）。 -/
@[provision "12_2/1/4", term "当該外国銀行支店に係る外国銀行の関連法人等（第四条の二第三項に規定する関連法人等をいう。以下この条において同じ。）" en "affiliated entity, etc. of the foreign bank pertaining to the branch (affiliated entity, etc. as prescribed in Article 4-2(3); the same applies in this Article)"]
def «第十二条の二第四号の要件» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  «関連法人等» w.«to法人等の支配の事実» «外国銀行» q

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第四号の要件» w f q) := by
  unfold «第十二条の二第四号の要件»; infer_instance

/-- 第五号: 第二号に掲げる親法人等の関連法人等（前号に掲げる者の除外は `«第十二条の二第五号に掲げる者»` で
行う。）。親法人等はこの状況の人から探す。 -/
@[provision "12_2/1/5", term "第二号に掲げる親法人等の関連法人等" en "affiliated entities, etc. of the parent entity, etc. in item (ii)"]
def «第十二条の二第五号の要件» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  ∃ m ∈ w.«この状況の人», «第十二条の二第二号の要件» w «外国銀行» m ∧
    «関連法人等» w.«to法人等の支配の事実» m q

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第五号の要件» w f q) := by
  unfold «第十二条の二第五号の要件»; infer_instance

/-- 第六号（除外前）: 当該外国銀行支店を所属銀行とする銀行代理業者並びに当該銀行代理業者の子法人等及び関連法人等。
銀行代理業者はこの状況の人から探す。 -/
@[provision "12_2/1/6", term "当該外国銀行支店を所属銀行とする銀行代理業者並びに当該銀行代理業者の子法人等及び関連法人等" en "bank agents whose principal bank is the branch and their subsidiary entities, etc. and affiliated entities, etc."]
def «第十二条の二第六号の要件» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«この状況の人», «第十二条の二_当該外国銀行支店を所属銀行とする銀行代理業者» w «外国銀行» a ∧
    (a = q ∨ «子法人等» w.«to法人等の支配の事実» a q ∨ «関連法人等» w.«to法人等の支配の事実» a q)

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第六号の要件» w f q) := by
  unfold «第十二条の二第六号の要件»; infer_instance

/-- 第七号（除外前）: 前号の銀行代理業者を子法人等とする親法人等並びに当該親法人等の子法人等及び関連法人等。
銀行代理業者と親法人等はこの状況の人から探す。 -/
@[provision "12_2/1/7", term "前号の銀行代理業者を子法人等とする親法人等並びに当該親法人等の子法人等及び関連法人等" en "parent entities, etc. having the bank agent in the preceding item as a subsidiary entity, etc. and their subsidiary entities, etc. and affiliated entities, etc."]
def «第十二条の二第七号の要件» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«この状況の人», «第十二条の二_当該外国銀行支店を所属銀行とする銀行代理業者» w «外国銀行» a ∧
    ∃ m ∈ w.«この状況の人», «親法人等» w.«to法人等の支配の事実» m a ∧
      (m = q ∨ «子法人等» w.«to法人等の支配の事実» m q ∨ «関連法人等» w.«to法人等の支配の事実» m q)

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第七号の要件» w f q) := by
  unfold «第十二条の二第七号の要件»; infer_instance

/-- 第八号: 当該外国銀行支店を所属銀行とする銀行代理業者（個人に限る。「個人銀行代理業者」）。 -/
@[provision "12_2/1/8", term "当該外国銀行支店を所属銀行とする銀行代理業者（個人に限る。以下この号において「個人銀行代理業者」という。）" en "bank agent whose principal bank is the branch (limited to individuals; \"individual bank agent\")"]
def «第十二条の二_個人銀行代理業者» (w : «第十二条の二の事実») («外国銀行» «個人銀行代理業者» : Ref «民法».«人») :
    Prop :=
  «民法».«個人» (w.«人としての事実» «個人銀行代理業者») ∧
  «第十二条の二_当該外国銀行支店を所属銀行とする銀行代理業者» w «外国銀行» «個人銀行代理業者»

instance (w : «第十二条の二の事実») (f a : Ref «民法».«人») :
    Decidable («第十二条の二_個人銀行代理業者» w f a) := by
  unfold «第十二条の二_個人銀行代理業者»; infer_instance

/-- 第八号イ: 当該個人銀行代理業者がその総株主等の議決権の百分の五十を超える議決権を保有する法人等（会社、
組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含み、当該外国銀行を除く。））（当該法人等の
子法人等及び関連法人等を含む。）。個人銀行代理業者はこの状況の人から探す。 -/
@[provision "12_2/1/8/1", term "当該個人銀行代理業者がその総株主等の議決権の百分の五十を超える議決権を保有する法人等（当該法人等の子法人等及び関連法人等を含む。）" en "entity, etc. in which the individual bank agent holds more than fifty percent of the voting rights of all shareholders, etc. (including its subsidiary entities, etc. and affiliated entities, etc.)"]
def «第十二条の二第八号イ» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«この状況の人», «第十二条の二_個人銀行代理業者» w «外国銀行» a ∧
    «イ_過半数保有の法人等とその子法人等及び関連法人等» w.«to特定関係者の判断の事実» «外国銀行» a q

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第八号イ» w f q) := by
  unfold «第十二条の二第八号イ»; infer_instance

/-- 第八号ロ: 当該個人銀行代理業者がその総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する
法人等（当該外国銀行を除く。）。 -/
@[provision "12_2/1/8/2", term "当該個人銀行代理業者がその総株主等の議決権の百分の二十以上百分の五十以下の議決権を保有する法人等" en "entity, etc. in which the individual bank agent holds twenty percent or more and fifty percent or less of the voting rights of all shareholders, etc."]
def «第十二条の二第八号ロ» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  ∃ a ∈ w.«この状況の人», «第十二条の二_個人銀行代理業者» w «外国銀行» a ∧
    «ロ_百分の二十以上百分の五十以下保有の法人等» w.«to特定関係者の判断の事実» «外国銀行» a q

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第八号ロ» w f q) := by
  unfold «第十二条の二第八号ロ»; infer_instance

/-! ## 第一項 各号に掲げる者（除外を適用したもの） -/

/-- 第三号: 前号に掲げる親法人等の子法人等（当該外国銀行及び前二号に掲げる者を除く。）。 -/
@[provision "12_2/1/3", term "前号に掲げる親法人等の子法人等（当該外国銀行及び前二号に掲げる者を除く。）" en "subsidiary entities, etc. of the parent entity, etc. in the preceding item (excluding the foreign bank and the persons in the preceding two items)"]
def «第十二条の二第三号に掲げる者» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  unless' («第十二条の二第三号の要件» w «外国銀行» q)
    (q = «外国銀行» ∨
      «第十二条の二第一号の要件» w «外国銀行» q ∨
      «第十二条の二第二号の要件» w «外国銀行» q)

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第三号に掲げる者» w f q) := by
  unfold «第十二条の二第三号に掲げる者»; infer_instance

/-- 第五号: 第二号に掲げる親法人等の関連法人等（前号に掲げる者を除く。）。 -/
@[provision "12_2/1/5", term "第二号に掲げる親法人等の関連法人等（前号に掲げる者を除く。）" en "affiliated entities, etc. of the parent entity, etc. in item (ii) (excluding the persons in the preceding item)"]
def «第十二条の二第五号に掲げる者» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  unless' («第十二条の二第五号の要件» w «外国銀行» q) («第十二条の二第四号の要件» w «外国銀行» q)

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第五号に掲げる者» w f q) := by
  unfold «第十二条の二第五号に掲げる者»; infer_instance

/-- 第六号: 当該外国銀行支店を所属銀行とする銀行代理業者並びに当該銀行代理業者の子法人等及び関連法人等
（当該外国銀行及び前各号に掲げる者を除く。）。 -/
@[provision "12_2/1/6", term "当該外国銀行支店を所属銀行とする銀行代理業者並びに当該銀行代理業者の子法人等及び関連法人等（当該外国銀行及び前各号に掲げる者を除く。）" en "bank agents whose principal bank is the branch and their subsidiary entities, etc. and affiliated entities, etc. (excluding the foreign bank and the persons in the preceding items)"]
def «第十二条の二第六号に掲げる者» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  unless' («第十二条の二第六号の要件» w «外国銀行» q)
    (q = «外国銀行» ∨
      «第十二条の二第一号の要件» w «外国銀行» q ∨
      «第十二条の二第二号の要件» w «外国銀行» q ∨
      «第十二条の二第三号に掲げる者» w «外国銀行» q ∨
      «第十二条の二第四号の要件» w «外国銀行» q ∨
      «第十二条の二第五号に掲げる者» w «外国銀行» q)

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第六号に掲げる者» w f q) := by
  unfold «第十二条の二第六号に掲げる者»; infer_instance

/-- 第七号: 前号の銀行代理業者を子法人等とする親法人等並びに当該親法人等の子法人等及び関連法人等
（当該外国銀行及び前各号に掲げる者を除く。）。 -/
@[provision "12_2/1/7", term "前号の銀行代理業者を子法人等とする親法人等並びに当該親法人等の子法人等及び関連法人等（当該外国銀行及び前各号に掲げる者を除く。）" en "parent entities, etc. having the bank agent in the preceding item as a subsidiary entity, etc. and their subsidiary entities, etc. and affiliated entities, etc. (excluding the foreign bank and the persons in the preceding items)"]
def «第十二条の二第七号に掲げる者» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  unless' («第十二条の二第七号の要件» w «外国銀行» q)
    (q = «外国銀行» ∨
      «第十二条の二第一号の要件» w «外国銀行» q ∨
      «第十二条の二第二号の要件» w «外国銀行» q ∨
      «第十二条の二第三号に掲げる者» w «外国銀行» q ∨
      «第十二条の二第四号の要件» w «外国銀行» q ∨
      «第十二条の二第五号に掲げる者» w «外国銀行» q ∨
      «第十二条の二第六号に掲げる者» w «外国銀行» q)

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第七号に掲げる者» w f q) := by
  unfold «第十二条の二第七号に掲げる者»; infer_instance

/-- 第八号: 個人銀行代理業者に係るイ又はロに掲げる会社、組合その他これらに準ずる事業体（法人等）（当該外国銀行
及び前各号に掲げる者を除く。）。 -/
@[provision "12_2/1/8", term "当該外国銀行支店を所属銀行とする銀行代理業者（個人に限る。以下この号において「個人銀行代理業者」という。）に係る次に掲げる会社、組合その他これらに準ずる事業体（外国におけるこれらに相当するものを含み、当該外国銀行及び前各号に掲げる者を除く。以下この号において「法人等」という。）" en "companies, partnerships and equivalent business entities listed below pertaining to an individual bank agent of the branch (including foreign equivalents, excluding the foreign bank and the persons in the preceding items)"]
def «第十二条の二第八号に掲げる者» (w : «第十二条の二の事実») («外国銀行» q : Ref «民法».«人») : Prop :=
  unless' («第十二条の二第八号イ» w «外国銀行» q ∨ «第十二条の二第八号ロ» w «外国銀行» q)
    (q = «外国銀行» ∨
      «第十二条の二第一号の要件» w «外国銀行» q ∨
      «第十二条の二第二号の要件» w «外国銀行» q ∨
      «第十二条の二第三号に掲げる者» w «外国銀行» q ∨
      «第十二条の二第四号の要件» w «外国銀行» q ∨
      «第十二条の二第五号に掲げる者» w «外国銀行» q ∨
      «第十二条の二第六号に掲げる者» w «外国銀行» q ∨
      «第十二条の二第七号に掲げる者» w «外国銀行» q)

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二第八号に掲げる者» w f q) := by
  unfold «第十二条の二第八号に掲げる者»; infer_instance

/-! ## 第一項 特殊の関係のある者 -/

/-- 第一項: 第九条第一項の規定により読み替えられた法第十三条の二本文に規定する政令で定める特殊の関係のある者
は、次に掲げる者とする。「特殊の関係のある者」は外国銀行の外国銀行支店と特殊の関係のある者（特殊関係者）で
ある。各号に掲げる者のいずれかに該当するかで判断する。 -/
@[provision "12_2/1", term "第九条第一項の規定により読み替えられた法第十三条の二本文に規定する政令で定める特殊の関係のある者は、次に掲げる者とする"
    en "the persons having a special relationship specified by Cabinet Order prescribed in the main clause of Article 13-2 of the Act as read pursuant to Article 9(1) are the persons listed below",
  defines «銀行法施行令».«第九条_外国銀行支店と政令で定める特殊の関係のある者»]
def «第十二条の二_外国銀行支店と特殊の関係のある者» (w : «第十二条の二の事実»)
    («外国銀行» «特殊の関係のある者» : Ref «民法».«人») : Prop :=
  «第九条_外国銀行支店に対する法の適用» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  let q := «特殊の関係のある者»
  («第十二条の二第一号の要件» w «外国銀行» q ∨ «第十二条の二第二号の要件» w «外国銀行» q ∨
    «第十二条の二第三号に掲げる者» w «外国銀行» q ∨ «第十二条の二第四号の要件» w «外国銀行» q ∨
    «第十二条の二第五号に掲げる者» w «外国銀行» q ∨ «第十二条の二第六号に掲げる者» w «外国銀行» q ∨
    «第十二条の二第七号に掲げる者» w «外国銀行» q ∨ «第十二条の二第八号に掲げる者» w «外国銀行» q)

instance (w : «第十二条の二の事実») (f q : Ref «民法».«人») :
    Decidable («第十二条の二_外国銀行支店と特殊の関係のある者» w f q) := by
  unfold «第十二条の二_外国銀行支店と特殊の関係のある者»; infer_instance

end «銀行法施行令»
