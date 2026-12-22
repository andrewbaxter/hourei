import Horei
import Law.L356AC0000000059.Art33_2
import Law.L357CO0000000040.Art7

/-! # 銀行法施行規則 第二十四条（合併等の場合に催告を要しない債権者）

令第七条に規定する債権者で内閣府令で定めるもの（銀行法施行令第七条の `«第七条_内閣府令で定める債権者»` の
入力）を定める（`defines` 属性）。

* 柱書の「令第七条に規定する債権者」は令第七条の `«第七条_銀行の業務に係る多数人を相手方とする定型的契約の債権者»`
  で判断する。第一号は、保護預り契約に係る債権者であるかを債権者の事実として問う。
* 第二号から第六号までは、債権者の債権が各号の取引（先物為替取引、店頭デリバティブ取引、信用状取引、小切手、
  当せん金付証票の発売等）に係るものであるかを債権者の事実として問い、各号の括弧書の限定をあわせて問う。
* ただし書の「法第三十三条の二第一項に規定する会社分割（会社分割により事業を承継させる場合に限る。）の決議をした
  場合」は、法第三十三条の二の `«銀行が会社分割の決議をした場合»` をその銀行に適用し、かつその銀行が会社分割により
  事業を承継させる場合とする（旧符号化は催告の場面（合併等か会社分割か）を引数としていたが、本文にない区別のため
  除いた。）。
* 第三号の「金融商品取引法第二条第二十二項第六号に掲げる取引」と第六号の「当せん金付証票法第六条第一項に規定する
  当せん金付証票の発売等」は他の法律の規定であり、未符号化のため一の入力を読む外部の定義とする（PLACEHOLDER）。
* 「一定の基準及び方法」「公正な商慣習」に基づくかは判断を要するが、取引の範囲を限定する事実として入力とする。

読み方（関係による符号化。`Horei.Relation`）:

* 催告をする銀行と債権者は人（`Ref «民法».«人»`）である。規定は状況 `w`、銀行（`«銀行»`）及び債権者（`«債権者»`）を
  受け取る。各号の取引と限定は債権者の事実とし、令第七条の `«第七条の債権者の事実»` と法第三十三条の二の
  `«第三十三条の二の事実»` を拡張する `«第二十四条の債権者の事実»` に置く。
* 第五号の「銀行が自己を振出人として振り出した小切手」は、債権に係る小切手の振出人（人）が催告をする当該銀行で
  あることとする（旧符号化は一の Bool で問うていた。）。
* 会社分割により事業を承継させるかは、会社分割の決議をしたか（法第三十三条の二）と同じく銀行の事実とする。
* 令第七条の委任事項は債権者だけを受け取るが、本条の答えは銀行にもよるので、その引数を加えて答える。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第二十四条の判断に必要な、債権者の債権に係る取引と、会社分割をする銀行に関する事実（人ごと）。 -/
@[provision "24/1", situation]
structure «第二十四条の債権者の事実» extends «銀行法施行令».«第七条の債権者の事実»,
    «第三十三条の二の事実» where
  /-- 第一号: その債権者の債権が保護預り契約に係るものであるか。 -/
  «第二十四条_保護預り契約に係る» : Ref «民法».«人» → Bool
  /-- 第二号: その債権者の債権が先物為替取引に係るものであるか。 -/
  «第二十四条_先物為替取引に係る» : Ref «民法».«人» → Bool
  /-- 第二号括弧書: その先物為替取引が一定の基準及び方法により行われるものであるか。 -/
  «第二十四条_先物為替取引が一定の基準及び方法により行われる» : Ref «民法».«人» → Bool
  /-- 第三号: その債権者の債権が店頭デリバティブ取引に係るものであるか。 -/
  «第二十四条_店頭デリバティブ取引に係る» : Ref «民法».«人» → Bool
  /-- 第三号: その債権者の債権に係る店頭デリバティブ取引が金利又は外国為替に係るものであるか。 -/
  «第二十四条_金利又は外国為替に係る» : Ref «民法».«人» → Bool
  /-- 第三号括弧書: その債権者の債権に係る店頭デリバティブ取引が金融商品取引法第二条第二十二項第六号に掲げる
  取引（当事者の一方が金銭を支払い、これに対して当事者があらかじめ定めた法人の信用状態に係る事由等が発生した
  場合において相手方が金銭を支払うことを約する取引等）であるか（同法が符号化されるまでは入力）。 -/
  «金融商品取引法第二条第二十二項第六号に掲げる取引である» : Ref «民法».«人» → Bool
  /-- 第三号括弧書: その店頭デリバティブ取引が公正な商慣習に基づく一定の基準及び方法により行われるものであるか。 -/
  «第二十四条_公正な商慣習に基づく一定の基準及び方法により行われる» : Ref «民法».«人» → Bool
  /-- 第四号: その債権者の債権が信用状取引に係るものであるか。 -/
  «第二十四条_信用状取引に係る» : Ref «民法».«人» → Bool
  /-- 第四号括弧書: その債権者の債権に係る信用状取引が国際取引における公正な商慣習に基づく輸出入取引に係るものであるか。 -/
  «第二十四条_国際取引における公正な商慣習に基づく輸出入取引に係る» : Ref «民法».«人» → Bool
  /-- 第五号: その債権者の債権が小切手に係るものであるか。 -/
  «第二十四条_小切手に係る» : Ref «民法».«人» → Bool
  /-- 第五号: その債権者の債権に係る小切手の振出人。 -/
  «第二十四条_小切手の振出人» : Ref «民法».«人» → Ref «民法».«人»
  /-- 第六号: その債権者の債権に係る取引が当せん金付証票法第六条第一項に規定する当せん金付証票の発売等
  （当せん金付証票の作成、売りさばきその他発売及び当せん金品の支払又は交付）であるか（同法が符号化されるまでは
  入力）。 -/
  «当せん金付証票の発売等である» : Ref «民法».«人» → Bool
  /-- ただし書: その銀行が会社分割により事業を承継させるか。 -/
  «第二十四条_会社分割により事業を承継させる» : Ref «民法».«人» → Bool
