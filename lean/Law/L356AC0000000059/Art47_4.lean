import Horei
import Law.L129AC0000000089.Art141
import Law.L356AC0000000059.Art47

/-! # 銀行法 第四十七条の四（外国銀行支店の事業年度）

外国銀行支店の事業年度（四月一日から翌年三月三十一日までの期間、又は当該外国銀行支店に係る外国銀行の
事業年度の期間と同一の期間（一年であつて各月の初日に始まるものに限る。））と、ただし書（事業年度の開始の
日を変更する場合の変更前の最後の事業年度の末日）を符号化する。

* 外国銀行支店は第四十七条第二項の `«第四十七条第二項_外国銀行支店»` により、外国銀行について判定する。
* 事業年度は、その開始の日で識別する。どちらの期間によるかは列挙型 `«第四十七条の四_事業年度の定め»`
  とし、外国銀行の事業年度の開始の日・末日はその場合に限つて問う。
* 開始の日を変更する場合における変更前の最後の事業年度であるかは、変更後の最初の事業年度の開始の日
  （`Option Date`。変更前の最後の事業年度でなければ none）で問う（旧符号化の列挙型 `«第四十七条の四_開始の日の
  変更»` は、本文にない「変更しない」の構成子を持つので除いた。）。
* 一年の期間の末日は民法第百四十一条の `«民法».«期間の末日»`（開始の日から始まる期間なので初日を算入する。）による。
* 事業年度の末日、開始の日が期間に当たるか、本文の期間の末日は本文に名のない補助であり、
  `«第四十七条の四_外国銀行支店の事業年度に属する»` と `«第四十七条の四_事業年度として認められる期間»` に畳み込んだ。

関係による符号化（`Horei.Relation`）:
* 外国銀行は人（`Ref «民法».«人»`）であり、規定はこれを `«外国銀行»` として受け取る。外国銀行支店の一の事業年度は
  実体（`«第四十七条の四の事業年度»`）であり、定めた期間の別、開始の日、開始の日の変更はその事業年度の事実である
  （`«第四十七条の四の事実»`。第四十七条の `«第四十七条の外国銀行の事実»` を拡張する。）。旧符号化は一の事業年度の
  記録に第四十七条の事実を持たせた。列挙型は人を持たない値であり、そのまま用いる。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項本文: 外国銀行支店の事業年度をどの期間とするか。 -/
@[provision "47_4/1", term "四月一日から翌年三月三十一日までの期間又は当該外国銀行支店に係る外国銀行の事業年度の期間と同一の期間" en "the period from April 1 to March 31 of the following year, or the same period as the business year of the foreign bank to which the branch belongs"]
inductive «第四十七条の四_事業年度の定め» where
  /-- 四月一日から翌年三月三十一日までの期間。 -/
  | «第四十七条の四_四月一日から翌年三月三十一日まで»
  /-- 当該外国銀行支店に係る外国銀行の事業年度の期間と同一の期間。外国銀行の一の事業年度の開始の日と
  末日を持つ。 -/
  | «第四十七条の四_外国銀行の事業年度と同一の期間»
      («第四十七条の四_外国銀行の事業年度の開始の日» : Date)
      («第四十七条の四_外国銀行の事業年度の末日» : Date)
  deriving Repr, DecidableEq

attribute [provision "47_4/1", term "四月一日から翌年三月三十一日までの期間" en "the period from April 1 to March 31 of the following year"] «銀行法».«第四十七条の四_事業年度の定め».«第四十七条の四_四月一日から翌年三月三十一日まで»
attribute [provision "47_4/1", term "当該外国銀行支店に係る外国銀行の事業年度の期間と同一の期間" en "the same period as the business year of the foreign bank to which the branch belongs"] «銀行法».«第四十七条の四_事業年度の定め».«第四十七条の四_外国銀行の事業年度と同一の期間»

/-- 第一項: 外国銀行支店の一の事業年度。 -/
@[provision "47_4/1", term "外国銀行支店の事業年度" en "business year of a foreign bank branch", entity]
structure «第四十七条の四の事業年度» where
  deriving Repr, DecidableEq

