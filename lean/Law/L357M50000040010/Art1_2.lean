import Horei
import Law.L129AC0000000089.Persons
import Law.L356AC0000000059.Art2

/-! # 銀行法施行規則 第一条の二（会社の財務及び営業の方針の決定に対して重要な影響を与えることが推測される事実が存在するものとされる要件）

法第二条第九項の「内閣府令で定める要件」を、財務諸表等の用語、様式及び作成方法に関する規則
（昭和三十八年大蔵省令第五十九号。財務諸表等規則）第八条第六項第二号イからホまでに掲げる要件とする。

* 同号柱書は「次に掲げるいずれかの要件に該当する場合」であるから、イからホまでのいずれかに該当すれば
  要件に該当する。同号柱書の議決権の割合（百分の十五以上百分の二十未満）は要件に含めない（法第二条第九項が
  百分の十五の基準値として自ら定める。）。
* 財務諸表等規則は未符号化のため、イからホまでの各要件はそれぞれ一つの事実を読む外部の定義
  （`PLACEHOLDER 338M50000040059:8/6/2/…`）とする。その語は同規則第八条第六項第二号イからホまでの文言
  （`applies "338M50000040059:8/6/2/…"`）による。
  「子会社以外の他の会社等」は当該会社、「自己」は議決権の保有者と読む。「重要な」融資・技術・取引の
  判断は同規則の要件の内容であり、同規則が符号化されるまでその判断ごと事実とする。

関係による符号化（`Horei.Relation`）: 議決権の保有者と会社はいずれも人（`Ref «民法».«人»`）であり、イからホまでの
事実はその二人の間の事実（`«第一条の二_重要な影響の推測に係る事実»`。引数は保有者、会社の順）とする。旧符号化は
保有者と会社の組ごとの記録を番号で持ち、その一覧を引数としていた。規定は保有者と会社を `«議決権の保有者»`・
`«子会社以外の他の会社等»` として受け取り（旧符号化の番号の欄の語）、法第二条第九項の
`«銀行法».«内閣府令で定める要件に該当する»`（保有者・会社）に答える（`defines`）。
-/

open Horei

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第一条の二 -/

