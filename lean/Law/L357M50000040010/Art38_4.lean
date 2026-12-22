import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_61
import Law.L357CO0000000040.Art16_13
import Law.L357M50000040010.Art5

/-! # 銀行法施行規則 第三十八条の四（電子決済等代行業を営む外国法人又は外国に住所を有する個人等に係る特例）

金融庁長官等に提出する書類の英語による記載（第一項）、添付書類に代えてこれに準ずるものを提出すること
（第二項）、及び正当な事由により添付書類等を提出できない場合の提出の免除（第三項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 「電子決済等代行業を営む外国法人又は外国に住所を有する個人」（営もうとする者を含む。以下この条において
  同じ。）は人（`Ref «民法».«人»`）について `«第三十八条の四_電子決済等代行業を営む外国法人等»` で判断する。
  電子決済等代行業を営むかは法第二条第二十一項の `«電子決済等代行業»`（その者の営む行為）、営もうとするかは
  その者の事実、外国法人又は外国に住所を有する個人であるかは施行令第十六条の十三の
  `«銀行法施行令».«第十六条の十三_外国法人又は外国に住所を有する個人»`（共有の人の事実と、法第五十二条の
  六十一の五の個人である申請者の事実）による。参照符号化は判定の対象となる者の営業・人の別・個人の事実を一つの
  記録に持たせていたが、これはその者の事実に置き換わる。
* 第一項は「その他の者」を含むので、提出者の別を問わない。一の提出書類は実体（`«第三十八条の四の提出書類»`）で、
  法（第七章の六及び第五十三条第六項に限る。）又はこの府令の規定により提出するか、提出先（行政機関。金融庁長官等であるかは
  第五条の `«金融庁長官等»`）、特別の事情はその書類の事実である。参照符号化は提出先を金融庁長官等の別の列挙で
  問うていたが、第五条の移行に従つて行政機関に置き換わる。「特別の事情」は判断を要する語（`status "open"`）とする。
* 第二項・第三項の一の添付書類は実体（`«第三十八条の四の添付書類»`）で、提出することとされる者、種類（法第五十二条の
  六十一の三第二項に規定する書類又は府令による書面）、府令による書面の提出先、代えて提出するものが準ずるものか、
  正当な事由はその添付書類の事実である。
  法第五十二条の六十一の三第二項に規定する書類は、その者に同項の添付義務（`«第五十二条の六十一の三第二項_添付義務»`）
  が生じるときの書類とする（参照符号化は登録申請の記録を添付書類の値に持たせていたが、提出することとされる者の
  登録申請の事実に置き換わる。）。第三十八条の三の添付書類とは種類の別が異なる（同条は法第五十二条の六十の四第二項の
  書類を挙げる。）ので、同条の実体を用いない。「これに準ずるもの」「本国の法令又は慣行その他の正当な事由」は判断を
  要する語とする。
* 第二項・第三項はいずれも許容（「できる」「要しない」）であり、義務を課さない。本文が述べない「提出の要件を満たす」
  ことの総括は置かない。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第二項: 添付書類の種類。 -/
@[provision "38_4/2", term "法第五十二条の六十一の三第二項に規定する書類又はこの府令の規定により申請書若しくは届出書に添付して金融庁長官等に提出することとされる書面"
    en "documents prescribed in Article 52-61-3(2) of the Act or documents to be attached under this Ordinance"]
inductive «第三十八条の四_添付書類の種類» where
  /-- 法第五十二条の六十一の三第二項に規定する書類（登録申請書の添付書類）。 -/
  | «法第五十二条の六十一の三第二項に規定する書類»
  /-- この府令の規定により申請書又は届出書に添付して提出することとされる書面。 -/
  | «府令により申請書又は届出書に添付する書面»
  deriving Repr, DecidableEq
attribute [provision "38_4/2", term "法第五十二条の六十一の三第二項に規定する書類" en "documents prescribed in Article 52-61-3(2) of the Act"] «銀行法施行規則».«第三十八条の四_添付書類の種類».«法第五十二条の六十一の三第二項に規定する書類»
attribute [provision "38_4/2", term "この府令の規定により申請書若しくは届出書に添付して金融庁長官等に提出することとされる書面" en "documents to be attached to an application or notification and submitted to the Commissioner of the Financial Services Agency etc. under this Ordinance"] «銀行法施行規則».«第三十八条の四_添付書類の種類».«府令により申請書又は届出書に添付する書面»

