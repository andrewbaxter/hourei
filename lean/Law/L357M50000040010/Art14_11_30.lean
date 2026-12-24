import Horei
import Law.L129AC0000000089.Persons

/-! # 銀行法施行規則 第十四条の十一の三十（信用格付業者の登録の意義その他の事項）

法第十三条の四において準用する金融商品取引法第三十八条第三号（無登録業者の信用格付を、登録を受けていない者
である旨及び「当該登録の意義その他の事項として内閣府令で定める事項」を告げることなく提供して勧誘する行為の禁止）
の告げるべき事項を定める。

関係による符号化（`Horei.Relation`）:
* 信用格付（金融商品取引法第二条第三十四項）は実体 `«信用格付»` であり、それを付与した者は人
  （`«信用格付を付与した者»`）である。信用格付を提供して勧誘する一の行為は実体 `«信用格付の提供»` であり、
  提供した信用格付（`«提供した信用格付»`）と、その際に顧客に告げた事項（行為についての事実）を持つ。同じ信用格付を
  何度提供しても、告げた事項は提供ごとに問う。
* 法第十三条の四（Art13_4）は同号の行為を一の入力で問い、告げる事項の委任を独立の定義としていない。そこで本条は、
  一の提供について所定の事項をすべて告げたか（`«第十四条の十一の三十_内閣府令で定める事項を告げた»`）を定める。
  規定は状況 `«第十四条の十一の三十の事実»` と提供（`Ref «信用格付の提供»`）を受け取る。
* 第一項は原則、第二項は特定関係法人の付与した信用格付についての特則（「前項の規定にかかわらず」）であり、
  付与した者が特定関係法人であるときは第二項の事項のみによる。
* 「特定関係法人」は金融商品取引業等に関する内閣府令第百十六条の三第二項（信用格付業者の関係法人であつて、
  金融庁長官が有効期間を定めて指定した者）の定義であり、未符号化なので付与した者についての一つの入力を読む
  PLACEHOLDER とする。
* 信用格付業及び金融商品取引法第六十六条の二十七の登録は、告げる事項の内容を示すだけで本条の判断を左右しないので、
  告げた事項の記述として扱う。
* 第一項第二号ロの「法人」は民法の `«民法».«法人»` で判断する。法人でない団体は民法上の人ではないが、信用格付を
  付与する主体として人（`Ref «民法».«人»`）で表し、その者の形態（`«第十四条の十一の三十_付与した者の形態»`）として
  民法上の人であるか、代表者又は管理人の定めのある法人でない団体であるかを問う。民法上の人であるときに限り、
  その者の別（`«人としての事実»`）を問う。
-/


open Horei

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 実体 -/

/-- 一の信用格付（金融商品取引法第二条第三十四項に規定する信用格付）。 -/
@[provision "14_11_30/1/2", term "信用格付（金融商品取引法第二条第三十四項に規定する信用格付をいう。以下同じ。）" en "credit rating (as defined in Article 2(34) of the Financial Instruments and Exchange Act)", entity]
structure «信用格付» where
  deriving Repr, DecidableEq

/-- 信用格付を提供して特定預金等契約の締結の勧誘をする一の行為。 -/
@[provision "14_11_30/1", term "法第十三条の四において準用する金融商品取引法第三十八条第三号" en "the act under Article 38(iii) of the Financial Instruments and Exchange Act as applied by Article 13-4 of the Act", entity]
structure «信用格付の提供» where
  deriving Repr, DecidableEq

/-- 第一項第二号ロ: 信用格付を付与した者の形態（民法上の人であるか、法人でない団体であるか）。 -/
@[provision "14_11_30/1/2/2", term "法人（法人でない団体で代表者又は管理人の定めのあるものを含む。）" en "a juridical person (including an association without legal personality that has a representative or administrator)"]
inductive «第十四条の十一の三十_付与した者の形態の別» where
  /-- 民法上の人（個人又は法人）。 -/
  | «民法上の人»
  /-- 法人でない団体。代表者又は管理人の定めのあるものであるかは状況の事実
  `«第十四条の十一の三十_代表者又は管理人の定めがある»` による。 -/
  | «法人でない団体»
  deriving Repr, DecidableEq

