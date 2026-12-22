import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art10
import Law.L356AC0000000059.Art52_2_5
import Law.L357M50000040010.Art14_11_20

/-! # 銀行法施行規則 第三十四条の二の二十六（契約締結前交付書面の記載事項）

法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項第七号（外国銀行代理銀行が特定預金等契約の
締結の代理又は媒介を行うときに、あらかじめ顧客に提供すべき「顧客の判断に影響を及ぼすこととなる重要なものとして
内閣府令で定める事項」）を定める第一号〜第十七号を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 一の特定預金等契約は法第十三条の四の実体 `«銀行法».«第十三条の四の契約»` であり、その当事者（所属外国銀行・顧客）、
  締結の代理又は媒介をする外国銀行代理銀行とその外国銀行代理業務は法第五十二条の二の五の事実が問う。本条の事実は
  その契約についての事実であり、本条の状況 `«第三十四条の二の二十六の事実»` は法第五十二条の二の五の第三十七条の三の
  事実を拡張する。規定は状況と契約を受け取る。参照符号化は一の代理又は媒介に係る提供の記録
  （`«第三十四条の二の二十六の提供する情報»`）と代理又は媒介の取引を別々に受け取つていたが、提供したかは契約ごとの
  事実とした。
* 本条は、法第五十二条の二の五が準用する金融商品取引法第三十七条の三第一項第七号の委任事項に答える。法第五十二条の
  二の五の符号化は、読替え後の規定を法第十三条の四の符号化に読み替えて呼び、同号の事項を提供したかは法第十三条の四の
  `«銀行法».«第十三条の四_第三十七条の三第一項第七号の事項を提供した»` によるので、本条第一項の定義はその委任事項に
  外国銀行代理銀行の場合について答える（`defines part`。銀行自身の場合は第十四条の十一の二十六が答える。）。参照
  符号化の `defines` の先（法第五十二条の二の五の記録の欄）は移行で無くなつた。
* 第十一号の「指標に係る変動を直接の原因として損失が生ずることとなるおそれがある」は、令第四条の五が契約についての
  事実として問う同じ文言の事実（`«第四条の五_指標に係る変動を直接の原因として損失が生ずることとなるおそれがある»`）
  を用いる。第十二号の預入期間を延長する権利を有する特定預金等であるかは、第十四条の十一の二十の契約についての事実
  （`«第十四条の十一の二十_当該銀行が預入期間を延長する権利を有する特定預金等である»`。権利は契約の内容であり、その
  権利を有するのは契約の当事者となる銀行である。）を用いる。そのため本条の状況は第十四条の十一の二十の広告の事実も
  拡張する（第三十四条の五十三の五と同じ。）。
* 第十二号の「当該外国銀行代理銀行の所属外国銀行」であることは、法第五十二条の二の五の
  `«第五十二条の二の五の準用の対象となる取引»`（外国銀行代理銀行が外国銀行代理業務として所属外国銀行を当事者とする
  特定預金等契約の締結の代理又は媒介をする。）による。参照符号化の補助定義 `«第三十四条の二の二十六_外国銀行代理業務»`
  （取引の記録から業務の記録を取り出す。）は不要となつた。
* 第十三号の組み合わされる取引は法第十条の実体 `«銀行法».«取引»` であり、契約ごとにそのすべてを挙げる事実
  （`«第三十四条の二の二十六_特定預金等と組み合わされた取引»`）で導く。取引の区分（有価証券関連デリバティブ取引で
  あるか）は法第十条の `«金融商品取引法上の区分»`、金融等デリバティブ取引は同条の `«金融等デリバティブ取引»` による。
  金融商品取引法の市場デリバティブ取引・外国市場デリバティブ取引（同法第二条第二十一項・第二十三項）、同項第一号に
  掲げる取引及び国債証券等に係るものであるか、並びに先物外国為替取引は、未だ符号化されていないので、一つの入力を読む
  PLACEHOLDER とする。取引についての事実は小さな状況 `«第三十四条の二の二十六の組み合わされる取引の事実»` に置き、
  同じ文言の第十三条の三・第十四条の十一の二十六が拡張できるようにした（施行規則第十三条の六の三も取引の類型として
  市場デリバティブ取引・先物外国為替取引を問うが、同条の類型は特定取引の区分であり、本条の区分（第二条第二十一項
  第一号の取引）と合わないので共有していない。共通の事実とすることが望ましい。）。
* 各号の事項を提供したかは入力とする。条件付きの号（第十一号〜第十四号）は、その条件に当たる場合に限つて提供を
  要する。第十七号「参考となると認められる事項」は判断（open）。
* 預金保険法第五十三条（保険金の支払）は第三号で保険金の支払の対象であるかどうかの「別」を提供する事項として
  名指されるだけであり、本条はその対象であるかを判断しない。
-/


-- lint: allow party 34_2_26/1/12 「当該外国銀行代理銀行の所属外国銀行」であることは法第五十二条の二の五の «第五十二条の二の五の準用の対象となる取引»（外国銀行代理銀行が所属外国銀行を当事者とする契約の締結の代理又は媒介をした）で判断している。第三十四条の二の二十八の «第三十四条の二の二十八_契約の当事者が所属外国銀行である» は同条の契機（金融商品取引法第三十七条の四）についての同じ判断で、本条の事実からは呼べない。