/-- 第一項: 金融庁長官等に提出する一の書類。 -/
@[provision "38_4/1", term "書類" en "document", entity]
structure «第三十八条の四の提出書類» where
  deriving Repr, DecidableEq

/-- 第二項: 提出することとされる一の添付書類。 -/
@[provision "38_4/2", term "当該添付書類" en "the attached document", entity]
structure «第三十八条の四の添付書類» where
  deriving Repr, DecidableEq

/-- 第三十八条の四の判断に必要な、電子決済等代行業を営む外国法人又は外国に住所を有する個人、その提出書類と
添付書類に関する事実。 -/
@[provision "38_4", situation]
structure «第三十八条の四の事実» extends «登録の申請に関する事実», «電子決済等代行業の事実»,
    «第五十二条の六十一の三の登録申請の事実», «金融庁長官等の事実» where
  /-- 第一項括弧書: その者が電子決済等代行業を営もうとするか。 -/
  «第三十八条の四_電子決済等代行業を営もうとする» : Ref «民法».«人» → Bool
  /-- 第一項: その書類を法（第七章の六及び第五十三条第六項に限る。）又はこの府令の規定により提出するか。 -/
  «第三十八条の四_法又はこの府令の規定により» : Ref «第三十八条の四の提出書類» → Bool
  /-- 第一項: その書類を提出する先（行政機関）。 -/
  «第三十八条の四_書類の提出先» : Ref «第三十八条の四の提出書類» → Ref «国家行政組織法».«行政機関»
  /-- 第一項: 特別の事情によりその書類を日本語をもつて記載することができないか（判断を要する。）。 -/
  «第三十八条の四_特別の事情により日本語で記載できない» : Ref «第三十八条の四の提出書類» → Bool
  /-- 第二項: その添付書類を提出することとされる者。 -/
  «第三十八条の四_添付書類を提出することとされる者» : Ref «第三十八条の四の添付書類» → Ref «民法».«人»
  /-- 第二項: 添付書類の種類。 -/
  «第三十八条の四_添付書類の種類» : Ref «第三十八条の四の添付書類» → «第三十八条の四_添付書類の種類»
  /-- 第二項: 府令による書面である場合の、その書面を提出することとされる先（行政機関）。 -/
  «第三十八条の四_書面の提出先» : Ref «第三十八条の四の添付書類» → Ref «国家行政組織法».«行政機関»
  /-- 第二項: 当該添付書類に代えて提出するものが、これに準ずるものであるか（判断を要する。）。 -/
  «第三十八条の四_これに準ずるもの» : Ref «第三十八条の四の添付書類» → Bool
  /-- 第三項: 本国の法令又は慣行その他の正当な事由により添付書類等のいずれをも提出することができないか
  （判断を要する。）。 -/
  «第三十八条の四_正当な事由により添付書類等を提出できない» : Ref «第三十八条の四の添付書類» → Bool
attribute [provision "38_4/1", term "電子決済等代行業を営もうとする" en "intends to conduct electronic payment intermediary business"] «銀行法施行規則».«第三十八条の四の事実».«第三十八条の四_電子決済等代行業を営もうとする»
attribute [provision "38_4/1", term "法（第七章の六及び第五十三条第六項に限る。）又はこの府令の規定により" en "under the Act (limited to Chapter VII-6 and Article 53(6)) or this Ordinance"] «銀行法施行規則».«第三十八条の四の事実».«第三十八条の四_法又はこの府令の規定により»
attribute [provision "38_4/1", term "金融庁長官等に提出する" en "submits to the Commissioner of the Financial Services Agency etc."] «銀行法施行規則».«第三十八条の四の事実».«第三十八条の四_書類の提出先»
attribute [provision "38_4/1", term "特別の事情により日本語をもつて記載することができない" en "cannot be written in Japanese owing to special circumstances"] «銀行法施行規則».«第三十八条の四の事実».«第三十八条の四_特別の事情により日本語で記載できない»
attribute [provision "38_4/2", term "提出することとされる" en "is to submit"] «銀行法施行規則».«第三十八条の四の事実».«第三十八条の四_添付書類を提出することとされる者»
attribute [provision "38_4/2", term "法第五十二条の六十一の三第二項に規定する書類又はこの府令の規定により申請書若しくは届出書に添付して金融庁長官等に提出することとされる書面" en "documents prescribed in Article 52-61-3(2) of the Act or documents to be attached under this Ordinance"] «銀行法施行規則».«第三十八条の四の事実».«第三十八条の四_添付書類の種類»
attribute [provision "38_4/2", term "金融庁長官等に提出することとされる" en "to be submitted to the Commissioner of the Financial Services Agency etc."] «銀行法施行規則».«第三十八条の四の事実».«第三十八条の四_書面の提出先»
attribute [provision "38_4/2", term "これに準ずるもの" en "equivalent of the attached document"] «銀行法施行規則».«第三十八条の四の事実».«第三十八条の四_これに準ずるもの»
attribute [provision "38_4/3", term "その本国の法令又は慣行その他の正当な事由により添付書類又は前項に規定するこれに準ずるもの（以下この項において「添付書類等」という。）のいずれをも金融庁長官等に提出することができない" en "cannot submit any of the attached documents etc. owing to the laws, regulations or practices of the home country or other legitimate reason"] «銀行法施行規則».«第三十八条の四の事実».«第三十八条の四_正当な事由により添付書類等を提出できない»

