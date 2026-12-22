import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_60_25
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の六十一の十九（認定電子決済等代行事業者協会の認定）

内閣総理大臣が、電子決済等代行業者が設立した一般社団法人であつて第一号から第四号までの
要件を備える者を、その申請により、認定業務を行う者として認定することができる場合を
符号化する。認定は裁量（「できる」）であり、ここでは認定をすることができる場合を定める。

読み方（関係による符号化。`Horei.Relation`）:

* 申請者（一般社団法人）、設立した者、社員は人（`Ref «民法».«人»`）である。一般社団法人であるかは第二条の
  `«一般社団法人»`（借用概念）で、設立した者が電子決済等代行業者であるかは第二条第二十二項の
  `«電子決済等代行業者»` で、その人について判断する。
* 一般社団法人を設立した者と社員は、第五十二条の六十の二十五が置いた一般社団法人についての事実
  （`«設立した者»`、`«社員»`）と同じ事実なので、その状況（`«取扱事業者協会の認定の事実»`）を拡張して用いる。
* 認定の申請は実体（`«代行事業者協会の認定の申請»`）であり、申請をした者と、政令で定めるところによる申請で
  あるかはその申請の事実とする。旧符号化の申請者の値は、規定が受け取る申請者がその申請をした者であることに
  代わる。
* 「政令で定めるところにより」は銀行法施行令第十六条の十（認定の申請）への委任であり、
  `status "delegated"` の入力とする。
* 第一号から第四号までの要件は、申請者（一般社団法人）についての事実とする。「認定業務」（次条
  （第五十二条の六十一の二十）に規定する業務）は未符号化であり、第三号・第四号の判断は認定業務についての
  不確定概念として入力とする。
* 「会員」（第二号: 社員。以下この節及び第六十三条の三第五号において）は、旧符号化では第二号の定款の定めの
  定義に語を付していたが、関係による符号化では協会と社員との関係として定義できるので、その定義
  （`«代行事業者協会の会員»`）に語を置く（第五十二条の六十の二十五の `«取扱事業者協会の会員»` と同じ読み方）。
  第五十二条の六十一の二十四の `«第五十二条の六十一の二十四_代行協会の会員»` はこれを呼ぶよう改めるとよい。
* 「認定することができる」は権限であり、定数（`«第五十二条の六十一の十九第一項の認定の権限»`）として名指す。
  認定を受けた一般社団法人が「認定電子決済等代行事業者協会」であること自体は第二条第二十三項が定める。 -/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十二条の六十一の十九（認定電子決済等代行事業者協会の認定） -/

/-- 第一項: 内閣総理大臣に対する一の認定の申請（電子決済等代行業者が設立した一般社団法人による。）。 -/
@[provision "52_61_19/1", term "申請" en "application (for certification)", entity]
structure «代行事業者協会の認定の申請» where
  deriving Repr, DecidableEq

/-- 第五十二条の六十一の十九第一項の判断に必要な、認定の申請と、申請をした一般社団法人に関する事実。 -/
@[provision "52_61_19/1", situation]
structure «代行事業者協会の認定の事実» extends «電子決済等代行業の事実», «取扱事業者協会の認定の事実» where
  /-- その申請をした者。 -/
  «代行事業者協会の認定の申請をした者» : Ref «代行事業者協会の認定の申請» → Ref «民法».«人»
  /-- その申請が政令（銀行法施行令第十六条の十）で定めるところによるものであるか（委任事項）。 -/
  «代行事業者協会の認定の政令で定めるところによる申請である» : Ref «代行事業者協会の認定の申請» → Bool
  /-- 第一号: 電子決済等代行業の業務の適正を確保し、並びにその健全な発展及び利用者の利益の
  保護に資することを目的とするか。 -/
  «業務の適正確保並びに健全な発展及び利用者の利益の保護に資することを目的とする» : Ref «民法».«人» → Bool
  /-- 第二号: 電子決済等代行業者を社員（会員）に含む旨の定款の定めがあるか。 -/
  «電子決済等代行業者を社員に含む旨の定款の定めがある» : Ref «民法».«人» → Bool
  /-- 第三号: 認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めているか（不確定概念）。 -/
  «代行協会の認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めている» : Ref «民法».«人» → Bool
  /-- 第四号: 認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有するか
  （不確定概念）。 -/
  «代行協会の認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有する» : Ref «民法».«人» → Bool
