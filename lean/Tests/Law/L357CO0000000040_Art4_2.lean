import Law.L357CO0000000040.Art4_2
import Tests.Law.L356AC0000000059_Art2

open Horei «銀行法» «銀行法施行令» «第二条のテスト»

set_option maxRecDepth 100000

namespace «Tests_L357CO0000000040_Art4_2»

/-! ## 法人である関係者の世界

銀行A(1)、持株会社H(2: A の 510 個・C の 300 個)、個人株主P(3: A の 200 個、認可あり)、会社C(4)、
代理業者D(5: A の銀行代理業者)は銀行法第二条のテストの `«全関係»` のもの。これに次を加える。
E(20): A が意思決定機関を支配。F(21): A と E が合わせて支配（みなし子法人等）。
G(22): A が重要な影響を与える。M(23): A の意思決定機関を支配する親法人等。
N(24): M が支配。R(25): M が重要な影響を与える。U(26): D の親法人等。
V(27): D が支配。W(28): いずれとも関係のない法人。 -/

def «A» := «銀行A»
def «H» := «持株会社H»
def «P» := «個人株主P»
def «C» := «会社C»
def «D» := «代理業者D»
def «E» : Ref «民法».«人» := ⟨20⟩
def «F» : Ref «民法».«人» := ⟨21⟩
def «G» : Ref «民法».«人» := ⟨22⟩
def «M» : Ref «民法».«人» := ⟨23⟩
def «N» : Ref «民法».«人» := ⟨24⟩
def «R» : Ref «民法».«人» := ⟨25⟩
def «U» : Ref «民法».«人» := ⟨26⟩
def «V» : Ref «民法».«人» := ⟨27⟩
def «W» : Ref «民法».«人» := ⟨28⟩

/-- 支配の関係（0〜5）と影響の関係（6・7）。 -/
def «AがEを» : Ref «法人等の間の関係» := ⟨0⟩
def «AとEがFを» : Ref «法人等の間の関係» := ⟨1⟩
def «MがAを» : Ref «法人等の間の関係» := ⟨2⟩
def «MがNを» : Ref «法人等の間の関係» := ⟨3⟩
def «UがDを» : Ref «法人等の間の関係» := ⟨4⟩
def «DがVを» : Ref «法人等の間の関係» := ⟨5⟩
def «AがGに影響» : Ref «法人等の間の関係» := ⟨6⟩
def «MがRに影響» : Ref «法人等の間の関係» := ⟨7⟩

def «世界» : «特定関係者の判断の事実» := { «全関係» with
  «意思決定機関の支配の関係» := fun p =>
    if p = «A» then [«AがEを», «AとEがFを»] else if p = «E» then [«AとEがFを»]
    else if p = «M» then [«MがAを», «MがNを»] else if p = «U» then [«UがDを»]
    else if p = «D» then [«DがVを»] else []
  «重要な影響の関係» := fun p =>
    if p = «A» then [«AがGに影響»] else if p = «M» then [«MがRに影響»] else []
  «支配等をする法人等» := fun r =>
    if r = «AがEを» ∨ r = «AがGに影響» then [«A»] else if r = «AとEがFを» then [«A», «E»]
    else if r = «UがDを» then [«U»] else if r = «DがVを» then [«D»] else [«M»]
  «相手方の法人等» := fun r =>
    if r = «AがEを» then «E» else if r = «AとEがFを» then «F» else if r = «MがAを» then «A»
    else if r = «MがNを» then «N» else if r = «UがDを» then «D» else if r = «DがVを» then «V»
    else if r = «AがGに影響» then «G» else «R»
  «この状況の人» := [«H», «P», «D», «M», «U»]
  «組合その他これらに準ずる事業体である» := fun _ => false }

def «支配» : «法人等の支配の事実» := «世界».«to法人等の支配の事実»

/-- 第二項: 子法人等（直接の支配とみなし）。 -/
example : «子法人等» «支配» «A» «E» := by decide
example : «子法人等» «支配» «A» «F» := by decide
example : ¬ «子法人等» «支配» «E» «F» := by decide
example : «親法人等» «支配» «M» «A» := by decide
example : ¬ «親法人等» «支配» «A» «M» := by decide
/-- 第三項: 関連法人等。子法人等は関連法人等から除く。 -/
example : «関連法人等» «支配» «A» «G» := by decide
example : ¬ «関連法人等» «支配» «A» «E» := by decide
example : ¬ «関連法人等» { «支配» with «相手方の法人等» := fun r => if r = «AがGに影響» then «E» else «支配».«相手方の法人等» r }
    «A» «E» := by decide

