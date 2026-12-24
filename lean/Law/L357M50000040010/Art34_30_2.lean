import Horei
import Law.L356AC0000000059.Art2
import Law.L357CO0000000040.Art16_2_4

/-! # 銀行法施行規則 第三十四条の三十の二（資産の額等）

銀行法施行令第十六条の二の四第一項第二号イの「内閣府令で定める額」（承継債務額・承継資産額）を定める。
同号イの `«銀行法施行令».«第十六条の二の四_承継債務額»`・`«第十六条の二の四_承継資産額»` は本条を待つ
委任の定義（入力を読む）であり、本条の `«第三十四条の三十の二_承継債務額»`・
`«第三十四条の三十の二_承継資産額»` がそれを置き換えるものである。

* 第一項（承継債務額）: 吸収分割の直後の貸借対照表の負債の部に計上すべき額から、会社法第七百九十五条第二項
  第二号の株式等のうち社債（吸収分割の直前に当該銀行持株会社が有していた社債を除く。）につき会計帳簿に付す
  べき額を減じた額（第一号）から、直前の負債の部に計上すべき額（第二号）を減じた額。
* 第二項（承継資産額）: 直後の資産の部に計上すべき額（第一号）から、直前の資産の部に計上すべき額から同号の
  金銭等（株式等のうち直前に当該銀行持株会社が有していた社債を含む。）の帳簿価額を減じた額（第二号）を
  減じた額。
* 第三項: 当該銀行持株会社が連結配当規制適用会社であり、吸収分割会社がその子会社であるときは、承継資産額は
  第一項の額と第二項の額のうちいずれか高い額。

額は負になりうるので `Int`（円）で計算する。

読み方（関係による符号化。`Horei.Relation`）:

* 会社分割は法第五十二条の三十五・施行令第十六条の二の四の実体 `«会社分割等»`、当該銀行持株会社と吸収分割会社は
  人（`Ref «民法».«人»`）である。状況 `«第三十四条の三十の二の事実»` は施行令第十六条の二の四の
  `«第十六条の二の四の事実»` を拡張し、貸借対照表の各額はその会社分割とその銀行持株会社についての事実とする
  （旧符号化は当該銀行持株会社・吸収分割会社を記録として持ち、額を一つの記録に置いた。）。
* 交付する金銭等の一つ一つは施行令第十六条の二の四の実体 `«第十六条の二の四の交付する金銭等»` であり、その一覧、
  帳簿価額（社債にあつては会計帳簿に付すべき額）、株式等に当たるかは同条の事実による。株式等に当たるものに
  限つて、社債であるか、直前に当該銀行持株会社が有していた社債であるかを金銭等の事実（Bool）として問う。
* 吸収分割会社（会社法第七百五十八条第一号: 吸収分割をする会社）は会社分割の事実
  （`«第三十四条の三十の二_吸収分割会社»`）とする。当該銀行持株会社であるか、吸収分割会社がその子会社であるかは、
  吸収分割の直前の世界（`«行為の前»`、法第二条の `«持株会社の事実»`）で法第二条の `«銀行持株会社»`・`«子会社»`
  により判断する。
* 連結配当規制適用会社（会社計算規則第二条第三項第五十五号）は未符号化であり、当該銀行持株会社についての一つの
  入力を読む外部の定義とする（PLACEHOLDER）。 -/