/-! ## 事実 -/

/-- 第十四条の十一の三十の判断に必要な、信用格付の提供と、その信用格付を付与した者に関する事実。 -/
@[provision "14_11_30", situation]
structure «第十四条の十一の三十の事実» extends «民法».«人の事実» where
  /-- その提供において提供した信用格付。 -/
  «提供した信用格付» : Ref «信用格付の提供» → Ref «信用格付»
  /-- 第一項第二号: その信用格付を付与した者。 -/
  «信用格付を付与した者» : Ref «信用格付» → Ref «民法».«人»
  /-- 第一項第二号ロ: その者の形態（民法上の人又は法人でない団体）。 -/
  «第十四条の十一の三十_付与した者の形態» : Ref «民法».«人» → «第十四条の十一の三十_付与した者の形態の別»
  /-- 第一項第二号ロ: その者（法人でない団体）が代表者又は管理人の定めのあるものであるか。 -/
  «第十四条の十一の三十_代表者又は管理人の定めがある» : Ref «民法».«人» → Bool
  /-- 第二項括弧書: その者が金融商品取引業等に関する内閣府令第百十六条の三第二項に規定する特定関係法人（信用格付
  業者の関係法人であつて、金融庁長官が有効期間を定めて指定した者）であるか（他の府令の定義。未符号化）。 -/
  «金商業府令第百十六条の三第二項の特定関係法人である» : Ref «民法».«人» → Bool
  /-- 第一項第一号・第二項第一号: 金融商品取引法第六十六条の二十七の登録の意義を告げたか。 -/
  «第十四条の十一の三十_登録の意義を告げた» : Ref «信用格付の提供» → Bool
  /-- 第一項第二号イ: 信用格付を付与した者の商号、名称又は氏名を告げたか。 -/
  «第十四条の十一の三十_付与した者の商号名称又は氏名を告げた» : Ref «信用格付の提供» → Bool
  /-- 第一項第二号ロ: 信用格付を付与した者の役員（法人でない団体で代表者又は管理人の定めのあるものにあつては、
  その代表者又は管理人）の氏名又は名称を告げたか。 -/
  «第十四条の十一の三十_付与した者の役員又は代表者若しくは管理人の氏名又は名称を告げた» :
    Ref «信用格付の提供» → Bool
  /-- 第一項第二号ハ: 信用格付を付与した者の本店その他の主たる営業所又は事務所の名称及び所在地を告げたか。 -/
  «第十四条の十一の三十_付与した者の主たる営業所又は事務所の名称及び所在地を告げた» :
    Ref «信用格付の提供» → Bool
  /-- 第一項第三号・第二項第四号: 信用格付を付与した者（特定関係法人）が当該信用格付を付与するために用いる方針
  及び方法の概要を告げたか。 -/
  «第十四条の十一の三十_付与のために用いる方針及び方法の概要を告げた» : Ref «信用格付の提供» → Bool
  /-- 第一項第四号・第二項第五号: 信用格付の前提、意義及び限界を告げたか。 -/
  «第十四条の十一の三十_信用格付の前提意義及び限界を告げた» : Ref «信用格付の提供» → Bool
  /-- 第二項第二号: 金融庁長官がその関係法人を当該特定関係法人として指定した信用格付業者の商号又は名称及び
  登録番号を告げたか。 -/
  «第十四条の十一の三十_指定に係る信用格付業者の商号又は名称及び登録番号を告げた» :
    Ref «信用格付の提供» → Bool
  /-- 第二項第三号: 当該特定関係法人が信用格付業（金融商品取引法第二条第三十五項）を示すものとして使用する
  呼称を告げたか。 -/
  «第十四条の十一の三十_特定関係法人が信用格付業を示すものとして使用する呼称を告げた» :
    Ref «信用格付の提供» → Bool
  /-- 第二項第四号: 方針及び方法の概要に関する情報を第二号に規定する信用格付業者から入手する方法を告げたか。 -/
  «第十四条の十一の三十_概要に関する情報を信用格付業者から入手する方法を告げた» :
    Ref «信用格付の提供» → Bool