attribute [provision "24/1/1", term "保護預り契約に係る債権者" en "creditor under a safe custody contract"] «銀行法施行規則».«第二十四条の債権者の事実».«第二十四条_保護預り契約に係る»
attribute [provision "24/1/2", term "先物為替取引" en "forward exchange transaction (the claim relates to)"] «銀行法施行規則».«第二十四条の債権者の事実».«第二十四条_先物為替取引に係る»
attribute [provision "24/1/2", term "一定の基準及び方法により行われる" en "conducted under certain standards and methods"] «銀行法施行規則».«第二十四条の債権者の事実».«第二十四条_先物為替取引が一定の基準及び方法により行われる»
attribute [provision "24/1/3", term "店頭デリバティブ取引" en "over-the-counter derivatives transaction (the claim relates to)"] «銀行法施行規則».«第二十四条の債権者の事実».«第二十四条_店頭デリバティブ取引に係る»
attribute [provision "24/1/3", term "金利又は外国為替に係る" en "relating to interest rates or foreign exchange"] «銀行法施行規則».«第二十四条の債権者の事実».«第二十四条_金利又は外国為替に係る»
attribute [provision "24/1/3", term "金融商品取引法第二条第二十二項第六号に掲げる取引" en "transaction listed in Article 2(22)(vi) of the Financial Instruments and Exchange Act"] «銀行法施行規則».«第二十四条の債権者の事実».«金融商品取引法第二条第二十二項第六号に掲げる取引である»
attribute [provision "24/1/3", term "公正な商慣習に基づく一定の基準及び方法により行われる" en "conducted under certain standards and methods based on fair commercial practice"] «銀行法施行規則».«第二十四条の債権者の事実».«第二十四条_公正な商慣習に基づく一定の基準及び方法により行われる»
attribute [provision "24/1/4", term "信用状取引" en "letter of credit transaction (the claim relates to)"] «銀行法施行規則».«第二十四条の債権者の事実».«第二十四条_信用状取引に係る»
attribute [provision "24/1/4", term "国際取引における公正な商慣習に基づく輸出入取引に係る" en "relating to import or export transactions based on fair commercial practice in international trade"] «銀行法施行規則».«第二十四条の債権者の事実».«第二十四条_国際取引における公正な商慣習に基づく輸出入取引に係る»
attribute [provision "24/1/5", term "小切手" en "cheque (the claim relates to)"] «銀行法施行規則».«第二十四条の債権者の事実».«第二十四条_小切手に係る»
attribute [provision "24/1/5", term "振出人" en "drawer"] «銀行法施行規則».«第二十四条の債権者の事実».«第二十四条_小切手の振出人»
attribute [provision "24/1/6", term "当せん金付証票の発売等" en "sale, etc. of lottery tickets"] «銀行法施行規則».«第二十四条の債権者の事実».«当せん金付証票の発売等である»
attribute [provision "24/1", term "会社分割により事業を承継させる" en "has its business succeeded through the company split"] «銀行法施行規則».«第二十四条の債権者の事実».«第二十四条_会社分割により事業を承継させる»