open Horei «銀行法» «銀行法施行令»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第十三号 組み合わされる取引 -/

/-- 第十三号: 特定預金等と組み合わされる取引（法第十条の実体 `«取引»`）に関する事実（法第十条の事実を拡張する。）。 -/
@[provision "34_2_26/1/13", situation]
structure «第三十四条の二の二十六の組み合わされる取引の事実» extends «第十条の事実» where
  /-- 第十三号イ: 市場デリバティブ取引又は外国市場デリバティブ取引（金融商品取引法第二条第二十一項・第二十三項）で
  あるか（同法は未だ符号化されていない。）。 -/
  «第三十四条の二の二十六_市場デリバティブ取引又は外国市場デリバティブ取引である» : Ref «取引» → Bool
  /-- 第十三号ニ・ホ: 金融商品取引法第二条第二十一項第一号に掲げる取引又は外国金融商品市場における同号に掲げる取引と
  類似の取引であるか（同法は未だ符号化されていない。）。 -/
  «第三十四条の二の二十六_第二条第二十一項第一号に掲げる取引又はこれと類似の取引である» : Ref «取引» → Bool
  /-- 第十三号ホ括弧書: 国債証券等及び金融商品取引法第二条第一項第十七号に掲げる有価証券のうち同項第一号の性質を
  有するものに係るものであるか。 -/
  «第三十四条の二の二十六_国債証券等及び第十七号の有価証券のうち第一号の性質を有するものに係る» : Ref «取引» → Bool
  /-- 第十三号ハ: 先物外国為替取引であるか（この府令はこれを定義しない。）。 -/
  «第三十四条の二の二十六_先物外国為替取引である» : Ref «取引» → Bool
attribute [provision "34_2_26/1/13/1", term "市場デリバティブ取引又は外国市場デリバティブ取引" en "market derivative transactions or foreign market derivative transactions (is it one)"] «銀行法施行規則».«第三十四条の二の二十六の組み合わされる取引の事実».«第三十四条の二の二十六_市場デリバティブ取引又は外国市場デリバティブ取引である»
attribute [provision "34_2_26/1/13/5", term "金融商品取引法第二条第二十一項第一号に掲げる取引又は外国金融商品市場における同号に掲げる取引と類似の取引" en "transactions listed in Article 2(21)(i) of the FIEA or similar transactions on a foreign financial instruments market (is it one)"] «銀行法施行規則».«第三十四条の二の二十六の組み合わされる取引の事実».«第三十四条の二の二十六_第二条第二十一項第一号に掲げる取引又はこれと類似の取引である»
attribute [provision "34_2_26/1/13/5", term "国債証券等及び同条第一項第十七号に掲げる有価証券のうち同項第一号の性質を有するものに係る" en "relating to national government bond certificates, etc. and securities under Article 2(1)(xvii) having the nature of item (i) (does it)"] «銀行法施行規則».«第三十四条の二の二十六の組み合わされる取引の事実».«第三十四条の二の二十六_国債証券等及び第十七号の有価証券のうち第一号の性質を有するものに係る»
attribute [provision "34_2_26/1/13/3", term "先物外国為替取引" en "forward foreign exchange transactions (is it one)"] «銀行法施行規則».«第三十四条の二の二十六の組み合わされる取引の事実».«第三十四条の二の二十六_先物外国為替取引である»

-- PLACEHOLDER 323AC0000000025:2/21 «第三十四条の二の二十六_市場デリバティブ取引又は外国市場デリバティブ取引»
/-- 第十三号イ: 市場デリバティブ取引又は外国市場デリバティブ取引（金融商品取引法第二条第二十一項・第二十三項）
である。同法が符号化されるまでは入力による。 -/
@[provision "34_2_26/1/13/1", term "市場デリバティブ取引又は外国市場デリバティブ取引"
    en "market derivative transactions or foreign market derivative transactions" status "external"]
def «第三十四条の二の二十六_市場デリバティブ取引又は外国市場デリバティブ取引»
    (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») : Prop :=
  w.«第三十四条の二の二十六_市場デリバティブ取引又は外国市場デリバティブ取引である» t = true

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の二の二十六_市場デリバティブ取引又は外国市場デリバティブ取引» w t) := by
  unfold «第三十四条の二の二十六_市場デリバティブ取引又は外国市場デリバティブ取引»; infer_instance

-- PLACEHOLDER 323AC0000000025:2/21/1 «第三十四条の二の二十六_第二条第二十一項第一号に掲げる取引又はこれと類似の取引»
/-- 第十三号ホ: 金融商品取引法第二条第二十一項第一号に掲げる取引又は外国金融商品市場における同号に掲げる取引と
類似の取引である（第十三号ニ括弧書も同じものを除く。）。同法が符号化されるまでは入力による。 -/
@[provision "34_2_26/1/13/5", term "金融商品取引法第二条第二十一項第一号に掲げる取引又は外国金融商品市場における同号に掲げる取引と類似の取引"
    en "transactions listed in Article 2(21)(i) of the FIEA or similar transactions on a foreign financial instruments market" status "external"]