/-- 第一項: 外国銀行と外国銀行支店に関する事実（第四十七条）と、外国銀行支店の事業年度に関する事実。 -/
@[provision "47_4/1", situation]
structure «第四十七条の四の事実» extends «第四十七条の外国銀行の事実» where
  /-- 外国銀行支店のその事業年度として定めた期間の別。 -/
  «第四十七条の四_事業年度として定めた期間» :
    Ref «第四十七条の四の事業年度» → «銀行法».«第四十七条の四_事業年度の定め»
  /-- その事業年度の開始の日。 -/
  «第四十七条の四_事業年度の開始の日» : Ref «第四十七条の四の事業年度» → Date
  /-- 事業年度の開始の日を変更する場合において、その事業年度が変更前の最後の事業年度であるときは、変更後の
  最初の事業年度の開始の日。変更前の最後の事業年度でなければ none。 -/
  «第四十七条の四_変更後の最初の事業年度の開始の日» : Ref «第四十七条の四の事業年度» → Option Date
attribute [provision "47_4/1", term "四月一日から翌年三月三十一日までの期間又は当該外国銀行支店に係る外国銀行の事業年度の期間と同一の期間" en "the period adopted as the business year (April 1 to March 31, or the same period as the foreign bank's business year)"] «銀行法».«第四十七条の四の事実».«第四十七条の四_事業年度として定めた期間»
attribute [provision "47_4/1", term "事業年度の開始の日" context "事業年度の開始の日を変更する" en "start date of the business year"] «銀行法».«第四十七条の四の事実».«第四十七条の四_事業年度の開始の日»
attribute [provision "47_4/1", term "変更後の最初の事業年度の開始の日" en "start date of the first business year after the change"] «銀行法».«第四十七条の四の事実».«第四十七条の四_変更後の最初の事業年度の開始の日»

/-! ## 第一項本文 -/

