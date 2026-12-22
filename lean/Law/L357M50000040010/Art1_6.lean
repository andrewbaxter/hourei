import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art3_2

/-! # 銀行法施行規則 第一条の六（密接な関係を有する会社等）

法第三条の二第一項第三号の「当該会社等と密接な関係を有する会社等として内閣府令で定める会社等」を
定める。同号の `«会社等集団»` が読む委任事項の事実（`«密接な関係を有する会社等として内閣府令で定める会社等»`）
は、本条の `«第一条の六_密接な関係を有する会社等»` に置き換えられるものである。

読み方（関係による符号化。`Horei.Relation`）:

* 会社等はいずれも人（`Ref «民法».«人»`）であり、会社等であることは法第三条の二の `«三条の二_会社等»`
  （状況 `«議決権の保有者とみなす者の事実»`）で判断する。議決権の保有は法第二条の実体 `«議決権の保有»` と
  その事実（保有者が挙げる議決権、発行者、数、保有の態様。状況 `«子会社の事実»`）による。旧符号化の番号による
  参照（`«主体»`・`«三条の二_関係者»`）はなくなつた。
* 「総株主又は総出資者の議決権」は、法第二条の会社等の事実 `«総株主又は総出資者の議決権の数»` とする
  （法第二条第六項の「総株主等の議決権」の調整は本条の文言にない。）。
* 「保有する議決権」は通常の保有に係る議決権とし、第三項により社債、株式等の振替に関する法律の規定に
  より発行者に対抗することができない株式又は出資に係る議決権（法第二条の
  `«発行者に対抗することができない株式に係る議決権»`）を含める。法第二条第十一項の信託財産等に係る
  区分は同項に固有の扱いであり、本条では算入しない。
* 第二項のみなしは、法第二条第八項の子会社と同じく、過半数を保有される会社等を順に加えて、増えなくなるまで
  繰り返して適用する（`«第一条の六_過半数を保有される会社等の一覧»`）。候補は、当該会社等及び既に過半数を保有
  されるとされた会社等が議決権を保有する発行者である。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第三項 保有する議決権 -/

/-- 第一項・第二項・第三項: 会社等又は他の会社等が保有する議決権に算入される議決権。通常の保有に係る
議決権のほか、社債、株式等の振替に関する法律第百四十七条第一項又は第百四十八条第一項（同法第二百二十八条
第一項、第二百三十五条第一項、第二百三十九条第一項及び第二百七十六条（第二号に係る部分に限る。）に
おいて準用する場合を含む。）の規定により発行者に対抗することができない株式又は出資に係る議決権を含む。 -/
@[provision "1_6/3", term "前二項の場合において、会社等又は他の会社等が保有する議決権には、社債、株式等の振替に関する法律（平成十三年法律第七十五号）第百四十七条第一項又は第百四十八条第一項（これらの規定を同法第二百二十八条第一項、第二百三十五条第一項、第二百三十九条第一項及び第二百七十六条（第二号に係る部分に限る。）において準用する場合を含む。）の規定により発行者に対抗することができない株式又は出資に係る議決権を含むものとする"
    en "in the cases of the preceding two paragraphs, voting rights held by a company, etc. or another company, etc. include voting rights on shares or equity that cannot be asserted against the issuer under Article 147(1) or 148(1) of the Act on Book-Entry Transfer of Company Bonds, Shares, etc. (Act No. 75 of 2001) (including as applied mutatis mutandis under Articles 228(1), 235(1), 239(1) and 276 (limited to the part concerning item (ii)) of that Act)"]
def «第一条の六_保有する議決権に含まれる» (w : «子会社の事実») (h : Ref «議決権の保有») : Prop :=
  w.«議決権の保有の態様» h = .«通常の保有» ∨ «発行者に対抗することができない株式に係る議決権» w h

instance (w : «子会社の事実») (h : Ref «議決権の保有») : Decidable («第一条の六_保有する議決権に含まれる» w h) := by
  unfold «第一条の六_保有する議決権に含まれる»; infer_instance

/-- 第三項: 会社等又は他の会社等（「保有者たち」）が会社等 c について保有する議決権の数の合計（第三項により算入される
ものに限る。）。 -/
@[provision "1_6/3", term "会社等又は他の会社等が保有する議決権"
    en "voting rights held by a company, etc. or another company, etc."]
def «第一条の六_保有する議決権の数の合計» (w : «子会社の事実») («保有者たち» : List (Ref «民法».«人»))
    (c : Ref «民法».«人») : Nat :=
  ((«保有者たち».eraseDups.flatMap w.«保有する議決権»).filter (fun h =>
      decide (w.«議決権の発行者» h = c ∧ «第一条の六_保有する議決権に含まれる» w h))).map w.«議決権の数» |>.sum

/-! ## 第二項 みなし -/

/-- 第二項: 会社等 c が、「保有者たち」（他の会社等と、それによつて過半数を保有されているとされた会社等）によつて
その総株主又は総出資者の議決権の過半数を保有されている。 -/
@[provision "1_6/2", term "他の会社等によつてその総株主又は総出資者の議決権の過半数を保有されている会社等"
    en "company, etc. a majority of whose voting rights of all shareholders or all equity investors is held by another company, etc."]
def «第一条の六_議決権の過半数を保有している» (w : «議決権の保有者とみなす者の事実»)
    («保有者たち» : List (Ref «民法».«人»)) (c : Ref «民法».«人») : Prop :=
  «三条の二_会社等» w c ∧
  «第一条の六_保有する議決権の数の合計» w.«to子会社の事実» «保有者たち» c * 2 >
    w.«総株主又は総出資者の議決権の数» c

