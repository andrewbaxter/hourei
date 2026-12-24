import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_60_4
import Law.L357M50000040010.Art5

/-! # 銀行法施行規則 第三十八条の三（外国電子決済等取扱業者に係る特例）

外国電子決済等取扱業者が特別の事情により日本語で記載できない提出書類を英語で記載できること（第一項）、添付書類に
代えてこれに準ずるものを提出できること（第二項）、本国の法令又は慣行その他の正当な事由により添付書類等のいずれも
提出できない場合に提出を要しないこと（第三項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 「外国電子決済等取扱業者」（括弧書により、電子決済等取扱業を営もうとする外国の法人及び電子決済等取扱業を営む
  外国の法人の設立をしようとする者を含む。）は人（`Ref «民法».«人»`）について
  `«第三十八条の三の外国電子決済等取扱業者»` で判断する。本来の外国電子決済等取扱業者は法第二条第十九項の
  `«外国電子決済等取扱業者»`、外国の法人であるかは `«民法».«人の事実»` の `«人としての事実»` により
  `«民法».«外国法人»` による。営もうとするか、設立をしようとする者であるかはその者の事実とする。参照符号化は
  判定の対象となる者とその関係者を一つの記録に持たせていた。第三十八条の二（銀行代理業を営む外国の法人に係る特例）
  と同じ構成をとる。
* 第一項の提出書類は一の書類ごとに実体（`«第三十八条の三の提出書類»`）で、書類を提出する者、法（第七章の五及び
  第五十三条第五項に限る。）又はこの府令の規定により提出するか（移行前は根拠の別を `Option` で問うていたが、本文は
  いずれによるかを区別しないので一の Bool とした。）、提出する先（行政機関。金融庁長官等であるかは第五条の
  `«金融庁長官等»`）、特別の事情は、その書類の事実である。「特別の事情」は判断を要する事項（open）とする。
  参照符号化は記載した言語と「英語で記載した」の判断を置いていたが、本文は英語で記載することができるとするのみで
  あるので除いた。
* 第二項・第三項の一の添付書類は実体（`«第三十八条の三の添付書類»`）で、提出することとされる者と第三項の正当な事由は、
  その添付書類の事実である。第二項は添付書類に代えてこれに準ずるものを提出することができるという許容として、第三項は
  提出を要しない場合として符号化する。参照符号化は提出したもの、提出先、添付書類の種類を問い、本文にない
  「添付書類の提出が満たされる」の判断（法第五十二条の六十の四第二項の書類の添付とあわせたものを含む。）を置いて
  いたが、本文が定めていないので除いた。「本国の法令又は慣行その他の正当な事由」は判断を要する事項（open）とする。
-/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 外国電子決済等取扱業者が法（第七章の五及び第五十三条第五項に限る。）又はこの府令の規定により金融庁長官等に
提出する一の書類。 -/
@[provision "38_3/1", term "法（第七章の五及び第五十三条第五項に限る。）又はこの府令の規定により金融庁長官等に提出する書類"
    en "documents submitted to the Commissioner of the Financial Services Agency etc. under the Act (limited to Chapter VII-5 and Article 53(5)) or this Ordinance", entity]
structure «第三十八条の三の提出書類» where
  deriving Repr, DecidableEq

/-- 第二項: 外国電子決済等取扱業者が提出することとされる一の添付書類（法第五十二条の六十の四第二項に規定する書類又は
この府令の規定により申請書若しくは届出書に添付して金融庁長官等に提出することとされる書面）。 -/
@[provision "38_3/2", term "法第五十二条の六十の四第二項に規定する書類又はこの府令の規定により申請書若しくは届出書に添付して金融庁長官等に提出することとされる書面"
    en "documents prescribed in Article 52-60-4(2) of the Act or documents to be attached to an application or notification and submitted to the Commissioner of the Financial Services Agency etc. under this Ordinance", entity]
structure «第三十八条の三の添付書類» where
  deriving Repr, DecidableEq

