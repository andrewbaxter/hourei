import Horei
import Law.L129AC0000000089.Persons
import Law.L132AC0000000048.Offices
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_37
import Law.L357M50000040010.Art5
import Law.L416AC0000000075.Bankruptcy
import Law.L356AC0000000059.Art21

/-! # 銀行法施行規則 第三十八条の二（銀行代理業を営む外国の法人に係る特例）

銀行代理業を営む外国の法人が添付書類に代えてこれに準ずるものを提出できること（第一項）、本国の法令又は
慣行その他の正当な事由により添付書類等のいずれも提出できない場合に提出を要しないこと（第二項）、及び
国内における主たる営業所又は事務所を主たる営業所又は事務所とみなすこと（第三項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 「銀行代理業を営む外国の法人」（括弧書により、銀行代理業を営もうとする外国の法人及び銀行代理業を営む
  外国の法人の設立をしようとする者を含む。）は人（`Ref «民法».«人»`）について
  `«第三十八条の二の銀行代理業を営む外国の法人»` で判断する。外国の法人であるかは `«民法».«人の事実»` の
  `«人としての事実»` により `«民法».«外国法人»`、銀行代理業を営むかは法第二条の `«銀行代理業»` による。営もうと
  するか、設立をしようとする者であるかはその者の事実とする。参照符号化は判定の対象となる者とその関係者を一つの
  記録に持たせていた。
* 一の添付書類は実体（`«第三十八条の二の添付書類»`）である。その添付書類を提出することとされる者と第二項の正当な
  事由は、その添付書類の事実である。第一項は、添付書類に代えてこれに準ずるものを提出することができる（その者の
  添付書類であれば認められる。）という許容として、第二項は提出を要しない場合として符号化する。参照符号化は
  提出したもの（添付書類、これに準ずるもの、提出なし）、提出先、添付書類の種類を問い、本文にない「添付書類の提出が
  満たされる」の判断（法第五十二条の三十七第二項第三号の書類の添付とあわせたものを含む。）を置いていたが、本文が
  定めていないので除いた。
* 第二項の「本国の法令又は慣行その他の正当な事由により…提出することができない」は判断を要する事項（open）と
  する。「本国」（設立に当たつて準拠した法令を制定した国）は、その事由の判断の中で考慮される。
* 第三項のみなしは、府令の適用上の主たる営業所又は事務所（商法の実体 `«商法».«営業所»`）を返す定義とする。
  主たる営業所は `«商法».«営業所の事実»` の `«主たる営業所»`、国内における主たる営業所又は事務所は本条で問う
  その者の事実である（商法の placeholder は「国内における主たる営業所」を各法令に委ねている。）。参照符号化は
  営業所を番号で表していた。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第一項: 銀行代理業を営む外国の法人が提出することとされる一の添付書類（法第五十二条の三十七第二項第三号に規定する
書類又はこの府令の規定により申請書又は届出書に添付して金融庁長官等に提出することとされる書面）。 -/
@[provision "38_2/1", term "法第五十二条の三十七第二項第三号に規定する書類又はこの府令の規定により申請書又は届出書に添付して金融庁長官等に提出することとされる書面"
    en "documents prescribed in Article 52-37(2)(iii) of the Act or documents to be attached to an application or notification and submitted to the Commissioner of the Financial Services Agency etc. under this Ordinance", entity]
structure «第三十八条の二の添付書類» where
  deriving Repr, DecidableEq

