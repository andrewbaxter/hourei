import Horei
import Law.L357CO0000000040.Art4
import Law.L357M50000040010.Art1_5

/-! # 銀行法施行規則 第十三条の九（当該同一人自身を合算子法人等とする法人等に準ずる者）

銀行法施行令第四条第一項第一号ロの「当該同一人自身を合算子法人等とする法人等に準ずる者として内閣府令で定める者」を
定める。同令の `«銀行法施行令».«合算子法人等とする法人等に準ずる者»` は（準ずる者, 同一人自身）についての委任事項の
事実を読む定義であり、本条の判断 `«第十三条の九_合算子法人等とする法人等に準ずる者»` がそれに答える（`defines`）。

* 本条の者は、(a) 会社である同一人自身、又は (b) 当該同一人自身を合算子法人等（令第四条第二項。
  `«銀行法施行令».«合算子法人等»`）とする法人等（令第四条の `«銀行法施行令».«第四条の法人等»`。当該同一人自身又は
  当該法人等が連結財務諸表提出会社に該当する場合に限る。）の親会社（財務諸表等規則第八条第三項）である。ただし、
  当該同一人自身が連結財務諸表提出会社である場合の、当該同一人自身を合算子法人等とする法人等は親会社から除かれる。
  括弧書の「（当該同一人自身又は当該法人等が連結財務諸表提出会社に該当する場合に限る。）」は (b) の法人等に係る。
* 連結財務諸表提出会社（連結財務諸表規則第二条第一号）は第十三条の十の PLACEHOLDER
  `«第十三条の十の連結財務諸表提出会社»` を、財務諸表等規則第八条第三項の子会社は第一条の五の PLACEHOLDER
  `«第一条の五_財務諸表等規則第八条第三項の子会社»` を呼ぶ。親会社は、q を会社とし t を会社等とする関係の別が
  子会社であることとする（財務諸表等規則第八条第三項は親会社と子会社を一の関係の両端として定める。）。

読み方（関係による符号化。`Horei.Relation`）:

* 同一人自身、法人等、親会社はいずれも人（`Ref «民法».«人»`）である。本条は新たな事実を問わない。判断に用いる
  事実はすべて第一条の五の状況 `«第一条の五の事実»`（令第四条の `«受信合算対象者の判断の事実»` と第十三条の十の
  事実を含む。）にあり、規定はその状況を受け取る。旧符号化の番号による参照（`«関係者»`、会社等ごとの事実の記録
  `«第一条の五_会社の事実»` とその検索 `«第十三条の九_会社等の事実»`、本条の事実の構造）はなくなつた。
* (b) の法人等 t は、この状況の人（`«この状況の人»`。挙げたものがすべてである。）から探す。
  `«第十三条の九_合算子法人等とする法人等に準ずる者» w 同一人自身 者` は、者が同一人自身について本条の者に当たるかを
  問う。
-/

-- lint: allow party 13_9/1 本条の「内閣府令で定める者」は令第四条第一項第一号ロに規定する者であり、本条自身がそれを定める（`defines «銀行法施行令».«合算子法人等とする法人等に準ずる者»`）。«第五十二条の二の外国銀行グループに属する内閣府令で定める者» は法第五十二条の二の別の委任事項で、本条とは無関係。
open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 参照される定義 -/

/-- 第一項括弧書: その者が連結財務諸表提出会社（連結財務諸表規則第二条第一号に規定する者）に該当する（第十三条の
十の定義による。）。 -/
@[provision "13_9/1", term "連結財務諸表提出会社（連結財務諸表規則第二条第一号に規定する者をいう。以下この条、次条第一号及び第十三条の十一第一項第一号において同じ。）に該当する"
    en "falls under a consolidated financial statements submitting company (a person specified in Article 2(i) of the Consolidated Financial Statements Regulation; the same applies hereinafter in this Article, item (i) of the following Article and Article 13-11(1)(i))"]
def «第十三条の九_連結財務諸表提出会社に該当する» (w : «第一条の五の事実») («法人等» : Ref «民法».«人») : Prop :=
  «第十三条の十の連結財務諸表提出会社» w.«to第十三条の十の事実» «法人等»

instance (w : «第一条の五の事実») (p : Ref «民法».«人») :
    Decidable («第十三条の九_連結財務諸表提出会社に該当する» w p) := by
  unfold «第十三条の九_連結財務諸表提出会社に該当する»; infer_instance

/-- 第一項括弧書: 親会社が会社等の親会社（財務諸表等規則第八条第三項に規定する親会社。会社等の意思決定機関を支配
している会社等）である。会社等が親会社の子会社（同項）であることによる。 -/
@[provision "13_9/1", term "財務諸表等規則第八条第三項に規定する親会社"
    en "parent company specified in Article 8(3) of the Financial Statements Regulation"]
def «第十三条の九_財務諸表等規則第八条第三項の親会社» (w : «第一条の五の事実»)
    («会社等» «親会社» : Ref «民法».«人») : Prop :=
  «第一条の五_財務諸表等規則第八条第三項の子会社» w «親会社» «会社等»

instance (w : «第一条の五の事実») (t q : Ref «民法».«人») :
    Decidable («第十三条の九_財務諸表等規則第八条第三項の親会社» w t q) := by
  unfold «第十三条の九_財務諸表等規則第八条第三項の親会社»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 当該同一人自身を合算子法人等（令第四条第二項）とする法人等（当該同一人自身又は当該法人等が