attribute [provision "14_11_30/1/2", term "信用格付" context "信用格付（金融商品取引法" en "credit rating"] «銀行法施行規則».«第十四条の十一の三十の事実».«提供した信用格付»
attribute [provision "14_11_30/1/3", term "信用格付を付与した者" en "person who assigned the credit rating"] «銀行法施行規則».«第十四条の十一の三十の事実».«信用格付を付与した者»
attribute [provision "14_11_30/1/2/2", term "法人（法人でない団体で代表者又は管理人の定めのあるものを含む。）" en "a juridical person (including an association without legal personality that has a representative or administrator)"] «銀行法施行規則».«第十四条の十一の三十の事実».«第十四条の十一の三十_付与した者の形態»
attribute [provision "14_11_30/1/2/2", term "代表者又は管理人の定めのある" context "法人でない団体で代表者又は管理人の定めのあるものを含む" en "has a representative or administrator"] «銀行法施行規則».«第十四条の十一の三十の事実».«第十四条の十一の三十_代表者又は管理人の定めがある»
attribute [provision "14_11_30/2", term "特定関係法人（金融商品取引業等に関する内閣府令第百十六条の三第二項に規定する特定関係法人をいう。以下同じ。）" en "specified affiliated corporation (as defined in Article 116-3(2) of the Cabinet Office Order on Financial Instruments Business)"] «銀行法施行規則».«第十四条の十一の三十の事実».«金商業府令第百十六条の三第二項の特定関係法人である»
attribute [provision "14_11_30/1/1", term "金融商品取引法第六十六条の二十七の登録の意義" en "significance of registration under Article 66-27 of the Financial Instruments and Exchange Act"] «銀行法施行規則».«第十四条の十一の三十の事実».«第十四条の十一の三十_登録の意義を告げた»
attribute [provision "14_11_30/1/2/1", term "商号、名称又は氏名" en "trade name or name"] «銀行法施行規則».«第十四条の十一の三十の事実».«第十四条の十一の三十_付与した者の商号名称又は氏名を告げた»
attribute [provision "14_11_30/1/2/2", term "役員（法人でない団体で代表者又は管理人の定めのあるものにあつては、その代表者又は管理人）の氏名又は名称" en "names of the officers (for an association without legal personality that has a representative or administrator, that representative or administrator)"] «銀行法施行規則».«第十四条の十一の三十の事実».«第十四条の十一の三十_付与した者の役員又は代表者若しくは管理人の氏名又は名称を告げた»
attribute [provision "14_11_30/1/2/3", term "本店その他の主たる営業所又は事務所の名称及び所在地" en "name and location of the head office or other principal business office"] «銀行法施行規則».«第十四条の十一の三十の事実».«第十四条の十一の三十_付与した者の主たる営業所又は事務所の名称及び所在地を告げた»
attribute [provision "14_11_30/1/3", term "信用格付を付与した者が当該信用格付を付与するために用いる方針及び方法の概要" en "outline of the policies and methods the person who assigned the credit rating uses to assign it"] «銀行法施行規則».«第十四条の十一の三十の事実».«第十四条の十一の三十_付与のために用いる方針及び方法の概要を告げた»
attribute [provision "14_11_30/1/4", term "信用格付の前提、意義及び限界" en "assumptions, significance and limitations of the credit rating"] «銀行法施行規則».«第十四条の十一の三十の事実».«第十四条の十一の三十_信用格付の前提意義及び限界を告げた»
attribute [provision "14_11_30/2/2", term "金融庁長官が金融商品取引業等に関する内閣府令第百十六条の三第二項の規定に基づき、その関係法人（同令第二百九十五条第三項第十号に規定する関係法人をいう。第三十四条の二の三十第二項第二号、第三十四条の五十三の十七第二項第二号及び第三十四条の六十三の五十八第二項第二号において同じ。）を当該特定関係法人として指定した信用格付業者の商号又は名称及び登録番号" en "trade name or name and registration number of the credit rating agency whose affiliate the FSA Commissioner designated as the specified affiliated corporation"] «銀行法施行規則».«第十四条の十一の三十の事実».«第十四条の十一の三十_指定に係る信用格付業者の商号又は名称及び登録番号を告げた»
attribute [provision "14_11_30/2/3", term "当該特定関係法人が信用格付業（金融商品取引法第二条第三十五項に規定する信用格付業をいう。第三十四条の二の三十第二項第三号、第三十四条の五十三の十七第二項第三号及び第三十四条の六十三の五十八第二項第三号において同じ。）を示すものとして使用する呼称" en "designation the specified affiliated corporation uses to indicate credit rating business"] «銀行法施行規則».«第十四条の十一の三十の事実».«第十四条の十一の三十_特定関係法人が信用格付業を示すものとして使用する呼称を告げた»
attribute [provision "14_11_30/2/4", term "当該概要に関する情報を第二号に規定する信用格付業者から入手する方法" en "how to obtain information on that outline from the credit rating agency in item (ii)"] «銀行法施行規則».«第十四条の十一の三十の事実».«第十四条の十一の三十_概要に関する情報を信用格付業者から入手する方法を告げた»
attribute [provision "14_11_30/1/2/2", term "法人" context "法人（" en "juridical person"] «銀行法施行規則».«第十四条の十一の三十_付与した者の形態の別».«民法上の人»
attribute [provision "14_11_30/1/2/2", term "法人でない団体" context "法人でない団体で代表者又は管理人の定めのあるものを含む" en "association without legal personality"] «銀行法施行規則».«第十四条の十一の三十_付与した者の形態の別».«法人でない団体»