def «第三十四条の二の二十六_第二条第二十一項第一号に掲げる取引又はこれと類似の取引»
    (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») : Prop :=
  w.«第三十四条の二の二十六_第二条第二十一項第一号に掲げる取引又はこれと類似の取引である» t = true

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の二の二十六_第二条第二十一項第一号に掲げる取引又はこれと類似の取引» w t) := by
  unfold «第三十四条の二の二十六_第二条第二十一項第一号に掲げる取引又はこれと類似の取引»; infer_instance

-- PLACEHOLDER 323AC0000000025:2/1/17 «第三十四条の二の二十六_国債証券等及び第十七号の有価証券のうち第一号の性質を有するものに係る»
/-- 第十三号ホ括弧書: 国債証券等及び金融商品取引法第二条第一項第十七号に掲げる有価証券のうち同項第一号の性質を
有するものに係るものである。同法が符号化されるまでは入力とする。 -/
@[provision "34_2_26/1/13/5", term "国債証券等及び同条第一項第十七号に掲げる有価証券のうち同項第一号の性質を有するものに係る"
    en "relating to national government bond certificates, etc. and securities under Article 2(1)(xvii) having the nature of item (i)" status "external"]
def «第三十四条の二の二十六_国債証券等及び第十七号の有価証券のうち第一号の性質を有するものに係る»
    (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») : Prop :=
  w.«第三十四条の二の二十六_国債証券等及び第十七号の有価証券のうち第一号の性質を有するものに係る» t = true

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の二の二十六_国債証券等及び第十七号の有価証券のうち第一号の性質を有するものに係る» w t) := by
  unfold «第三十四条の二の二十六_国債証券等及び第十七号の有価証券のうち第一号の性質を有するものに係る»
  infer_instance

/-- 第十三号イ: 市場デリバティブ取引又は外国市場デリバティブ取引（有価証券関連デリバティブ取引に該当するものを
除く。）。有価証券関連デリバティブ取引であるかは法第十条の区分による。 -/
@[provision "34_2_26/1/13/1", term "市場デリバティブ取引又は外国市場デリバティブ取引（有価証券関連デリバティブ取引に該当するものを除く。）"
    en "market derivative transactions or foreign market derivative transactions (excluding those falling under securities-related derivative transactions)"]
def «第三十四条の二の二十六第十三号イの取引» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  «第三十四条の二の二十六_市場デリバティブ取引又は外国市場デリバティブ取引» w t ∧
    ¬ «有価証券関連デリバティブ取引» (w.«金融商品取引法上の区分» t)

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の二の二十六第十三号イの取引» w t) := by
  unfold «第三十四条の二の二十六第十三号イの取引»; infer_instance

/-- 第十三号ロ: 法第十条第二項第十四号に規定する金融等デリバティブ取引。 -/
@[provision "34_2_26/1/13/2", term "法第十条第二項第十四号に規定する金融等デリバティブ取引"
    en "financial derivative transactions, etc. prescribed in Article 10(2)(xiv) of the Act"]
def «第三十四条の二の二十六第十三号ロの取引» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  «金融等デリバティブ取引» w.«to第十条の事実» t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の二の二十六第十三号ロの取引» w t) := by
  unfold «第三十四条の二の二十六第十三号ロの取引»; infer_instance

/-- 第十三号ハ: 先物外国為替取引。この府令も法も定義しない借用概念であり、入力による。 -/
@[provision "34_2_26/1/13/3", term "先物外国為替取引" en "forward foreign exchange transactions"
    status "external"]
def «第三十四条の二の二十六第十三号ハの取引» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  w.«第三十四条の二の二十六_先物外国為替取引である» t = true

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の二の二十六第十三号ハの取引» w t) := by
  unfold «第三十四条の二の二十六第十三号ハの取引»; infer_instance

/-- 第十三号ニ: 有価証券関連デリバティブ取引（金融商品取引法第二条第二十一項第一号に掲げる取引及び外国金融商品
市場における同号に掲げる取引と類似の取引を除く。）。 -/
@[provision "34_2_26/1/13/4", term "有価証券関連デリバティブ取引（金融商品取引法第二条第二十一項第一号に掲げる取引及び外国金融商品市場における同号に掲げる取引と類似の取引を除く。）"
    en "securities-related derivative transactions (excluding transactions listed in Article 2(21)(i) of the FIEA and similar transactions on a foreign financial instruments market)"]
def «第三十四条の二の二十六第十三号ニの取引» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  «有価証券関連デリバティブ取引» (w.«金融商品取引法上の区分» t) ∧
    ¬ «第三十四条の二の二十六_第二条第二十一項第一号に掲げる取引又はこれと類似の取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の二の二十六第十三号ニの取引» w t) := by
  unfold «第三十四条の二の二十六第十三号ニの取引»; infer_instance