連結財務諸表提出会社に該当する場合に限る。）。 -/
@[provision "13_9/1", term "当該同一人自身を合算子法人等（同条第二項に規定する合算子法人等をいう。以下この条において同じ。）とする法人等（当該同一人自身又は当該法人等が連結財務諸表提出会社（連結財務諸表規則第二条第一号に規定する者をいう。以下この条、次条第一号及び第十三条の十一第一項第一号において同じ。）に該当する場合に限る。）"
    en "a juridical person, etc. which has the same person itself as its aggregated subsidiary, etc. (aggregated subsidiary, etc. as specified in paragraph (2) of that Article; the same applies hereinafter in this Article) (limited to cases where the same person itself or the juridical person, etc. falls under a consolidated financial statements submitting company (...))"]
def «第十三条の九_同一人自身を合算子法人等とする法人等» (w : «第一条の五の事実»)
    («同一人自身» «法人等» : Ref «民法».«人») : Prop :=
  «銀行法施行令».«第四条の法人等» w.«to受信合算対象者の判断の事実» «法人等» ∧
  «銀行法施行令».«合算子法人等» w.«to受信合算対象者の判断の事実» «法人等» «同一人自身» ∧
  («第十三条の九_連結財務諸表提出会社に該当する» w «同一人自身» ∨
    «第十三条の九_連結財務諸表提出会社に該当する» w «法人等»)

instance (w : «第一条の五の事実») (s t : Ref «民法».«人») :
    Decidable («第十三条の九_同一人自身を合算子法人等とする法人等» w s t) := by
  unfold «第十三条の九_同一人自身を合算子法人等とする法人等»; infer_instance

/-- 第一項: 親会社から除かれる者: 当該同一人自身（連結財務諸表提出会社に限る。）を合算子法人等とする法人等。 -/
@[provision "13_9/1", term "当該同一人自身（連結財務諸表提出会社に限る。）を合算子法人等とする法人等"
    en "a juridical person, etc. which has the same person itself (limited to a consolidated financial statements submitting company) as its aggregated subsidiary, etc."]
def «第十三条の九_親会社から除かれる法人等» (w : «第一条の五の事実») («同一人自身» «法人等» : Ref «民法».«人») :
    Prop :=
  «第十三条の九_連結財務諸表提出会社に該当する» w «同一人自身» ∧
  «銀行法施行令».«第四条の法人等» w.«to受信合算対象者の判断の事実» «法人等» ∧
  «銀行法施行令».«合算子法人等» w.«to受信合算対象者の判断の事実» «法人等» «同一人自身»

instance (w : «第一条の五の事実») (s q : Ref «民法».«人») :
    Decidable («第十三条の九_親会社から除かれる法人等» w s q) := by
  unfold «第十三条の九_親会社から除かれる法人等»; infer_instance

/-- 第一項: 令第四条第一項第一号ロに規定する内閣府令で定める者は、会社である同一人自身（同項に規定する同一人
自身）又は当該同一人自身を合算子法人等とする法人等（当該同一人自身又は当該法人等が連結財務諸表提出会社に該当する
場合に限る。）の親会社（財務諸表等規則第八条第三項に規定する親会社をいい、当該同一人自身（連結財務諸表提出会社に
限る。）を合算子法人等とする法人等を除く。）とする。者がその者である。 -/
@[provision "13_9/1", term "令第四条第一項第一号ロに規定する内閣府令で定める者は、会社である同一人自身（同項に規定する同一人自身をいう。）又は当該同一人自身を合算子法人等（同条第二項に規定する合算子法人等をいう。以下この条において同じ。）とする法人等（当該同一人自身又は当該法人等が連結財務諸表提出会社（連結財務諸表規則第二条第一号に規定する者をいう。以下この条、次条第一号及び第十三条の十一第一項第一号において同じ。）に該当する場合に限る。）の親会社（財務諸表等規則第八条第三項に規定する親会社をいい、当該同一人自身（連結財務諸表提出会社に限る。）を合算子法人等とする法人等を除く。）とする"
    en "The person specified by Cabinet Office Ordinance as provided in Article 4(1)(i)(b) of the Order is the parent company (the parent company specified in Article 8(3) of the Financial Statements Regulation, excluding a juridical person, etc. which has the same person itself (limited to a consolidated financial statements submitting company) as its aggregated subsidiary, etc.) of the same person itself being a company or of a juridical person, etc. which has the same person itself as its aggregated subsidiary, etc. (limited to cases where either falls under a consolidated financial statements submitting company)", defines «銀行法施行令».«合算子法人等とする法人等に準ずる者»]
def «第十三条の九_合算子法人等とする法人等に準ずる者» (w : «第一条の五の事実») («同一人自身» «者» : Ref «民法».«人») :
    Prop :=
  ((«会社» w.«to人及び法人の事実» «同一人自身» ∧
      «第十三条の九_財務諸表等規則第八条第三項の親会社» w «同一人自身» «者») ∨
    ∃ t ∈ w.«この状況の人»,
      «第十三条の九_同一人自身を合算子法人等とする法人等» w «同一人自身» t ∧
        «第十三条の九_財務諸表等規則第八条第三項の親会社» w t «者») ∧
  ¬ «第十三条の九_親会社から除かれる法人等» w «同一人自身» «者»

instance (w : «第一条の五の事実») (s q : Ref «民法».«人») :
    Decidable («第十三条の九_合算子法人等とする法人等に準ずる者» w s q) := by
  unfold «第十三条の九_合算子法人等とする法人等に準ずる者»; infer_instance

end «銀行法施行規則»
