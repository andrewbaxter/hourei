import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の六十の二十五（認定電子決済等取扱事業者協会の認定）

内閣総理大臣が、電子決済等取扱業者が設立した一般社団法人であつて第一号から第四号までの
要件を備えるものを、その申請により、認定業務を行う者として認定することができる要件を
符号化する。用語「認定業務」「会員」もここで定める。

読み方（関係による符号化。`Horei.Relation`）:

* 申請者（一般社団法人）、設立した者、社員は人（`Ref «民法».«人»`）である。一般社団法人であるかは第二条の
  `«一般社団法人»`、電子決済等取扱業者であるかは同条第十八項の `«電子決済等取扱業者»` で、その人について
  判断する（旧符号化の関係者の番号の一覧と、番号から主体を探す補助定義
  `«番号の者が電子決済等取扱業者である»` は不要になつたので置かない。）。
* 認定の申請は実体（`«取扱事業者協会の認定の申請»`）であり、申請をした者と、政令で定めるところによる
  申請であるかはその申請の事実とする。旧符号化の「申請をした」は、規定が受け取る申請者がその申請をした者で
  あることに代わる。
* 第一号から第四号までの要件は、申請者（一般社団法人）についての事実とする。
* 申請の手続（「政令で定めるところにより」）は銀行法施行令に委任されており、まだ
  符号化されていないので `status "delegated"` の入力とする。
* 「次条に規定する業務」（第五十二条の六十の二十六）は同条第一項各号の業務の別として
  列挙し、「認定業務」はそのいずれかである業務とする。同条の符号化は協会の義務として
  書かれており、業務の分類を定める定義を持たないので、直接には呼ばない。
* 第三号の「適正かつ確実に行うに必要な」、第四号の「足りる」は不確定概念であり、
  `status "open"` の入力とする。
* 「認定することができる」は権限であり、権限は定数（`«第五十二条の六十の二十五第一項の認定の権限»`）として
  名指す。認定を受けた一般社団法人が「認定電子決済等取扱事業者協会」であること自体は第二条第二十項
  （`«認定電子決済等取扱事業者協会»`）が定める。
-/



open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十二条の六十の二十五 -/

/-- 第一項: 一般社団法人が行う業務の別。「次条に規定する業務」は第五十二条の六十の二十六
第一項各号の業務である。 -/
@[provision "52_60_25/1", term "次条に規定する業務" en "business prescribed in the following Article (kind of business of the association)"]
inductive «取扱事業者協会の業務» where
  /-- 次条第一号: 会員に法令及び規則を遵守させるための指導、勧告その他の業務。 -/
  | «次条第一号の業務»
  /-- 次条第二号: 契約の内容の適正化その他顧客の利益の保護を図るために必要な指導、勧告
  その他の業務。 -/
  | «次条第二号の業務»
  /-- 次条第三号: 電子決済等取扱業の適正化並びに情報の適正な取扱い及び安全管理のために
  必要な規則の制定。 -/
  | «次条第三号の業務»
  /-- 次条第四号: 会員の法令、処分又は規則の遵守の状況の調査。 -/
  | «次条第四号の業務»
  /-- 次条第五号: 顧客の利益を保護するために必要な情報の収集、整理及び提供。 -/
  | «次条第五号の業務»
  /-- 次条第六号: 会員の営む電子決済等取扱業に関する顧客からの苦情の処理。 -/
  | «次条第六号の業務»
  /-- 次条第七号: 電子決済等取扱業の顧客に対する広報。 -/
  | «次条第七号の業務»
  /-- 次条第八号: 前各号のほか、電子決済等取扱業の健全な発展及び顧客の保護に資する業務。 -/
  | «次条第八号の業務»
  deriving Repr, DecidableEq