/-- 第十三号ホ: 金融商品取引法第二条第二十一項第一号に掲げる取引又は外国金融商品市場における同号に掲げる取引と
類似の取引（国債証券等及び同条第一項第十七号に掲げる有価証券のうち同項第一号の性質を有するものに係るものに
限る。）。 -/
@[provision "34_2_26/1/13/5", term "金融商品取引法第二条第二十一項第一号に掲げる取引又は外国金融商品市場における同号に掲げる取引と類似の取引（国債証券等及び同条第一項第十七号に掲げる有価証券のうち同項第一号の性質を有するものに係るものに限る。）"
    en "transactions listed in Article 2(21)(i) of the FIEA or similar transactions on a foreign financial instruments market (limited to those relating to national government bond certificates, etc. and securities under Article 2(1)(xvii) having the nature of item (i))"]
def «第三十四条の二の二十六第十三号ホの取引» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  «第三十四条の二の二十六_第二条第二十一項第一号に掲げる取引又はこれと類似の取引» w t ∧
    «第三十四条の二の二十六_国債証券等及び第十七号の有価証券のうち第一号の性質を有するものに係る» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の二の二十六第十三号ホの取引» w t) := by
  unfold «第三十四条の二の二十六第十三号ホの取引»; infer_instance

/-- 第十三号: 次に掲げるもの（イ〜ホ）のいずれかに当たる。 -/
@[provision "34_2_26/1/13", term "次に掲げるもの" en "the following"]
def «第三十四条の二の二十六第十三号各号に掲げるもの» (w : «第三十四条の二の二十六の組み合わされる取引の事実»)
    (t : Ref «取引») : Prop :=
  «第三十四条の二の二十六第十三号イの取引» w t ∨ «第三十四条の二の二十六第十三号ロの取引» w t ∨
    «第三十四条の二の二十六第十三号ハの取引» w t ∨ «第三十四条の二の二十六第十三号ニの取引» w t ∨
    «第三十四条の二の二十六第十三号ホの取引» w t

instance (w : «第三十四条の二の二十六の組み合わされる取引の事実») (t : Ref «取引») :
    Decidable («第三十四条の二の二十六第十三号各号に掲げるもの» w t) := by
  unfold «第三十四条の二の二十六第十三号各号に掲げるもの»; infer_instance

/-! ## 契約についての事実 -/

/-- 第一項: 外国銀行代理銀行が一の特定預金等契約の締結の代理又は媒介に際して顧客に提供する情報と、その前提と
なる商品の事実（契約ごと。法第五十二条の二の五の第三十七条の三の事実、第十四条の十一の二十の広告の事実及び
組み合わされる取引の事実を拡張する。）。 -/
@[provision "34_2_26/1", situation]
structure «第三十四条の二の二十六の事実» extends «第五十二条の二の五_第三十七条の三の事実»,
    «第十四条の十一の二十の広告の事実», «第三十四条の二の二十六の組み合わされる取引の事実» where
  /-- 第一号: 当該契約締結前交付書面に記載すべき事項として提供される情報を十分に確認すべき旨を提供したか。 -/
  «第三十四条の二の二十六_情報を十分に確認すべき旨を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第二号: 商品の名称（通称を含む。）を提供したか。 -/
  «第三十四条の二の二十六_商品の名称を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第三号: 預金保険法第五十三条に規定する保険金の支払の対象であるかどうかの別を提供したか。 -/
  «第三十四条の二の二十六_預金保険の保険金の支払の対象であるかどうかの別を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第四号: 受入れの対象となる者の範囲を提供したか。 -/
  «第三十四条の二の二十六_受入れの対象となる者の範囲を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第五号: 預入期間（自動継続扱いの有無を含む。）を提供したか。 -/
  «第三十四条の二の二十六_預入期間を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第六号: 最低預入金額、預入単位その他の預入れに関する事項を提供したか。 -/
  «第三十四条の二の二十六_預入れに関する事項を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第七号: 払戻しの方法を提供したか。 -/
  «第三十四条の二の二十六_払戻しの方法を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第八号: 利息の設定方法、支払方法、計算方法その他の利息に関する事項を提供したか。 -/
  «第三十四条の二の二十六_利息に関する事項を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第九号: 付加することのできる特約に関する事項を提供したか。 -/
  «第三十四条の二の二十六_付加することのできる特約に関する事項を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第十号: 預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）を提供したか。 -/
  «第三十四条の二の二十六_中途解約時の取扱いを提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第十一号イ: 当該指標を提供したか。 -/
  «第三十四条の二の二十六_当該指標を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第十一号ロ: 当該指標に係る変動により損失が生ずるおそれがある理由を提供したか。 -/
  «第三十四条の二の二十六_損失が生ずるおそれがある理由を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第十二号: 当該権利が行使された場合に当該特定預金等の金利が市場金利を下回ることにより顧客に不利となるおそれが
  ある旨を提供したか。 -/
  «第三十四条の二の二十六_延長により顧客に不利となるおそれがある旨を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第十三号: その契約の特定預金等と組み合わされた取引のすべて（組み合わされていなければ空）。 -/
  «第三十四条の二の二十六_特定預金等と組み合わされた取引» : Ref «第十三条の四の契約» → List (Ref «取引»)
  /-- 第十三号: 預入れ時の払込金が満期時に全額返還される保証のない商品であるか。 -/
  «第三十四条の二の二十六_払込金が満期時に全額返還される保証のない» : Ref «第十三条の四の契約» → Bool
  /-- 第十三号: 預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に関する詳細を提供したか。 -/
  «第三十四条の二の二十六_全額返還の保証のないことその他当該商品に関する詳細を提供した» :
    Ref «第十三条の四の契約» → Bool
  /-- 第十四号: 変動金利預金の金利の設定の基準となる指標及び金利の設定の方法が定められているか。 -/
  «第三十四条の二の二十六_変動金利預金の金利の設定の基準及び方法が定められている» : Ref «第十三条の四の契約» → Bool
  /-- 第十四号: 当該基準及び方法並びに金利に関する事項を提供したか。 -/
  «第三十四条の二の二十六_金利の設定の基準及び方法並びに金利に関する事項を提供した» :
    Ref «第十三条の四の契約» → Bool
  /-- 第十五号: 当該特定預金等契約に関する租税の概要を提供したか。 -/
  «第三十四条の二の二十六_租税の概要を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第十六号: 顧客が当該外国銀行代理銀行の所属外国銀行に連絡する方法を提供したか。 -/
  «第三十四条の二の二十六_所属外国銀行に連絡する方法を提供した» : Ref «第十三条の四の契約» → Bool
  /-- 第十七号: その他特定預金等の預入れに関し参考となると認められる事項を提供したか（判断）。 -/
  «第三十四条の二の二十六_参考となると認められる事項を提供した» : Ref «第十三条の四の契約» → Bool