/-- 第三十八条の二の判断に必要な、銀行代理業を営む外国の法人、その添付書類と営業所又は事務所に関する事実。 -/
@[provision "38_2", situation]
structure «第三十八条の二の事実» extends «銀行代理業の許可申請の事実», «銀行代理業の事実», «金融庁長官等の事実»,
    «破産法».«破産法第五条第一項の営業所の事実», «銀行法».«第二十一条第一項の営業所の事実» where
  /-- 第一項括弧書: その者（外国の法人）が銀行代理業を営もうとするか。 -/
  «第三十八条の二_銀行代理業を営もうとする» : Ref «民法».«人» → Bool
  /-- 第一項括弧書: その者が銀行代理業を営む外国の法人の設立をしようとする者であるか。 -/
  «第三十八条の二_銀行代理業を営む外国の法人の設立をしようとする» : Ref «民法».«人» → Bool
  /-- 第一項: その添付書類を提出することとされる者。 -/
  «第三十八条の二_添付書類を提出することとされる者» : Ref «第三十八条の二の添付書類» → Ref «民法».«人»
  /-- 第一項・第二項: この状況の添付書類（すべてを挙げる。）。 -/
  «第三十八条の二_この状況の添付書類» : List (Ref «第三十八条の二の添付書類»)
  /-- 第一項・第二項: その添付書類が許可申請書（そうでなければ none）。 -/
  «第三十八条の二_添付書類が添付される許可申請書» : Ref «第三十八条の二の添付書類» → Option (Ref «銀行代理業の許可申請書»)
  /-- 第一項・第二項: その添付書類に代えてこれに準ずるものを金融庁長官等に提出したか。 -/
  «第三十八条の二_添付書類に代えてこれに準ずるものを提出した» : Ref «第三十八条の二の添付書類» → Bool
  /-- 第二項: その本国（設立に当たつて準拠した法令を制定した国）の法令又は慣行その他の正当な事由により添付書類
  又はこれに準ずる書面（添付書類等）のいずれをも金融庁長官等に提出することができないか（判断を要する事項）。 -/
  «第三十八条の二_本国の法令又は慣行その他の正当な事由により添付書類等のいずれをも提出することができない» :
    Ref «第三十八条の二の添付書類» → Bool
  /-- 第三項: その者の国内における主たる営業所又は事務所（ないときは none）。 -/
  «第三十八条の二_国内における主たる営業所又は事務所» : Ref «民法».«人» → Option (Ref «商法».«営業所»)
attribute [provision "38_2/1", term "銀行代理業を営もうとする" en "intends to conduct bank agency business"] «銀行法施行規則».«第三十八条の二の事実».«第三十八条の二_銀行代理業を営もうとする»
attribute [provision "38_2/1", term "銀行代理業を営む外国の法人の設立をしようとする" en "intends to incorporate a foreign corporation conducting bank agency business"] «銀行法施行規則».«第三十八条の二の事実».«第三十八条の二_銀行代理業を営む外国の法人の設立をしようとする»
attribute [provision "38_2/1", term "添付書類" context "「添付書類」という" en "attached documents (all in the situation)"] «銀行法施行規則».«第三十八条の二の事実».«第三十八条の二_この状況の添付書類»
attribute [provision "38_2/1", term "法第五十二条の三十七第二項第三号に規定する書類" en "documents prescribed in 法第五十二条の三十七第二項第三号 of the Act (the application the document is attached to)"] «銀行法施行規則».«第三十八条の二の事実».«第三十八条の二_添付書類が添付される許可申請書»
attribute [provision "38_2/1", term "これに準ずるものを金融庁長官等に提出" en "submitted their equivalents to the Commissioner of the Financial Services Agency etc."] «銀行法施行規則».«第三十八条の二の事実».«第三十八条の二_添付書類に代えてこれに準ずるものを提出した»
attribute [provision "38_2/1", term "当該銀行代理業を営む外国の法人が法第五十二条の三十七第二項第三号に規定する書類又はこの府令の規定により申請書又は届出書に添付して金融庁長官等に提出することとされる書面" en "the foreign corporation conducting bank agency business is to submit the documents prescribed in Article 52-37(2)(iii) of the Act or the documents to be attached under this Ordinance"] «銀行法施行規則».«第三十八条の二の事実».«第三十八条の二_添付書類を提出することとされる者»
attribute [provision "38_2/2", term "その本国（当該銀行代理業を営む外国の法人の設立に当たつて準拠した法令を制定した国をいう。）の法令又は慣行その他の正当な事由により添付書類又は前項に規定するこれに準ずる書面（以下この項において「添付書類等」という。）のいずれをも金融庁長官等に提出することができない" en "cannot submit either the attached documents or the equivalent documents (the attached documents etc.) to the Commissioner of the Financial Services Agency etc. owing to the laws or practices of its home country (the country that enacted the laws under which it was incorporated) or other justifiable grounds"] «銀行法施行規則».«第三十八条の二の事実».«第三十八条の二_本国の法令又は慣行その他の正当な事由により添付書類等のいずれをも提出することができない»
attribute [provision "38_2/3", term "国内における主たる営業所又は事務所" en "principal business office or office in Japan"] «銀行法施行規則».«第三十八条の二の事実».«第三十八条の二_国内における主たる営業所又は事務所»