open Horei «銀行法» «銀行法施行令»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第三十四条の三十の二: 当該銀行持株会社が吸収分割により吸収分割会社の事業の一部を承継する場合に、
承継債務額及び承継資産額を算定するための事実（施行令第十六条の二の四の事実を拡張する。額はいずれも円）。 -/
@[provision "34_30_2", situation]
structure «第三十四条の三十の二の事実» extends «第十六条の二の四の事実» where
  /-- 吸収分割会社（会社法第七百五十八条第一号に規定する吸収分割をする会社）。 -/
  «第三十四条の三十の二_吸収分割会社» : Ref «会社分割等» → Ref «民法».«人»
  /-- その者が連結配当規制適用会社（会社計算規則第二条第三項第五十五号）であるか。 -/
  «第三十四条の三十の二_連結配当規制適用会社である» : Ref «民法».«人» → Bool
  /-- 吸収分割の直後に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の
  負債の部に計上すべき額。 -/
  «吸収分割の直後の貸借対照表の負債の部に計上すべき額» :
    («会社分割» : Ref «会社分割等») → («銀行持株会社» : Ref «民法».«人») → Nat
  /-- 吸収分割の直前に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の
  負債の部に計上すべき額。 -/
  «吸収分割の直前の貸借対照表の負債の部に計上すべき額» :
    («会社分割» : Ref «会社分割等») → («銀行持株会社» : Ref «民法».«人») → Nat
  /-- 吸収分割の直後に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の
  資産の部に計上すべき額。 -/
  «吸収分割の直後の貸借対照表の資産の部に計上すべき額» :
    («会社分割» : Ref «会社分割等») → («銀行持株会社» : Ref «民法».«人») → Nat
  /-- 吸収分割の直前に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の
  資産の部に計上すべき額。 -/
  «吸収分割の直前の貸借対照表の資産の部に計上すべき額» :
    («会社分割» : Ref «会社分割等») → («銀行持株会社» : Ref «民法».«人») → Nat
  /-- 交付する金銭等が社債であるか。 -/
  «第三十四条の三十の二_社債である» : Ref «第十六条の二の四の交付する金銭等» → Bool
  /-- 交付する金銭等が吸収分割の直前に当該銀行持株会社が有していた社債であるか。 -/
  «第三十四条の三十の二_直前に有していた社債である» : Ref «第十六条の二の四の交付する金銭等» → Bool
attribute [provision "34_30_2/1/1", term "社債" context "株式等（社債（吸収分割" en "bonds"] «銀行法施行規則».«第三十四条の三十の二の事実».«第三十四条の三十の二_社債である»
attribute [provision "34_30_2/1/1", term "吸収分割の直前に当該銀行持株会社が有していた社債" en "bonds held by the bank holding company immediately before the absorption-type split"] «銀行法施行規則».«第三十四条の三十の二の事実».«第三十四条の三十の二_直前に有していた社債である»
attribute [provision "34_30_2/3", term "吸収分割会社（会社法第七百五十八条第一号に規定する吸収分割会社をいう。）" en "splitting company in an absorption-type split (meaning the splitting company in an absorption-type split prescribed in Article 758, item (i) of the Companies Act)"] «銀行法施行規則».«第三十四条の三十の二の事実».«第三十四条の三十の二_吸収分割会社»
attribute [provision "34_30_2/3", term "連結配当規制適用会社" en "company subject to consolidated dividend regulation"] «銀行法施行規則».«第三十四条の三十の二の事実».«第三十四条の三十の二_連結配当規制適用会社である»
attribute [provision "34_30_2/1/1", term "吸収分割の直後に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の負債の部に計上すべき額" en "amount to be recorded in the liabilities section of the balance sheet if prepared immediately after the absorption-type split"] «銀行法施行規則».«第三十四条の三十の二の事実».«吸収分割の直後の貸借対照表の負債の部に計上すべき額»
attribute [provision "34_30_2/1/2", term "吸収分割の直前に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の負債の部に計上すべき額" en "amount to be recorded in the liabilities section of the balance sheet if prepared immediately before the absorption-type split"] «銀行法施行規則».«第三十四条の三十の二の事実».«吸収分割の直前の貸借対照表の負債の部に計上すべき額»
attribute [provision "34_30_2/2/1", term "吸収分割の直後に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の資産の部に計上すべき額" en "amount to be recorded in the assets section of the balance sheet if prepared immediately after the absorption-type split"] «銀行法施行規則».«第三十四条の三十の二の事実».«吸収分割の直後の貸借対照表の資産の部に計上すべき額»
attribute [provision "34_30_2/2/2", term "吸収分割の直前に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の資産の部に計上すべき額" en "amount to be recorded in the assets section of the balance sheet if prepared immediately before the absorption-type split"] «銀行法施行規則».«第三十四条の三十の二の事実».«吸収分割の直前の貸借対照表の資産の部に計上すべき額»