/-! ## 他の法律の規定 -/

-- PLACEHOLDER 323AC0000000025:2/22/6 «金融商品取引法第二条第二十二項第六号に掲げる取引»
/-- 金融商品取引法第二条第二十二項第六号に掲げる取引（同法が符号化されるまでは入力）。 -/
@[provision "24/1/3", term "金融商品取引法第二条第二十二項第六号に掲げる取引"
    en "transaction listed in Article 2(22)(vi) of the Financial Instruments and Exchange Act" status "external"]
def «金融商品取引法第二条第二十二項第六号に掲げる取引» (w : «第二十四条の債権者の事実») («債権者» : Ref «民法».«人») :
    Prop :=
  w.«金融商品取引法第二条第二十二項第六号に掲げる取引である» «債権者» = true

instance (w : «第二十四条の債権者の事実») (p : Ref «民法».«人») :
    Decidable («金融商品取引法第二条第二十二項第六号に掲げる取引» w p) := by
  unfold «金融商品取引法第二条第二十二項第六号に掲げる取引»; infer_instance

-- PLACEHOLDER 323AC0000000144:6/1 «当せん金付証票の発売等»
/-- 当せん金付証票法第六条第一項に規定する当せん金付証票の発売等（同法が符号化されるまでは入力）。 -/
@[provision "24/1/6", term "当せん金付証票の発売等" en "sale, etc. of lottery tickets" status "external"]
def «当せん金付証票の発売等» (w : «第二十四条の債権者の事実») («債権者» : Ref «民法».«人») : Prop :=
  w.«当せん金付証票の発売等である» «債権者» = true

instance (w : «第二十四条の債権者の事実») (p : Ref «民法».«人») : Decidable («当せん金付証票の発売等» w p) := by
  unfold «当せん金付証票の発売等»; infer_instance

/-! ## 各号 -/

/-- 第一項第一号: 保護預り契約に係る債権者。 -/
@[provision "24/1/1", term "保護預り契約に係る債権者" en "creditor under a safe custody contract"]
def «第二十四条第一号_保護預り契約に係る債権者» (w : «第二十四条の債権者の事実») («債権者» : Ref «民法».«人») :
    Prop :=
  w.«第二十四条_保護預り契約に係る» «債権者» = true

instance (w : «第二十四条の債権者の事実») (p : Ref «民法».«人») :
    Decidable («第二十四条第一号_保護預り契約に係る債権者» w p) := by
  unfold «第二十四条第一号_保護預り契約に係る債権者»; infer_instance

/-- 第一項第二号: 先物為替取引（一定の基準及び方法により行われるものに限る。）に係る債権者。 -/
@[provision "24/1/2", term "先物為替取引（一定の基準及び方法により行われるものに限る。）に係る債権者" en "creditor under a forward exchange transaction (limited to those conducted under certain standards and methods)"]
def «第二十四条第二号_先物為替取引» (w : «第二十四条の債権者の事実») («債権者» : Ref «民法».«人») : Prop :=
  w.«第二十四条_先物為替取引に係る» «債権者» = true ∧
  w.«第二十四条_先物為替取引が一定の基準及び方法により行われる» «債権者» = true

instance (w : «第二十四条の債権者の事実») (p : Ref «民法».«人») : Decidable («第二十四条第二号_先物為替取引» w p) := by
  unfold «第二十四条第二号_先物為替取引»; infer_instance