attribute [provision "52_60_26/1/1", term "会員が電子決済等取扱業を営むに当たり、この法律その他の法令の規定及び第三号の規則を遵守させるための会員に対する指導、勧告その他の業務" en "guidance, recommendations and other business directed at members to have them comply with this Act, other laws and regulations and the rules under item 3 in conducting electronic payment handling services"] «銀行法».«取扱事業者協会の業務».«次条第一号の業務»
attribute [provision "52_60_26/1/2", term "会員の営む電子決済等取扱業に関し、契約の内容の適正化その他電子決済等取扱業の顧客の利益の保護を図るために必要な指導、勧告その他の業務" en "guidance, recommendations and other business necessary to make contract terms appropriate and otherwise protect the interests of customers of the electronic payment handling services conducted by members"] «銀行法».«取扱事業者協会の業務».«次条第二号の業務»
attribute [provision "52_60_26/1/3", term "会員の営む電子決済等取扱業の適正化並びにその取り扱う情報の適正な取扱い及び安全管理のために必要な規則の制定" en "establishment of rules necessary for the proper conduct of members' electronic payment handling services and the proper handling and security management of the information they handle"] «銀行法».«取扱事業者協会の業務».«次条第三号の業務»
attribute [provision "52_60_26/1/4", term "会員のこの法律若しくはこの法律に基づく命令若しくはこれらに基づく処分又は前号の規則の遵守の状況の調査" en "investigation of members' compliance with this Act, orders under this Act, dispositions under them or the rules under the preceding item"] «銀行法».«取扱事業者協会の業務».«次条第四号の業務»
attribute [provision "52_60_26/1/5", term "電子決済等取扱業の顧客の利益を保護するために必要な情報の収集、整理及び提供" en "collection, organization and provision of information necessary to protect the interests of customers of electronic payment handling services"] «銀行法».«取扱事業者協会の業務».«次条第五号の業務»
attribute [provision "52_60_26/1/6", term "会員の営む電子決済等取扱業に関する顧客からの苦情の処理" en "handling of complaints from customers concerning the electronic payment handling services conducted by members"] «銀行法».«取扱事業者協会の業務».«次条第六号の業務»
attribute [provision "52_60_26/1/7", term "電子決済等取扱業の顧客に対する広報" en "public relations for customers of electronic payment handling services"] «銀行法».«取扱事業者協会の業務».«次条第七号の業務»
attribute [provision "52_60_26/1/8", term "前各号に掲げるもののほか、電子決済等取扱業の健全な発展及び電子決済等取扱業の顧客の保護に資する業務" en "beyond what is listed in the preceding items, business contributing to the sound development of electronic payment handling services and the protection of their customers"] «銀行法».«取扱事業者協会の業務».«次条第八号の業務»

/-- 第一項: 「認定業務」とは、次条（第五十二条の六十の二十六）に規定する業務をいう
（この節において）。「次条に規定する業務」はすべて `«取扱事業者協会の業務»` に列挙されているので、そのいずれも
認定業務である（ある業務が認定業務であるかは、それを問う規定がその業務について Bool の事実として問う。）。 -/
-- lint: allow constant 52_60_25/1 「認定業務」は次条に規定する業務の総称であり、`«取扱事業者協会の業務»` の構成子は次条の各号の業務そのものであるから、その値はすべて認定業務である（本文がそう定義する定数）。
@[provision "52_60_25/1", term "次条に規定する業務（以下この節において「認定業務」という。）" en "the business prescribed in the following Article (hereinafter in this Section \"certified business\")"]
def «取扱事業者協会の認定業務» (_u : «取扱事業者協会の業務») : Prop := True

instance (u : «取扱事業者協会の業務») : Decidable («取扱事業者協会の認定業務» u) := by
  unfold «取扱事業者協会の認定業務»; infer_instance

/-- 第一項: 内閣総理大臣に対する一の認定の申請。 -/
@[provision "52_60_25/1", term "申請" en "application (for certification)", entity]
structure «取扱事業者協会の認定の申請» where
  deriving Repr, DecidableEq