/-! ## 他の法令の概念 -/

-- PLACEHOLDER 418M60000010013:2/3/55 «第三十四条の三十の二_連結配当規制適用会社»
/-- 連結配当規制適用会社（会社計算規則第二条第三項第五十五号: 分配可能額の算定につき同規則第百五十八条
第四号の規定を適用する旨を計算書類の作成に際して定めた株式会社（連結計算書類を作成しているものに限る。））。
同規則が符号化されるまでは入力とする。 -/
@[provision "34_30_2/3", term "連結配当規制適用会社" en "company subject to consolidated dividend regulation"
    status "external"]
def «第三十四条の三十の二_連結配当規制適用会社» (w : «第三十四条の三十の二の事実»)
    («銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«第三十四条の三十の二_連結配当規制適用会社である» «銀行持株会社» = true

instance (w : «第三十四条の三十の二の事実») (p : Ref «民法».«人») :
    Decidable («第三十四条の三十の二_連結配当規制適用会社» w p) := by
  unfold «第三十四条の三十の二_連結配当規制適用会社»; infer_instance

/-! ## 第一項 承継債務額 -/

/-- 第一項第一号括弧書: 会社法第七百九十五条第二項第二号の株式等のうち社債（吸収分割の直前に当該銀行持株
会社が有していた社債を除く。）に限る。 -/
@[provision "34_30_2/1/1", term "会社法第七百九十五条第二項第二号の株式等（社債（吸収分割の直前に当該銀行持株会社が有していた社債を除く。）に限る。）"
    en "shares, etc. under Article 795, paragraph (2), item (ii) of the Companies Act (limited to bonds, excluding bonds held by the bank holding company immediately before the absorption-type split)"]
def «第三十四条の三十の二第一項第一号の社債» (w : «第三十四条の三十の二の事実»)
    (m : Ref «第十六条の二の四の交付する金銭等») : Prop :=
  «第十六条の二の四_当該銀行持株会社の株式等» w.«to第十六条の二の四の事実» m ∧
  w.«第三十四条の三十の二_社債である» m = true ∧
  w.«第三十四条の三十の二_直前に有していた社債である» m = false

instance (w : «第三十四条の三十の二の事実») (m : Ref «第十六条の二の四の交付する金銭等») :
    Decidable («第三十四条の三十の二第一項第一号の社債» w m) := by
  unfold «第三十四条の三十の二第一項第一号の社債»; infer_instance

/-- 第一項第一号: 吸収分割の直後に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該
貸借対照表の負債の部に計上すべき額から会社法第七百九十五条第二項第二号の株式等（社債（吸収分割の直前に当該
銀行持株会社が有していた社債を除く。）に限る。）につき会計帳簿に付すべき額を減じて得た額（円）。 -/
@[provision "34_30_2/1/1", term "吸収分割の直後に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の負債の部に計上すべき額から会社法第七百九十五条第二項第二号の株式等（社債（吸収分割の直前に当該銀行持株会社が有していた社債を除く。）に限る。）につき会計帳簿に付すべき額を減じて得た額"
    en "the amount to be recorded in the liabilities section of the balance sheet if prepared immediately after the absorption-type split, less the amount to be entered in the accounting books for the shares, etc. under Article 795(2)(ii) of the Companies Act (limited to bonds, excluding bonds held immediately before the split)"]
def «第三十四条の三十の二第一項第一号の額» (w : «第三十四条の三十の二の事実») («会社分割» : Ref «会社分割等»)
    («銀行持株会社» : Ref «民法».«人») : Int :=
  (w.«吸収分割の直後の貸借対照表の負債の部に計上すべき額» «会社分割» «銀行持株会社» : Int) -
    ((((w.«第十六条の二の四_吸収分割会社に対して交付する金銭等» «会社分割» «銀行持株会社»).filter
        (fun m => decide («第三十四条の三十の二第一項第一号の社債» w m))).map
      (fun m => w.«第十六条の二の四_交付する金銭等の帳簿価額» m)).sum : Nat)

/-- 第一項第二号: 吸収分割の直前に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該
貸借対照表の負債の部に計上すべき額（円）。 -/
@[provision "34_30_2/1/2", term "吸収分割の直前に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の負債の部に計上すべき額"
    en "the amount to be recorded in the liabilities section of the balance sheet if prepared immediately before the absorption-type split"]
def «第三十四条の三十の二第一項第二号の額» (w : «第三十四条の三十の二の事実») («会社分割» : Ref «会社分割等»)
    («銀行持株会社» : Ref «民法».«人») : Int :=
  w.«吸収分割の直前の貸借対照表の負債の部に計上すべき額» «会社分割» «銀行持株会社»

/-- 第一項: 令第十六条の二の四第一項第二号イに規定する債務の額として内閣府令で定める額（承継債務額）は、
第一号に掲げる額から第二号に掲げる額を減じて得た額とする（円）。 -/
@[provision "34_30_2/1", term "令第十六条の二の四第一項第二号イに規定する債務の額として内閣府令で定める額は、第一号に掲げる額から第二号に掲げる額を減じて得た額とする。"
    en "the amount of debts specified by Cabinet Office Ordinance as prescribed in Article 16-2-4, paragraph (1), item (ii), (a) of the Order is the amount obtained by deducting the amount in item (ii) from the amount in item (i)"]
def «第三十四条の三十の二_承継債務額» (w : «第三十四条の三十の二の事実») («会社分割» : Ref «会社分割等»)
    («銀行持株会社» : Ref «民法».«人») : Int :=
  «第三十四条の三十の二第一項第一号の額» w «会社分割» «銀行持株会社» -
    «第三十四条の三十の二第一項第二号の額» w «会社分割» «銀行持株会社»

/-! ## 第二項 承継資産額 -/

/-- 第二項第二号括弧書: 会社法第七百九十五条第二項第二号に規定する金銭等（当該銀行持株会社の株式等を除く。）
であるか、同号の株式等のうち吸収分割の直前に当該銀行持株会社が有していた社債である。 -/
@[provision "34_30_2/2/2", term "会社法第七百九十五条第二項第二号に規定する金銭等（同号の株式等のうち吸収分割の直前に当該銀行持株会社が有していた社債を含む。）"
    en "money, etc. prescribed in Article 795, paragraph (2), item (ii) of the Companies Act (including, among the shares, etc. under that item, bonds held by the bank holding company immediately before the absorption-type split)"]
def «第三十四条の三十の二第二項第二号の金銭等» (w : «第三十四条の三十の二の事実»)
    (m : Ref «第十六条の二の四の交付する金銭等») : Prop :=
  ¬ «第十六条の二の四_当該銀行持株会社の株式等» w.«to第十六条の二の四の事実» m ∨
  w.«第三十四条の三十の二_直前に有していた社債である» m = true

instance (w : «第三十四条の三十の二の事実») (m : Ref «第十六条の二の四の交付する金銭等») :
    Decidable («第三十四条の三十の二第二項第二号の金銭等» w m) := by
  unfold «第三十四条の三十の二第二項第二号の金銭等»; infer_instance

/-- 第二項第一号: 吸収分割の直後に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該
貸借対照表の資産の部に計上すべき額（円）。 -/
@[provision "34_30_2/2/1", term "吸収分割の直後に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の資産の部に計上すべき額"
    en "the amount to be recorded in the assets section of the balance sheet if prepared immediately after the absorption-type split"]
def «第三十四条の三十の二第二項第一号の額» (w : «第三十四条の三十の二の事実») («会社分割» : Ref «会社分割等»)
    («銀行持株会社» : Ref «民法».«人») : Int :=
  w.«吸収分割の直後の貸借対照表の資産の部に計上すべき額» «会社分割» «銀行持株会社»

/-- 第二項第二号: 吸収分割の直前に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該
貸借対照表の資産の部に計上すべき額から会社法第七百九十五条第二項第二号に規定する金銭等（同号の株式等のうち
吸収分割の直前に当該銀行持株会社が有していた社債を含む。）の帳簿価額を減じて得た額（円）。 -/
@[provision "34_30_2/2/2", term "吸収分割の直前に当該銀行持株会社の貸借対照表の作成があつたものとする場合における当該貸借対照表の資産の部に計上すべき額から会社法第七百九十五条第二項第二号に規定する金銭等（同号の株式等のうち吸収分割の直前に当該銀行持株会社が有していた社債を含む。）の帳簿価額を減じて得た額"
    en "the amount to be recorded in the assets section of the balance sheet if prepared immediately before the absorption-type split, less the book value of the money, etc. under Article 795(2)(ii) of the Companies Act (including bonds held immediately before the split)"]
def «第三十四条の三十の二第二項第二号の額» (w : «第三十四条の三十の二の事実») («会社分割» : Ref «会社分割等»)
    («銀行持株会社» : Ref «民法».«人») : Int :=
  (w.«吸収分割の直前の貸借対照表の資産の部に計上すべき額» «会社分割» «銀行持株会社» : Int) -
    ((((w.«第十六条の二の四_吸収分割会社に対して交付する金銭等» «会社分割» «銀行持株会社»).filter
        (fun m => decide («第三十四条の三十の二第二項第二号の金銭等» w m))).map
      (fun m => w.«第十六条の二の四_交付する金銭等の帳簿価額» m)).sum : Nat)

/-- 第二項: 令第十六条の二の四第一項第二号イに規定する資産の額として内閣府令で定める額は、第一号に掲げる額
から第二号に掲げる額を減じて得た額とする（円。次項の場合を除く。）。 -/
@[provision "34_30_2/2", term "令第十六条の二の四第一項第二号イに規定する資産の額として内閣府令で定める額は、第一号に掲げる額から第二号に掲げる額を減じて得た額とする。"
    en "the amount of assets specified by Cabinet Office Ordinance as prescribed in Article 16-2-4, paragraph (1), item (ii), (a) of the Order is the amount obtained by deducting the amount in item (ii) from the amount in item (i)"]
def «第三十四条の三十の二第二項の額» (w : «第三十四条の三十の二の事実») («会社分割» : Ref «会社分割等»)
    («銀行持株会社» : Ref «民法».«人») : Int :=
  «第三十四条の三十の二第二項第一号の額» w «会社分割» «銀行持株会社» -
    «第三十四条の三十の二第二項第二号の額» w «会社分割» «銀行持株会社»

/-! ## 第三項 連結配当規制適用会社の特例 -/

/-- 第三項: 当該銀行持株会社が連結配当規制適用会社である場合において、吸収分割会社（会社法第七百五十八条
第一号）が当該銀行持株会社の子会社であるとき（銀行持株会社・子会社は吸収分割の直前の世界で判断する。）。 -/
@[provision "34_30_2/3", term "当該銀行持株会社が連結配当規制適用会社である場合において、吸収分割会社（会社法第七百五十八条第一号に規定する吸収分割会社をいう。）が当該銀行持株会社の子会社であるときは"
    en "where the bank holding company is a company subject to consolidated dividend regulation and the splitting company (meaning the splitting company prescribed in Article 758, item (i) of the Companies Act) is a subsidiary company of the bank holding company"]
def «第三十四条の三十の二第三項の場合» («行為の前» : «持株会社の事実») (w : «第三十四条の三十の二の事実»)
    («会社分割» : Ref «会社分割等») («銀行持株会社» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行持株会社» «行為の前» «銀行持株会社» ∧
  «第三十四条の三十の二_連結配当規制適用会社» w «銀行持株会社» ∧
  «子会社» «行為の前».«to子会社の事実» «銀行持株会社» (w.«第三十四条の三十の二_吸収分割会社» «会社分割»)

instance («行為の前» : «持株会社の事実») (w : «第三十四条の三十の二の事実») (x : Ref «会社分割等»)
    (p : Ref «民法».«人») : Decidable («第三十四条の三十の二第三項の場合» «行為の前» w x p) := by
  unfold «第三十四条の三十の二第三項の場合»; infer_instance

/-- 第三項第一号: 第一項第一号に掲げる額から同項第二号に掲げる額を減じて得た額（第一項の額、円）。 -/
@[provision "34_30_2/3/1", term "第一項第一号に掲げる額から同項第二号に掲げる額を減じて得た額"
    en "the amount obtained by deducting the amount in paragraph (1), item (ii) from the amount in item (i) of that paragraph"]
def «第三十四条の三十の二第三項第一号の額» (w : «第三十四条の三十の二の事実») («会社分割» : Ref «会社分割等»)
    («銀行持株会社» : Ref «民法».«人») : Int :=
  «第三十四条の三十の二_承継債務額» w «会社分割» «銀行持株会社»

/-- 第三項第二号: 前項第一号に掲げる額から同項第二号に掲げる額を減じて得た額（前項の額、円）。 -/
@[provision "34_30_2/3/2", term "前項第一号に掲げる額から同項第二号に掲げる額を減じて得た額"
    en "the amount obtained by deducting the amount in item (ii) of the preceding paragraph from the amount in item (i) of that paragraph"]
def «第三十四条の三十の二第三項第二号の額» (w : «第三十四条の三十の二の事実») («会社分割» : Ref «会社分割等»)
    («銀行持株会社» : Ref «民法».«人») : Int :=
  «第三十四条の三十の二第二項の額» w «会社分割» «銀行持株会社»

/-- 第二項・第三項: 令第十六条の二の四第一項第二号イに規定する資産の額として内閣府令で定める額（承継資産額）。
前項の規定にかかわらず、第三項の場合には、次に掲げる額（第一号・第二号）のうちいずれか高い額とする（円）。 -/
@[provision "34_30_2/3", term "前項の規定にかかわらず、当該銀行持株会社が連結配当規制適用会社である場合において、吸収分割会社（会社法第七百五十八条第一号に規定する吸収分割会社をいう。）が当該銀行持株会社の子会社であるときは、令第十六条の二の四第一項第二号イに規定する資産の額として内閣府令で定める額は、次に掲げる額のうちいずれか高い額とする。"
    en "notwithstanding the preceding paragraph, where the bank holding company is a company subject to consolidated dividend regulation and the splitting company is its subsidiary company, the amount of assets specified by Cabinet Office Ordinance as prescribed in Article 16-2-4(1)(ii)(a) of the Order is the higher of the amounts listed below"]
def «第三十四条の三十の二_承継資産額» («行為の前» : «持株会社の事実») (w : «第三十四条の三十の二の事実»)
    («会社分割» : Ref «会社分割等») («銀行持株会社» : Ref «民法».«人») : Int :=
  if «第三十四条の三十の二第三項の場合» «行為の前» w «会社分割» «銀行持株会社» then
    max («第三十四条の三十の二第三項第一号の額» w «会社分割» «銀行持株会社»)
      («第三十四条の三十の二第三項第二号の額» w «会社分割» «銀行持株会社»)
  else «第三十四条の三十の二第二項の額» w «会社分割» «銀行持株会社»

end «銀行法施行規則»