/-- 第一項第三号: 金利又は外国為替に係る店頭デリバティブ取引（金融商品取引法第二条第二十二項第六号に掲げる取引を
除き、公正な商慣習に基づく一定の基準及び方法により行われるものに限る。）に係る債権者。 -/
@[provision "24/1/3", term "金利又は外国為替に係る店頭デリバティブ取引（金融商品取引法第二条第二十二項第六号に掲げる取引を除き、公正な商慣習に基づく一定の基準及び方法により行われるものに限る。）に係る債権者" en "creditor under an over-the-counter derivatives transaction relating to interest rates or foreign exchange (excluding transactions listed in Article 2(22)(vi) of the Financial Instruments and Exchange Act, and limited to those conducted under certain standards and methods based on fair commercial practice)"]
def «第二十四条第三号_店頭デリバティブ取引» (w : «第二十四条の債権者の事実») («債権者» : Ref «民法».«人») : Prop :=
  w.«第二十四条_金利又は外国為替に係る» «債権者» = true ∧
  w.«第二十四条_店頭デリバティブ取引に係る» «債権者» = true ∧
  ¬ «金融商品取引法第二条第二十二項第六号に掲げる取引» w «債権者» ∧
  w.«第二十四条_公正な商慣習に基づく一定の基準及び方法により行われる» «債権者» = true

instance (w : «第二十四条の債権者の事実») (p : Ref «民法».«人») :
    Decidable («第二十四条第三号_店頭デリバティブ取引» w p) := by
  unfold «第二十四条第三号_店頭デリバティブ取引»; infer_instance

/-- 第一項第四号: 信用状取引（国際取引における公正な商慣習に基づく輸出入取引に係るものに限る。）に係る債権者。 -/
@[provision "24/1/4", term "信用状取引（国際取引における公正な商慣習に基づく輸出入取引に係るものに限る。）に係る債権者" en "creditor under a letter of credit transaction (limited to those relating to import or export transactions based on fair commercial practice in international trade)"]
def «第二十四条第四号_信用状取引» (w : «第二十四条の債権者の事実») («債権者» : Ref «民法».«人») : Prop :=
  w.«第二十四条_信用状取引に係る» «債権者» = true ∧
  w.«第二十四条_国際取引における公正な商慣習に基づく輸出入取引に係る» «債権者» = true

instance (w : «第二十四条の債権者の事実») (p : Ref «民法».«人») : Decidable («第二十四条第四号_信用状取引» w p) := by
  unfold «第二十四条第四号_信用状取引»; infer_instance

/-- 第一項第五号: 銀行が自己を振出人として振り出した小切手に係る債権者（小切手の振出人が当該銀行である。）。 -/
@[provision "24/1/5", term "銀行が自己を振出人として振り出した小切手に係る債権者" en "creditor under a cheque drawn by the bank as drawer"]
def «第二十四条第五号_自己を振出人とする小切手» (w : «第二十四条の債権者の事実») («銀行» «債権者» : Ref «民法».«人») :
    Prop :=
  w.«第二十四条_小切手に係る» «債権者» = true ∧ w.«第二十四条_小切手の振出人» «債権者» = «銀行»

instance (w : «第二十四条の債権者の事実») (b p : Ref «民法».«人») :
    Decidable («第二十四条第五号_自己を振出人とする小切手» w b p) := by
  unfold «第二十四条第五号_自己を振出人とする小切手»; infer_instance

/-- 第一項第六号: 当せん金付証票法第六条第一項に規定する当せん金付証票の発売等に係る債権者。 -/
@[provision "24/1/6", term "当せん金付証票法（昭和二十三年法律第百四十四号）第六条第一項に規定する当せん金付証票の発売等に係る債権者" en "creditor relating to the sale, etc. of lottery tickets under Article 6(1) of the Lottery Ticket Act (Act No. 144 of 1948)"]
def «第二十四条第六号_当せん金付証票の発売等» (w : «第二十四条の債権者の事実») («債権者» : Ref «民法».«人») : Prop :=
  «当せん金付証票の発売等» w «債権者»

instance (w : «第二十四条の債権者の事実») (p : Ref «民法».«人») :
    Decidable («第二十四条第六号_当せん金付証票の発売等» w p) := by
  unfold «第二十四条第六号_当せん金付証票の発売等»; infer_instance

