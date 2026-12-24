import Horei
import Law.L323AC0000000120.Organs
import Law.L410AC1000000130.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_21_2

/-! # 銀行法施行規則 第三十四条の十四の五（グループに属する会社に共通する業務を行うことについての認可の申請等）

銀行持株会社が法第五十二条の二十一の二第二項の認可を受けようとするときの添付書面（第一項）と
金融庁長官の審査基準（第二項）を符号化する。

読み方（関係による符号化。`Horei.Relation`）:

* 申請をする銀行持株会社は人（`Ref «民法».«人»`、規定の引数 `«銀行持株会社»`）、認可の申請は実体
  （`«第三十四条の十四の五の認可の申請»`）である。状況 `«第三十四条の十四の五の事実»` は法第五十二条の二十一の二の
  `«第五十二条の二十一の二の事実»` を拡張する。その者がその申請により認可を受けようとすることはその者と申請の間の
  事実、申請に係る業務（法第五十二条の二十一の二の代わつて行う共通業務。第二条第二十五項の実体 `«業務»`）、申請書の
  提出、添付した書面、審査をしたこと、第二項各号の見込み・能力は申請の事実とする（旧符号化は申請者の記録と
  法第五十二条の二十一の二の共通業務の代行の記録を一の申請の記録に持たせていた。）。
* 申請者が銀行持株会社であるかは法第二条第十三項の `«銀行持株会社»` で判断する。
* 申請が法第五十二条の二十一の二第二項の認可に係るものかは、申請に係る業務について同項の認可を受ける義務
  （`«第五十二条の二十一の二第二項_認可を受ける義務»`）がその銀行持株会社に生ずるかで判断する。
* 「子会社等」（法第五十二条の二十五）、「銀行持株会社グループ」は書面の記載の範囲又は審査基準の
  判断の対象を示すだけで、この条の結論を左右しないので定義しない。
* 審査基準（第二項各号）は「見込まれる」「的確かつ公正に」など判断に委ねられる語から成るので、
  各号を `status "open"` の入力とする。
* 本条は提出先と審査をする者を金融庁長官と名指すので、提出義務は銀行持株会社が金融庁長官
  （`«金融庁設置法».«金融庁長官»`）に対して負い、審査義務は金融庁長官が申請をした銀行持株会社に対して負う。
* 添付書面の提出及び審査には期限の定めがないので、`Deadline.continuing` とする。
* 旧符号化の `lint: allow duplicate-field`（第三十四条の十九の二の同名の項目は別の認可の申請についての事実で
  あり、同じ答えを再利用できない。）は、同条が未移行のため報告されないので外した。
-/


open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第三十四条の十四の五 -/

/-- 第一項各号: 共通業務の認可の認可申請書に添付する書面。 -/
@[provision "34_14_5/1", term "次に掲げる書面" en "the following documents"]
inductive «共通業務の認可の添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号: 銀行持株会社及びその子会社等につき連結して記載した最終の貸借対照表、損益計算書及び
  株主資本等変動計算書（これらに類する書面を含む。）その他最近における業務、財産及び損益の状況を
  知ることができる書面。 -/
  | «連結した最終の貸借対照表等»
  /-- 第三号: 認可後における認可に係る業務の収支の見込みを記載した書面。 -/
  | «認可に係る業務の収支の見込み»
  /-- 第四号: 認可後における銀行持株会社及びその子会社等の収支の見込みを記載した書面。 -/
  | «銀行持株会社及び子会社等の収支の見込み»
  /-- 第五号: 認可に係る業務の内容及び当該業務を遂行する体制について記載した書面。 -/
  | «業務の内容及び遂行体制»
  /-- 第六号: 認可に係る業務に関する知識及び経験を有する従業員の確保の状況を記載した書面。 -/
  | «従業員の確保の状況»
  /-- 第七号: その他審査をするため参考となるべき事項を記載した書面。 -/
  | «審査の参考となるべき事項»
  deriving Repr, DecidableEq