/-- 第一項の認定の判断に必要な、申請と、申請をした一般社団法人に関する事実。 -/
@[provision "52_60_25/1", situation]
structure «取扱事業者協会の認定の事実» extends «電子決済等取扱業の事実» where
  /-- その申請をした者。 -/
  «認定の申請をした者» : Ref «取扱事業者協会の認定の申請» → Ref «民法».«人»
  /-- その申請が政令（銀行法施行令）で定めるところによるものであるか。 -/
  «政令で定めるところによる申請である» : Ref «取扱事業者協会の認定の申請» → Bool
  /-- その一般社団法人を設立した者（すべてを挙げる。）。 -/
  «設立した者» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- その一般社団法人の社員（すべてを挙げる。）。 -/
  «社員» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- 第一号: 電子決済等取扱業の業務の適正を確保し、並びにその健全な発展及び顧客の利益の
  保護に資することを目的とするか。 -/
  «業務の適正確保健全な発展及び顧客の利益の保護に資することを目的とする» : Ref «民法».«人» → Bool
  /-- 第二号: 電子決済等取扱業者を社員に含む旨の定款の定めがあるか。 -/
  «電子決済等取扱業者を社員に含む旨の定款の定めがある» : Ref «民法».«人» → Bool
  /-- 第三号: 認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めているか
  （不確定概念）。 -/
  «取扱事業者協会の認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めている» : Ref «民法».«人» → Bool
  /-- 第四号: 認定業務を適正かつ確実に行うに足りる知識及び能力を有するか（不確定概念）。 -/
  «認定業務を適正かつ確実に行うに足りる知識及び能力を有する» : Ref «民法».«人» → Bool
  /-- 第四号: 認定業務を適正かつ確実に行うに足りる財産的基礎を有するか（不確定概念）。 -/
  «認定業務を適正かつ確実に行うに足りる財産的基礎を有する» : Ref «民法».«人» → Bool
attribute [provision "52_60_25/1", term "設立した" en "founder (who established it)"] «銀行法».«取扱事業者協会の認定の事実».«設立した者»
attribute [provision "52_60_25/1", term "政令で定めるところにより" en "as prescribed by Cabinet Order (whether the application follows it)"] «銀行法».«取扱事業者協会の認定の事実».«政令で定めるところによる申請である»
attribute [provision "52_60_25/1/2", term "社員" en "member"] «銀行法».«取扱事業者協会の認定の事実».«社員»
attribute [provision "52_60_25/1", term "その申請" en "the applicant's own application (person who filed it)"] «銀行法».«取扱事業者協会の認定の事実».«認定の申請をした者»
attribute [provision "52_60_25/1/1", term "電子決済等取扱業の業務の適正を確保し、並びにその健全な発展及び顧客の利益の保護に資することを目的とする" en "has the purpose of ensuring the proper conduct of electronic payment handling services and contributing to their sound development and the protection of customers' interests"] «銀行法».«取扱事業者協会の認定の事実».«業務の適正確保健全な発展及び顧客の利益の保護に資することを目的とする»
attribute [provision "52_60_25/1/3", term "認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めている" en "has established methods of conducting business necessary to perform the certified business properly and reliably"] «銀行法».«取扱事業者協会の認定の事実».«取扱事業者協会の認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めている»
attribute [provision "52_60_25/1/4", term "知識及び能力" en "knowledge and ability (whether sufficient for the certified business)"] «銀行法».«取扱事業者協会の認定の事実».«認定業務を適正かつ確実に行うに足りる知識及び能力を有する»
attribute [provision "52_60_25/1/4", term "財産的基礎" en "financial basis (whether sufficient for the certified business)"] «銀行法».«取扱事業者協会の認定の事実».«認定業務を適正かつ確実に行うに足りる財産的基礎を有する»
attribute [provision "52_60_25/1/2", term "電子決済等取扱業者を社員（以下この節及び第六十三条の三第五号において「会員」という。）に含む旨の定款の定めがある" en "has a provision in its articles of incorporation including electronic payment handling service providers as members"] «銀行法».«取扱事業者協会の認定の事実».«電子決済等取扱業者を社員に含む旨の定款の定めがある»

/-- 第一項: 政令で定めるところによる申請である（銀行法施行令が定める。）。 -/
@[provision "52_60_25/1", term "政令で定めるところにより" en "as prescribed by Cabinet Order"
    status "delegated"]
def «取扱事業者協会の認定の政令で定める申請» (w : «取扱事業者協会の認定の事実»)
    («申請» : Ref «取扱事業者協会の認定の申請») : Prop :=
  w.«政令で定めるところによる申請である» «申請» = true

instance (w : «取扱事業者協会の認定の事実») (a : Ref «取扱事業者協会の認定の申請») :
    Decidable («取扱事業者協会の認定の政令で定める申請» w a) := by
  unfold «取扱事業者協会の認定の政令で定める申請»; infer_instance