/-! ## 信用格付を付与した者 -/

-- PLACEHOLDER 419M60000002052:116_3/2 «第十四条の十一の三十_特定関係法人»
/-- 第二項括弧書: 「特定関係法人」とは、金融商品取引業等に関する内閣府令第百十六条の三第二項に規定する
特定関係法人をいう（同項: 信用格付業者の関係法人であつて、金融庁長官が、当該信用格付業者の関係法人による
信用格付業の業務の内容及び方法、信用格付に関する情報の公表状況その他の事情を勘案して、有効期間を定めて
指定した者）。同府令は未符号化であり、入力を読む。 -/
@[provision "14_11_30/2", term "特定関係法人（金融商品取引業等に関する内閣府令第百十六条の三第二項に規定する特定関係法人をいう。以下同じ。）" en "specified affiliated corporation" status "external"]
def «第十四条の十一の三十_特定関係法人» (w : «第十四条の十一の三十の事実») (p : Ref «民法».«人») : Prop :=
  w.«金商業府令第百十六条の三第二項の特定関係法人である» p = true

instance (w : «第十四条の十一の三十の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の三十_特定関係法人» w p) := by
  unfold «第十四条の十一の三十_特定関係法人»; infer_instance

/-- 第一項第二号ロ: 法人（法人でない団体で代表者又は管理人の定めのあるものを含む。）である。 -/
@[provision "14_11_30/1/2/2", term "法人（法人でない団体で代表者又は管理人の定めのあるものを含む。）であるときは" en "where it is a juridical person (including an association without legal personality that has a representative or administrator)"]
def «第十四条の十一の三十_法人又は代表者等の定めのある団体» (w : «第十四条の十一の三十の事実»)
    (p : Ref «民法».«人») : Prop :=
  match w.«第十四条の十一の三十_付与した者の形態» p with
  | .«民法上の人» => «民法».«法人» (w.«人としての事実» p)
  | .«法人でない団体» => w.«第十四条の十一の三十_代表者又は管理人の定めがある» p = true

instance (w : «第十四条の十一の三十の事実») (p : Ref «民法».«人») :
    Decidable («第十四条の十一の三十_法人又は代表者等の定めのある団体» w p) := by
  unfold «第十四条の十一の三十_法人又は代表者等の定めのある団体»; split <;> infer_instance

/-! ## 第一項（原則） -/

/-- 第一項第一号: 金融商品取引法第六十六条の二十七の登録の意義を告げた。 -/
@[provision "14_11_30/1/1", term "金融商品取引法第六十六条の二十七の登録の意義" en "significance of registration under Article 66-27 of the Financial Instruments and Exchange Act"]
def «第十四条の十一の三十第一項第一号の事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  w.«第十四条の十一の三十_登録の意義を告げた» «提供» = true

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第一項第一号の事項を告げた» w x) := by
  unfold «第十四条の十一の三十第一項第一号の事項を告げた»; infer_instance