/-- 第一項ただし書: 第二号から第六号までに掲げる債権者（各号のいずれかに掲げる債権者）。 -/
@[provision "24/1", term "第二号から第六号までに掲げる債権者" en "the creditors listed in items 2 to 6"]
def «第二十四条_第二号から第六号までに掲げる債権者» (w : «第二十四条の債権者の事実») («銀行» «債権者» : Ref «民法».«人») :
    Prop :=
  «第二十四条第二号_先物為替取引» w «債権者» ∨
  «第二十四条第三号_店頭デリバティブ取引» w «債権者» ∨
  «第二十四条第四号_信用状取引» w «債権者» ∨
  «第二十四条第五号_自己を振出人とする小切手» w «銀行» «債権者» ∨
  «第二十四条第六号_当せん金付証票の発売等» w «債権者»

instance (w : «第二十四条の債権者の事実») (b p : Ref «民法».«人») :
    Decidable («第二十四条_第二号から第六号までに掲げる債権者» w b p) := by
  unfold «第二十四条_第二号から第六号までに掲げる債権者»; infer_instance

/-! ## 柱書・ただし書 -/

/-- 第一項ただし書: 法第三十三条の二第一項に規定する会社分割（会社分割により事業を承継させる場合に限る。）の
決議をした場合である（法第三十三条の二第一項の銀行が会社分割の決議をした場合であり、かつ、当該銀行が会社分割に
より事業を承継させる。）。 -/
@[provision "24/1", term "法第三十三条の二第一項に規定する会社分割（会社分割により事業を承継させる場合に限る。）の決議をした場合"
    en "where a resolution has been adopted for a company split under Article 33-2(1) of the Act (limited to a split by which the bank has its business succeeded)"]
def «第二十四条_事業を承継させる会社分割の決議をした場合» (w : «第二十四条の債権者の事実»)
    («銀行» : Ref «民法».«人») : Prop :=
  «銀行が会社分割の決議をした場合» w.«to第三十三条の二の事実» «銀行» ∧
  w.«第二十四条_会社分割により事業を承継させる» «銀行» = true

instance (w : «第二十四条の債権者の事実») (b : Ref «民法».«人») :
    Decidable («第二十四条_事業を承継させる会社分割の決議をした場合» w b) := by
  unfold «第二十四条_事業を承継させる会社分割の決議をした場合»; infer_instance

/-- 第一項: 令第七条に規定する債権者で内閣府令で定めるものは、次に掲げる債権者とする。ただし、第二号から第六号
までに掲げる債権者については、法第三十三条の二第一項に規定する会社分割（会社分割により事業を承継させる場合に
限る。）の決議をした場合に限る。ただし書は、債権者に対する催告が当該銀行の会社分割に際してするもの（法第三十三条の二
第一項の `«会社分割に際してする債権者の異議の催告»` の一つ）であることを求めるので、その催告を引数にとる。 -/
@[provision "24/1", term "令第七条に規定する債権者で内閣府令で定めるものは、次に掲げる債権者とする。ただし、第二号から第六号までに掲げる債権者については、法第三十三条の二第一項に規定する会社分割（会社分割により事業を承継させる場合に限る。）の決議をした場合に限る"
    en "the creditors under Article 7 of the Order specified by Cabinet Office Ordinance are the following creditors; provided, however, that the creditors listed in items 2 to 6 are limited to where a resolution has been adopted for a company split under Article 33-2(1) of the Act (limited to a split by which the bank has its business succeeded)",
  defines «銀行法施行令».«第七条_内閣府令で定める債権者»]
def «第二十四条_内閣府令で定める債権者» (w : «第二十四条の債権者の事実»)
    («銀行» «債権者» : Ref «民法».«人») («催告» : Ref «会社分割の場合の債権者の異議の催告») : Prop :=
  «銀行法施行令».«第七条_銀行の業務に係る多数人を相手方とする定型的契約の債権者» w.«to第七条の債権者の事実» «債権者» ∧
  («第二十四条第一号_保護預り契約に係る債権者» w «債権者» ∨
    («第二十四条_事業を承継させる会社分割の決議をした場合» w «銀行» ∧
      «催告» ∈ w.«会社分割に際してする債権者の異議の催告» «銀行» «債権者» ∧
      «第二十四条_第二号から第六号までに掲げる債権者» w «銀行» «債権者»))

instance (w : «第二十四条の債権者の事実») (b p : Ref «民法».«人») (x : Ref «会社分割の場合の債権者の異議の催告») :
    Decidable («第二十四条_内閣府令で定める債権者» w b p x) := by
  unfold «第二十四条_内閣府令で定める債権者»; infer_instance

end «銀行法施行規則»