/-- 第一項各号: 一号ずつ。 -/
example : «第三号の要件» «世界» «A» «H» := by decide
example : «第二号の要件» «世界» «A» «P» := by decide
example : «第四号に掲げる者» «世界» «A» «C» := by decide
example : ¬ «第四号に掲げる者» «世界» «A» «A» := by decide
example : «第五号に掲げる者» «世界» «A» «F» := by decide
example : «第六号に掲げる者» «世界» «A» «M» := by decide
/-- 第六号: 銀行持株会社 H が親法人等であつても、第三号に当たるので第六号からは除く。 -/
example : ¬ «第六号に掲げる者» { «世界» with
    «意思決定機関の支配の関係» := fun p => if p = «H» then [«MがAを»] else []
    «支配等をする法人等» := fun _ => [«H»] } «A» «H» := by decide
example : «第七号に掲げる者» «世界» «A» «N» := by decide
/-- 第七号: 親法人等 M の子法人等である A 自身は除く。 -/
example : ¬ «第七号に掲げる者» «世界» «A» «A» := by decide
example : «第八号の要件» «世界» «A» «G» := by decide
example : «第九号に掲げる者» «世界» «A» «R» := by decide
example : «第十一号に掲げる者» «世界» «A» «D» := by decide
example : «第十一号に掲げる者» «世界» «A» «V» := by decide
example : «第十二号に掲げる者» «世界» «A» «U» := by decide

/-- 第一項: 特殊の関係のある者。 -/
example : «特殊の関係のある者» «世界» «A» «C» := by decide
example : «特殊の関係のある者» «世界» «A» «U» := by decide
example : ¬ «特殊の関係のある者» «世界» «A» «W» := by decide
/-- 当該銀行が銀行でなければ（免許なし）、この条の特定関係者はない。 -/
example : ¬ «特殊の関係のある者» { «世界» with «第四条第一項の免許を受けている» := fun _ => false } «A» «C» := by
  decide

/-- 関係: 親法人等 M は、当該銀行について各号の判断に関係する者として挙げられて初めて経路となる。
挙げなければ、M 自身は（直接の関係から）第六号に当たるが、M の子法人等 N は第七号に当たらない。 -/
def «Mを挙げない» : «特定関係者の判断の事実» :=
  { «世界» with «この状況の人» := [«H», «P», «D», «U»] }
example : «第六号に掲げる者» «Mを挙げない» «A» «M» := by decide
example : ¬ «第七号に掲げる者» «Mを挙げない» «A» «N» := by decide

/-! ## 個人の世界（第十号・第十三号）

銀行A(1)、個人S(3: 個人株主P。A の 600 個を保有、認可あり)、会社X(4: S が 600)、Y(30: X が支配)、
Z(31: S が 300)、Q(32: S が 200 = ちようど百分の二十)、T(33: S が 500 = ちようど百分の五十)、
L(34: S が 199)、K(35: 組合等である「その他の法人」、S が 600)、
J(36: 組合等でない「その他の法人」、S が 600)、個人代理業者I(37: A の銀行代理業者、Z の 600)。 -/

def «S» := «個人株主P»
def «X» := «会社C»
def «Y» : Ref «民法».«人» := ⟨30⟩
def «Z» : Ref «民法».«人» := ⟨31⟩
def «Q» : Ref «民法».«人» := ⟨32⟩
def «T» : Ref «民法».«人» := ⟨33⟩
def «L» : Ref «民法».«人» := ⟨34⟩
def «K» : Ref «民法».«人» := ⟨35⟩
def «J» : Ref «民法».«人» := ⟨36⟩
def «I» : Ref «民法».«人» := ⟨37⟩

/-- 議決権の保有の表（保有者、発行者、数）。保有の実体の番号は表の位置。 -/
def «保有表» : List (Ref «民法».«人» × Ref «民法».«人» × Nat) :=
  [(«S», «A», 600), («S», «X», 600), («S», «Z», 300), («S», «Q», 200), («S», «T», 500),
   («S», «L», 199), («S», «K», 600), («S», «J», 600), («I», «Z», 600)]