/-! ## 電子決済等代行業を営む外国法人又は外国に住所を有する個人 -/

/-- 第一項括弧書: 電子決済等代行業を営む外国法人又は外国に住所を有する個人（電子決済等代行業を営もうとする
外国法人又は外国に住所を有する個人を含む。以下この条において同じ。）。 -/
@[provision "38_4/1", term "電子決済等代行業を営む外国法人又は外国に住所を有する個人（電子決済等代行業を営もうとする外国法人又は外国に住所を有する個人を含む。以下この条において同じ。）"
    en "foreign corporation or individual domiciled abroad conducting electronic payment intermediary services (Article 38-4)"]
def «第三十八条の四_電子決済等代行業を営む外国法人等» (w : «第三十八条の四の事実») («者» : Ref «民法».«人») :
    Prop :=
  («電子決済等代行業» w.«to電子決済等代行業の事実» «者» ∨
    w.«第三十八条の四_電子決済等代行業を営もうとする» «者» = true) ∧
  «銀行法施行令».«第十六条の十三_外国法人又は外国に住所を有する個人» w.«to登録の申請に関する事実» «者»

instance (w : «第三十八条の四の事実») (p : Ref «民法».«人») :
    Decidable («第三十八条の四_電子決済等代行業を営む外国法人等» w p) := by
  unfold «第三十八条の四_電子決済等代行業を営む外国法人等»; infer_instance

/-! ## 第一項（英語による記載） -/

/-- 第一項: 法（第七章の六及び第五十三条第六項に限る。）又はこの府令の規定により（電子決済等代行業を営む
外国法人又は外国に住所を有する個人その他の者が）金融庁長官等に提出する書類である。 -/
@[provision "38_4/1", term "法（第七章の六及び第五十三条第六項に限る。）又はこの府令の規定により電子決済等代行業を営む外国法人又は外国に住所を有する個人（電子決済等代行業を営もうとする外国法人又は外国に住所を有する個人を含む。以下この条において同じ。）その他の者が金融庁長官等に提出する書類"
    en "document that a foreign corporation or individual domiciled abroad conducting electronic payment intermediary business or any other person submits to the Commissioner of the Financial Services Agency etc. under the Act (limited to Chapter VII-6 and Article 53(6)) or this Ordinance"]
def «第三十八条の四第一項_対象となる書類» (w : «第三十八条の四の事実») (d : Ref «第三十八条の四の提出書類») :
    Prop :=
  w.«第三十八条の四_法又はこの府令の規定により» d = true ∧
  «金融庁長官等» w.«to金融庁長官等の事実» (w.«第三十八条の四_書類の提出先» d)

instance (w : «第三十八条の四の事実») (d : Ref «第三十八条の四の提出書類») :
    Decidable («第三十八条の四第一項_対象となる書類» w d) := by
  unfold «第三十八条の四第一項_対象となる書類»; infer_instance

/-- 第一項: 特別の事情により日本語をもつて記載することができないものである。 -/
@[provision "38_4/1", term "特別の事情により日本語をもつて記載することができない"
    en "cannot be written in Japanese owing to special circumstances" status "open"]
def «第三十八条の四第一項_特別の事情» (w : «第三十八条の四の事実») (d : Ref «第三十八条の四の提出書類») : Prop :=
  w.«第三十八条の四_特別の事情により日本語で記載できない» d = true