/-- 第一条の二: 議決権の保有者（自己）と会社（子会社以外の他の会社等）との間の、財務諸表等規則
第八条第六項第二号イからホまでの要件に係る事実。 -/
@[provision "1_2/1", situation]
structure «第一条の二_重要な影響の推測に係る事実» where
  /-- 財務諸表等規則第八条第六項第二号イ: 役員若しくは使用人である者、又はこれらであつた者で自己が
  当該会社の財務及び営業又は事業の方針の決定に関して影響を与えることができる者が、当該会社の
  代表取締役、取締役又はこれらに準ずる役職に就任しているか。 -/
  «役員若しくは使用人等が代表取締役等に就任している» :
    («議決権の保有者» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 財務諸表等規則第八条第六項第二号ロ: 当該会社に対して重要な融資を行つているか。 -/
  «重要な融資を行つている» : («議決権の保有者» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 財務諸表等規則第八条第六項第二号ハ: 当該会社に対して重要な技術を提供しているか。 -/
  «重要な技術を提供している» : («議決権の保有者» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 財務諸表等規則第八条第六項第二号ニ: 当該会社との間に重要な販売、仕入れその他の営業上又は
  事業上の取引があるか。 -/
  «重要な営業上又は事業上の取引がある» :
    («議決権の保有者» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
  /-- 財務諸表等規則第八条第六項第二号ホ: その他当該会社の財務及び営業又は事業の方針の決定に
  対して重要な影響を与えることができることが推測される事実が存在するか。 -/
  «その他重要な影響を与えることができることが推測される事実が存在する» :
    («議決権の保有者» : Ref «民法».«人») → («会社» : Ref «民法».«人») → Bool
attribute [provision "1_2/1", applies "338M50000040059:8/6/2/1", term "役員若しくは使用人である者、又はこれらであつた者で自己が子会社以外の他の会社等の財務及び営業又は事業の方針の決定に関して影響を与えることができる者が、当該子会社以外の他の会社等の代表取締役、取締役又はこれらに準ずる役職に就任している" en "a person who is or was an officer or employee and through whom the holder can influence decisions on the financial, operating or business policies of the company holds a post as representative director, director or equivalent of that company" status "external"] «銀行法施行規則».«第一条の二_重要な影響の推測に係る事実».«役員若しくは使用人等が代表取締役等に就任している»
attribute [provision "1_2/1", applies "338M50000040059:8/6/2/2", term "子会社以外の他の会社等に対して重要な融資を行つている" en "provides material financing to the company other than a subsidiary" status "external"] «銀行法施行規則».«第一条の二_重要な影響の推測に係る事実».«重要な融資を行つている»
attribute [provision "1_2/1", applies "338M50000040059:8/6/2/3", term "子会社以外の他の会社等に対して重要な技術を提供している" en "provides material technology to the company other than a subsidiary" status "external"] «銀行法施行規則».«第一条の二_重要な影響の推測に係る事実».«重要な技術を提供している»
attribute [provision "1_2/1", applies "338M50000040059:8/6/2/4", term "子会社以外の他の会社等との間に重要な販売、仕入れその他の営業上又は事業上の取引がある" en "has material sales, purchases or other operating or business transactions with the company other than a subsidiary" status "external"] «銀行法施行規則».«第一条の二_重要な影響の推測に係る事実».«重要な営業上又は事業上の取引がある»
attribute [provision "1_2/1", applies "338M50000040059:8/6/2/5", term "その他子会社以外の他の会社等の財務及び営業又は事業の方針の決定に対して重要な影響を与えることができることが推測される事実が存在する" en "other facts exist from which it is presumed that the holder can exert a material influence on decisions on the financial, operating or business policies of the company other than a subsidiary" status "external"] «銀行法施行規則».«第一条の二_重要な影響の推測に係る事実».«その他重要な影響を与えることができることが推測される事実が存在する»

-- PLACEHOLDER 338M50000040059:8/6/2/1 «第一条の二_財務諸表等規則第八条第六項第二号イ»
/-- 財務諸表等規則第八条第六項第二号イ: 役員若しくは使用人である者、又はこれらであつた者で自己が
子会社以外の他の会社等の財務及び営業又は事業の方針の決定に関して影響を与えることができる者が、
当該子会社以外の他の会社等の代表取締役、取締役又はこれらに準ずる役職に就任していること
（同規則が符号化されるまでは事実とする。）。 -/
@[provision "1_2/1", applies "338M50000040059:8/6/2/1", term "役員若しくは使用人である者、又はこれらであつた者で自己が子会社以外の他の会社等の財務及び営業又は事業の方針の決定に関して影響を与えることができる者が、当該子会社以外の他の会社等の代表取締役、取締役又はこれらに準ずる役職に就任している"
    en "a person who is or was an officer or employee and through whom the holder can influence decisions on the financial, operating or business policies of the company holds a post as representative director, director or equivalent of that company" status "external"]
def «第一条の二_財務諸表等規則第八条第六項第二号イ» (w : «第一条の二_重要な影響の推測に係る事実»)
    («議決権の保有者» «子会社以外の他の会社等» : Ref «民法».«人») : Prop :=
  w.«役員若しくは使用人等が代表取締役等に就任している» «議決権の保有者» «子会社以外の他の会社等» = true

instance (w : «第一条の二_重要な影響の推測に係る事実») (h c : Ref «民法».«人») :
    Decidable («第一条の二_財務諸表等規則第八条第六項第二号イ» w h c) := by
  unfold «第一条の二_財務諸表等規則第八条第六項第二号イ»; infer_instance

-- PLACEHOLDER 338M50000040059:8/6/2/2 «第一条の二_財務諸表等規則第八条第六項第二号ロ»
/-- 財務諸表等規則第八条第六項第二号ロ: 子会社以外の他の会社等に対して重要な融資を行つていること
（同規則が符号化されるまでは事実とする。）。 -/
@[provision "1_2/1", applies "338M50000040059:8/6/2/2", term "子会社以外の他の会社等に対して重要な融資を行つている"
    en "provides material financing to the company other than a subsidiary" status "external"]
def «第一条の二_財務諸表等規則第八条第六項第二号ロ» (w : «第一条の二_重要な影響の推測に係る事実»)
    («議決権の保有者» «子会社以外の他の会社等» : Ref «民法».«人») : Prop :=
  w.«重要な融資を行つている» «議決権の保有者» «子会社以外の他の会社等» = true

instance (w : «第一条の二_重要な影響の推測に係る事実») (h c : Ref «民法».«人») :
    Decidable («第一条の二_財務諸表等規則第八条第六項第二号ロ» w h c) := by
  unfold «第一条の二_財務諸表等規則第八条第六項第二号ロ»; infer_instance

-- PLACEHOLDER 338M50000040059:8/6/2/3 «第一条の二_財務諸表等規則第八条第六項第二号ハ»
/-- 財務諸表等規則第八条第六項第二号ハ: 子会社以外の他の会社等に対して重要な技術を提供していること
（同規則が符号化されるまでは事実とする。）。 -/
@[provision "1_2/1", applies "338M50000040059:8/6/2/3", term "子会社以外の他の会社等に対して重要な技術を提供している"
    en "provides material technology to the company other than a subsidiary" status "external"]
def «第一条の二_財務諸表等規則第八条第六項第二号ハ» (w : «第一条の二_重要な影響の推測に係る事実»)
    («議決権の保有者» «子会社以外の他の会社等» : Ref «民法».«人») : Prop :=
  w.«重要な技術を提供している» «議決権の保有者» «子会社以外の他の会社等» = true

instance (w : «第一条の二_重要な影響の推測に係る事実») (h c : Ref «民法».«人») :
    Decidable («第一条の二_財務諸表等規則第八条第六項第二号ハ» w h c) := by
  unfold «第一条の二_財務諸表等規則第八条第六項第二号ハ»; infer_instance

-- PLACEHOLDER 338M50000040059:8/6/2/4 «第一条の二_財務諸表等規則第八条第六項第二号ニ»
/-- 財務諸表等規則第八条第六項第二号ニ: 子会社以外の他の会社等との間に重要な販売、仕入れその他の
営業上又は事業上の取引があること（同規則が符号化されるまでは事実とする。）。 -/
@[provision "1_2/1", applies "338M50000040059:8/6/2/4", term "子会社以外の他の会社等との間に重要な販売、仕入れその他の営業上又は事業上の取引がある"
    en "has material sales, purchases or other operating or business transactions with the company other than a subsidiary" status "external"]
def «第一条の二_財務諸表等規則第八条第六項第二号ニ» (w : «第一条の二_重要な影響の推測に係る事実»)
    («議決権の保有者» «子会社以外の他の会社等» : Ref «民法».«人») : Prop :=
  w.«重要な営業上又は事業上の取引がある» «議決権の保有者» «子会社以外の他の会社等» = true

instance (w : «第一条の二_重要な影響の推測に係る事実») (h c : Ref «民法».«人») :
    Decidable («第一条の二_財務諸表等規則第八条第六項第二号ニ» w h c) := by
  unfold «第一条の二_財務諸表等規則第八条第六項第二号ニ»; infer_instance

-- PLACEHOLDER 338M50000040059:8/6/2/5 «第一条の二_財務諸表等規則第八条第六項第二号ホ»
/-- 財務諸表等規則第八条第六項第二号ホ: その他子会社以外の他の会社等の財務及び営業又は事業の方針の
決定に対して重要な影響を与えることができることが推測される事実が存在すること（同規則が符号化される
までは事実とする。）。 -/
@[provision "1_2/1", applies "338M50000040059:8/6/2/5", term "その他子会社以外の他の会社等の財務及び営業又は事業の方針の決定に対して重要な影響を与えることができることが推測される事実が存在する"
    en "other facts exist from which it is presumed that the holder can exert a material influence on decisions on the financial, operating or business policies of the company other than a subsidiary" status "external"]
def «第一条の二_財務諸表等規則第八条第六項第二号ホ» (w : «第一条の二_重要な影響の推測に係る事実»)
    («議決権の保有者» «子会社以外の他の会社等» : Ref «民法».«人») : Prop :=
  w.«その他重要な影響を与えることができることが推測される事実が存在する» «議決権の保有者»
    «子会社以外の他の会社等» = true

instance (w : «第一条の二_重要な影響の推測に係る事実») (h c : Ref «民法».«人») :
    Decidable («第一条の二_財務諸表等規則第八条第六項第二号ホ» w h c) := by
  unfold «第一条の二_財務諸表等規則第八条第六項第二号ホ»; infer_instance

/-- 第一条の二: 議決権の保有者が会社について、財務諸表等規則第八条第六項第二号イからホまでに掲げる要件の
いずれかに該当する。 -/
@[provision "1_2/1", term "第八条第六項第二号イからホまでに掲げる要件"
    en "requirements listed in Article 8(6)(ii)(a) to (e)"]
def «第一条の二_イからホまでに掲げる要件のいずれかに該当する» (w : «第一条の二_重要な影響の推測に係る事実»)
    («議決権の保有者» «子会社以外の他の会社等» : Ref «民法».«人») : Prop :=
  «第一条の二_財務諸表等規則第八条第六項第二号イ» w «議決権の保有者» «子会社以外の他の会社等» ∨
  «第一条の二_財務諸表等規則第八条第六項第二号ロ» w «議決権の保有者» «子会社以外の他の会社等» ∨
  «第一条の二_財務諸表等規則第八条第六項第二号ハ» w «議決権の保有者» «子会社以外の他の会社等» ∨
  «第一条の二_財務諸表等規則第八条第六項第二号ニ» w «議決権の保有者» «子会社以外の他の会社等» ∨
  «第一条の二_財務諸表等規則第八条第六項第二号ホ» w «議決権の保有者» «子会社以外の他の会社等»

instance (w : «第一条の二_重要な影響の推測に係る事実») (h c : Ref «民法».«人») :
    Decidable («第一条の二_イからホまでに掲げる要件のいずれかに該当する» w h c) := by
  unfold «第一条の二_イからホまでに掲げる要件のいずれかに該当する»; infer_instance

/-- 第一条の二: 法第二条第九項に規定する内閣府令で定める要件は、財務諸表等規則第八条第六項第二号
イからホまでに掲げる要件とする。議決権の保有者が、会社（子会社以外の他の会社等）について、そのいずれかの要件に
該当する。 -/
@[provision "1_2/1", term "法第二条第九項に規定する内閣府令で定める要件は、財務諸表等の用語、様式及び作成方法に関する規則（昭和三十八年大蔵省令第五十九号。以下「財務諸表等規則」という。）第八条第六項第二号イからホまでに掲げる要件とする" en "the requirements specified by Cabinet Office Order under Article 2(9) of the Act are those listed in Article 8(6)(ii)(a) to (e) of the Regulation on Terminology, Forms and Preparation Methods of Financial Statements (the Financial Statements Regulation)", defines «銀行法».«内閣府令で定める要件に該当する»]
def «第一条の二_内閣府令で定める要件に該当する» (w : «第一条の二_重要な影響の推測に係る事実»)
    («議決権の保有者» «子会社以外の他の会社等» : Ref «民法».«人») : Prop :=
  «第一条の二_イからホまでに掲げる要件のいずれかに該当する» w «議決権の保有者» «子会社以外の他の会社等»

instance (w : «第一条の二_重要な影響の推測に係る事実») (h c : Ref «民法».«人») :
    Decidable («第一条の二_内閣府令で定める要件に該当する» w h c) := by
  unfold «第一条の二_内閣府令で定める要件に該当する»; infer_instance

end «銀行法施行規則»