/-! ## 銀行代理業を営む外国の法人 -/

/-- 第一項: 「銀行代理業を営む外国の法人」とは、銀行代理業を営む外国の法人をいい、銀行代理業を営もうとする
外国の法人又は銀行代理業を営む外国の法人の設立をしようとする者を含む（以下この条において同じ。）。 -/
@[provision "38_2/1", term "銀行代理業を営む外国の法人（銀行代理業を営もうとする外国の法人又は銀行代理業を営む外国の法人の設立をしようとする者を含む。以下この条において同じ。）" en "foreign corporation engaged in bank agency services (including a foreign corporation intending to conduct bank agency business and a person intending to incorporate one; the same applies hereinafter in this Article)"]
def «第三十八条の二の銀行代理業を営む外国の法人» (w : «第三十八条の二の事実») (p : Ref «民法».«人») : Prop :=
  («民法».«外国法人» (w.«人としての事実» p) ∧
    («銀行代理業» w.«to銀行代理業の事実» p ∨ w.«第三十八条の二_銀行代理業を営もうとする» p = true)) ∨
  w.«第三十八条の二_銀行代理業を営む外国の法人の設立をしようとする» p = true

instance (w : «第三十八条の二の事実») (p : Ref «民法».«人») :
    Decidable («第三十八条の二の銀行代理業を営む外国の法人» w p) := by
  unfold «第三十八条の二の銀行代理業を営む外国の法人»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 当該銀行代理業を営む外国の法人が提出することとされる書類又は書面（以下この項及び次項において
「添付書類」という。）である。 -/
@[provision "38_2/1", term "当該銀行代理業を営む外国の法人が法第五十二条の三十七第二項第三号に規定する書類又はこの府令の規定により申請書又は届出書に添付して金融庁長官等に提出することとされる書面（以下この項及び次項において「添付書類」という。）"
    en "documents the foreign corporation conducting bank agency business is to submit (the attached documents)"]
def «第三十八条の二_銀行代理業を営む外国の法人の添付書類» (w : «第三十八条の二の事実»)
    («銀行代理業を営む外国の法人» : Ref «民法».«人») (a : Ref «第三十八条の二の添付書類») : Prop :=
  «第三十八条の二の銀行代理業を営む外国の法人» w «銀行代理業を営む外国の法人» ∧
  w.«第三十八条の二_添付書類を提出することとされる者» a = «銀行代理業を営む外国の法人»

instance (w : «第三十八条の二の事実») (p : Ref «民法».«人») (a : Ref «第三十八条の二の添付書類») :
    Decidable («第三十八条の二_銀行代理業を営む外国の法人の添付書類» w p a) := by
  unfold «第三十八条の二_銀行代理業を営む外国の法人の添付書類»; infer_instance

/-- 第一項: 銀行代理業を営む外国の法人は、添付書類については、当該添付書類に代えてこれに準ずるものを金融庁長官等
に提出することができる。 -/
@[provision "38_2/1", term "銀行代理業を営む外国の法人（銀行代理業を営もうとする外国の法人又は銀行代理業を営む外国の法人の設立をしようとする者を含む。以下この条において同じ。）は、当該銀行代理業を営む外国の法人が法第五十二条の三十七第二項第三号に規定する書類又はこの府令の規定により申請書又は届出書に添付して金融庁長官等に提出することとされる書面（以下この項及び次項において「添付書類」という。）については、当該添付書類に代えてこれに準ずるものを金融庁長官等に提出することができる"
    en "a foreign corporation conducting bank agency business may submit, in place of the attached documents, their equivalents to the Commissioner of the Financial Services Agency etc."]