/-- 第三十八条の三の判断に必要な、外国電子決済等取扱業者、その提出書類と添付書類に関する事実。 -/
@[provision "38_3", situation]
structure «第三十八条の三の事実» extends «第五十二条の六十の四の登録申請の事実», «金融庁長官等の事実» where
  /-- 第一項括弧書: その者（外国の法人）が電子決済等取扱業を営もうとするか。 -/
  «第三十八条の三_電子決済等取扱業を営もうとする» : Ref «民法».«人» → Bool
  /-- 第一項括弧書: その者が電子決済等取扱業を営む外国の法人の設立をしようとする者であるか。 -/
  «第三十八条の三_電子決済等取扱業を営む外国の法人の設立をしようとする» : Ref «民法».«人» → Bool
  /-- 第一項: その書類を提出する者。 -/
  «第三十八条の三_書類を提出する者» : Ref «第三十八条の三の提出書類» → Ref «民法».«人»
  /-- 第一項: その書類を法（第七章の五及び第五十三条第五項に限る。）又はこの府令の規定により提出するか。 -/
  «第三十八条の三_法又はこの府令の規定により提出する» : Ref «第三十八条の三の提出書類» → Bool
  /-- 第一項: その書類を提出する先（提出しなければ none）。 -/
  «第三十八条の三_書類を提出した先» :
    Ref «第三十八条の三の提出書類» → Option (Ref «国家行政組織法».«行政機関»)
  /-- 第一項: 特別の事情によりその書類を日本語をもつて記載することができないか（判断を要する事項）。 -/
  «第三十八条の三_特別の事情により日本語をもつて記載することができない» :
    Ref «第三十八条の三の提出書類» → Bool
  /-- 第二項: その添付書類を提出することとされる者。 -/
  «第三十八条の三_添付書類を提出することとされる者» : Ref «第三十八条の三の添付書類» → Ref «民法».«人»
  /-- 第二項・第三項: この状況の添付書類（すべてを挙げる。）。 -/
  «第三十八条の三_この状況の添付書類» : List (Ref «第三十八条の三の添付書類»)
  /-- 第二項・第三項: その添付書類が登録申請書（そうでなければ none）。 -/
  «第三十八条の三_添付書類が添付される登録申請書» : Ref «第三十八条の三の添付書類» → Option (Ref «第五十二条の六十の四の登録申請書»)
  /-- 第二項・第三項: その添付書類に代えてこれに準ずるものを金融庁長官等に提出したか。 -/
  «第三十八条の三_添付書類に代えてこれに準ずるものを提出した» : Ref «第三十八条の三の添付書類» → Bool
  /-- 第三項: 本国の法令又は慣行その他の正当な事由により添付書類又はこれに準ずるもののいずれをも提出することが
  できないか（判断を要する事項）。 -/
  «第三十八条の三_正当な事由により添付書類等のいずれをも提出することができない» :
    Ref «第三十八条の三の添付書類» → Bool