/-- 第一項第二号イ: 信用格付を付与した者の商号、名称又は氏名を告げた。 -/
@[provision "14_11_30/1/2/1", term "商号、名称又は氏名" en "trade name or name"]
def «第十四条の十一の三十第一項第二号イの事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  w.«第十四条の十一の三十_付与した者の商号名称又は氏名を告げた» «提供» = true

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第一項第二号イの事項を告げた» w x) := by
  unfold «第十四条の十一の三十第一項第二号イの事項を告げた»; infer_instance

/-- 第一項第二号ロ: 提供した信用格付を付与した者が法人（法人でない団体で代表者又は管理人の定めのあるものを
含む。）であるときは、役員（当該団体にあつては、その代表者又は管理人）の氏名又は名称を告げた（それ以外のときは
告げる事項でない。）。 -/
@[provision "14_11_30/1/2/2", term "法人（法人でない団体で代表者又は管理人の定めのあるものを含む。）であるときは、役員（法人でない団体で代表者又は管理人の定めのあるものにあつては、その代表者又は管理人）の氏名又は名称" en "where it is a juridical person (including such an association), the names of its officers (or representative or administrator)"]
def «第十四条の十一の三十第一項第二号ロの事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  «第十四条の十一の三十_法人又は代表者等の定めのある団体» w
      (w.«信用格付を付与した者» (w.«提供した信用格付» «提供»)) →
    w.«第十四条の十一の三十_付与した者の役員又は代表者若しくは管理人の氏名又は名称を告げた» «提供» = true

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第一項第二号ロの事項を告げた» w x) := by
  unfold «第十四条の十一の三十第一項第二号ロの事項を告げた»; infer_instance

/-- 第一項第二号ハ: 付与した者の本店その他の主たる営業所又は事務所の名称及び所在地を告げた。 -/
@[provision "14_11_30/1/2/3", term "本店その他の主たる営業所又は事務所の名称及び所在地" en "name and location of the head office or other principal business office"]
def «第十四条の十一の三十第一項第二号ハの事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  w.«第十四条の十一の三十_付与した者の主たる営業所又は事務所の名称及び所在地を告げた» «提供» = true

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第一項第二号ハの事項を告げた» w x) := by
  unfold «第十四条の十一の三十第一項第二号ハの事項を告げた»; infer_instance

/-- 第一項第二号: 信用格付を付与した者に関するイからハまでに掲げる事項を告げた。 -/
@[provision "14_11_30/1/2", term "信用格付（金融商品取引法第二条第三十四項に規定する信用格付をいう。以下同じ。）を付与した者に関する次に掲げる事項" en "the following matters concerning the person who assigned the credit rating"]
def «第十四条の十一の三十第一項第二号の事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  «第十四条の十一の三十第一項第二号イの事項を告げた» w «提供» ∧
  «第十四条の十一の三十第一項第二号ロの事項を告げた» w «提供» ∧
  «第十四条の十一の三十第一項第二号ハの事項を告げた» w «提供»

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第一項第二号の事項を告げた» w x) := by
  unfold «第十四条の十一の三十第一項第二号の事項を告げた»; infer_instance

/-- 第一項第三号: 信用格付を付与した者が当該信用格付を付与するために用いる方針及び方法の概要を告げた。 -/
@[provision "14_11_30/1/3", term "信用格付を付与した者が当該信用格付を付与するために用いる方針及び方法の概要" en "outline of the policies and methods the person who assigned the credit rating uses to assign it"]
def «第十四条の十一の三十第一項第三号の事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  w.«第十四条の十一の三十_付与のために用いる方針及び方法の概要を告げた» «提供» = true

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第一項第三号の事項を告げた» w x) := by
  unfold «第十四条の十一の三十第一項第三号の事項を告げた»; infer_instance

/-- 第一項第四号: 信用格付の前提、意義及び限界を告げた。 -/
@[provision "14_11_30/1/4", term "信用格付の前提、意義及び限界" en "assumptions, significance and limitations of the credit rating"]
def «第十四条の十一の三十第一項第四号の事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  w.«第十四条の十一の三十_信用格付の前提意義及び限界を告げた» «提供» = true

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第一項第四号の事項を告げた» w x) := by
  unfold «第十四条の十一の三十第一項第四号の事項を告げた»; infer_instance