attribute [provision "52_61_19/1", term "その申請" en "the applicant's own application (person who filed it)"] «銀行法».«代行事業者協会の認定の事実».«代行事業者協会の認定の申請をした者»
attribute [provision "52_61_19/1/1", term "電子決済等代行業の業務の適正を確保し、並びにその健全な発展及び利用者の利益の保護に資することを目的とする" en "has as its purpose ensuring the proper conduct of electronic payment intermediary services and contributing to their sound development and the protection of users' interests"] «銀行法».«代行事業者協会の認定の事実».«業務の適正確保並びに健全な発展及び利用者の利益の保護に資することを目的とする»
attribute [provision "52_61_19/1", term "政令で定めるところにより" en "as prescribed by Cabinet Order (whether the application follows it)"] «銀行法».«代行事業者協会の認定の事実».«代行事業者協会の認定の政令で定めるところによる申請である»
attribute [provision "52_61_19/1/3", term "認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めている" en "has established methods of conducting business necessary to perform the certified business properly and reliably"] «銀行法».«代行事業者協会の認定の事実».«代行協会の認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めている»
attribute [provision "52_61_19/1/4", term "認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有する" en "has knowledge, ability and a financial basis sufficient to perform the certified business properly and reliably"] «銀行法».«代行事業者協会の認定の事実».«代行協会の認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有する»
attribute [provision "52_61_19/1/2", term "電子決済等代行業者を社員（以下この節及び第六十三条の三第五号において「会員」という。）に含む旨の定款の定めがある" en "has a provision in its articles including electronic payment intermediary service providers as members"] «銀行法».«代行事業者協会の認定の事実».«電子決済等代行業者を社員に含む旨の定款の定めがある»

/-- 第一項: 電子決済等代行業者が設立した一般社団法人である。設立した者があり、そのいずれも
電子決済等代行業者であることを要する。 -/
@[provision "52_61_19/1", term "電子決済等代行業者が設立した一般社団法人"
    en "general incorporated association established by electronic payment intermediary service providers"]
def «電子決済等代行業者が設立した一般社団法人» (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») : Prop :=
  «一般社団法人» w.«to人及び法人の事実» p ∧ w.«設立した者» p ≠ [] ∧
  ∀ f ∈ w.«設立した者» p, «電子決済等代行業者» w.«to電子決済等代行業の事実» f

instance (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») :
    Decidable («電子決済等代行業者が設立した一般社団法人» w p) := by
  unfold «電子決済等代行業者が設立した一般社団法人»; infer_instance

/-- 第一項: 政令で定めるところによる申請。銀行法施行令第十六条の十への委任であり、同条が
符号化されるまでは入力とする。 -/
@[provision "52_61_19/1", term "政令で定めるところにより"
    en "as prescribed by Cabinet Order" status "delegated"]
def «政令で定めるところによる申請» (w : «代行事業者協会の認定の事実») («申請» : Ref «代行事業者協会の認定の申請») :
    Prop :=
  w.«代行事業者協会の認定の政令で定めるところによる申請である» «申請» = true

instance (w : «代行事業者協会の認定の事実») (a : Ref «代行事業者協会の認定の申請») :
    Decidable («政令で定めるところによる申請» w a) := by
  unfold «政令で定めるところによる申請»; infer_instance

/-- 第一号: 電子決済等代行業の業務の適正を確保し、並びにその健全な発展及び利用者の利益の
保護に資することを目的とすること。 -/
@[provision "52_61_19/1/1", term "電子決済等代行業の業務の適正を確保し、並びにその健全な発展及び利用者の利益の保護に資することを目的とすること"
    en "having as its purpose ensuring the proper conduct of electronic payment intermediary services and contributing to their sound development and the protection of users' interests"]
def «第一号_目的» (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») : Prop :=
  w.«業務の適正確保並びに健全な発展及び利用者の利益の保護に資することを目的とする» p = true

instance (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») : Decidable («第一号_目的» w p) := by
  unfold «第一号_目的»; infer_instance

/-- 第二号: 「会員」とは、その一般社団法人の社員をいう（この節及び第六十三条の三第五号において）。
その者はその一般社団法人（協会）の社員である。 -/
@[provision "52_61_19/1/2", term "社員（以下この節及び第六十三条の三第五号において「会員」という。）"
    en "member (hereinafter in this Section and Article 63-3(v) \"member\")"]
def «代行事業者協会の会員» (w : «代行事業者協会の認定の事実») («協会» «会員» : Ref «民法».«人») : Prop :=
  «会員» ∈ w.«社員» «協会»