instance (w : «第三十八条の四の事実») (d : Ref «第三十八条の四の提出書類») :
    Decidable («第三十八条の四第一項_特別の事情» w d) := by
  unfold «第三十八条の四第一項_特別の事情»; infer_instance

/-- 第一項: 法（第七章の六及び第五十三条第六項に限る。）又はこの府令の規定により電子決済等代行業を営む外国法人
又は外国に住所を有する個人その他の者が金融庁長官等に提出する書類で、特別の事情により日本語をもつて記載する
ことができないものがあるときは、英語で記載することができる。 -/
@[provision "38_4/1", term "法（第七章の六及び第五十三条第六項に限る。）又はこの府令の規定により電子決済等代行業を営む外国法人又は外国に住所を有する個人（電子決済等代行業を営もうとする外国法人又は外国に住所を有する個人を含む。以下この条において同じ。）その他の者が金融庁長官等に提出する書類で、特別の事情により日本語をもつて記載することができないものがあるときは、英語で記載することができる"
    en "where a document submitted to the Commissioner of the Financial Services Agency etc. cannot be written in Japanese owing to special circumstances, it may be prepared in English"]
def «第三十八条の四第一項_英語で記載することができる» (w : «第三十八条の四の事実»)
    (d : Ref «第三十八条の四の提出書類») : Prop :=
  «第三十八条の四第一項_対象となる書類» w d ∧ «第三十八条の四第一項_特別の事情» w d

instance (w : «第三十八条の四の事実») (d : Ref «第三十八条の四の提出書類») :
    Decidable («第三十八条の四第一項_英語で記載することができる» w d) := by
  unfold «第三十八条の四第一項_英語で記載することができる»; infer_instance

/-! ## 第二項（添付書類に準ずるもの） -/

/-- 第二項: 「添付書類」とは、法第五十二条の六十一の三第二項に規定する書類又はこの府令の規定により申請書
若しくは届出書に添付して金融庁長官等に提出することとされる書面をいう（その者が提出することとされるもの。
同項の書類は、その者に同項の添付義務が生じるときのものとする。）。 -/
@[provision "38_4/2", term "法第五十二条の六十一の三第二項に規定する書類又はこの府令の規定により申請書若しくは届出書に添付して金融庁長官等に提出することとされる書面（以下この項及び次項において「添付書類」という"
    en "documents prescribed in Article 52-61-3(2) of the Act or documents to be attached to an application or notification and submitted to the Commissioner of the Financial Services Agency etc. under this Ordinance (\"attached documents\")"]
def «第三十八条の四第二項_添付書類» (w : «第三十八条の四の事実») («者» : Ref «民法».«人»)
    (a : Ref «第三十八条の四の添付書類») : Prop :=
  w.«第三十八条の四_添付書類を提出することとされる者» a = «者» ∧
  ((w.«第三十八条の四_添付書類の種類» a = .«法第五十二条の六十一の三第二項に規定する書類» ∧
      («第五十二条の六十一の三第二項_添付義務» w.«to第五十二条の六十一の三の登録申請の事実» «者»).isSome) ∨
    (w.«第三十八条の四_添付書類の種類» a = .«府令により申請書又は届出書に添付する書面» ∧
      «金融庁長官等» w.«to金融庁長官等の事実» (w.«第三十八条の四_書面の提出先» a)))

instance (w : «第三十八条の四の事実») (p : Ref «民法».«人») (a : Ref «第三十八条の四の添付書類») :
    Decidable («第三十八条の四第二項_添付書類» w p a) := by
  unfold «第三十八条の四第二項_添付書類»; infer_instance

/-- 第二項: 当該添付書類に代えて提出するものが、これに準ずるものである。 -/
@[provision "38_4/2", term "これに準ずるもの" en "equivalent of an attached document" status "open"]
def «第三十八条の四第二項_これに準ずるもの» (w : «第三十八条の四の事実») (a : Ref «第三十八条の四の添付書類») :
    Prop :=
  w.«第三十八条の四_これに準ずるもの» a = true

instance (w : «第三十八条の四の事実») (a : Ref «第三十八条の四の添付書類») :
    Decidable («第三十八条の四第二項_これに準ずるもの» w a) := by
  unfold «第三十八条の四第二項_これに準ずるもの»; infer_instance