/-- 第一項: 法第十三条の四において準用する金融商品取引法第三十八条第三号に規定する内閣府令で定める事項
（第一号から第四号までに掲げるもの）をすべて告げた。 -/
@[provision "14_11_30/1", term "法第十三条の四において準用する金融商品取引法第三十八条第三号に規定する金融商品取引法第六十六条の二十七の登録の意義その他の事項として内閣府令で定める事項は、次に掲げるものとする" en "the significance of registration under Article 66-27 of the FIEA and other matters specified by Cabinet Office Order under Article 38(iii) of the FIEA as applied by Article 13-4 of the Act are the following"]
def «第十四条の十一の三十第一項の事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  «第十四条の十一の三十第一項第一号の事項を告げた» w «提供» ∧
  «第十四条の十一の三十第一項第二号の事項を告げた» w «提供» ∧
  «第十四条の十一の三十第一項第三号の事項を告げた» w «提供» ∧
  «第十四条の十一の三十第一項第四号の事項を告げた» w «提供»

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第一項の事項を告げた» w x) := by
  unfold «第十四条の十一の三十第一項の事項を告げた»; infer_instance

/-! ## 第二項（特定関係法人の付与した信用格付） -/

/-- 第二項第一号: 金融商品取引法第六十六条の二十七の登録の意義を告げた。 -/
@[provision "14_11_30/2/1", term "金融商品取引法第六十六条の二十七の登録の意義" en "significance of registration under Article 66-27 of the Financial Instruments and Exchange Act"]
def «第十四条の十一の三十第二項第一号の事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  w.«第十四条の十一の三十_登録の意義を告げた» «提供» = true

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第二項第一号の事項を告げた» w x) := by
  unfold «第十四条の十一の三十第二項第一号の事項を告げた»; infer_instance

/-- 第二項第二号: 金融庁長官が金融商品取引業等に関する内閣府令第百十六条の三第二項の規定に基づき、その関係法人
（同令第二百九十五条第三項第十号に規定する関係法人）を当該特定関係法人として指定した信用格付業者の商号又は名称
及び登録番号を告げた。 -/
@[provision "14_11_30/2/2", term "金融庁長官が金融商品取引業等に関する内閣府令第百十六条の三第二項の規定に基づき、その関係法人（同令第二百九十五条第三項第十号に規定する関係法人をいう。第三十四条の二の三十第二項第二号、第三十四条の五十三の十七第二項第二号及び第三十四条の六十三の五十八第二項第二号において同じ。）を当該特定関係法人として指定した信用格付業者の商号又は名称及び登録番号" en "trade name or name and registration number of the credit rating agency whose affiliate was designated as the specified affiliated corporation"]
def «第十四条の十一の三十第二項第二号の事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  w.«第十四条の十一の三十_指定に係る信用格付業者の商号又は名称及び登録番号を告げた» «提供» = true

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第二項第二号の事項を告げた» w x) := by
  unfold «第十四条の十一の三十第二項第二号の事項を告げた»; infer_instance

/-- 第二項第三号: 当該特定関係法人が信用格付業（金融商品取引法第二条第三十五項に規定する信用格付業）を示す
ものとして使用する呼称を告げた。 -/
@[provision "14_11_30/2/3", term "当該特定関係法人が信用格付業（金融商品取引法第二条第三十五項に規定する信用格付業をいう。第三十四条の二の三十第二項第三号、第三十四条の五十三の十七第二項第三号及び第三十四条の六十三の五十八第二項第三号において同じ。）を示すものとして使用する呼称" en "designation the specified affiliated corporation uses to indicate credit rating business"]
def «第十四条の十一の三十第二項第三号の事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  w.«第十四条の十一の三十_特定関係法人が信用格付業を示すものとして使用する呼称を告げた» «提供» = true

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第二項第三号の事項を告げた» w x) := by
  unfold «第十四条の十一の三十第二項第三号の事項を告げた»; infer_instance