instance (w : «代行事業者協会の認定の事実») (a m : Ref «民法».«人») : Decidable («代行事業者協会の会員» w a m) := by
  unfold «代行事業者協会の会員»; infer_instance

/-- 第二号: 電子決済等代行業者を社員（以下この節及び第六十三条の三第五号において「会員」
という。）に含む旨の定款の定めがあること。 -/
@[provision "52_61_19/1/2", term "電子決済等代行業者を社員（以下この節及び第六十三条の三第五号において「会員」という。）に含む旨の定款の定めがあること"
    en "having a provision in its articles of incorporation including electronic payment intermediary service providers as members"]
def «第二号_会員を含む定款の定め» (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») : Prop :=
  w.«電子決済等代行業者を社員に含む旨の定款の定めがある» p = true

instance (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») : Decidable («第二号_会員を含む定款の定め» w p) := by
  unfold «第二号_会員を含む定款の定め»; infer_instance

/-- 第三号: 認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めていること。 -/
@[provision "52_61_19/1/3", term "認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めていること"
    en "having established methods of conducting business necessary to perform the certified business properly and reliably"
    status "open"]
def «第三号_業務の実施の方法» (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») : Prop :=
  w.«代行協会の認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めている» p = true

instance (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») : Decidable («第三号_業務の実施の方法» w p) := by
  unfold «第三号_業務の実施の方法»; infer_instance

/-- 第四号: 認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有すること。 -/
@[provision "52_61_19/1/4", term "認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有すること"
    en "having knowledge, ability and a financial basis sufficient to perform the certified business properly and reliably"
    status "open"]
def «第四号_知識能力及び財産的基礎» (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») : Prop :=
  w.«代行協会の認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有する» p = true

instance (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») :
    Decidable («第四号_知識能力及び財産的基礎» w p) := by
  unfold «第四号_知識能力及び財産的基礎»; infer_instance

/-- 第一項各号: 次に掲げる要件（第一号〜第四号）をすべて備える。 -/
@[provision "52_61_19/1", term "次に掲げる要件を備える" en "meets the following requirements"]
def «認定の要件を備える» (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») : Prop :=
  «第一号_目的» w p ∧ «第二号_会員を含む定款の定め» w p ∧ «第三号_業務の実施の方法» w p ∧
  «第四号_知識能力及び財産的基礎» w p

instance (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») : Decidable («認定の要件を備える» w p) := by
  unfold «認定の要件を備える»; infer_instance

/-- 第一項: 認定業務を行う者として認定する権限（第五十九条により、権限を行う行政機関が行う。）。 -/
@[provision "52_61_19/1", term "を行う者として認定することができる" actor "内閣総理大臣"
    en "may certify as a person conducting (the certified business)"]
def «第五十二条の六十一の十九第一項の認定の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十一の十九第一項の認定"

/-- 第一項: 内閣総理大臣は、政令で定めるところにより、電子決済等代行業者が設立した一般社団法人
であつて、各号の要件を備える者を、その申請により、認定業務を行う者として認定することが
できる（認定電子決済等代行事業者協会の認定）。 -/
@[provision "52_61_19/1", term "内閣総理大臣は、政令で定めるところにより、電子決済等代行業者が設立した一般社団法人であつて、次に掲げる要件を備える者を、その申請により、次条に規定する業務（以下この節において「認定業務」という。）を行う者として認定することができる"
    en "The Prime Minister may, as prescribed by Cabinet Order and upon application, certify a general incorporated association established by electronic payment intermediary service providers that meets the following requirements as a person conducting the business prescribed in the following Article (certified business)"]
def «認定電子決済等代行事業者協会として認定することができる» (w : «代行事業者協会の認定の事実»)
    («申請者» : Ref «民法».«人») («申請» : Ref «代行事業者協会の認定の申請») : Prop :=
  w.«代行事業者協会の認定の申請をした者» «申請» = «申請者» ∧ «政令で定めるところによる申請» w «申請» ∧
  «電子決済等代行業者が設立した一般社団法人» w «申請者» ∧ «認定の要件を備える» w «申請者»

instance (w : «代行事業者協会の認定の事実») (p : Ref «民法».«人») (a : Ref «代行事業者協会の認定の申請») :
    Decidable («認定電子決済等代行事業者協会として認定することができる» w p a) := by
  unfold «認定電子決済等代行事業者協会として認定することができる»; infer_instance

end «銀行法»
