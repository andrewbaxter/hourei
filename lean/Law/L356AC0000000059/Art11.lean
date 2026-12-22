import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art10

/-! # 銀行法 第十一条（他業証券業務等）

銀行が、第十条の規定により営む業務のほか、同条第一項各号に掲げる業務（固有業務）の遂行を
妨げない限度において営むことができる第一号から第四号までの業務を、関係による符号化
（`Horei.Relation`）で符号化する。

読み方:

* 銀行が営む一つの業務は第二条第二十五項の実体 `«業務»`（`Ref «業務»`）であり、第十条と同じ業務を指す。
  第十一条各号の業務であるかは、各号の文言ごとの業務の事実（`«投資助言業務である»` など）で問う（第十条の
  類型 `«業務の類型»` とは別の問いであり、同じ業務が両方に当たり得る。旧符号化の類型 `«第十一条の業務の類型»`
  は「その他」という本文にない値を持つていたので、各号の文言に対応する真偽の事実に改めた。）。
* `«第十一条により営むことができる» w «当該銀行» u` は、銀行（第二条第一項の `«銀行»`）が業務 u を本条により
  営むことができるかを判定する。
* 「同条第一項各号に掲げる業務の遂行を妨げない限度」は不確定概念（`status "open"`）とし、業務の事実として
  問う。
* 第二号・第四号の「前条第二項の規定により営む業務を除く」は、同じ業務について第十条の `«第二項の業務»` で
  判定する（旧符号化は業務を第十条の業務の類型として見たものを別の入力としていたが、業務が実体となり、
  第十条の事実をそのまま用いる。）。
* 他の法令の概念は未符号化であり、業務の事実を読む定義として置く（`PLACEHOLDER`）:
  金融商品取引法第二十八条第六項（投資助言業務）、同法第三十三条第二項各号（有価証券又は取引と
  定める行為）、信託法第三条第三号（自己信託）。国際協力排出削減量は第十条第二項第十四号の括弧書
  （地球温暖化対策の推進に関する法律第二条第八項その他これに類似するもの）による。
* 第四号の「内閣府令で定めるもの」は銀行法施行規則への委任事項であり、`status "delegated"` の入力とする。
-/

-- lint: allow reference 11/1 「同条第一項各号に掲げる業務の遂行を妨げない限度」は固有業務への支障の有無という評価であり、第十条第一項各号の該当性は要件ではない（不確定概念 «固有業務の遂行を妨げない限度»）

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第十一条の判断に必要な、銀行が営む業務に関する事実（第十条の事実を拡張する。）。 -/
@[provision "11/1", situation]
structure «第十一条の事実» extends «第十条の事実» where
  /-- 第一号: 金融商品取引法第二十八条第六項に規定する投資助言業務であるか。 -/
  «投資助言業務である» : Ref «業務» → Bool
  /-- 第二号: 金融商品取引法第三十三条第二項各号に掲げる有価証券又は取引について、同項各号に定める行為を
  行う業務であるか。 -/
  «第三十三条第二項各号に定める行為を行う業務である» : Ref «業務» → Bool
  /-- 第三号: 信託法第三条第三号に掲げる方法（自己信託）によつてする信託に係る事務に関する業務であるか。 -/
  «自己信託に係る事務に関する業務である» : Ref «業務» → Bool
  /-- 第四号: 国際協力排出削減量を取得し、若しくは譲渡することを内容とする契約の締結又はその媒介、
  取次ぎ若しくは代理を行う業務であるか。 -/
  «国際協力排出削減量の契約の締結等を行う業務である» : Ref «業務» → Bool
  /-- 柱書: 第十条第一項各号に掲げる業務（固有業務）の遂行を妨げない限度においてするものか
  （不確定概念）。 -/
  «固有業務の遂行を妨げない限度においてする» : Ref «業務» → Bool
  /-- 第四号: 内閣府令で定めるものに該当するか（委任事項）。 -/
  «第四号の内閣府令で定めるものに該当する» : Ref «業務» → Bool