instance (w : «議決権の保有者とみなす者の事実») (hs : List (Ref «民法».«人»)) (c : Ref «民法».«人») :
    Decidable («第一条の六_議決権の過半数を保有している» w hs c) := by
  unfold «第一条の六_議決権の過半数を保有している»; infer_instance

/-- 第二項: 前項の場合において、他の会社等によつてその総株主又は総出資者の議決権の過半数を保有されている会社等が
保有する議決権は、当該他の会社等が保有する議決権とみなす。当該会社等が（みなしにより）過半数を保有する他の会社等の
一覧。当該会社等及び既に過半数を保有されるとされた会社等 s の保有する議決権を当該会社等の保有する議決権とみなして、
それらの者が議決権を保有する発行者のうち過半数を保有されるものを加えることを、増えなくなるまで（千回を上限として）
繰り返す。 -/
@[provision "1_6/2", term "前項の場合において、他の会社等によつてその総株主又は総出資者の議決権の過半数を保有されている会社等が保有する議決権は、当該他の会社等が保有する議決権とみなす"
    en "in the case of the preceding paragraph, voting rights held by a company, etc. a majority of whose voting rights is held by another company, etc. are deemed to be held by that other company, etc."]
def «第一条の六_過半数を保有される会社等の一覧» (w : «議決権の保有者とみなす者の事実»)
    («当該会社等» : Ref «民法».«人») : List (Ref «民法».«人») :=
  if «三条の二_会社等» w «当該会社等» then go 1000 [] else []
where
  go : Nat → List (Ref «民法».«人») → List (Ref «民法».«人»)
  | 0, s => s
  | n + 1, s =>
    let t := ((«当該会社等» :: s).flatMap (fun h => (w.«保有する議決権» h).map w.«議決権の発行者»)).eraseDups.filter
      (fun c => decide (c ≠ «当該会社等» ∧ «第一条の六_議決権の過半数を保有している» w («当該会社等» :: s) c))
    if t.length ≤ s.length then s else go n t

/-! ## 第一項 密接な関係を有する会社等 -/

/-- 第一項第一号: 当該会社等が他の会社等の総株主又は総出資者の議決権の過半数を保有している場合（第二項の
みなしを含む。）における当該他の会社等。 -/
@[provision "1_6/1/1", term "当該会社等が他の会社等の総株主又は総出資者の議決権の過半数を保有している場合における当該他の会社等"
    en "where the company, etc. holds a majority of the voting rights of all shareholders or all equity investors of another company, etc., that other company, etc."]
def «第一条の六第一号の会社等» (w : «議決権の保有者とみなす者の事実»)
    («当該会社等» «他の会社等» : Ref «民法».«人») : Prop :=
  «三条の二_会社等» w «当該会社等» ∧ «三条の二_会社等» w «他の会社等» ∧ «他の会社等» ≠ «当該会社等» ∧
  «他の会社等» ∈ «第一条の六_過半数を保有される会社等の一覧» w «当該会社等»

instance (w : «議決権の保有者とみなす者の事実») (x y : Ref «民法».«人») :
    Decidable («第一条の六第一号の会社等» w x y) := by
  unfold «第一条の六第一号の会社等»; infer_instance

/-- 第一項第二号: 他の会社等が当該会社等の総株主又は総出資者の議決権の過半数を保有している場合（第二項の
みなしを含む。）における当該他の会社等。 -/
@[provision "1_6/1/2", term "他の会社等が当該会社等の総株主又は総出資者の議決権の過半数を保有している場合における当該他の会社等"
    en "where another company, etc. holds a majority of the voting rights of all shareholders or all equity investors of the company, etc., that other company, etc."]
def «第一条の六第二号の会社等» (w : «議決権の保有者とみなす者の事実»)
    («当該会社等» «他の会社等» : Ref «民法».«人») : Prop :=
  «三条の二_会社等» w «当該会社等» ∧ «三条の二_会社等» w «他の会社等» ∧ «他の会社等» ≠ «当該会社等» ∧
  «当該会社等» ∈ «第一条の六_過半数を保有される会社等の一覧» w «他の会社等»

instance (w : «議決権の保有者とみなす者の事実») (x y : Ref «民法».«人») :
    Decidable («第一条の六第二号の会社等» w x y) := by
  unfold «第一条の六第二号の会社等»; infer_instance

/-- 第一項: 法第三条の二第一項第三号に規定する内閣府令で定める会社等（当該会社等と密接な関係を有する
会社等）は、次に掲げる会社等とする。 -/
@[provision "1_6/1", term "法第三条の二第一項第三号に規定する内閣府令で定める会社等は、次に掲げる会社等とする"
    en "the companies, etc. specified by Cabinet Office Order under Article 3-2(1)(iii) of the Act are the following companies, etc."]
def «第一条の六_密接な関係を有する会社等» (w : «議決権の保有者とみなす者の事実»)
    («当該会社等» «他の会社等» : Ref «民法».«人») : Prop :=
  «第一条の六第一号の会社等» w «当該会社等» «他の会社等» ∨ «第一条の六第二号の会社等» w «当該会社等» «他の会社等»

instance (w : «議決権の保有者とみなす者の事実») (x y : Ref «民法».«人») :
    Decidable («第一条の六_密接な関係を有する会社等» w x y) := by
  unfold «第一条の六_密接な関係を有する会社等»; infer_instance

end «銀行法施行規則»
