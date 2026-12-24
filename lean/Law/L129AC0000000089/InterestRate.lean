import Horei

/-!
# 民法 第四百四条（法定利率）

利息を生ずべき債権について別段の意思表示がないときは、その利率は、その利息が生じた最初の時点における法定利率による
（第一項）。法定利率は年三パーセントとし（第二項）、三年を一期として一期ごとに変動し（第三項）、各期の法定利率は、直近
変動期の基準割合と当期の基準割合との差（一パーセント未満切捨て）を直近変動期の法定利率に加減した割合である（第四項）。
基準割合は、各期の初日の属する年の六年前の年の一月から前々年の十二月までの各月の短期貸付けの平均利率の合計を六十で
除した割合（〇・一パーセント未満切捨て）として法務大臣が告示するものである（第五項）。

* 期は最初の期を 0 とする番号で指す。最初の期は施行日（令和二年四月一日）の属する期であり、その法定利率は第二項の
  年三パーセント、直近変動期とみなされる（平成二十九年法律第四十四号附則第十五条第二項）。各期の初日は法務省令
  （第三項・第五項「法務省令で定めるところにより」）の定めによる事実として問う。
* 各期の基準割合は、各月の短期貸付けの平均利率（法務大臣が告示の基礎とする事実）から第五項の計算により定める。
* 他の法令（割賦販売法第六条・第三十条の三・第三十五条の三の十八）は、遅延損害金の「法定利率」を
  `«法定利率»`（その利息が生じた最初の時点における法定利率。遅延損害金にあつては債務者が遅滞の責任を負つた最初の
  時点。第四百十九条第一項）で問う。
* 施行日前に利息が生じた債権は附則によりなお従前の例による（ここでは扱わない。最初の期の初日前の時点は最初の期として
  扱う。）。
-/

open Horei


namespace «民法»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-- 第四百四条: 利息を生ずべき債権と、その法定利率を定めるための事実（第一項の債権についての事実、第三項〜第五項の
期ごとの事実）。期は最初の期（施行日の属する期）を 0 とする番号で指す。 -/
@[provision "404/1", term "利息を生ずべき債権" en "a claim that bears interest"]
structure «利息を生ずべき債権» where
  /-- 第一項: 利率について別段の意思表示がない（あるときは第一項によらず、その意思表示による。）。 -/
  «別段の意思表示がない» : Bool
  /-- 第一項: その利息が生じた最初の時点（遅延損害金にあつては、債務者が遅滞の責任を負つた最初の時点。第四百十九条
  第一項）。 -/
  «その利息が生じた最初の時点» : Date
  /-- 第三項・第五項: 各期の初日（期の番号ごと。最初の期（0）の初日は令和二年四月一日、以後三年ごと。法務省令の定める
  ところによる。）。 -/
  «各期の初日» : Nat → Date
  /-- 第五項: 各期（期の番号ごと）について、その期の初日の属する年の六年前の年の一月から前々年の十二月までの各月に
  おける短期貸付けの平均利率（当該各月において銀行が新たに行った貸付け（貸付期間が一年未満のものに限る。）に係る利率の
  平均。年利。六十の月の順。）。法務大臣が基準割合の告示の基礎とする事実。 -/
  «各月における短期貸付けの平均利率» : Nat → List Rat
attribute [provision "404/1", term "別段の意思表示がない" en "there is no manifestation of intention to the contrary"] «民法».«利息を生ずべき債権».«別段の意思表示がない»
attribute [provision "404/1", term "その利息が生じた最初の時点" en "the first moment the interest arose"] «民法».«利息を生ずべき債権».«その利息が生じた最初の時点»
attribute [provision "404/5", term "各期の初日" en "the first day of each period"] «民法».«利息を生ずべき債権».«各期の初日»
attribute [provision "404/5", term "六年前の年の一月から前々年の十二月までの各月における短期貸付けの平均利率（当該各月において銀行が新たに行った貸付け（貸付期間が一年未満のものに限る。）に係る利率の平均をいう。）" en "the average short-term lending rate (the average of the rates on new loans of less than one year made by banks in the month) for each month from January of the year six years before to December of the year before last"] «民法».«利息を生ずべき債権».«各月における短期貸付けの平均利率»

/-- 第二項: 法定利率は、年三パーセントとする（最初の期の法定利率。以後の期は第三項・第四項により変動する。）。 -/
@[provision "404/2", term "法定利率は、年三パーセントとする" en "the statutory interest rate is three percent per annum"]
def «年三パーセントの法定利率» : Rat := 3 / 100

/-- 第五項: 基準割合。その期の各月における短期貸付けの平均利率の合計を六十で除して計算した割合（その割合に〇・一
パーセント未満の端数があるときは、これを切り捨てる。）として法務大臣が告示するもの。 -/
@[provision "404/5", term "前項に規定する「基準割合」とは、法務省令で定めるところにより、各期の初日の属する年の六年前の年の一月から前々年の十二月までの各月における短期貸付けの平均利率（当該各月において銀行が新たに行った貸付け（貸付期間が一年未満のものに限る。）に係る利率の平均をいう。）の合計を六十で除して計算した割合（その割合に〇・一パーセント未満の端数があるときは、これを切り捨てる。）として法務大臣が告示するものをいう" en "the \"reference rate\" is the rate the Minister of Justice announces as the sum of the average short-term lending rates for each month from January of the year six years before the year of the period's first day to December of the year before last, divided by sixty, with any fraction below 0.1 percent discarded"]
def «基準割合» (x : «利息を生ずべき債権») («期» : Nat) : Rat :=
  let r := (x.«各月における短期貸付けの平均利率» «期»).sum / 60
  Rat.ofInt (Rat.floor (r * 1000)) / 1000