attribute [provision "11/1/1", term "金融商品取引法第二十八条第六項（通則）に規定する投資助言業務" en "investment advisory business under Article 28(6) of the Financial Instruments and Exchange Act"] «銀行法».«第十一条の事実».«投資助言業務である»
attribute [provision "11/1/2", term "金融商品取引法第三十三条第二項各号（金融機関の有価証券関連業の禁止等）に掲げる有価証券又は取引について、同項各号に定める行為を行う業務" en "business of performing, for the securities or transactions listed in the items of Article 33(2) of the Financial Instruments and Exchange Act, the acts specified in those items"] «銀行法».«第十一条の事実».«第三十三条第二項各号に定める行為を行う業務である»
attribute [provision "11/1/3", term "信託法（平成十八年法律第百八号）第三条第三号（信託の方法）に掲げる方法によつてする信託に係る事務に関する業務" en "business of affairs relating to trusts created by the method in Article 3(iii) of the Trust Act"] «銀行法».«第十一条の事実».«自己信託に係る事務に関する業務である»
attribute [provision "11/1/4", term "国際協力排出削減量を取得し、若しくは譲渡することを内容とする契約の締結又はその媒介、取次ぎ若しくは代理を行う業務" en "business of concluding, or intermediating, brokering or acting as agent for, contracts for acquiring or transferring internationally cooperative emission reductions"] «銀行法».«第十一条の事実».«国際協力排出削減量の契約の締結等を行う業務である»
attribute [provision "11/1", term "同条第一項各号に掲げる業務の遂行を妨げない限度" en "to the extent not impeding the performance of the business listed in the items of paragraph 1 of that Article"] «銀行法».«第十一条の事実».«固有業務の遂行を妨げない限度においてする»
attribute [provision "11/1/4", term "内閣府令で定めるもの" en "one specified by Cabinet Office Order"] «銀行法».«第十一条の事実».«第四号の内閣府令で定めるものに該当する»

/-! ## 参照される未符号化の規定 -/

-- PLACEHOLDER 323AC0000000025:28/6 «投資助言業務»
/-- 第一号: 金融商品取引法第二十八条第六項に規定する投資助言業務（未符号化であり、業務の事実による。）。 -/
@[provision "11/1/1", term "金融商品取引法第二十八条第六項（通則）に規定する投資助言業務"
    en "investment advisory business under Article 28(6) of the Financial Instruments and Exchange Act" status "external"]
def «投資助言業務» (w : «第十一条の事実») (u : Ref «業務») : Prop :=
  w.«投資助言業務である» u = true

instance (w : «第十一条の事実») (u : Ref «業務») : Decidable («投資助言業務» w u) := by
  unfold «投資助言業務»; infer_instance

-- PLACEHOLDER 323AC0000000025:33/2 «金融商品取引法第三十三条第二項各号に定める行為を行う業務»
/-- 第二号: 金融商品取引法第三十三条第二項各号に掲げる有価証券又は取引について、同項各号に定める
行為を行う業務（未符号化であり、業務の事実による。）。 -/
@[provision "11/1/2", term "金融商品取引法第三十三条第二項各号（金融機関の有価証券関連業の禁止等）に掲げる有価証券又は取引について、同項各号に定める行為を行う業務"
    en "business of performing, for the securities or transactions listed in the items of Article 33(2) of the Financial Instruments and Exchange Act, the acts specified in those items"
    status "external"]
def «金融商品取引法第三十三条第二項各号に定める行為を行う業務» (w : «第十一条の事実») (u : Ref «業務») : Prop :=
  w.«第三十三条第二項各号に定める行為を行う業務である» u = true

instance (w : «第十一条の事実») (u : Ref «業務») :
    Decidable («金融商品取引法第三十三条第二項各号に定める行為を行う業務» w u) := by
  unfold «金融商品取引法第三十三条第二項各号に定める行為を行う業務»; infer_instance

-- PLACEHOLDER 418AC0000000108:3/3 «信託法第三条第三号に掲げる方法によつてする信託»
/-- 第三号: 信託法第三条第三号に掲げる方法によつてする信託に係る事務に関する業務（未符号化であり、
業務の事実による。）。 -/
@[provision "11/1/3", term "信託法（平成十八年法律第百八号）第三条第三号（信託の方法）に掲げる方法によつてする信託に係る事務に関する業務"
    en "business of affairs relating to trusts created by the method in Article 3(iii) of the Trust Act" status "external"]
def «自己信託に係る事務に関する業務» (w : «第十一条の事実») (u : Ref «業務») : Prop :=
  w.«自己信託に係る事務に関する業務である» u = true

instance (w : «第十一条の事実») (u : Ref «業務») : Decidable («自己信託に係る事務に関する業務» w u) := by
  unfold «自己信託に係る事務に関する業務»; infer_instance

/-! ## 第一項 -/

/-- 第二号・第四号: 前条第二項の規定により営む業務（第十条第二項各号に掲げる業務その他の銀行業に
付随する業務）に該当する（同じ業務について第十条の事実で判断する。）。 -/
@[provision "11/1/2", term "前条第二項の規定により営む業務" en "business conducted under paragraph 2 of the preceding Article"]
def «前条第二項の規定により営む業務» (w : «第十一条の事実») (u : Ref «業務») : Prop :=
  «第二項の業務» w.«to第十条の事実» u

instance (w : «第十一条の事実») (u : Ref «業務») : Decidable («前条第二項の規定により営む業務» w u) := by
  unfold «前条第二項の規定により営む業務»; infer_instance

