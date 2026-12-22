import Horei
import Law.L356AC0000000059.Art52_60_27
import Law.L356AC0000000059.Art52_61_21
import Law.L356AC0000000059.Art52_77

/-! # 銀行法 第六十七条（過料）

第一項各号に該当する者に科する十万円以下の過料を符号化する。

* 第一号: 第五十二条の六十の二十七第二項（認定電子決済等取扱事業者協会）又は第五十二条の六十一の二十一第二項
  （認定電子決済等代行事業者協会）の規定に違反して、その名称中に協会と誤認されるおそれのある文字を使用した者。
  両条の違反の定義（`«第五十二条の六十の二十七第二項違反»`・`«第五十二条の六十一の二十一第二項違反»`）で判断する。
* 第二号: 第五十二条の七十七の規定に違反してその名称又は商号中に指定紛争解決機関と誤認されるおそれのある文字を
  使用した者。同条の違反の定義（`«第五十二条の七十七違反»`）で判断する。

読み方（関係による符号化。`Horei.Relation`）:

* 過料に処せられる者は人（`Ref «民法».«人»`）であり、規定はその者を `«該当する者»` として受け取る。
* 事実は三条の状況をすべて `extends` する `«第六十七条の事実»` による（この条は事実を新たに置かない。）。
  旧符号化は、どちらの項に違反したかの列挙と、事案の一覧（各条の事実の構造を値として持つ。）を置いたが、
  違反はその者についての両条の事実から定まるので、同じ状況でその者について両項の違反を問う
  （同じ者が両項に違反することもある。）。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 第六十七条の過料の判断に必要な事実（第五十二条の六十の二十七、第五十二条の六十一の二十一及び
第五十二条の七十七の事実）。 -/
@[provision "67/1", situation]
structure «第六十七条の事実» extends «第五十二条の六十の二十七の事実», «第五十二条の六十一の二十一の事実»,
    «第五十二条の七十七の事実»

/-! ## 第一項各号 -/

/-- 第一項第一号: 第五十二条の六十の二十七第二項又は第五十二条の六十一の二十一第二項の規定に違反して、その名称中に
認定電子決済等取扱事業者協会又は認定電子決済等代行事業者協会と誤認されるおそれのある文字を使用した者。 -/
@[provision "67/1/1",
    term "第五十二条の六十の二十七第二項又は第五十二条の六十一の二十一第二項の規定に違反して、その名称中に認定電子決済等取扱事業者協会又は認定電子決済等代行事業者協会と誤認されるおそれのある文字を使用した者"
    en "person who, in violation of Article 52-60-27(2) or 52-61-21(2), has used in its name characters likely to be mistaken for a certified electronic payment handling or agency service providers association"]
def «第六十七条第一項第一号に該当する» (w : «第六十七条の事実») («該当する者» : Ref «民法».«人») : Prop :=
  «第五十二条の六十の二十七第二項違反» w.«to第五十二条の六十の二十七の事実» «該当する者» ∨
  «第五十二条の六十一の二十一第二項違反» w.«to第五十二条の六十一の二十一の事実» «該当する者»

instance (w : «第六十七条の事実») (p : Ref «民法».«人») : Decidable («第六十七条第一項第一号に該当する» w p) := by
  unfold «第六十七条第一項第一号に該当する»; infer_instance

/-- 第一項第二号: 第五十二条の七十七の規定に違反してその名称又は商号中に指定紛争解決機関と誤認されるおそれのある
文字を使用した者。 -/
@[provision "67/1/2",
    term "第五十二条の七十七の規定に違反してその名称又は商号中に指定紛争解決機関と誤認されるおそれのある文字を使用した者"
    en "person who, in violation of Article 52-77, has used in its name or trade name characters likely to be mistaken for a designated dispute resolution organization"]
def «第六十七条第一項第二号に該当する» (w : «第六十七条の事実») («該当する者» : Ref «民法».«人») : Prop :=
  «第五十二条の七十七違反» w.«to第五十二条の七十七の事実» «該当する者»

instance (w : «第六十七条の事実») (p : Ref «民法».«人») : Decidable («第六十七条第一項第二号に該当する» w p) := by
  unfold «第六十七条第一項第二号に該当する»; infer_instance

/-! ## 第一項 過料 -/

/-- 第一項: 次の各号のいずれかに該当する者である。 -/
@[provision "67/1", term "次の各号のいずれかに該当する者"
    en "person who falls under any of the following items"]
def «第六十七条第一項に該当する» (w : «第六十七条の事実») («該当する者» : Ref «民法».«人») : Prop :=
  «第六十七条第一項第一号に該当する» w «該当する者» ∨ «第六十七条第一項第二号に該当する» w «該当する者»

instance (w : «第六十七条の事実») (p : Ref «民法».«人») : Decidable («第六十七条第一項に該当する» w p) := by
  unfold «第六十七条第一項に該当する»; infer_instance

/-- 第一項: 十万円以下の過料の上限額。 -/
@[provision "67/1", term "十万円以下の過料" en "non-penal fine of not more than 100,000 yen"]
def «第六十七条の過料の上限額» : Nat := 100000

/-- 第一項: 次の各号のいずれかに該当する者は、十万円以下の過料に処する。該当しなければ none。 -/
@[provision "67/1", term "次の各号のいずれかに該当する者は、十万円以下の過料に処する"
    en "a person who falls under any of the following items is punished by a non-penal fine of not more than 100,000 yen"]
def «第六十七条第一項の過料» (w : «第六十七条の事実») («該当する者» : Ref «民法».«人») : Option Sanction :=
  if «第六十七条第一項に該当する» w «該当する者» then some (.administrativeFine «第六十七条の過料の上限額») else none

end «銀行法»