/-- 第二項: 電子決済等代行業を営む外国法人又は外国に住所を有する個人は、添付書類については、当該添付書類に
代えてこれに準ずるものを金融庁長官等に提出することができる。 -/
@[provision "38_4/2", term "電子決済等代行業を営む外国法人又は外国に住所を有する個人は、法第五十二条の六十一の三第二項に規定する書類又はこの府令の規定により申請書若しくは届出書に添付して金融庁長官等に提出することとされる書面（以下この項及び次項において「添付書類」という。）については、当該添付書類に代えてこれに準ずるものを金融庁長官等に提出することができる"
    en "a foreign corporation or individual domiciled abroad conducting electronic payment intermediary business may submit an equivalent in place of an attached document"]
def «第三十八条の四第二項_準ずるものを提出することができる» (w : «第三十八条の四の事実»)
    («電子決済等代行業を営む外国法人又は外国に住所を有する個人» : Ref «民法».«人»)
    (a : Ref «第三十八条の四の添付書類») : Prop :=
  «第三十八条の四_電子決済等代行業を営む外国法人等» w «電子決済等代行業を営む外国法人又は外国に住所を有する個人» ∧
  «第三十八条の四第二項_添付書類» w «電子決済等代行業を営む外国法人又は外国に住所を有する個人» a ∧
  «第三十八条の四第二項_これに準ずるもの» w a

instance (w : «第三十八条の四の事実») (p : Ref «民法».«人») (a : Ref «第三十八条の四の添付書類») :
    Decidable («第三十八条の四第二項_準ずるものを提出することができる» w p a) := by
  unfold «第三十八条の四第二項_準ずるものを提出することができる»; infer_instance

/-! ## 第三項（提出を要しない場合） -/

/-- 第三項: その本国の法令又は慣行その他の正当な事由により添付書類又は前項に規定するこれに準ずるもの（添付
書類等）のいずれをも金融庁長官等に提出することができない。 -/
@[provision "38_4/3", term "その本国の法令又は慣行その他の正当な事由により添付書類又は前項に規定するこれに準ずるもの（以下この項において「添付書類等」という。）のいずれをも金融庁長官等に提出することができない"
    en "cannot submit any of the attached documents etc. owing to the laws, regulations or practices of the home country or other legitimate reason" status "open"]
def «第三十八条の四第三項_正当な事由» (w : «第三十八条の四の事実») (a : Ref «第三十八条の四の添付書類») : Prop :=
  w.«第三十八条の四_正当な事由により添付書類等を提出できない» a = true

instance (w : «第三十八条の四の事実») (a : Ref «第三十八条の四の添付書類») :
    Decidable («第三十八条の四第三項_正当な事由» w a) := by
  unfold «第三十八条の四第三項_正当な事由»; infer_instance

/-- 第三項: 電子決済等代行業を営む外国法人又は外国に住所を有する個人がその本国の法令又は慣行その他の正当な
事由により添付書類等のいずれをも金融庁長官等に提出することができない場合には、当該添付書類等は、金融庁長官等
に提出することを要しない。 -/
@[provision "38_4/3", term "電子決済等代行業を営む外国法人又は外国に住所を有する個人がその本国の法令又は慣行その他の正当な事由により添付書類又は前項に規定するこれに準ずるもの（以下この項において「添付書類等」という。）のいずれをも金融庁長官等に提出することができない場合には、当該添付書類等は、金融庁長官等に提出することを要しない"
    en "where a foreign corporation or individual domiciled abroad conducting electronic payment intermediary business cannot submit any of the attached documents etc. for legitimate reason, they need not be submitted"]
def «第三十八条の四第三項_提出を要しない» (w : «第三十八条の四の事実»)
    («電子決済等代行業を営む外国法人又は外国に住所を有する個人» : Ref «民法».«人»)
    (a : Ref «第三十八条の四の添付書類») : Prop :=
  «第三十八条の四_電子決済等代行業を営む外国法人等» w «電子決済等代行業を営む外国法人又は外国に住所を有する個人» ∧
  «第三十八条の四第二項_添付書類» w «電子決済等代行業を営む外国法人又は外国に住所を有する個人» a ∧
  «第三十八条の四第三項_正当な事由» w a

instance (w : «第三十八条の四の事実») (p : Ref «民法».«人») (a : Ref «第三十八条の四の添付書類») :
    Decidable («第三十八条の四第三項_提出を要しない» w p a) := by
  unfold «第三十八条の四第三項_提出を要しない»; infer_instance

end «銀行法施行規則»