def «第三十八条の二第一項_添付書類に代えてこれに準ずるものを提出することができる» (w : «第三十八条の二の事実»)
    («銀行代理業を営む外国の法人» : Ref «民法».«人») (a : Ref «第三十八条の二の添付書類») : Prop :=
  «第三十八条の二_銀行代理業を営む外国の法人の添付書類» w «銀行代理業を営む外国の法人» a

instance (w : «第三十八条の二の事実») (p : Ref «民法».«人») (a : Ref «第三十八条の二の添付書類») :
    Decidable («第三十八条の二第一項_添付書類に代えてこれに準ずるものを提出することができる» w p a) := by
  unfold «第三十八条の二第一項_添付書類に代えてこれに準ずるものを提出することができる»; infer_instance

/-! ## 第二項 -/

/-- 第二項: その本国の法令又は慣行その他の正当な事由により添付書類等（添付書類又は前項に規定するこれに準ずる
書面）のいずれをも金融庁長官等に提出することができない（判断を要する事項）。 -/
@[provision "38_2/2", term "その本国（当該銀行代理業を営む外国の法人の設立に当たつて準拠した法令を制定した国をいう。）の法令又は慣行その他の正当な事由により添付書類又は前項に規定するこれに準ずる書面（以下この項において「添付書類等」という。）のいずれをも金融庁長官等に提出することができない"
    en "cannot submit either the attached documents or the equivalent documents (the attached documents etc.) to the Commissioner of the Financial Services Agency etc. owing to the laws or practices of its home country or other justifiable grounds" status "open"]
def «第三十八条の二第二項_正当な事由により添付書類等を提出することができない» (w : «第三十八条の二の事実»)
    (a : Ref «第三十八条の二の添付書類») : Prop :=
  w.«第三十八条の二_本国の法令又は慣行その他の正当な事由により添付書類等のいずれをも提出することができない» a = true

instance (w : «第三十八条の二の事実») (a : Ref «第三十八条の二の添付書類») :
    Decidable («第三十八条の二第二項_正当な事由により添付書類等を提出することができない» w a) := by
  unfold «第三十八条の二第二項_正当な事由により添付書類等を提出することができない»; infer_instance

/-- 第二項: 銀行代理業を営む外国の法人がその本国の法令又は慣行その他の正当な事由により添付書類等のいずれをも
金融庁長官等に提出することができない場合には、当該添付書類等は、金融庁長官等に提出することを要しない。 -/
@[provision "38_2/2", term "銀行代理業を営む外国の法人がその本国（当該銀行代理業を営む外国の法人の設立に当たつて準拠した法令を制定した国をいう。）の法令又は慣行その他の正当な事由により添付書類又は前項に規定するこれに準ずる書面（以下この項において「添付書類等」という。）のいずれをも金融庁長官等に提出することができない場合には、当該添付書類等は、金融庁長官等に提出することを要しない"
    en "where a foreign corporation conducting bank agency business cannot submit the attached documents etc. owing to the laws or practices of its home country or other justifiable grounds, the attached documents etc. need not be submitted to the Commissioner of the Financial Services Agency etc."]
def «第三十八条の二第二項_添付書類等の提出を要しない» (w : «第三十八条の二の事実»)
    («銀行代理業を営む外国の法人» : Ref «民法».«人») (a : Ref «第三十八条の二の添付書類») : Prop :=
  «第三十八条の二_銀行代理業を営む外国の法人の添付書類» w «銀行代理業を営む外国の法人» a ∧
    «第三十八条の二第二項_正当な事由により添付書類等を提出することができない» w a