def «個人の世界» (t : List (Ref «民法».«人» × Ref «民法».«人» × Nat)) : «特定関係者の判断の事実» :=
  { «世界» with
    «人としての事実» := fun p => if p = «S» ∨ p = «I» then «個人» else «内国法人»
    «会社である» := fun p => decide («民法».«法人» ((fun p => if p = «S» ∨ p = «I» then «個人» else «内国法人») p)) && ((fun p => if p = «K» ∨ p = «J» then false else true) p)  -- 法人のみが会社
    «株式会社である» := fun p => if p = «K» ∨ p = «J» then false else true
    «一般社団法人である» := fun p => if p = «K» ∨ p = «J» then false else false
    «保有する議決権» := fun p => ((List.range t.length).filter (fun i => (t.getD i («S», «S», 0)).1 == p)).map Ref.mk
    «議決権の発行者» := fun h => (t.getD h.id («S», «S», 0)).2.1
    «議決権の数» := fun h => (t.getD h.id («S», «S», 0)).2.2
    «第五十二条の九第一項の認可等を受けている» := fun h b => h == «S» && b == «A»
    «営業として行う代理又は媒介» := fun p => if p = «D» ∨ p = «I» then [«代理行為»] else []
    «第五十二条の三十六第一項の許可を受けている» := fun p => p == «D» || p == «I»
    «意思決定機関の支配の関係» := fun p => if p = «X» then [«AがEを»] else []
    «重要な影響の関係» := fun _ => []
    «支配等をする法人等» := fun _ => [«X»]
    «相手方の法人等» := fun _ => «Y»
    «この状況の人» := [«S», «I»]
    «組合その他これらに準ずる事業体である» := fun p => p == «K» }

def «個人世界» := «個人の世界» «保有表»

example : «特定個人銀行主要株主» «個人世界» «A» «S» := by decide
/-- 第十号: 百分の五十以下（500 個）なら特定個人銀行主要株主ではない。 -/
example : ¬ «特定個人銀行主要株主» («個人の世界» [(«S», «A», 500)]) «A» «S» := by decide
example : «第十号イ» «個人世界» «A» «X» := by decide
/-- 第十号イ括弧書: 過半数を保有する法人等の子法人等を含む。 -/
example : «第十号イ» «個人世界» «A» «Y» := by decide
example : «第十号ロ» «個人世界» «A» «Z» := by decide
/-- 境界: ちようど百分の二十・百分の五十はロ、百分の五十はイではない、百九十九個は該当しない。 -/
example : «第十号ロ» «個人世界» «A» «Q» := by decide
example : «第十号ロ» «個人世界» «A» «T» := by decide
example : ¬ «第十号イ» «個人世界» «A» «T» := by decide
example : ¬ «第十号の要件» «個人世界» «A» «L» := by decide
/-- 組合その他これらに準ずる事業体である者は法人等。そうでない「その他の法人」は法人等でない。 -/
example : «第十号イ» «個人世界» «A» «K» := by decide
example : ¬ «第十号の要件» «個人世界» «A» «J» := by decide
/-- 当該銀行は法人等から除く。 -/
example : ¬ «第十号の要件» «個人世界» «A» «A» := by decide
/-- 第十三号: 個人銀行代理業者が過半数を保有する法人等（Z は第十号ロにも当たるので除かれる）。 -/
example : «個人銀行代理業者» «個人世界» «A» «I» := by decide
example : «第十三号イ» «個人世界» «A» «Z» := by decide
example : ¬ «第十三号に掲げる者» «個人世界» «A» «Z» := by decide
/-- 第十三号: 第十号に当たらない（S の Z の保有がない）なら第十三号に掲げる者。 -/
example : «第十三号に掲げる者» («個人の世界» [(«S», «A», 600), («I», «Z», 600)]) «A» «Z» := by decide
example : «第十三号ロ» («個人の世界» [(«I», «Z», 200)]) «A» «Z» := by decide
example : ¬ «第十三号に掲げる者» («個人の世界» [(«I», «Z», 199)]) «A» «Z» := by decide

#vector «特殊の関係のある者» «世界» «A» «C»
#vector «特殊の関係のある者» «世界» «A» «F»
#vector «特殊の関係のある者» «世界» «A» «W»
#vector «第六号に掲げる者» «世界» «A» «M»
#vector «第七号に掲げる者» «世界» «A» «N»
#vector «第九号に掲げる者» «世界» «A» «R»
#vector «第十二号に掲げる者» «世界» «A» «U»
#vector «特殊の関係のある者» «個人世界» «A» «Y»
#vector «特殊の関係のある者» «個人世界» «A» «T»
#vector «特殊の関係のある者» «個人世界» «A» «L»
#vector «第七号に掲げる者» «Mを挙げない» «A» «N»

end «Tests_L357CO0000000040_Art4_2»