/-- 第四項: 直近変動期における基準割合と当期における基準割合との差に相当する割合（その割合に一パーセント未満の端数が
あるときは、これを切り捨てる。）。差の大きさ（加算するか減算するかは基準割合の大小による。）。 -/
@[provision "404/4", term "基準割合と当期における基準割合との差に相当する割合（その割合に一パーセント未満の端数があるときは、これを切り捨てる。）" en "the rate equal to the difference between the reference rate of the latest change period and that of the current period, any fraction below one percent discarded"]
def «差に相当する割合» (x : «利息を生ずべき債権») («直近変動期» «当期» : Nat) : Rat :=
  let d := «基準割合» x «当期» - «基準割合» x «直近変動期»
  Rat.ofInt (Rat.floor (d.abs * 100)) / 100

/-- 第四項: 直近変動期。ある期（番号）以前の期のうち、この項の規定により法定利率に変動があった最後の期。最初の期は
変動があった期とみなす（附則第十五条第二項）。次の期の法定利率は、この期の基準割合・法定利率を基に定める。 -/
@[provision "404/4", term "この項の規定により法定利率に変動があった期のうち直近のもの（以下この項において「直近変動期」という。）" en "the most recent period in which the statutory rate changed under this paragraph (the \"latest change period\")"]
def «直近変動期» (x : «利息を生ずべき債権») : Nat → Nat
  | 0 => 0
  | n + 1 => if «差に相当する割合» x («直近変動期» x n) (n + 1) = 0 then «直近変動期» x n else n + 1

/-- 第四項: 各期における法定利率。直近変動期の基準割合と当期の基準割合との差に相当する割合（一パーセント未満切捨て）
を直近変動期の法定利率（前の期の法定利率と同じ。直近変動期の後は変動していない。）に加算し（当期の基準割合が大きい
とき）、又は減算した（小さいとき）割合。最初の期は第二項の年三パーセント。 -/
@[provision "404/4", term "各期における法定利率は、この項の規定により法定利率に変動があった期のうち直近のもの（以下この項において「直近変動期」という。）における基準割合と当期における基準割合との差に相当する割合（その割合に一パーセント未満の端数があるときは、これを切り捨てる。）を直近変動期における法定利率に加算し、又は減算した割合とする" en "the statutory rate in each period is the rate of the latest change period plus or minus the difference between that period's reference rate and the current period's, any fraction below one percent discarded"]
def «各期における法定利率» (x : «利息を生ずべき債権») : Nat → Rat
  | 0 => «年三パーセントの法定利率»
  | n + 1 =>
    let k := «直近変動期» x n
    if «基準割合» x k ≤ «基準割合» x (n + 1) then
      «各期における法定利率» x n + «差に相当する割合» x k (n + 1)
    else
      «各期における法定利率» x n - «差に相当する割合» x k (n + 1)

/-- 第三項: 法定利率は、三年を一期とし、一期ごとに第四項により変動する。ある時点における法定利率は、その時点の属する期
（各期の初日がその時点以前である期のうち最後のもの。最初の期の初日前の時点は最初の期とする。）の法定利率。 -/
@[provision "404/3", term "前項の規定にかかわらず、法定利率は、法務省令で定めるところにより、三年を一期とし、一期ごとに、次項の規定により変動するものとする" en "notwithstanding the preceding paragraph, the statutory rate changes every period of three years under the following paragraph, as provided by Ministry of Justice Order"]
def «その時点における法定利率» (x : «利息を生ずべき債権») (t : Date) : Rat :=
  «各期における法定利率» x
    ((List.range (t.year + 1 - (x.«各期の初日» 0).year)).foldl
      (fun n _ => if x.«各期の初日» (n + 1) ≤ t then n + 1 else n) 0)

/-- 第一項: その利息が生じた最初の時点における法定利率（年利）。 -/
@[provision "404/1", term "その利息が生じた最初の時点における法定利率" en "the statutory interest rate at the first moment the interest arose"]
def «法定利率» (x : «利息を生ずべき債権») : Rat :=
  «その時点における法定利率» x x.«その利息が生じた最初の時点»

/-- 第一項: 利息を生ずべき債権について別段の意思表示がないときは、その利率は、その利息が生じた最初の時点における法定
利率による。別段の意思表示があるときは、この項によらない（none）。 -/
@[provision "404/1", term "利息を生ずべき債権について別段の意思表示がないときは、その利率は、その利息が生じた最初の時点における法定利率による" en "where there is no manifestation of intention to the contrary for a claim bearing interest, its rate is the statutory rate at the first moment the interest arose"]
def «利息を生ずべき債権の利率» (x : «利息を生ずべき債権») : Option Rat :=
  if x.«別段の意思表示がない» then some («法定利率» x) else none

end «民法»