attribute [provision "38_3/1", term "電子決済等取扱業を営もうとする" en "intends to conduct electronic payment handling business"] «銀行法施行規則».«第三十八条の三の事実».«第三十八条の三_電子決済等取扱業を営もうとする»
attribute [provision "38_3/1", term "電子決済等取扱業を営む外国の法人の設立をしようとする" en "intends to incorporate a foreign corporation conducting electronic payment handling business"] «銀行法施行規則».«第三十八条の三の事実».«第三十八条の三_電子決済等取扱業を営む外国の法人の設立をしようとする»
attribute [provision "38_3/1", term "当該外国電子決済等取扱業者が法（第七章の五及び第五十三条第五項に限る。）又はこの府令の規定により金融庁長官等に提出する書類" en "the foreign electronic payment handling service provider submits the document"] «銀行法施行規則».«第三十八条の三の事実».«第三十八条の三_書類を提出する者»
attribute [provision "38_3/1", term "法（第七章の五及び第五十三条第五項に限る。）又はこの府令の規定" en "is submitted under the Act (limited to Chapter VII-5 and Article 53(5)) or this Ordinance"] «銀行法施行規則».«第三十八条の三の事実».«第三十八条の三_法又はこの府令の規定により提出する»
attribute [provision "38_3/1", term "金融庁長官等に提出する" en "submits to the Commissioner of the Financial Services Agency etc. (the authority submitted to)"] «銀行法施行規則».«第三十八条の三の事実».«第三十八条の三_書類を提出した先»
attribute [provision "38_3/1", term "特別の事情により日本語をもつて記載することができない" en "cannot be prepared in Japanese owing to special circumstances"] «銀行法施行規則».«第三十八条の三の事実».«第三十八条の三_特別の事情により日本語をもつて記載することができない»
attribute [provision "38_3/2", term "添付書類" context "「添付書類」という" en "attached documents (all in the situation)"] «銀行法施行規則».«第三十八条の三の事実».«第三十八条の三_この状況の添付書類»
attribute [provision "38_3/2", term "法第五十二条の六十の四第二項に規定する書類" en "documents prescribed in 法第五十二条の六十の四第二項 of the Act (the application the document is attached to)"] «銀行法施行規則».«第三十八条の三の事実».«第三十八条の三_添付書類が添付される登録申請書»
attribute [provision "38_3/2", term "これに準ずるものを金融庁長官等に提出" en "submitted their equivalents to the Commissioner of the Financial Services Agency etc."] «銀行法施行規則».«第三十八条の三の事実».«第三十八条の三_添付書類に代えてこれに準ずるものを提出した»
attribute [provision "38_3/2", term "外国電子決済等取扱業者は、法第五十二条の六十の四第二項に規定する書類又はこの府令の規定により申請書若しくは届出書に添付して金融庁長官等に提出することとされる書面" en "the foreign electronic payment handling service provider is to submit the documents prescribed in Article 52-60-4(2) of the Act or the documents to be attached under this Ordinance"] «銀行法施行規則».«第三十八条の三の事実».«第三十八条の三_添付書類を提出することとされる者»
attribute [provision "38_3/3", term "その本国の法令又は慣行その他の正当な事由により添付書類又は前項に規定するこれに準ずるもの（以下この項において「添付書類等」という。）のいずれをも金融庁長官等に提出することができない" en "cannot submit either the attached documents or their equivalents (the attached documents etc.) to the Commissioner of the Financial Services Agency etc. owing to the laws or practices of its home country or other justifiable grounds"] «銀行法施行規則».«第三十八条の三の事実».«第三十八条の三_正当な事由により添付書類等のいずれをも提出することができない»

/-! ## 外国電子決済等取扱業者 -/

/-- 第一項: 「外国電子決済等取扱業者」には、電子決済等取扱業を営もうとする外国の法人又は電子決済等取扱業を営む外国の
法人の設立をしようとする者を含む（以下この条において同じ。）。 -/
@[provision "38_3/1", term "外国電子決済等取扱業者（電子決済等取扱業を営もうとする外国の法人又は電子決済等取扱業を営む外国の法人の設立をしようとする者を含む。以下この条において同じ。）"
    en "foreign electronic payment handling service provider (including a foreign corporation intending to conduct electronic payment handling business and a person intending to incorporate one; the same applies hereinafter in this Article)"]
def «第三十八条の三の外国電子決済等取扱業者» (w : «第三十八条の三の事実») (p : Ref «民法».«人») : Prop :=
  «外国電子決済等取扱業者» w.«to電子決済等取扱業の事実» p ∨
  («民法».«外国法人» (w.«人としての事実» p) ∧
    w.«第三十八条の三_電子決済等取扱業を営もうとする» p = true) ∨
  w.«第三十八条の三_電子決済等取扱業を営む外国の法人の設立をしようとする» p = true

instance (w : «第三十八条の三の事実») (p : Ref «民法».«人») :
    Decidable («第三十八条の三の外国電子決済等取扱業者» w p) := by
  unfold «第三十八条の三の外国電子決済等取扱業者»; infer_instance

/-! ## 第一項 英語による記載 -/