attribute [provision "34_14_5/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«共通業務の認可の添付書面».«理由書»
attribute [provision "34_14_5/1/2", term "当該銀行持株会社及びその子会社等（法第五十二条の二十五に規定する子会社等をいう。第四号において同じ。）につき連結して記載した最終の貸借対照表、損益計算書及び株主資本等変動計算書（これらに類する書面を含む。）その他これらの会社の最近における業務、財産及び損益の状況を知ることができる書面" en "the latest consolidated balance sheet, profit and loss statement and statement of changes in shareholders' equity (including documents similar to these) of the bank holding company and its subsidiaries, etc. (subsidiaries, etc. as prescribed in Article 52-25 of the Act; the same applies in item 4), and other documents showing the recent state of business, assets and profit and loss of these companies"] «銀行法施行規則».«共通業務の認可の添付書面».«連結した最終の貸借対照表等»
attribute [provision "34_14_5/1/3", term "当該認可後における当該認可に係る業務の収支の見込みを記載した書面" en "a document stating the projected income and expenditure of the business pertaining to the authorization after the authorization"] «銀行法施行規則».«共通業務の認可の添付書面».«認可に係る業務の収支の見込み»
attribute [provision "34_14_5/1/4", term "当該認可後における当該銀行持株会社及びその子会社等の収支の見込みを記載した書面" en "a document stating the projected income and expenditure of the bank holding company and its subsidiaries, etc. after the authorization"] «銀行法施行規則».«共通業務の認可の添付書面».«銀行持株会社及び子会社等の収支の見込み»
attribute [provision "34_14_5/1/5", term "当該認可に係る業務の内容及び当該業務を遂行する体制について記載した書面" en "a document describing the content of the business pertaining to the authorization and the system for conducting it"] «銀行法施行規則».«共通業務の認可の添付書面».«業務の内容及び遂行体制»
attribute [provision "34_14_5/1/6", term "当該認可に係る業務に関する知識及び経験を有する従業員の確保の状況を記載した書面" en "a document stating the status of securing employees with knowledge and experience of the business pertaining to the authorization"] «銀行法施行規則».«共通業務の認可の添付書面».«従業員の確保の状況»
attribute [provision "34_14_5/1/7", term "その他審査をするため参考となるべき事項を記載した書面" en "a document stating other matters that serve as reference for the examination"] «銀行法施行規則».«共通業務の認可の添付書面».«審査の参考となるべき事項»

/-- 第一項・第二項: 銀行持株会社がする、法第五十二条の二十一の二第二項の認可（グループに属する会社に共通する
業務を行うことについての認可）についての一の申請。 -/
@[provision "34_14_5/2", term "認可の申請" en "application for authorization", entity]
structure «第三十四条の十四の五の認可の申請» where
  deriving Repr, DecidableEq

/-- 第一項・第二項: 共通業務の認可の申請と審査に関する事実。銀行持株会社と共通業務の事実は法第五十二条の
二十一の二の `«第五十二条の二十一の二の事実»` による。 -/
@[provision "34_14_5", situation]
structure «第三十四条の十四の五の事実» extends «第五十二条の二十一の二の事実» where
  /-- 第一項: その者がその申請により法第五十二条の二十一の二第二項の認可を受けようとするか。 -/
  «第三十四条の十四の五_認可を受けようとする» :
    («銀行持株会社» : Ref «民法».«人») → («申請» : Ref «第三十四条の十四の五の認可の申請») → Bool
  /-- 第一項: その申請に係る業務（認可を受けようとする、代わつて行う共通業務。法第五十二条の二十一の二第二項の
  認可を要するかの判断に用いる。）。 -/
  «第三十四条の十四の五_認可に係る業務» : Ref «第三十四条の十四の五の認可の申請» → Ref «業務»
  /-- 第一項: その申請について、認可申請書を金融庁長官に提出したか。 -/
  «第三十四条の十四の五_認可申請書を提出した» : Ref «第三十四条の十四の五の認可の申請» → Bool
  /-- 第一項: その申請の認可申請書に添付した書面。 -/
  «第三十四条の十四の五_添付した書面» : Ref «第三十四条の十四の五の認可の申請» → List «共通業務の認可の添付書面»
  /-- 第二項: その申請について、金融庁長官が各号の基準に適合するかどうかを審査したか。 -/
  «第三十四条の十四の五_基準に適合するかどうかを審査した» : Ref «第三十四条の十四の五の認可の申請» → Bool
  /-- 第二項第一号: その申請に係る業務を行うことにより、銀行持株会社グループの業務の一体的かつ効率的な運営が
  促進されると見込まれるか（不確定概念）。 -/
  «一体的かつ効率的な運営が促進されると見込まれる» : Ref «第三十四条の十四の五の認可の申請» → Bool
  /-- 第二項第二号: 子会社の経営管理に係る体制等に照らし、その申請に係る業務を開始した後も、銀行持株会社
  グループの経営管理を的確かつ公正に遂行することができるか（不確定概念）。 -/
  «グループの経営管理を的確かつ公正に遂行することができる» : Ref «第三十四条の十四の五の認可の申請» → Bool
  /-- 第二項第三号: その人的構成に照らし、その申請に係る業務を的確かつ公正に遂行することができるか
  （不確定概念）。 -/
  «人的構成に照らし業務を的確かつ公正に遂行することができる» : Ref «第三十四条の十四の五の認可の申請» → Bool
attribute [provision "34_14_5/1", term "法第五十二条の二十一の二第二項の認可を受けようとする" en "seeks the authorization under Article 52-21-2(2) of the Act"] «銀行法施行規則».«第三十四条の十四の五の事実».«第三十四条の十四の五_認可を受けようとする»
attribute [provision "34_14_5/1/3", term "当該認可に係る業務" en "the business to which the authorization pertains"] «銀行法施行規則».«第三十四条の十四の五の事実».«第三十四条の十四の五_認可に係る業務»
attribute [provision "34_14_5/1", term "金融庁長官に提出" en "submits to the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第三十四条の十四の五の事実».«第三十四条の十四の五_認可申請書を提出した»
attribute [provision "34_14_5/1", term "認可申請書に次に掲げる書面を添付" en "attaches the following documents to the application"] «銀行法施行規則».«第三十四条の十四の五の事実».«第三十四条の十四の五_添付した書面»
attribute [provision "34_14_5/2", term "次に掲げる基準に適合するかどうかを審査する" actor "金融庁長官" en "examines whether the following standards are met"] «銀行法施行規則».«第三十四条の十四の五の事実».«第三十四条の十四の五_基準に適合するかどうかを審査した»
attribute [provision "34_14_5/2/1", term "当該銀行持株会社グループの業務の一体的かつ効率的な運営が促進されると見込まれる" en "is expected to promote the integrated and efficient operation of the business of the bank holding company group"] «銀行法施行規則».«第三十四条の十四の五の事実».«一体的かつ効率的な運営が促進されると見込まれる»
attribute [provision "34_14_5/2/2", term "当該銀行持株会社の属する銀行持株会社グループの経営管理を的確かつ公正に遂行することができる" en "can manage the bank holding company group properly and fairly after starting the business"] «銀行法施行規則».«第三十四条の十四の五の事実».«グループの経営管理を的確かつ公正に遂行することができる»
attribute [provision "34_14_5/2/3", term "その人的構成に照らし、当該認可に係る業務を的確かつ公正に遂行することができる" en "can conduct the authorized business properly and fairly in light of its personnel composition"] «銀行法施行規則».«第三十四条の十四の五の事実».«人的構成に照らし業務を的確かつ公正に遂行することができる»

/-! ## 第一項 -/

/-- 法第五十二条の二十一の二第二項の認可（グループに属する会社に共通する業務を行うことについての認可）を
要する共通業務についての申請である（その銀行持株会社に、申請に係る業務について同項の認可を受ける義務が
生ずる。）。 -/
@[provision "34_14_5/1", term "法第五十二条の二十一の二第二項の認可" en "the authorization under Article 52-21-2(2) of the Act"]
def «法第五十二条の二十一の二第二項の認可» (w : «第三十四条の十四の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十四の五の認可の申請») : Prop :=
  («第五十二条の二十一の二第二項_認可を受ける義務» w.«to第五十二条の二十一の二の事実» «銀行持株会社»
    (w.«第三十四条の十四の五_認可に係る業務» «申請»)).isSome

instance (w : «第三十四条の十四の五の事実») (h : Ref «民法».«人») (a : Ref «第三十四条の十四の五の認可の申請») :
    Decidable («法第五十二条の二十一の二第二項の認可» w h a) := by
  unfold «法第五十二条の二十一の二第二項の認可»; infer_instance

/-- 第一項: 銀行持株会社が、その申請により法第五十二条の二十一の二第二項の認可を受けようとするとき。 -/
@[provision "34_14_5/1", term "銀行持株会社は、法第五十二条の二十一の二第二項の認可を受けようとするとき" en "a bank holding company seeks the authorization under Article 52-21-2(2) of the Act"]
def «共通業務の認可を受けようとする» (w : «第三十四条の十四の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十四の五の認可の申請») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  w.«第三十四条の十四の五_認可を受けようとする» «銀行持株会社» «申請» = true ∧
  «法第五十二条の二十一の二第二項の認可» w «銀行持株会社» «申請»

instance (w : «第三十四条の十四の五の事実») (h : Ref «民法».«人») (a : Ref «第三十四条の十四の五の認可の申請») :
    Decidable («共通業務の認可を受けようとする» w h a) := by
  unfold «共通業務の認可を受けようとする»; infer_instance

/-- 第一項: 銀行持株会社は、法第五十二条の二十一の二第二項の認可を受けようとするときは、認可申請書
に第一号から第七号までの書面を添付して金融庁長官に提出しなければならない。期限の定めはない。
銀行持株会社が、本条が提出先と定める金融庁長官に対して負う。 -/
@[provision "34_14_5/1", term "銀行持株会社は、法第五十二条の二十一の二第二項の認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官に提出しなければならない" en "a bank holding company seeking the authorization under Article 52-21-2(2) of the Act must submit an application for authorization with the following documents attached to the Commissioner of the Financial Services Agency"]
def «共通業務の認可申請書の提出義務» (w : «第三十四条の十四の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十四の五の認可の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «共通業務の認可を受けようとする» w «銀行持株会社» «申請» then
    some { obligor := .person «銀行持株会社»
           owedTo := .organ «金融庁設置法».«金融庁長官»
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 認可申請書を提出し、各号の書面をすべて添付した（義務が生じない場合を含む。）。 -/
@[provision "34_14_5/1"]
def «共通業務の認可申請書の提出義務を満たす» (w : «第三十四条の十四の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十四の五の認可の申請») : Prop :=
  ∀ _d ∈ («共通業務の認可申請書の提出義務» w «銀行持株会社» «申請»).toList,
    w.«第三十四条の十四の五_認可申請書を提出した» «申請» = true ∧
    ∀ s ∈ [«共通業務の認可の添付書面».«理由書», .«連結した最終の貸借対照表等», .«認可に係る業務の収支の見込み»,
        .«銀行持株会社及び子会社等の収支の見込み», .«業務の内容及び遂行体制», .«従業員の確保の状況»,
        .«審査の参考となるべき事項»], s ∈ w.«第三十四条の十四の五_添付した書面» «申請»

instance (w : «第三十四条の十四の五の事実») (h : Ref «民法».«人») (a : Ref «第三十四条の十四の五の認可の申請») :
    Decidable («共通業務の認可申請書の提出義務を満たす» w h a) := by
  unfold «共通業務の認可申請書の提出義務を満たす»; infer_instance

/-! ## 第二項 -/

/-- 第二項第一号: 申請をした銀行持株会社が認可に係る業務を行うことにより、当該銀行持株会社グループの
業務の一体的かつ効率的な運営が促進されると見込まれること。 -/
@[provision "34_14_5/2/1", term "申請をした銀行持株会社が当該認可に係る業務を行うことにより、当該銀行持株会社グループの業務の一体的かつ効率的な運営が促進されると見込まれること"
    en "the applicant bank holding company's conducting the business pertaining to the authorization is expected to promote the integrated and efficient operation of the business of the bank holding company group" status "open"]
def «共通業務_第二項第一号の基準» (w : «第三十四条の十四の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十四の五の認可の申請») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  w.«一体的かつ効率的な運営が促進されると見込まれる» «申請» = true

instance (w : «第三十四条の十四の五の事実») (h : Ref «民法».«人») (a : Ref «第三十四条の十四の五の認可の申請») :
    Decidable («共通業務_第二項第一号の基準» w h a) := by
  unfold «共通業務_第二項第一号の基準»; infer_instance

/-- 第二項第二号: 申請をした銀行持株会社が、子会社の経営管理に係る体制等に照らし、業務を開始した後も、
当該銀行持株会社の属する銀行持株会社グループの経営管理を的確かつ公正に遂行することができること。 -/
@[provision "34_14_5/2/2", term "申請をした銀行持株会社が、子会社の経営管理に係る体制等に照らし、当該認可に係る業務を開始した後も、当該銀行持株会社の属する銀行持株会社グループの経営管理を的確かつ公正に遂行することができること"
    en "the applicant bank holding company, in light of its system for managing subsidiaries, etc., can manage the bank holding company group to which it belongs properly and fairly even after starting the business pertaining to the authorization" status "open"]
def «共通業務_第二項第二号の基準» (w : «第三十四条の十四の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十四の五の認可の申請») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  w.«グループの経営管理を的確かつ公正に遂行することができる» «申請» = true

instance (w : «第三十四条の十四の五の事実») (h : Ref «民法».«人») (a : Ref «第三十四条の十四の五の認可の申請») :
    Decidable («共通業務_第二項第二号の基準» w h a) := by
  unfold «共通業務_第二項第二号の基準»; infer_instance

/-- 第二項第三号: 申請をした銀行持株会社が、その人的構成に照らし、認可に係る業務を的確かつ公正に
遂行することができること。 -/
@[provision "34_14_5/2/3", term "申請をした銀行持株会社が、その人的構成に照らし、当該認可に係る業務を的確かつ公正に遂行することができること" en "the applicant bank holding company can conduct the business pertaining to the authorization properly and fairly in light of its personnel composition" status "open"]
def «共通業務_第二項第三号の基準» (w : «第三十四条の十四の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十四の五の認可の申請») : Prop :=
  «銀行法».«銀行持株会社» w.«to持株会社の事実» «銀行持株会社» ∧
  w.«人的構成に照らし業務を的確かつ公正に遂行することができる» «申請» = true

instance (w : «第三十四条の十四の五の事実») (h : Ref «民法».«人») (a : Ref «第三十四条の十四の五の認可の申請») :
    Decidable («共通業務_第二項第三号の基準» w h a) := by
  unfold «共通業務_第二項第三号の基準»; infer_instance

/-- 第二項各号: 次に掲げる基準のすべてに適合する。 -/
@[provision "34_14_5/2", term "次に掲げる基準に適合する" en "meets the standards listed in Article 34-14-5(2)"]
def «共通業務の認可の審査基準に適合する» (w : «第三十四条の十四の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十四の五の認可の申請») : Prop :=
  «共通業務_第二項第一号の基準» w «銀行持株会社» «申請» ∧
  «共通業務_第二項第二号の基準» w «銀行持株会社» «申請» ∧
  «共通業務_第二項第三号の基準» w «銀行持株会社» «申請»

instance (w : «第三十四条の十四の五の事実») (h : Ref «民法».«人») (a : Ref «第三十四条の十四の五の認可の申請») :
    Decidable («共通業務の認可の審査基準に適合する» w h a) := by
  unfold «共通業務の認可の審査基準に適合する»; infer_instance

/-- 第二項: 金融庁長官は、前項の規定による認可の申請があつたときは、次に掲げる基準に適合するか
どうかを審査するものとする。期限の定めはない。金融庁長官が申請をした銀行持株会社に対して負う。 -/
@[provision "34_14_5/2", term "金融庁長官は、前項の規定による認可の申請があつたときは、次に掲げる基準に適合するかどうかを審査するものとする" en "when an application for authorization under the preceding paragraph has been filed, the Commissioner of the Financial Services Agency is to examine whether the following standards are met"]
def «共通業務の認可の審査義務» (w : «第三十四条の十四の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十四の五の認可の申請») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «共通業務の認可を受けようとする» w «銀行持株会社» «申請» ∧
      w.«第三十四条の十四の五_認可申請書を提出した» «申請» = true then
    some { obligor := .organ «金融庁設置法».«金融庁長官»
           owedTo := .person «銀行持株会社»
           deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 金融庁長官が各号の基準に適合するかどうかを審査した（義務が生じない場合を含む。）。 -/
@[provision "34_14_5/2"]
def «共通業務の認可の審査義務を満たす» (w : «第三十四条の十四の五の事実»)
    («銀行持株会社» : Ref «民法».«人») («申請» : Ref «第三十四条の十四の五の認可の申請») : Prop :=
  ∀ _d ∈ («共通業務の認可の審査義務» w «銀行持株会社» «申請»).toList,
    w.«第三十四条の十四の五_基準に適合するかどうかを審査した» «申請» = true

instance (w : «第三十四条の十四の五の事実») (h : Ref «民法».«人») (a : Ref «第三十四条の十四の五の認可の申請») :
    Decidable («共通業務の認可の審査義務を満たす» w h a) := by
  unfold «共通業務の認可の審査義務を満たす»; infer_instance

end «銀行法施行規則»