attribute [provision "34_2_26/1/1", term "当該契約締結前交付書面に記載すべき事項として提供される情報を十分に確認すべき旨" en "that the information provided as matters to be stated in the pre-contract document should be fully checked (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_情報を十分に確認すべき旨を提供した»
attribute [provision "34_2_26/1/2", term "商品の名称（通称を含む。）" en "the name of the product (including its common name) (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_商品の名称を提供した»
attribute [provision "34_2_26/1/3", term "預金保険法第五十三条に規定する保険金の支払の対象であるかどうかの別" en "whether it is covered by insurance payments under Article 53 of the Deposit Insurance Act (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_預金保険の保険金の支払の対象であるかどうかの別を提供した»
attribute [provision "34_2_26/1/4", term "受入れの対象となる者の範囲" en "the range of persons from whom deposits are accepted (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_受入れの対象となる者の範囲を提供した»
attribute [provision "34_2_26/1/5", term "預入期間（自動継続扱いの有無を含む。）" en "the deposit period (including whether it is automatically renewed) (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_預入期間を提供した»
attribute [provision "34_2_26/1/6", term "最低預入金額、預入単位その他の預入れに関する事項" en "the minimum deposit amount, deposit unit and other matters concerning deposits (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_預入れに関する事項を提供した»
attribute [provision "34_2_26/1/7", term "払戻しの方法" en "the method of withdrawal (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_払戻しの方法を提供した»
attribute [provision "34_2_26/1/8", term "利息の設定方法、支払方法、計算方法その他の利息に関する事項" en "the method of setting, paying and calculating interest and other matters concerning interest (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_利息に関する事項を提供した»
attribute [provision "34_2_26/1/9", term "付加することのできる特約に関する事項" en "matters concerning special terms that may be added (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_付加することのできる特約に関する事項を提供した»
attribute [provision "34_2_26/1/10", term "預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）" en "the treatment on cancellation before the end of the deposit period (including the method of calculating interest and fees) (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_中途解約時の取扱いを提供した»
attribute [provision "34_2_26/1/11/1", term "当該指標" en "the indicator (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_当該指標を提供した»
attribute [provision "34_2_26/1/11/2", term "当該指標に係る変動により損失が生ずるおそれがある理由" en "the reason fluctuations in the indicator may cause a loss (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_損失が生ずるおそれがある理由を提供した»
attribute [provision "34_2_26/1/12", term "当該権利が行使された場合に当該特定預金等の金利が市場金利を下回ることにより顧客に不利となるおそれがある旨" en "that, if the right is exercised, the interest rate may fall below market rates to the customer's disadvantage (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_延長により顧客に不利となるおそれがある旨を提供した»
attribute [provision "34_2_26/1/13", term "次に掲げるものと特定預金等との組合せ" en "the transactions combined with the specified deposit"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_特定預金等と組み合わされた取引»
attribute [provision "34_2_26/1/13", term "預入れ時の払込金が満期時に全額返還される保証のない商品" en "a product with no guarantee that the amount paid in at deposit will be fully returned at maturity (is it one)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_払込金が満期時に全額返還される保証のない»
attribute [provision "34_2_26/1/13", term "預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に関する詳細" en "that full return at maturity is not guaranteed and other details of the product (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_全額返還の保証のないことその他当該商品に関する詳細を提供した»
attribute [provision "34_2_26/1/14", term "変動金利預金の金利の設定の基準となる指標及び金利の設定の方法が定められている" en "a reference indicator and a method for setting the floating deposit interest rate are set"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_変動金利預金の金利の設定の基準及び方法が定められている»
attribute [provision "34_2_26/1/14", term "当該基準及び方法並びに金利に関する事項" en "the reference, the method and matters concerning the interest rate (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_金利の設定の基準及び方法並びに金利に関する事項を提供した»
attribute [provision "34_2_26/1/15", term "当該特定預金等契約に関する租税の概要" en "an outline of the taxes concerning the specified deposit contract (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_租税の概要を提供した»
attribute [provision "34_2_26/1/16", term "顧客が当該外国銀行代理銀行の所属外国銀行に連絡する方法" en "how the customer contacts the affiliated foreign bank of the foreign bank agency bank (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_所属外国銀行に連絡する方法を提供した»
attribute [provision "34_2_26/1/17", term "その他特定預金等の預入れに関し参考となると認められる事項" en "other matters deemed useful as reference for depositing specified deposits (has it been provided)"] «銀行法施行規則».«第三十四条の二の二十六の事実».«第三十四条の二の二十六_参考となると認められる事項を提供した»

/-! ## 第一号〜第十号 -/

/-- 第一号: 当該契約締結前交付書面に記載すべき事項として提供される情報を十分に確認すべき旨を提供した。 -/
@[provision "34_2_26/1/1", term "当該契約締結前交付書面に記載すべき事項として提供される情報を十分に確認すべき旨"
    en "that the information provided as matters to be stated in the pre-contract document should be fully checked has been provided"]
def «第三十四条の二の二十六第一号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_情報を十分に確認すべき旨を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第一号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第一号の事項を提供した»; infer_instance

/-- 第二号: 商品の名称（通称を含む。）を提供した。 -/
@[provision "34_2_26/1/2", term "商品の名称（通称を含む。）"
    en "the name of the product (including its common name) has been provided"]
def «第三十四条の二の二十六第二号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_商品の名称を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第二号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第二号の事項を提供した»; infer_instance

/-- 第三号: 預金保険法第五十三条に規定する保険金の支払の対象であるかどうかの別を提供した。 -/
@[provision "34_2_26/1/3", term "預金保険法第五十三条に規定する保険金の支払の対象であるかどうかの別"
    en "whether it is covered by insurance payments under Article 53 of the Deposit Insurance Act has been provided"]
def «第三十四条の二の二十六第三号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_預金保険の保険金の支払の対象であるかどうかの別を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第三号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第三号の事項を提供した»; infer_instance

/-- 第四号: 受入れの対象となる者の範囲を提供した。 -/
@[provision "34_2_26/1/4", term "受入れの対象となる者の範囲"
    en "the range of persons from whom deposits are accepted has been provided"]
def «第三十四条の二の二十六第四号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_受入れの対象となる者の範囲を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第四号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第四号の事項を提供した»; infer_instance

/-- 第五号: 預入期間（自動継続扱いの有無を含む。）を提供した。 -/
@[provision "34_2_26/1/5", term "預入期間（自動継続扱いの有無を含む。）"
    en "the deposit period (including whether it is automatically renewed) has been provided"]
def «第三十四条の二の二十六第五号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_預入期間を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第五号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第五号の事項を提供した»; infer_instance

/-- 第六号: 最低預入金額、預入単位その他の預入れに関する事項を提供した。 -/
@[provision "34_2_26/1/6", term "最低預入金額、預入単位その他の預入れに関する事項"
    en "the minimum deposit amount, deposit unit and other matters concerning deposits has been provided"]
def «第三十四条の二の二十六第六号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_預入れに関する事項を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第六号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第六号の事項を提供した»; infer_instance

/-- 第七号: 払戻しの方法を提供した。 -/
@[provision "34_2_26/1/7", term "払戻しの方法"
    en "the method of withdrawal has been provided"]
def «第三十四条の二の二十六第七号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_払戻しの方法を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第七号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第七号の事項を提供した»; infer_instance

/-- 第八号: 利息の設定方法、支払方法、計算方法その他の利息に関する事項を提供した。 -/
@[provision "34_2_26/1/8", term "利息の設定方法、支払方法、計算方法その他の利息に関する事項"
    en "the method of setting, paying and calculating interest and other matters concerning interest has been provided"]
def «第三十四条の二の二十六第八号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_利息に関する事項を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第八号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第八号の事項を提供した»; infer_instance

/-- 第九号: 付加することのできる特約に関する事項を提供した。 -/
@[provision "34_2_26/1/9", term "付加することのできる特約に関する事項"
    en "matters concerning special terms that may be added has been provided"]
def «第三十四条の二の二十六第九号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_付加することのできる特約に関する事項を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第九号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第九号の事項を提供した»; infer_instance

/-- 第十号: 預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）を提供した。 -/
@[provision "34_2_26/1/10", term "預入期間の中途での解約時の取扱い（利息及び手数料の計算方法を含む。）"
    en "the treatment on cancellation before the end of the deposit period (including the method of calculating interest and fees) has been provided"]
def «第三十四条の二の二十六第十号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_中途解約時の取扱いを提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第十号の事項を提供した»; infer_instance

/-! ## 第十一号〜第十四号（条件付きの事項） -/

/-- 第十一号: 顧客が行う特定預金等契約の締結について金利、通貨の価格、金融商品市場における相場その他の指標に係る
変動を直接の原因として損失が生ずることとなるおそれがある場合（令第四条の五の契約についての同じ事実による。）。 -/
@[provision "34_2_26/1/11", term "顧客が行う特定預金等契約の締結について金利、通貨の価格、金融商品市場における相場その他の指標に係る変動を直接の原因として損失が生ずることとなるおそれがある" en "carries a risk of loss directly caused by fluctuations in interest rates, currency prices, market prices or other indicators"]
def «第三十四条の二の二十六第十一号の場合» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第四条の五_指標に係る変動を直接の原因として損失が生ずることとなるおそれがある» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十一号の場合» w c) := by
  unfold «第三十四条の二の二十六第十一号の場合»; infer_instance

/-- 第十一号イ: 当該指標を提供した。 -/
@[provision "34_2_26/1/11/1", term "当該指標"
    en "the indicator has been provided"]
def «第三十四条の二の二十六第十一号イの事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_当該指標を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十一号イの事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第十一号イの事項を提供した»; infer_instance

/-- 第十一号ロ: 当該指標に係る変動により損失が生ずるおそれがある理由を提供した。 -/
@[provision "34_2_26/1/11/2", term "当該指標に係る変動により損失が生ずるおそれがある理由"
    en "the reason fluctuations in the indicator may cause a loss has been provided"]
def «第三十四条の二の二十六第十一号ロの事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_損失が生ずるおそれがある理由を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十一号ロの事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第十一号ロの事項を提供した»; infer_instance

/-- 第十一号: そのおそれがある場合にあつては、次に掲げる事項（イ 当該指標、ロ 損失が生ずるおそれがある理由）を
提供した。おそれがなければ提供を要しない。 -/
@[provision "34_2_26/1/11", term "顧客が行う特定預金等契約の締結について金利、通貨の価格、金融商品市場における相場その他の指標に係る変動を直接の原因として損失が生ずることとなるおそれがある場合にあつては、次に掲げる事項"
    en "where the customer's conclusion of a specified deposit contract carries a risk of loss directly caused by fluctuations in interest rates, currency prices, market prices or other indicators, the following matters (have been provided)"]
def «第三十四条の二の二十六第十一号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  «第三十四条の二の二十六第十一号の場合» w «特定預金等契約» →
    «第三十四条の二の二十六第十一号イの事項を提供した» w «特定預金等契約» ∧
      «第三十四条の二の二十六第十一号ロの事項を提供した» w «特定預金等契約»

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十一号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第十一号の事項を提供した»; infer_instance

/-- 第十二号: 当該外国銀行代理銀行の所属外国銀行が預入期間を延長する権利を有する特定預金等である（外国銀行代理
銀行が外国銀行代理業務として所属外国銀行を当事者とする契約の締結の代理又は媒介をし（法第五十二条の二の五）、
契約の特定預金等について契約の当事者となる所属外国銀行がその権利を有する（第十四条の十一の二十の契約についての
事実）。）。 -/
@[provision "34_2_26/1/12", term "当該外国銀行代理銀行の所属外国銀行が預入期間を延長する権利を有する特定預金等" en "a specified deposit for which the affiliated foreign bank has the right to extend the deposit period"]
def «第三十四条の二の二十六第十二号の特定預金等» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  «第五十二条の二の五の準用の対象となる取引» w.«to第五十二条の二の五の代理又は媒介の事実» «特定預金等契約» ∧
    w.«第十四条の十一の二十_当該銀行が預入期間を延長する権利を有する特定預金等である» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十二号の特定預金等» w c) := by
  unfold «第三十四条の二の二十六第十二号の特定預金等»; infer_instance

/-- 第十二号: そのような特定預金等にあつては、当該権利が行使された場合に当該特定預金等の金利が市場金利を下回る
ことにより顧客に不利となるおそれがある旨を提供した。 -/
@[provision "34_2_26/1/12", term "当該外国銀行代理銀行の所属外国銀行が預入期間を延長する権利を有する特定預金等にあつては、当該権利が行使された場合に当該特定預金等の金利が市場金利を下回ることにより顧客に不利となるおそれがある旨"
    en "for a specified deposit for which the affiliated foreign bank has the right to extend the deposit period, that the interest rate may fall below market rates to the customer's disadvantage if the right is exercised (has been provided)"]
def «第三十四条の二の二十六第十二号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  «第三十四条の二の二十六第十二号の特定預金等» w «特定預金等契約» →
    w.«第三十四条の二の二十六_延長により顧客に不利となるおそれがある旨を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十二号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第十二号の事項を提供した»; infer_instance

/-- 第十三号: 次に掲げるもの（イ〜ホ）と特定預金等との組合せによる預入れ時の払込金が満期時に全額返還される保証の
ない商品を取り扱う場合。 -/
@[provision "34_2_26/1/13", term "次に掲げるものと特定預金等との組合せによる預入れ時の払込金が満期時に全額返還される保証のない商品を取り扱う"
    en "handles a product combining any of the following with a specified deposit for which full return at maturity of the amount paid in at deposit is not guaranteed"]
def «第三十四条の二の二十六第十三号の場合» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  (∃ t ∈ w.«第三十四条の二の二十六_特定預金等と組み合わされた取引» «特定預金等契約»,
      «第三十四条の二の二十六第十三号各号に掲げるもの» w.«to第三十四条の二の二十六の組み合わされる取引の事実» t) ∧
    w.«第三十四条の二の二十六_払込金が満期時に全額返還される保証のない» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十三号の場合» w c) := by
  unfold «第三十四条の二の二十六第十三号の場合»; infer_instance

/-- 第十三号: その場合には、預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に関する詳細を
提供した。 -/
@[provision "34_2_26/1/13", term "次に掲げるものと特定預金等との組合せによる預入れ時の払込金が満期時に全額返還される保証のない商品を取り扱う場合には、預入れ時の払込金が満期時に全額返還される保証のないことその他当該商品に関する詳細"
    en "where such a product is handled, that full return at maturity is not guaranteed and other details of the product (have been provided)"]
def «第三十四条の二の二十六第十三号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  «第三十四条の二の二十六第十三号の場合» w «特定預金等契約» →
    w.«第三十四条の二の二十六_全額返還の保証のないことその他当該商品に関する詳細を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十三号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第十三号の事項を提供した»; infer_instance

/-- 第十四号: 変動金利預金の金利の設定の基準となる指標及び金利の設定の方法が定められている場合にあつては、当該基準
及び方法並びに金利に関する事項を提供した。 -/
@[provision "34_2_26/1/14", term "変動金利預金の金利の設定の基準となる指標及び金利の設定の方法が定められている場合にあつては、当該基準及び方法並びに金利に関する事項"
    en "where a reference indicator and a method for setting the floating deposit interest rate are set, the reference, the method and matters concerning the interest rate (have been provided)"]
def «第三十四条の二の二十六第十四号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_変動金利預金の金利の設定の基準及び方法が定められている» «特定預金等契約» = true →
    w.«第三十四条の二の二十六_金利の設定の基準及び方法並びに金利に関する事項を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十四号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第十四号の事項を提供した»; infer_instance

/-! ## 第十五号〜第十七号 -/

/-- 第十五号: 当該特定預金等契約に関する租税の概要を提供した。 -/
@[provision "34_2_26/1/15", term "当該特定預金等契約に関する租税の概要"
    en "an outline of the taxes concerning the specified deposit contract has been provided"]
def «第三十四条の二の二十六第十五号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_租税の概要を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十五号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第十五号の事項を提供した»; infer_instance

/-- 第十六号: 顧客が当該外国銀行代理銀行の所属外国銀行に連絡する方法を提供した。 -/
@[provision "34_2_26/1/16", term "顧客が当該外国銀行代理銀行の所属外国銀行に連絡する方法"
    en "how the customer contacts the affiliated foreign bank of the foreign bank agency bank has been provided"]
def «第三十四条の二の二十六第十六号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_所属外国銀行に連絡する方法を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十六号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第十六号の事項を提供した»; infer_instance

/-- 第十七号: その他特定預金等の預入れに関し参考となると認められる事項を提供した（何が参考となると認められるかは
判断に委ねられる。）。 -/
@[provision "34_2_26/1/17", term "その他特定預金等の預入れに関し参考となると認められる事項"
    en "other matters deemed useful as reference for depositing specified deposits" status "open"]
def «第三十四条の二の二十六第十七号の事項を提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  w.«第三十四条の二の二十六_参考となると認められる事項を提供した» «特定預金等契約» = true

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六第十七号の事項を提供した» w c) := by
  unfold «第三十四条の二の二十六第十七号の事項を提供した»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項第七号に規定する内閣府令で定める
事項は、次に掲げる事項（第一号〜第十七号）とする。それらをすべて提供した（条件付きの号は、その条件に当たる場合に
限る。）。 -/
@[provision "34_2_26/1", term "法第五十二条の二の五において準用する金融商品取引法第三十七条の三第一項第七号に規定する内閣府令で定める事項は、次に掲げる事項とする" en "the matters specified by Cabinet Office Order under Article 37-3(1)(vii) of the FIEA as applied mutatis mutandis by Article 52-2-5 of the Act are the following (all have been provided): matters to be provided before conclusion of a specified deposit contract (foreign bank agency bank)", defines part «銀行法».«第十三条の四_第三十七条の三第一項第七号の事項を提供した»]
def «第三十四条の二の二十六の内閣府令で定める事項をすべて提供した» (w : «第三十四条の二の二十六の事実»)
    («特定預金等契約» : Ref «第十三条の四の契約») : Prop :=
  «第三十四条の二の二十六第一号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第二号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第三号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第四号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第五号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第六号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第七号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第八号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第九号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第十号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第十一号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第十二号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第十三号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第十四号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第十五号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第十六号の事項を提供した» w «特定預金等契約» ∧
  «第三十四条の二の二十六第十七号の事項を提供した» w «特定預金等契約»

instance (w : «第三十四条の二の二十六の事実») (c : Ref «第十三条の四の契約») :
    Decidable («第三十四条の二の二十六の内閣府令で定める事項をすべて提供した» w c) := by
  unfold «第三十四条の二の二十六の内閣府令で定める事項をすべて提供した»; infer_instance

end «銀行法施行規則»