/-- 第一項: 電子決済等取扱業者が設立した一般社団法人である（設立した者があり、そのいずれも
電子決済等取扱業者である。）。 -/
@[provision "52_60_25/1", term "電子決済等取扱業者が設立した一般社団法人"
    en "general incorporated association established by electronic payment handling service providers"]
def «電子決済等取扱業者が設立した一般社団法人» (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») : Prop :=
  «一般社団法人» w.«to人及び法人の事実» p ∧ w.«設立した者» p ≠ [] ∧
  ∀ f ∈ w.«設立した者» p, «電子決済等取扱業者» w.«to電子決済等取扱業の事実» f

instance (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») :
    Decidable («電子決済等取扱業者が設立した一般社団法人» w p) := by
  unfold «電子決済等取扱業者が設立した一般社団法人»; infer_instance

/-- 第二号: 「会員」とは、認定電子決済等取扱事業者協会の社員をいう（この節及び第六十三条の三
第五号において）。その者は協会の会員である。 -/
@[provision "52_60_25/1/2", term "社員（以下この節及び第六十三条の三第五号において「会員」という。）" en "member (hereinafter in this Section and Article 63-3(v) \"member\")"]
def «取扱事業者協会の会員» (w : «取扱事業者協会の認定の事実») («協会» «会員» : Ref «民法».«人») : Prop :=
  «会員» ∈ w.«社員» «協会»

instance (w : «取扱事業者協会の認定の事実») (a m : Ref «民法».«人») : Decidable («取扱事業者協会の会員» w a m) := by
  unfold «取扱事業者協会の会員»; infer_instance

/-- 第一号: 電子決済等取扱業の業務の適正を確保し、並びにその健全な発展及び顧客の利益の保護に
資することを目的とすること。 -/
@[provision "52_60_25/1/1", term "電子決済等取扱業の業務の適正を確保し、並びにその健全な発展及び顧客の利益の保護に資することを目的とすること"
    en "having as its purpose ensuring the proper conduct of electronic payment handling services and contributing to their sound development and the protection of customers' interests"]
def «取扱事業者協会_第一号_目的» (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») : Prop :=
  w.«業務の適正確保健全な発展及び顧客の利益の保護に資することを目的とする» p = true

instance (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») : Decidable («取扱事業者協会_第一号_目的» w p) := by
  unfold «取扱事業者協会_第一号_目的»; infer_instance

/-- 第二号: 電子決済等取扱業者を社員（会員）に含む旨の定款の定めがあること。 -/
@[provision "52_60_25/1/2", term "電子決済等取扱業者を社員（以下この節及び第六十三条の三第五号において「会員」という。）に含む旨の定款の定めがあること"
    en "having a provision in its articles of incorporation including electronic payment handling service providers as members"]
def «取扱事業者協会_第二号_定款の定め» (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») : Prop :=
  w.«電子決済等取扱業者を社員に含む旨の定款の定めがある» p = true

instance (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») : Decidable («取扱事業者協会_第二号_定款の定め» w p) := by
  unfold «取扱事業者協会_第二号_定款の定め»; infer_instance

/-- 第三号: 認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めていること（不確定概念）。 -/
@[provision "52_60_25/1/3", term "認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めていること"
    en "having established methods of conducting business necessary to perform the certified business properly and reliably"
    status "open"]
def «取扱事業者協会_第三号_業務の実施の方法» (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») : Prop :=
  w.«取扱事業者協会の認定業務を適正かつ確実に行うに必要な業務の実施の方法を定めている» p = true

instance (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») :
    Decidable («取扱事業者協会_第三号_業務の実施の方法» w p) := by
  unfold «取扱事業者協会_第三号_業務の実施の方法»; infer_instance

/-- 第四号: 認定業務を適正かつ確実に行うに足りる知識及び能力（不確定概念）。 -/
@[provision "52_60_25/1/4", term "知識及び能力"
    en "knowledge and ability (sufficient for the certified business)"
    status "open"]
def «取扱事業者協会_認定業務を行うに足りる知識及び能力» (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») :
    Prop :=
  w.«認定業務を適正かつ確実に行うに足りる知識及び能力を有する» p = true