/-- 第一項: 外国銀行に外国銀行支店（第四十七条第二項）がある。 -/
@[provision "47_4/1", term "外国銀行支店" context "外国銀行支店の事業年度は" en "foreign bank branch"]
def «第四十七条の四_外国銀行支店である» (w : «第四十七条の四の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  («第四十七条第二項_外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»).isEmpty = false

instance (w : «第四十七条の四の事実») (f : Ref «民法».«人») :
    Decidable («第四十七条の四_外国銀行支店である» w f) := by
  unfold «第四十七条の四_外国銀行支店である»; infer_instance

/-- 第一項括弧書: 外国銀行の事業年度の期間と同一の期間は、当該期間が一年であるものであつて、当該期間の
開始の日が各月の初日であるものに限る。 -/
@[provision "47_4/1", term "当該期間が一年であるものであつて、当該期間の開始の日が各月の初日であるものに限る" en "limited to a period of one year beginning on the first day of a month"]
def «第四十七条の四_外国銀行の事業年度の期間が一年で各月の初日に始まる» («開始の日» «末日» : Date) :
    Prop :=
  «開始の日».day = 1 ∧
    «末日» = «民法».«期間の末日» { «期間» := .years 1, «期間の初日» := «開始の日», «午前零時から始まる» := true }

instance («開始の日» «末日» : Date) :
    Decidable («第四十七条の四_外国銀行の事業年度の期間が一年で各月の初日に始まる» «開始の日» «末日») := by
  unfold «第四十七条の四_外国銀行の事業年度の期間が一年で各月の初日に始まる»; infer_instance

/-- 第一項本文: 定めた期間が外国銀行支店の事業年度として認められるものであり、開始の日 d がその期間の開始の日に
当たる（四月一日から翌年三月三十一日までの期間で d が四月一日であるか、外国銀行の事業年度の期間と同一の期間で
一年であり各月の初日に始まるもので d が外国銀行の事業年度の開始の日と同じ月日であるもの）。 -/
@[provision "47_4/1", term "四月一日から翌年三月三十一日までの期間又は当該外国銀行支店に係る外国銀行の事業年度の期間と同一の期間（当該期間が一年であるものであつて、当該期間の開始の日が各月の初日であるものに限る。）" en "the period from April 1 to March 31 of the following year, or the same period as the foreign bank's business year (limited to a one-year period beginning on the first day of a month)"]
def «第四十七条の四_事業年度として認められる期間» (k : «第四十七条の四_事業年度の定め») (d : Date) : Prop :=
  match k with
  | .«第四十七条の四_四月一日から翌年三月三十一日まで» => d.month = 4 ∧ d.day = 1
  | .«第四十七条の四_外国銀行の事業年度と同一の期間» s e =>
      «第四十七条の四_外国銀行の事業年度の期間が一年で各月の初日に始まる» s e ∧
        d.month = s.month ∧ d.day = s.day

instance (k : «第四十七条の四_事業年度の定め») (d : Date) :
    Decidable («第四十七条の四_事業年度として認められる期間» k d) := by
  unfold «第四十七条の四_事業年度として認められる期間»; split <;> infer_instance

/-! ## 第一項ただし書 -/

/-- 第一項ただし書: 事業年度の開始の日を変更する場合における変更前の最後の事業年度である。 -/
@[provision "47_4/1", term "事業年度の開始の日を変更する場合における変更前の最後の事業年度" en "the last business year before the change, where the start date of the business year is changed"]
def «第四十七条の四_変更前の最後の事業年度» (w : «第四十七条の四の事実»)
    («事業年度» : Ref «第四十七条の四の事業年度») : Prop :=
  (w.«第四十七条の四_変更後の最初の事業年度の開始の日» «事業年度»).isSome

instance (w : «第四十七条の四の事実») (y : Ref «第四十七条の四の事業年度») :
    Decidable («第四十七条の四_変更前の最後の事業年度» w y) := by
  unfold «第四十七条の四_変更前の最後の事業年度»; infer_instance

/-- 第一項ただし書: 変更後の最初の事業年度の開始の日の前日までとする（変更前の最後の事業年度の末日）。 -/
@[provision "47_4/1", term "変更後の最初の事業年度の開始の日の前日まで" en "until the day before the start date of the first business year after the change"]
def «第四十七条の四_ただし書の事業年度の末日» (d : Date) : Date := d.subDays 1

/-! ## 第一項 -/

/-- 第一項: 外国銀行の外国銀行支店について、日 d がその事業年度（開始の日から末日まで）に属する。外国銀行支店が
あり、定めた期間が認められるものであり、開始の日がその期間による開始の日に当たる場合に限る。末日は、変更前の
最後の事業年度は変更後の最初の事業年度の開始の日の前日（ただし書）、それ以外は開始の日から一年の期間の末日
（本文。四月一日に始まるものは翌年三月三十一日）。 -/
@[provision "47_4/1", term "外国銀行支店の事業年度は、四月一日から翌年三月三十一日までの期間又は当該外国銀行支店に係る外国銀行の事業年度の期間と同一の期間（当該期間が一年であるものであつて、当該期間の開始の日が各月の初日であるものに限る。）とする。ただし、事業年度の開始の日を変更する場合における変更前の最後の事業年度については、変更後の最初の事業年度の開始の日の前日までとする" en "the business year of a foreign bank branch is the period from April 1 to March 31 of the following year or the same period as the business year of its foreign bank (limited to a one-year period beginning on the first day of a month); however, where the start date is changed, the last business year before the change runs until the day before the start date of the first business year after the change"]
def «第四十七条の四_外国銀行支店の事業年度に属する» (w : «第四十七条の四の事実») («外国銀行» : Ref «民法».«人»)
    («事業年度» : Ref «第四十七条の四の事業年度») (d : Date) : Prop :=
  «第四十七条の四_外国銀行支店である» w «外国銀行» ∧
    «第四十七条の四_事業年度として認められる期間» (w.«第四十七条の四_事業年度として定めた期間» «事業年度»)
      (w.«第四十七条の四_事業年度の開始の日» «事業年度») ∧
    w.«第四十七条の四_事業年度の開始の日» «事業年度» ≤ d ∧
    (if «第四十七条の四_変更前の最後の事業年度» w «事業年度» then
      ∃ n ∈ (w.«第四十七条の四_変更後の最初の事業年度の開始の日» «事業年度»).toList,
        d ≤ «第四十七条の四_ただし書の事業年度の末日» n
     else
      d ≤ «民法».«期間の末日» { «期間» := .years 1, «期間の初日» := w.«第四十七条の四_事業年度の開始の日» «事業年度»,
                               «午前零時から始まる» := true })

instance (w : «第四十七条の四の事実») (f : Ref «民法».«人») (y : Ref «第四十七条の四の事業年度») (d : Date) :
    Decidable («第四十七条の四_外国銀行支店の事業年度に属する» w f y d) := by
  unfold «第四十七条の四_外国銀行支店の事業年度に属する»; infer_instance

end «銀行法»