/-- 第一項: 当該外国電子決済等取扱業者が法（第七章の五及び第五十三条第五項に限る。）又はこの府令の規定により金融庁
長官等に提出する書類である。 -/
@[provision "38_3/1", term "当該外国電子決済等取扱業者が法（第七章の五及び第五十三条第五項に限る。）又はこの府令の規定により金融庁長官等に提出する書類"
    en "documents the foreign electronic payment handling service provider submits to the Commissioner of the Financial Services Agency etc. under the Act (limited to Chapter VII-5 and Article 53(5)) or this Ordinance"]
def «第三十八条の三第一項_法又はこの府令により金融庁長官等に提出する書類» (w : «第三十八条の三の事実»)
    («外国電子決済等取扱業者» : Ref «民法».«人») (d : Ref «第三十八条の三の提出書類») : Prop :=
  w.«第三十八条の三_書類を提出する者» d = «外国電子決済等取扱業者» ∧
  w.«第三十八条の三_法又はこの府令の規定により提出する» d = true ∧
  ∃ o, w.«第三十八条の三_書類を提出した先» d = some o ∧ «金融庁長官等» w.«to金融庁長官等の事実» o

instance (w : «第三十八条の三の事実») (p : Ref «民法».«人») (d : Ref «第三十八条の三の提出書類») :
    Decidable («第三十八条の三第一項_法又はこの府令により金融庁長官等に提出する書類» w p d) := by
  unfold «第三十八条の三第一項_法又はこの府令により金融庁長官等に提出する書類»; infer_instance

/-- 第一項: 特別の事情により日本語をもつて記載することができない（判断を要する事項）。 -/
@[provision "38_3/1", term "特別の事情により日本語をもつて記載することができない"
    en "cannot be prepared in Japanese owing to special circumstances" status "open"]
def «第三十八条の三第一項_特別の事情により日本語をもつて記載することができない» (w : «第三十八条の三の事実»)
    (d : Ref «第三十八条の三の提出書類») : Prop :=
  w.«第三十八条の三_特別の事情により日本語をもつて記載することができない» d = true

instance (w : «第三十八条の三の事実») (d : Ref «第三十八条の三の提出書類») :
    Decidable («第三十八条の三第一項_特別の事情により日本語をもつて記載することができない» w d) := by
  unfold «第三十八条の三第一項_特別の事情により日本語をもつて記載することができない»; infer_instance

/-- 第一項: 外国電子決済等取扱業者は、当該外国電子決済等取扱業者が法（第七章の五及び第五十三条第五項に限る。）又は
この府令の規定により金融庁長官等に提出する書類で、特別の事情により日本語をもつて記載することができないものがある
ときは、英語で記載することができる。 -/
@[provision "38_3/1", term "外国電子決済等取扱業者（電子決済等取扱業を営もうとする外国の法人又は電子決済等取扱業を営む外国の法人の設立をしようとする者を含む。以下この条において同じ。）は、当該外国電子決済等取扱業者が法（第七章の五及び第五十三条第五項に限る。）又はこの府令の規定により金融庁長官等に提出する書類で、特別の事情により日本語をもつて記載することができないものがあるときは、英語で記載することができる"
    en "a foreign electronic payment handling service provider may prepare in English documents it submits that cannot be prepared in Japanese owing to special circumstances"]
def «第三十八条の三第一項_英語で記載することができる» (w : «第三十八条の三の事実»)
    («外国電子決済等取扱業者» : Ref «民法».«人») (d : Ref «第三十八条の三の提出書類») : Prop :=
  «第三十八条の三の外国電子決済等取扱業者» w «外国電子決済等取扱業者» ∧
  «第三十八条の三第一項_法又はこの府令により金融庁長官等に提出する書類» w «外国電子決済等取扱業者» d ∧
  «第三十八条の三第一項_特別の事情により日本語をもつて記載することができない» w d

instance (w : «第三十八条の三の事実») (p : Ref «民法».«人») (d : Ref «第三十八条の三の提出書類») :
    Decidable («第三十八条の三第一項_英語で記載することができる» w p d) := by
  unfold «第三十八条の三第一項_英語で記載することができる»; infer_instance

/-! ## 第二項 添付書類に準ずるもの -/