/-- 第二項第四号: 信用格付を付与した特定関係法人が当該信用格付を付与するために用いる方針及び方法の概要、又は
当該概要に関する情報を第二号に規定する信用格付業者から入手する方法を告げた（いずれかで足りる。）。 -/
@[provision "14_11_30/2/4", term "信用格付を付与した特定関係法人が当該信用格付を付与するために用いる方針及び方法の概要又は当該概要に関する情報を第二号に規定する信用格付業者から入手する方法" en "outline of the policies and methods the specified affiliated corporation uses, or how to obtain information on it from the credit rating agency"]
def «第十四条の十一の三十第二項第四号の事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  w.«第十四条の十一の三十_付与のために用いる方針及び方法の概要を告げた» «提供» = true ∨
  w.«第十四条の十一の三十_概要に関する情報を信用格付業者から入手する方法を告げた» «提供» = true

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第二項第四号の事項を告げた» w x) := by
  unfold «第十四条の十一の三十第二項第四号の事項を告げた»; infer_instance

/-- 第二項第五号: 信用格付の前提、意義及び限界を告げた。 -/
@[provision "14_11_30/2/5", term "信用格付の前提、意義及び限界" en "assumptions, significance and limitations of the credit rating"]
def «第十四条の十一の三十第二項第五号の事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  w.«第十四条の十一の三十_信用格付の前提意義及び限界を告げた» «提供» = true

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第二項第五号の事項を告げた» w x) := by
  unfold «第十四条の十一の三十第二項第五号の事項を告げた»; infer_instance

/-- 第二項: 特定関係法人の付与した信用格付について内閣府令で定める事項（第一号から第五号までに掲げるもの）を
すべて告げた。 -/
@[provision "14_11_30/2", term "次に掲げるもの" en "the following (for a credit rating assigned by a specified affiliated corporation)"]
def «第十四条の十一の三十第二項の事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  «第十四条の十一の三十第二項第一号の事項を告げた» w «提供» ∧
  «第十四条の十一の三十第二項第二号の事項を告げた» w «提供» ∧
  «第十四条の十一の三十第二項第三号の事項を告げた» w «提供» ∧
  «第十四条の十一の三十第二項第四号の事項を告げた» w «提供» ∧
  «第十四条の十一の三十第二項第五号の事項を告げた» w «提供»

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十第二項の事項を告げた» w x) := by
  unfold «第十四条の十一の三十第二項の事項を告げた»; infer_instance

/-- 第一項・第二項: 法第十三条の四において準用する金融商品取引法第三十八条第三号に規定する「登録の意義その他の
事項として内閣府令で定める事項」をすべて告げた。提供した信用格付を付与した者が特定関係法人であるときは、前項の
規定にかかわらず第二項の事項により、それ以外のときは第一項の事項による。 -/
@[provision "14_11_30/2", term "前項の規定にかかわらず、特定関係法人（金融商品取引業等に関する内閣府令第百十六条の三第二項に規定する特定関係法人をいう。以下同じ。）の付与した信用格付については、法第十三条の四において準用する金融商品取引法第三十八条第三号に規定する金融商品取引法第六十六条の二十七の登録の意義その他の事項として内閣府令で定める事項は、次に掲げるものとする"
    en "notwithstanding the preceding paragraph, for a credit rating assigned by a specified affiliated corporation, the matters specified by Cabinet Office Order under Article 38(iii) of the FIEA as applied by Article 13-4 of the Act are the following"]
def «第十四条の十一の三十_内閣府令で定める事項を告げた» (w : «第十四条の十一の三十の事実»)
    («提供» : Ref «信用格付の提供») : Prop :=
  if «第十四条の十一の三十_特定関係法人» w (w.«信用格付を付与した者» (w.«提供した信用格付» «提供»)) then
    «第十四条の十一の三十第二項の事項を告げた» w «提供»
  else
    «第十四条の十一の三十第一項の事項を告げた» w «提供»

instance (w : «第十四条の十一の三十の事実») (x : Ref «信用格付の提供») :
    Decidable («第十四条の十一の三十_内閣府令で定める事項を告げた» w x) := by
  unfold «第十四条の十一の三十_内閣府令で定める事項を告げた»; infer_instance

end «銀行法施行規則»