instance (w : «第三十八条の二の事実») (p : Ref «民法».«人») (a : Ref «第三十八条の二の添付書類») :
    Decidable («第三十八条の二第二項_添付書類等の提出を要しない» w p a) := by
  unfold «第三十八条の二第二項_添付書類等の提出を要しない»; infer_instance

/-! ## 第三項 -/

/-- 第三項: 銀行代理業を営む外国の法人に対するこの府令の規定の適用については、銀行代理業を営む外国の法人の
国内における主たる営業所又は事務所を主たる営業所又は事務所とみなす。この府令の適用上のその者の主たる営業所
又は事務所（ないときは none）。 -/
@[provision "38_2/3", term "銀行代理業を営む外国の法人に対するこの府令の規定の適用については、銀行代理業を営む外国の法人の国内における主たる営業所又は事務所を主たる営業所又は事務所とみなす"
    en "for the application of this Ordinance to a foreign corporation conducting bank agency business, its principal business office or office in Japan is deemed its principal business office or office"]
def «第三十八条の二第三項_府令の適用上の主たる営業所又は事務所» (w : «第三十八条の二の事実»)
    (p : Ref «民法».«人») : Option (Ref «商法».«営業所») :=
  if «第三十八条の二の銀行代理業を営む外国の法人» w p then
    w.«第三十八条の二_国内における主たる営業所又は事務所» p
  else w.«主たる営業所» p

/-! ## 法第五十二条の三十七第二項第三号との関係 -/

/-- 第一項・第二項: 当該許可申請書について法第五十二条の三十七第二項第三号の書類の添付が満たされる（同号の書類を添付したか、
又は本条の添付書類が添付されることとされ、それを提出することとされる銀行代理業を営む外国の法人の申請書であつて、
その各添付書類につき、これに代えてこれに準ずるものを提出したか、提出を要しない。）。法の委任の型に合わせ、
申請者は添付書類を提出することとされる者から定まる。法の委任事項（同号の内閣府令で定める書類）のうち外国の法人の特例に当たる部分を定める。 -/
@[provision "38_2/1", term "当該添付書類に代えてこれに準ずるものを金融庁長官等に提出することができる"
    en "may submit their equivalents in place of the attached documents (satisfying the attachment required by the Act)",
    defines part «銀行法».«許可申請書添付第三号_内閣府令で定める書類»]
def «第三十八条の二_法第五十二条の三十七第二項第三号の書類の添付が満たされる» (w : «第三十八条の二の事実»)
    («許可申請書» : Ref «銀行代理業の許可申請書») : Prop :=
  «許可申請書添付第三号_内閣府令で定める書類» w.«to銀行代理業の許可申請の事実» «許可申請書» ∨
  ((∃ a ∈ w.«第三十八条の二_この状況の添付書類»,
      w.«第三十八条の二_添付書類が添付される許可申請書» a = some «許可申請書») ∧
    ∀ a ∈ w.«第三十八条の二_この状況の添付書類»,
      w.«第三十八条の二_添付書類が添付される許可申請書» a = some «許可申請書» →
        («第三十八条の二の銀行代理業を営む外国の法人» w (w.«第三十八条の二_添付書類を提出することとされる者» a) ∧
          «許可申請書» ∈ w.«内閣総理大臣に提出した許可申請書» (w.«第三十八条の二_添付書類を提出することとされる者» a) ∧
          (w.«第三十八条の二_添付書類に代えてこれに準ずるものを提出した» a = true ∨
            «第三十八条の二第二項_添付書類等の提出を要しない» w (w.«第三十八条の二_添付書類を提出することとされる者» a) a)))

instance (w : «第三十八条の二の事実») (x : Ref «銀行代理業の許可申請書») :
    Decidable («第三十八条の二_法第五十二条の三十七第二項第三号の書類の添付が満たされる» w x) := by
  unfold «第三十八条の二_法第五十二条の三十七第二項第三号の書類の添付が満たされる»; infer_instance

end «銀行法施行規則»