instance (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») :
    Decidable («取扱事業者協会_認定業務を行うに足りる知識及び能力» w p) := by
  unfold «取扱事業者協会_認定業務を行うに足りる知識及び能力»; infer_instance

/-- 第四号: 認定業務を適正かつ確実に行うに足りる財産的基礎（不確定概念）。 -/
@[provision "52_60_25/1/4", term "財産的基礎" en "financial basis (sufficient for the certified business)" status "open"]
def «取扱事業者協会_認定業務を行うに足りる財産的基礎» (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») :
    Prop :=
  w.«認定業務を適正かつ確実に行うに足りる財産的基礎を有する» p = true

instance (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») :
    Decidable («取扱事業者協会_認定業務を行うに足りる財産的基礎» w p) := by
  unfold «取扱事業者協会_認定業務を行うに足りる財産的基礎»; infer_instance

/-- 第四号: 認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有すること。 -/
@[provision "52_60_25/1/4", term "認定業務を適正かつ確実に行うに足りる知識及び能力並びに財産的基礎を有すること"
    en "having knowledge, ability and a financial basis sufficient to perform the certified business properly and reliably"]
def «取扱事業者協会_第四号_知識能力及び財産的基礎» (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») :
    Prop :=
  «取扱事業者協会_認定業務を行うに足りる知識及び能力» w p ∧ «取扱事業者協会_認定業務を行うに足りる財産的基礎» w p

instance (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») :
    Decidable («取扱事業者協会_第四号_知識能力及び財産的基礎» w p) := by
  unfold «取扱事業者協会_第四号_知識能力及び財産的基礎»; infer_instance

/-- 第一項各号: 次に掲げる要件（第一号から第四号まで）を備える。 -/
@[provision "52_60_25/1", term "次に掲げる要件を備える" en "meets the following requirements"]
def «取扱事業者協会の認定の要件を備える» (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») : Prop :=
  «取扱事業者協会_第一号_目的» w p ∧ «取扱事業者協会_第二号_定款の定め» w p ∧
    «取扱事業者協会_第三号_業務の実施の方法» w p ∧ «取扱事業者協会_第四号_知識能力及び財産的基礎» w p

instance (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») :
    Decidable («取扱事業者協会の認定の要件を備える» w p) := by
  unfold «取扱事業者協会の認定の要件を備える»; infer_instance

/-- 第一項: 認定業務を行う者として認定する権限。 -/
@[provision "52_60_25/1", term "を行う者として認定することができる" actor "内閣総理大臣"
    en "may certify as a person conducting (the certified business)"]
def «第五十二条の六十の二十五第一項の認定の権限» : Ref «権限» :=
  named% "銀行法第五十二条の六十の二十五第一項の認定"

/-- 第一項: 内閣総理大臣は、政令で定めるところにより、電子決済等取扱業者が設立した一般社団法人
であつて、次に掲げる要件を備える者を、その申請により、認定業務を行う者として認定することが
できる。 -/
@[provision "52_60_25/1", term "内閣総理大臣は、政令で定めるところにより、電子決済等取扱業者が設立した一般社団法人であつて、次に掲げる要件を備える者を、その申請により、次条に規定する業務（以下この節において「認定業務」という。）を行う者として認定することができる"
    en "The Prime Minister may, as prescribed by Cabinet Order and upon application, certify a general incorporated association established by electronic payment handling service providers that meets the following requirements as a person conducting the business prescribed in the following Article (certified business)"]
def «認定電子決済等取扱事業者協会として認定することができる» (w : «取扱事業者協会の認定の事実»)
    («申請者» : Ref «民法».«人») («申請» : Ref «取扱事業者協会の認定の申請») : Prop :=
  w.«認定の申請をした者» «申請» = «申請者» ∧ «取扱事業者協会の認定の政令で定める申請» w «申請» ∧
  «電子決済等取扱業者が設立した一般社団法人» w «申請者» ∧ «取扱事業者協会の認定の要件を備える» w «申請者»

instance (w : «取扱事業者協会の認定の事実») (p : Ref «民法».«人») (a : Ref «取扱事業者協会の認定の申請») :
    Decidable («認定電子決済等取扱事業者協会として認定することができる» w p a) := by
  unfold «認定電子決済等取扱事業者協会として認定することができる»; infer_instance

end «銀行法»