/-- 第二項: 当該外国電子決済等取扱業者が提出することとされる書類又は書面（以下この項及び次項において「添付書類」
という。）である。 -/
@[provision "38_3/2", term "法第五十二条の六十の四第二項に規定する書類又はこの府令の規定により申請書若しくは届出書に添付して金融庁長官等に提出することとされる書面（以下この項及び次項において「添付書類」という。）"
    en "documents the foreign electronic payment handling service provider is to submit (the attached documents)"]
def «第三十八条の三_外国電子決済等取扱業者の添付書類» (w : «第三十八条の三の事実»)
    («外国電子決済等取扱業者» : Ref «民法».«人») (a : Ref «第三十八条の三の添付書類») : Prop :=
  «第三十八条の三の外国電子決済等取扱業者» w «外国電子決済等取扱業者» ∧
  w.«第三十八条の三_添付書類を提出することとされる者» a = «外国電子決済等取扱業者»

instance (w : «第三十八条の三の事実») (p : Ref «民法».«人») (a : Ref «第三十八条の三の添付書類») :
    Decidable («第三十八条の三_外国電子決済等取扱業者の添付書類» w p a) := by
  unfold «第三十八条の三_外国電子決済等取扱業者の添付書類»; infer_instance

/-- 第二項: 外国電子決済等取扱業者は、添付書類については、当該添付書類に代えてこれに準ずるものを金融庁長官等に提出
することができる。 -/
@[provision "38_3/2", term "外国電子決済等取扱業者は、法第五十二条の六十の四第二項に規定する書類又はこの府令の規定により申請書若しくは届出書に添付して金融庁長官等に提出することとされる書面（以下この項及び次項において「添付書類」という。）については、当該添付書類に代えてこれに準ずるものを金融庁長官等に提出することができる"
    en "a foreign electronic payment handling service provider may submit, in place of the attached documents, their equivalents to the Commissioner of the Financial Services Agency etc."]
def «第三十八条の三第二項_添付書類に代えてこれに準ずるものを提出することができる» (w : «第三十八条の三の事実»)
    («外国電子決済等取扱業者» : Ref «民法».«人») (a : Ref «第三十八条の三の添付書類») : Prop :=
  «第三十八条の三_外国電子決済等取扱業者の添付書類» w «外国電子決済等取扱業者» a

instance (w : «第三十八条の三の事実») (p : Ref «民法».«人») (a : Ref «第三十八条の三の添付書類») :
    Decidable («第三十八条の三第二項_添付書類に代えてこれに準ずるものを提出することができる» w p a) := by
  unfold «第三十八条の三第二項_添付書類に代えてこれに準ずるものを提出することができる»; infer_instance

/-! ## 第三項 提出を要しない場合 -/

/-- 第三項: 本国の法令又は慣行その他の正当な事由により添付書類等（添付書類又は前項に規定するこれに準ずるもの）の
いずれをも金融庁長官等に提出することができない（判断を要する事項）。 -/
@[provision "38_3/3", term "その本国の法令又は慣行その他の正当な事由により添付書類又は前項に規定するこれに準ずるもの（以下この項において「添付書類等」という。）のいずれをも金融庁長官等に提出することができない"
    en "cannot submit either the attached documents or their equivalents (the attached documents etc.) owing to the laws or practices of its home country or other justifiable grounds"
    status "open"]
def «第三十八条の三第三項_正当な事由により添付書類等を提出することができない» (w : «第三十八条の三の事実»)
    (a : Ref «第三十八条の三の添付書類») : Prop :=
  w.«第三十八条の三_正当な事由により添付書類等のいずれをも提出することができない» a = true

instance (w : «第三十八条の三の事実») (a : Ref «第三十八条の三の添付書類») :
    Decidable («第三十八条の三第三項_正当な事由により添付書類等を提出することができない» w a) := by
  unfold «第三十八条の三第三項_正当な事由により添付書類等を提出することができない»; infer_instance