/-- 第二号: 金融商品取引法第三十三条第二項各号に掲げる有価証券又は取引について、同項各号に定める
行為を行う業務（前条第二項の規定により営む業務を除く。）。 -/
@[provision "11/1/2", term "金融商品取引法第三十三条第二項各号（金融機関の有価証券関連業の禁止等）に掲げる有価証券又は取引について、同項各号に定める行為を行う業務（前条第二項の規定により営む業務を除く。）" en "the business in item 2, excluding business conducted under paragraph 2 of the preceding Article"]
def «第十一条第二号の業務» (w : «第十一条の事実») (u : Ref «業務») : Prop :=
  unless' («金融商品取引法第三十三条第二項各号に定める行為を行う業務» w u)
    («前条第二項の規定により営む業務» w u)

instance (w : «第十一条の事実») (u : Ref «業務») : Decidable («第十一条第二号の業務» w u) := by
  unfold «第十一条第二号の業務»; infer_instance

/-- 第四号: 内閣府令で定めるもの（委任事項）。 -/
@[provision "11/1/4", term "内閣府令で定めるもの" en "one specified by Cabinet Office Order" status "delegated"]
def «第四号の内閣府令で定めるもの» (w : «第十一条の事実») (u : Ref «業務») : Prop :=
  w.«第四号の内閣府令で定めるものに該当する» u = true

instance (w : «第十一条の事実») (u : Ref «業務») : Decidable («第四号の内閣府令で定めるもの» w u) := by
  unfold «第四号の内閣府令で定めるもの»; infer_instance

/-- 第四号: 国際協力排出削減量を取得し、若しくは譲渡することを内容とする契約の締結又はその媒介、
取次ぎ若しくは代理を行う業務（前条第二項の規定により営む業務を除く。）であつて、内閣府令で
定めるもの。 -/
@[provision "11/1/4", term "国際協力排出削減量を取得し、若しくは譲渡することを内容とする契約の締結又はその媒介、取次ぎ若しくは代理を行う業務（前条第二項の規定により営む業務を除く。）であつて、内閣府令で定めるもの" en "the business in item 4, excluding business conducted under paragraph 2 of the preceding Article, that is specified by Cabinet Office Order"]
def «第十一条第四号の業務» (w : «第十一条の事実») (u : Ref «業務») : Prop :=
  unless' (w.«国際協力排出削減量の契約の締結等を行う業務である» u = true ∧
      «第四号の内閣府令で定めるもの» w u)
    («前条第二項の規定により営む業務» w u)

instance (w : «第十一条の事実») (u : Ref «業務») : Decidable («第十一条第四号の業務» w u) := by
  unfold «第十一条第四号の業務»; infer_instance

/-- 柱書: 同条（第十条）第一項各号に掲げる業務の遂行を妨げない限度（不確定概念）。 -/
@[provision "11/1", term "同条第一項各号に掲げる業務の遂行を妨げない限度" en "to the extent not impeding the performance of core banking business" status "open"]
def «固有業務の遂行を妨げない限度» (w : «第十一条の事実») (u : Ref «業務») : Prop :=
  w.«固有業務の遂行を妨げない限度においてする» u = true

instance (w : «第十一条の事実») (u : Ref «業務») : Decidable («固有業務の遂行を妨げない限度» w u) := by
  unfold «固有業務の遂行を妨げない限度»; infer_instance

/-- 第一項: 次に掲げる業務（第一号から第四号まで）のいずれかである。 -/
@[provision "11/1", term "次に掲げる業務" en "the following business"]
def «第十一条各号の業務» (w : «第十一条の事実») (u : Ref «業務») : Prop :=
  «投資助言業務» w u ∨ «第十一条第二号の業務» w u ∨ «自己信託に係る事務に関する業務» w u ∨
  «第十一条第四号の業務» w u

instance (w : «第十一条の事実») (u : Ref «業務») : Decidable («第十一条各号の業務» w u) := by
  unfold «第十一条各号の業務»; infer_instance

/-- 第一項: 銀行は、前条の規定により営む業務のほか、同条第一項各号に掲げる業務の遂行を妨げない
限度において、次に掲げる業務を行うことができる。銀行「当該銀行」は業務 u を第十一条により営むことが
できる。 -/
@[provision "11/1", term "銀行は、前条の規定により営む業務のほか、同条第一項各号に掲げる業務の遂行を妨げない限度において、次に掲げる業務を行うことができる" en "a bank may, in addition to the business conducted under the preceding Article, carry on the following business to the extent not impeding the performance of the business listed in the items of paragraph 1 of that Article"]
def «第十一条により営むことができる» (w : «第十一条の事実») («当該銀行» : Ref «民法».«人») (u : Ref «業務») :
    Prop :=
  «銀行» w.«to銀行の事実» «当該銀行» ∧ «固有業務の遂行を妨げない限度» w u ∧ «第十一条各号の業務» w u

instance (w : «第十一条の事実») (b : Ref «民法».«人») (u : Ref «業務») :
    Decidable («第十一条により営むことができる» w b u) := by
  unfold «第十一条により営むことができる»; infer_instance

end «銀行法»