/-- 第三項: 外国電子決済等取扱業者がその本国の法令又は慣行その他の正当な事由により添付書類等のいずれをも金融庁長官等
に提出することができない場合には、当該添付書類等は、金融庁長官等に提出することを要しない。 -/
@[provision "38_3/3", term "外国電子決済等取扱業者がその本国の法令又は慣行その他の正当な事由により添付書類又は前項に規定するこれに準ずるもの（以下この項において「添付書類等」という。）のいずれをも金融庁長官等に提出することができない場合には、当該添付書類等は、金融庁長官等に提出することを要しない"
    en "where a foreign electronic payment handling service provider cannot submit the attached documents etc. owing to the laws or practices of its home country or other justifiable grounds, the attached documents etc. need not be submitted"]
def «第三十八条の三第三項_添付書類等の提出を要しない» (w : «第三十八条の三の事実»)
    («外国電子決済等取扱業者» : Ref «民法».«人») (a : Ref «第三十八条の三の添付書類») : Prop :=
  «第三十八条の三_外国電子決済等取扱業者の添付書類» w «外国電子決済等取扱業者» a ∧
  «第三十八条の三第三項_正当な事由により添付書類等を提出することができない» w a

instance (w : «第三十八条の三の事実») (p : Ref «民法».«人») (a : Ref «第三十八条の三の添付書類») :
    Decidable («第三十八条の三第三項_添付書類等の提出を要しない» w p a) := by
  unfold «第三十八条の三第三項_添付書類等の提出を要しない»; infer_instance

/-! ## 法第五十二条の六十の四第二項との関係 -/

/-- 第二項・第三項: 当該登録申請書について法第五十二条の六十の四第二項の書類の添付が満たされる（同項の書類を添付したか、
又は本条の添付書類が添付されることとされ、それを提出することとされる外国電子決済等取扱業者の申請書であつて、
その各添付書類につき、これに代えてこれに準ずるものを提出したか、提出を要しない。）。法の委任の型に合わせ、
申請者は添付書類を提出することとされる者から定まる。法の委任事項（同号の内閣府令で定める書類）のうち外国の法人の特例に当たる部分を定める。 -/
@[provision "38_3/2", term "当該添付書類に代えてこれに準ずるものを金融庁長官等に提出することができる"
    en "may submit their equivalents in place of the attached documents (satisfying the attachment required by the Act)",
    defines part «銀行法».«第五十二条の六十の四第二項第三号_内閣府令で定める書類»]
def «第三十八条の三_法第五十二条の六十の四第二項の書類の添付が満たされる» (w : «第三十八条の三の事実»)
    («登録申請書» : Ref «第五十二条の六十の四の登録申請書») : Prop :=
  «第五十二条の六十の四第二項第三号_内閣府令で定める書類» w.«to第五十二条の六十の四の登録申請の事実» «登録申請書» ∨
  ((∃ a ∈ w.«第三十八条の三_この状況の添付書類»,
      w.«第三十八条の三_添付書類が添付される登録申請書» a = some «登録申請書») ∧
    ∀ a ∈ w.«第三十八条の三_この状況の添付書類»,
      w.«第三十八条の三_添付書類が添付される登録申請書» a = some «登録申請書» →
        («第三十八条の三の外国電子決済等取扱業者» w (w.«第三十八条の三_添付書類を提出することとされる者» a) ∧
          «登録申請書» ∈ w.«第五十二条の六十の四_内閣総理大臣に提出した登録申請書»
            (w.«第三十八条の三_添付書類を提出することとされる者» a) ∧
          (w.«第三十八条の三_添付書類に代えてこれに準ずるものを提出した» a = true ∨
            «第三十八条の三第三項_添付書類等の提出を要しない» w (w.«第三十八条の三_添付書類を提出することとされる者» a) a)))

instance (w : «第三十八条の三の事実») (x : Ref «第五十二条の六十の四の登録申請書») :
    Decidable («第三十八条の三_法第五十二条の六十の四第二項の書類の添付が満たされる» w x) := by
  unfold «第三十八条の三_法第五十二条の六十の四第二項の書類の添付が満たされる»; infer_instance

end «銀行法施行規則»
