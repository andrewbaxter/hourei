import Horei
import Law.L129AC0000000089.Persons
import Law.L323AC0000000120.Organs
import Law.L336AC0000000159.Art2
import Law.L336AC0000000159.Art8
import Law.L336AC0000000159.Art30_2
import Law.L336AC0000000159.Art35_3_2
import Law.L336AC0000000159.Art35_3_3
import Law.L336AC0000000159.Art35_3_60

/-!
# 割賦販売法 第三十五条の三の五（個別信用購入あつせん関係販売契約等の勧誘に係る調査）

第一項（特定契約に係る個別信用購入あつせん関係販売契約又は個別信用購入あつせん関係役務提供契約に
係る個別信用購入あつせん関係受領契約の締結に先立つ調査義務、第一号〜第五号の特定契約）と第二項
（調査に関する記録の作成・保存義務）を符号化する。

関係による符号化（`Horei.Relation`）。この節の後続の条文（第三十五条の三の六、第三十五条の三の七、第三十五条の
三の八以下）が再利用する語彙:
* `«個別信用購入あつせん関係販売契約» w t`・`«個別信用購入あつせん関係役務提供契約» w t` — 第二条の取引
  （`Ref «取引»`）の上の定義。
* `«特定契約の事実»`（第三十五条の三の二の `«個別信用購入あつせん業者の事実»` を拡張する。）— 取引（販売又は
  提供の契約）が特定商取引に関する法律の訪問販売・電話勧誘販売に係るか、特定継続的役務提供契約・特定権利販売
  契約であるかを取引の事実（それぞれ `Bool`）として問う。連鎖販売業・業務提供誘引販売業に係る契約であるか、店舗等に
  よらないで行う者であるかは第八条が取引について問う事実であり、ここでは問わない（一つの問いにする。）。
* `«特定契約» w t`（第一号〜第五号）と `«特定契約に係る個別信用購入あつせん関係販売契約等» w t`（第一項・
  第三十五条の三の七に共通する場合）は取引の上の定義である。受領契約（第三十五条の三の三の
  `Ref «個別信用購入あつせん関係受領契約»`）についてはその取引（`«個別信用購入あつせん関係受領契約に係る取引»`）
  で判断する。
* `«個別信用購入あつせん関係販売契約等の勧誘に係る調査»` — 第一項の調査は実体である。状況
  `«第三十五条の三の五».«第三十五条の三の五の事実»`（前者と第三十五条の三の三の `«個別信用購入あつせん関係受領契約の
  事実»` を拡張する。）が、受領契約のためにした調査、調査をした者、調査の対象（その行為の有無を調査された販売業者
  又は役務提供事業者）、調査をした日、府令で定める事項・方法によつたか、記録を問う。

参照符号化からの変更:
* 参照符号化の記録 `«特定商取引に関する法律に係る契約の別»`・`«特定契約に係る個別信用購入あつせん関係受領契約»`・
  `«当事者を除く特定契約に係る個別信用購入あつせん関係受領契約»` と関数 `«当事者を同じくする特定契約に係る個別信用購入
  あつせん関係受領契約»` は置かない。契約の別は取引の事実であり、「併せて」締結した別の受領契約は受領契約の実体の
  一つである（第三十五条の三の三の移行と同じ。）。
* 参照符号化の `«販売契約等の連鎖販売業に係る別»`・`«販売契約等の業務提供誘引販売業に係る別»`（販売等の記録から
  第八条の記録を取り出す関数）は、第八条の事実が取引について直接問うので置かない。
* 調査は記録でなく実体とし、義務の履行は、その受領契約のために、業者がその取引の販売業者等についてした調査が
  あるかで判断する（調査をしていないことは、そのような調査がないことである。参照符号化の調査をした日の `none`
  に当たる。）。調査の対象（誰の行為の有無を調査したか）は参照符号化が問えなかつた関係である。
* 第一項の場合は、受領契約の受領する者（取引の代金に相当する額の交付をする者）が個別信用購入あつせん業者である
  ことを問う（参照符号化は受領する者の記録を読んでいた。）。
* 参照符号化の `lint: allow duplicate-field`（調査をした日・受領契約の欄）は、事実の名を本条固有にしたので置かない。

循環の扱い: 本条は第三十五条の三の七各号の行為の有無に関する事項の調査を、同条は本条の調査と
「特定契約」を引く。import を一方向にするため、共有する語（特定契約、関係販売契約等、調査）を本条に
置き、第三十五条の三の七は本条を import する。本条の調査事項は「同条各号のいずれかに該当する行為の
有無に関する事項であつて経済産業省令・内閣府令で定める事項」であり、府令が定める事項を調査したかを
委任の語とするので、同条の各号の定義を本条で呼ぶ必要はない。

他の法律の語（特定商取引に関する法律（昭和五十一年法律第五十七号）は符号化されていない。）:
* 訪問販売（同法第二条第一項）、電話勧誘販売（同条第三項）、特定継続的役務提供契約（同法第四十一条
  第一項第一号）、特定権利販売契約（同項第二号）は、それぞれ取引の契約の別の事実を読む `status "external"`
  の定義とする（PLACEHOLDER 行を付す。）。本条が「以下「訪問販売」という」等と略称を定めるので、
  語（`term`）も本条で付す。
* 連鎖販売個人契約・特定商品販売等契約・業務提供誘引販売個人契約は第八条の定義を用いる（同条の事実が取引に
  ついて問う。契約の相手方は取引の購入者等。）。

読み方:
* 第一項「締結しようとする場合」「その契約の締結に先立つて」は受領契約の締結の日まで（`.inAdvanceOf`）。
* 本条の「購入者」は第三十条の二第三項括弧書の個人の限定の外にある（同括弧書は第三十五条の三の三・
  第三十五条の三の四に限る。）。
* 第二項の記録の義務は、第一項の調査義務が生じた場合に生じ、期限の定めがないので継続する義務
  （`.continuing`）とする。
* 義務はいずれも個別信用購入あつせん業者が負い、特定の者に対して負うものではない（`owedTo := .none`）。

第三十五条の三の六十（適用除外）:
* 同条第二項（第三章の規定を適用しない。）と第三項（本条、第三十五条の三の七・九・十・十二・十三を
  適用しない。）の両方が本条に及ぶ。第一項の場合（`«第三十五条の三の五».«第一項の場合»`。第二項の
  義務もこれによる。）を、受領契約の取引が第二項の適用除外に当たらず、第三項の適用除外にも当たらない
  ことで限定する（条件を先に置く。）。
* 取引が訪問販売・電話勧誘販売に係るかの事実 `«取引が訪問販売に係る»`・`«取引が電話勧誘販売に係る»` は第三十五条の
  三の六十の状況 `«第三章の適用除外に係る事実»` が置き（同条第三項・第四項の定義が読む。）、`«特定契約の事実»` はこれを
  継承する。本条の `«訪問販売»`・`«電話勧誘販売»` はその事実による。
-/
-- lint: allow reference 35_3_5/1 第三十五条の三の七は本条を import する（特定契約・関係販売契約等・調査の語を本条に置く）ので本条からは呼べない（循環）。本項の調査事項は同条各号の行為の有無に関する事項のうち府令で定める事項であり、府令の事項を調査したかを委任の語として問うので、同条各号の定義を判断しない。


open Horei

namespace «割賦販売法»

instrument "336AC0000000159" "336AC0000000159_20250601_504AC0000000068" "法律" "割賦販売法"

/-! ## 個別信用購入あつせん関係販売契約・個別信用購入あつせん関係役務提供契約 -/

/-- 第一項: 個別信用購入あつせんに係る販売の方法により商品若しくは指定権利を販売する契約（以下
「個別信用購入あつせん関係販売契約」という。）。取引が個別信用購入あつせんであり、目的物が商品又は指定権利で
ある。 -/
@[provision "35_3_5/1", term "個別信用購入あつせんに係る販売の方法により商品若しくは指定権利を販売する契約（以下「個別信用購入あつせん関係販売契約」という"
    en "a contract for selling goods or designated rights by the method of sale related to individual credit purchase intermediation (hereinafter an \"individual credit purchase intermediation related sales contract\")"]
def «個別信用購入あつせん関係販売契約» (w : «取引の事実») (t : Ref «取引») : Prop :=
  «個別信用購入あつせん» w t ∧
  match w.«取引の目的物» t with
  | .«商品» _ => True
  | .«権利» r => «指定権利» r
  | .«役務» _ => False

instance (w : «取引の事実») (t : Ref «取引») : Decidable («個別信用購入あつせん関係販売契約» w t) := by
  unfold «個別信用購入あつせん関係販売契約»; split <;> infer_instance

/-- 第一項: 個別信用購入あつせんに係る提供の方法により役務を提供する契約（以下「個別信用購入あつせん
関係役務提供契約」という。）。取引が個別信用購入あつせんであり、目的物が役務である。 -/
@[provision "35_3_5/1", term "個別信用購入あつせんに係る提供の方法により役務を提供する契約（以下「個別信用購入あつせん関係役務提供契約」という"
    en "a contract for providing services by the method of provision related to individual credit purchase intermediation (hereinafter an \"individual credit purchase intermediation related service contract\")"]
def «個別信用購入あつせん関係役務提供契約» (w : «取引の事実») (t : Ref «取引») : Prop :=
  «個別信用購入あつせん» w t ∧
  match w.«取引の目的物» t with
  | .«役務» _ => True
  | _ => False

instance (w : «取引の事実») (t : Ref «取引») : Decidable («個別信用購入あつせん関係役務提供契約» w t) := by
  unfold «個別信用購入あつせん関係役務提供契約»; split <;> infer_instance

/-! ## 特定商取引に関する法律に係る契約の別 -/

/-- 特定契約に当たるかの判断に必要な、販売又は提供の契約（取引）が特定商取引に関する法律のいずれの取引に係る
ものかの事実（取引ごと）。連鎖販売業・業務提供誘引販売業に係るものかは第八条の事実が問う。 -/
@[provision "35_3_5/1/4", situation]
structure «特定契約の事実» extends «個別信用購入あつせん業者の事実» where
  /-- 第四号: 取引が特定商取引に関する法律第四十一条第一項第一号に規定する特定継続的役務提供契約であるか。 -/
  «取引が特定継続的役務提供契約である» : Ref «取引» → Bool
  /-- 第四号: 取引が同項第二号に規定する特定権利販売契約であるか。 -/
  «取引が特定権利販売契約である» : Ref «取引» → Bool
attribute [provision "35_3_5/1/4", term "特定商取引に関する法律第四十一条第一項第一号に規定する特定継続的役務提供契約" en "specified continuous service contract as prescribed in Article 41(1)(i) of the Act on Specified Commercial Transactions (whether the transaction is one)" status "external"] «割賦販売法».«特定契約の事実».«取引が特定継続的役務提供契約である»
attribute [provision "35_3_5/1/4", term "同項第二号に規定する特定権利販売契約" en "specified rights sales contract as prescribed in item (ii) of that paragraph (whether the transaction is one)" status "external"] «割賦販売法».«特定契約の事実».«取引が特定権利販売契約である»

-- PLACEHOLDER 351AC0000000057:2/1 «訪問販売»
/-- 第一項第一号: 特定商取引に関する法律第二条第一項に規定する訪問販売（以下「訪問販売」という。）
に係る契約。同法が符号化されるまでは取引の契約の別の事実による。 -/
@[provision "35_3_5/1/1", term "特定商取引に関する法律第二条第一項に規定する訪問販売（以下「訪問販売」という" en "door-to-door sales as prescribed in Article 2(1) of the Act on Specified Commercial Transactions (hereinafter \"door-to-door sales\")" status "external"]
def «訪問販売» (w : «特定契約の事実») (t : Ref «取引») : Prop :=
  w.«取引が訪問販売に係る» t = true

instance (w : «特定契約の事実») (t : Ref «取引») : Decidable («訪問販売» w t) := by
  unfold «訪問販売»; infer_instance

-- PLACEHOLDER 351AC0000000057:2/3 «電話勧誘販売»
/-- 第一項第二号: 特定商取引に関する法律第二条第三項に規定する電話勧誘販売（以下「電話勧誘販売」と
いう。）に係る契約。同法が符号化されるまでは取引の契約の別の事実による。 -/
@[provision "35_3_5/1/2", term "特定商取引に関する法律第二条第三項に規定する電話勧誘販売（以下「電話勧誘販売」という" en "telemarketing sales as prescribed in Article 2(3) of the Act on Specified Commercial Transactions (hereinafter \"telemarketing sales\")" status "external"]
def «電話勧誘販売» (w : «特定契約の事実») (t : Ref «取引») : Prop :=
  w.«取引が電話勧誘販売に係る» t = true

instance (w : «特定契約の事実») (t : Ref «取引») : Decidable («電話勧誘販売» w t) := by
  unfold «電話勧誘販売»; infer_instance

-- PLACEHOLDER 351AC0000000057:41/1/1 «特定継続的役務提供契約»
/-- 第一項第四号: 特定商取引に関する法律第四十一条第一項第一号に規定する特定継続的役務提供契約。
同法が符号化されるまでは取引の契約の別の事実による。 -/
@[provision "35_3_5/1/4", term "特定商取引に関する法律第四十一条第一項第一号に規定する特定継続的役務提供契約" en "specified continuous service contract as prescribed in Article 41(1)(i) of the Act on Specified Commercial Transactions"
    status "external"]
def «特定継続的役務提供契約» (w : «特定契約の事実») (t : Ref «取引») : Prop :=
  w.«取引が特定継続的役務提供契約である» t = true

instance (w : «特定契約の事実») (t : Ref «取引») : Decidable («特定継続的役務提供契約» w t) := by
  unfold «特定継続的役務提供契約»; infer_instance

-- PLACEHOLDER 351AC0000000057:41/1/2 «特定権利販売契約»
/-- 第一項第四号: 特定商取引に関する法律第四十一条第一項第二号に規定する特定権利販売契約。同法が
符号化されるまでは取引の契約の別の事実による。 -/
@[provision "35_3_5/1/4", term "同項第二号に規定する特定権利販売契約" en "specified rights sales contract as prescribed in item (ii) of that paragraph"
    status "external"]
def «特定権利販売契約» (w : «特定契約の事実») (t : Ref «取引») : Prop :=
  w.«取引が特定権利販売契約である» t = true

instance (w : «特定契約の事実») (t : Ref «取引») : Decidable («特定権利販売契約» w t) := by
  unfold «特定権利販売契約»; infer_instance

/-! ## 第一項各号 特定契約 -/

/-- 第一項第一号: 訪問販売に係る契約。 -/
@[provision "35_3_5/1/1", term "特定商取引に関する法律第二条第一項に規定する訪問販売（以下「訪問販売」という。）に係る契約" en "a contract relating to door-to-door sales as prescribed in Article 2(1) of the Act on Specified Commercial Transactions (hereinafter \"door-to-door sales\")"]
def «第三十五条の三の五第一項第一号» (w : «特定契約の事実») (t : Ref «取引») : Prop :=
  «訪問販売» w t

instance (w : «特定契約の事実») (t : Ref «取引») : Decidable («第三十五条の三の五第一項第一号» w t) := by
  unfold «第三十五条の三の五第一項第一号»; infer_instance

/-- 第一項第二号: 電話勧誘販売に係る契約。 -/
@[provision "35_3_5/1/2", term "特定商取引に関する法律第二条第三項に規定する電話勧誘販売（以下「電話勧誘販売」という。）に係る契約" en "a contract relating to telemarketing sales as prescribed in Article 2(3) of the Act on Specified Commercial Transactions (hereinafter \"telemarketing sales\")"]
def «第三十五条の三の五第一項第二号» (w : «特定契約の事実») (t : Ref «取引») : Prop :=
  «電話勧誘販売» w t

instance (w : «特定契約の事実») (t : Ref «取引») : Decidable («第三十五条の三の五第一項第二号» w t) := by
  unfold «第三十五条の三の五第一項第二号»; infer_instance

/-- 第一項第三号: 連鎖販売個人契約のうち特定商品販売等契約を除いたもの（以下「特定連鎖販売個人契約」
という。）。連鎖販売個人契約・特定商品販売等契約は第八条第一号イの定義（契約の相手方は取引の購入者等）。 -/
@[provision "35_3_5/1/3", term "連鎖販売個人契約のうち特定商品販売等契約を除いたもの（以下「特定連鎖販売個人契約」という"
    en "individual multilevel marketing contracts excluding specified goods sales contracts (hereinafter \"specified individual multilevel marketing contracts\")"]
def «特定連鎖販売個人契約» (w : «特定契約の事実») (t : Ref «取引») : Prop :=
  «連鎖販売個人契約» w.«to適用除外に係る事実» t ∧ ¬ «特定商品販売等契約» w.«to適用除外に係る事実» t

instance (w : «特定契約の事実») (t : Ref «取引») : Decidable («特定連鎖販売個人契約» w t) := by
  unfold «特定連鎖販売個人契約»; infer_instance

/-- 第一項第四号: 特定商取引に関する法律第四十一条第一項第一号に規定する特定継続的役務提供契約又は
同項第二号に規定する特定権利販売契約（以下「特定継続的役務提供等契約」という。）。 -/
@[provision "35_3_5/1/4", term "特定商取引に関する法律第四十一条第一項第一号に規定する特定継続的役務提供契約又は同項第二号に規定する特定権利販売契約（以下「特定継続的役務提供等契約」という"
    en "a specified continuous service contract as prescribed in Article 41(1)(i) of the Act on Specified Commercial Transactions or a specified rights sales contract as prescribed in item (ii) of that paragraph (hereinafter \"specified continuous service etc. contracts\")"]
def «特定継続的役務提供等契約» (w : «特定契約の事実») (t : Ref «取引») : Prop :=
  «特定継続的役務提供契約» w t ∨ «特定権利販売契約» w t

instance (w : «特定契約の事実») (t : Ref «取引») : Decidable («特定継続的役務提供等契約» w t) := by
  unfold «特定継続的役務提供等契約»; infer_instance

/-- 第一項第五号: 業務提供誘引販売個人契約（第八条第一号ロの定義。契約の相手方は取引の購入者等）。 -/
@[provision "35_3_5/1/5", term "業務提供誘引販売個人契約" en "individual business opportunity related sales contract"]
def «第三十五条の三の五第一項第五号» (w : «特定契約の事実») (t : Ref «取引») : Prop :=
  «業務提供誘引販売個人契約» w.«to適用除外に係る事実» t

instance (w : «特定契約の事実») (t : Ref «取引») : Decidable («第三十五条の三の五第一項第五号» w t) := by
  unfold «第三十五条の三の五第一項第五号»; infer_instance

/-- 第一項: 次の各号のいずれかに該当する契約（第三十五条の三の七において「特定契約」という。）。 -/
@[provision "35_3_5/1", term "次の各号のいずれかに該当する契約（第三十五条の三の七において「特定契約」という" en "a contract falling under any of the following items (referred to as a \"specified contract\" in Article 35-3-7)"]
def «特定契約» (w : «特定契約の事実») (t : Ref «取引») : Prop :=
  «第三十五条の三の五第一項第一号» w t ∨ «第三十五条の三の五第一項第二号» w t ∨
  «特定連鎖販売個人契約» w t ∨ «特定継続的役務提供等契約» w t ∨ «第三十五条の三の五第一項第五号» w t

instance (w : «特定契約の事実») (t : Ref «取引») : Decidable («特定契約» w t) := by
  unfold «特定契約»; infer_instance

/-- 第一項・第三十五条の三の七: 特定契約であつて、個別信用購入あつせん関係販売業者が商品若しくは指定
権利を販売する個別信用購入あつせん関係販売契約、又は個別信用購入あつせん関係役務提供事業者が役務を
提供する個別信用購入あつせん関係役務提供契約に該当するもの（販売又は提供をする者は取引の販売業者等）。 -/
@[provision "35_3_5/1", term "次の各号のいずれかに該当する契約（第三十五条の三の七において「特定契約」という。）であつて、個別信用購入あつせんに係る販売の方法により商品若しくは指定権利を販売する契約（以下「個別信用購入あつせん関係販売契約」という。）又は個別信用購入あつせんに係る提供の方法により役務を提供する契約（以下「個別信用購入あつせん関係役務提供契約」という。）に該当するもの" en "a specified contract that falls under an individual credit purchase intermediation related sales contract or service contract"]
def «特定契約に係る個別信用購入あつせん関係販売契約等» (w : «特定契約の事実») (t : Ref «取引») : Prop :=
  «特定契約» w t ∧
  match w.«取引の目的物» t with
  | .«役務» _ =>
      «個別信用購入あつせん関係役務提供契約» w.«to取引の事実» t ∧
      «個別信用購入あつせん関係役務提供事業者» w.«to個別信用購入あつせん業者の事実» (w.«販売業者等» t)
  | _ =>
      «個別信用購入あつせん関係販売契約» w.«to取引の事実» t ∧
      «個別信用購入あつせん関係販売業者» w.«to個別信用購入あつせん業者の事実» (w.«販売業者等» t) t

instance (w : «特定契約の事実») (t : Ref «取引») :
    Decidable («特定契約に係る個別信用購入あつせん関係販売契約等» w t) := by
  unfold «特定契約に係る個別信用購入あつせん関係販売契約等»; split <;> infer_instance

/-! ## 調査 -/

/-- 第一項の規定による一の調査（個別信用購入あつせん関係販売業者又は個別信用購入あつせん関係役務提供
事業者による第三十五条の三の七各号のいずれかに該当する行為の有無に関する事項の調査）。 -/
@[provision "35_3_5/2", term "前項の規定による調査" en "investigation under the preceding paragraph", entity]
structure «個別信用購入あつせん関係販売契約等の勧誘に係る調査» where
  deriving Repr, DecidableEq

namespace «第三十五条の三の五»

/-- 第三十五条の三の五（及び第三十五条の三の六）の判断に必要な、受領契約、その取引の別と、勧誘に係る調査に
関する事実（調査ごと）。 -/
@[provision "35_3_5", situation]
structure «第三十五条の三の五の事実» extends «特定契約の事実», «個別信用購入あつせん関係受領契約の事実» where
  /-- 第一項: その受領契約のためにした（その締結に先立つべき）勧誘に係る調査（すべて）。 -/
  «受領契約のためにした勧誘に係る調査» :
    Ref «個別信用購入あつせん関係受領契約» → List (Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査»)
  /-- 調査をした者。 -/
  «勧誘に係る調査をした者» : Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査» → Ref «民法».«人»
  /-- 調査の対象（その行為の有無を調査した個別信用購入あつせん関係販売業者又は個別信用購入あつせん関係役務提供
  事業者）。 -/
  «勧誘に係る調査の対象» : Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査» → Ref «民法».«人»
  /-- 調査をした日（調査を終えた日）。 -/
  «勧誘に係る調査をした日» : Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査» → Date
  /-- 第三十五条の三の七各号のいずれかに該当する行為の有無に関する事項であつて経済産業省令・内閣府令
  で定める事項を調査したか（委任事項。府令が符号化されるまでは入力とする。）。 -/
  «第三十五条の三の七各号の行為の有無に関する府令で定める事項を調査した» :
    Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査» → Bool
  /-- 経済産業省令・内閣府令で定めるところにより調査したか（委任事項）。 -/
  «経済産業省令・内閣府令で定めるところにより勧誘に係る調査をした» :
    Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査» → Bool
  /-- 第二項: 調査に関する記録を作成し、保存しているか。 -/
  «勧誘に係る調査に関する記録を作成し保存している» :
    Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査» → Bool
  /-- 第二項: 記録の作成・保存が経済産業省令・内閣府令で定めるところによるものであるか（委任事項）。 -/
  «勧誘に係る調査の記録の作成及び保存が府令で定めるところによる» :
    Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査» → Bool
attribute [provision "35_3_5/1", term "その契約の締結に先立つて" en "prior to concluding that contract (investigations made for it)"] «割賦販売法».«第三十五条の三の五».«第三十五条の三の五の事実».«受領契約のためにした勧誘に係る調査»
attribute [provision "35_3_5/1", term "個別信用購入あつせん業者は" en "the individual credit purchase intermediary (who made the investigation)"] «割賦販売法».«第三十五条の三の五».«第三十五条の三の五の事実».«勧誘に係る調査をした者»
attribute [provision "35_3_5/1", term "個別信用購入あつせん関係販売業者又は個別信用購入あつせん関係役務提供事業者による" en "by the related seller or related service provider (whose acts were investigated)"] «割賦販売法».«第三十五条の三の五».«第三十五条の三の五の事実».«勧誘に係る調査の対象»
attribute [provision "35_3_5/1", term "調査" en "investigate (date of the investigation)"] «割賦販売法».«第三十五条の三の五».«第三十五条の三の五の事実».«勧誘に係る調査をした日»
attribute [provision "35_3_5/1", term "同条各号のいずれかに該当する行為の有無に関する事項であつて経済産業省令・内閣府令で定める事項" en "matters specified by ordinance concerning whether there were acts falling under any item of that Article (whether investigated)" status "delegated"] «割賦販売法».«第三十五条の三の五».«第三十五条の三の五の事実».«第三十五条の三の七各号の行為の有無に関する府令で定める事項を調査した»
attribute [provision "35_3_5/1", term "経済産業省令・内閣府令で定めるところにより" en "as specified by ordinance (whether the investigation followed it)" status "delegated"] «割賦販売法».«第三十五条の三の五».«第三十五条の三の五の事実».«経済産業省令・内閣府令で定めるところにより勧誘に係る調査をした»
attribute [provision "35_3_5/2", term "前項の規定による調査に関する記録を作成し、これを保存" en "prepare records of the investigation under the preceding paragraph and retain them"] «割賦販売法».«第三十五条の三の五».«第三十五条の三の五の事実».«勧誘に係る調査に関する記録を作成し保存している»
attribute [provision "35_3_5/2", term "経済産業省令・内閣府令で定めるところにより" en "as specified by ordinance (whether the records follow it)" status "delegated"] «割賦販売法».«第三十五条の三の五».«第三十五条の三の五の事実».«勧誘に係る調査の記録の作成及び保存が府令で定めるところによる»

end «第三十五条の三の五»

open «第三十五条の三の五» in
/-- 第一項: 個別信用購入あつせん関係販売業者又は個別信用購入あつせん関係役務提供事業者による第三十五条の
三の七各号のいずれかに該当する行為の有無に関する事項であつて経済産業省令・内閣府令で定める事項を調査
した（府令が定める。）。 -/
@[provision "35_3_5/1", term "同条各号のいずれかに該当する行為の有無に関する事項であつて経済産業省令・内閣府令で定める事項" en "matters specified by ordinance concerning whether there were acts falling under any item of that Article" status "delegated"]
def «勧誘に係る府令で定める事項を調査した» (w : «第三十五条の三の五の事実»)
    (s : Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査») : Prop :=
  w.«第三十五条の三の七各号の行為の有無に関する府令で定める事項を調査した» s = true

open «第三十五条の三の五» in
instance (w : «第三十五条の三の五の事実») (s : Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査») :
    Decidable («勧誘に係る府令で定める事項を調査した» w s) := by
  unfold «勧誘に係る府令で定める事項を調査した»; infer_instance

open «第三十五条の三の五» in
/-- 第一項: 経済産業省令・内閣府令で定めるところにより調査した（府令が定める。）。 -/
@[provision "35_3_5/1", term "経済産業省令・内閣府令で定めるところにより"
    en "as specified by ordinance" status "delegated"]
def «府令で定めるところによる勧誘に係る調査» (w : «第三十五条の三の五の事実»)
    (s : Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査») : Prop :=
  w.«経済産業省令・内閣府令で定めるところにより勧誘に係る調査をした» s = true

open «第三十五条の三の五» in
instance (w : «第三十五条の三の五の事実») (s : Ref «個別信用購入あつせん関係販売契約等の勧誘に係る調査») :
    Decidable («府令で定めるところによる勧誘に係る調査» w s) := by
  unfold «府令で定めるところによる勧誘に係る調査»; infer_instance

namespace «第三十五条の三の五»

/-! ## 第一項 -/

/-- 第一項: 個別信用購入あつせん業者が、特定契約であつて個別信用購入あつせん関係販売契約又は個別信用
購入あつせん関係役務提供契約に該当するものに係る個別信用購入あつせん関係受領契約を締結しようとする
場合（受領契約の取引が第三十五条の三の六十第二項・第三項の適用除外に当たるものを除く。）。業者は受領契約の
取引の代金に相当する額の交付をする者（受領する者）である。 -/
@[provision "35_3_5/1", term "次の各号のいずれかに該当する契約（第三十五条の三の七において「特定契約」という。）であつて、個別信用購入あつせんに係る販売の方法により商品若しくは指定権利を販売する契約（以下「個別信用購入あつせん関係販売契約」という。）又は個別信用購入あつせんに係る提供の方法により役務を提供する契約（以下「個別信用購入あつせん関係役務提供契約」という。）に該当するものに係る個別信用購入あつせん関係受領契約を締結しようとする場合" en "where it intends to conclude an individual credit purchase intermediation related receipt contract relating to a specified contract that is a related sales contract or related service contract"]
def «第一項の場合» (w : «第三十五条の三の五の事実») («個別信用購入あつせん業者» : Ref «民法».«人»)
    (c : Ref «個別信用購入あつせん関係受領契約») : Prop :=
  ¬ «第三十五条の三の六十».«第二項の適用除外» w.«to第三章の適用除外に係る事実»
      (w.«個別信用購入あつせん関係受領契約に係る取引» c) ∧
  ¬ «第三十五条の三の六十».«第三項の適用除外» w.«to第三章の適用除外に係る事実»
      (w.«個別信用購入あつせん関係受領契約に係る取引» c) ∧
  «割賦販売法».«個別信用購入あつせん業者» w.«to個別信用購入あつせん業者の事実» «個別信用購入あつせん業者» ∧
  w.«代金に相当する額の交付をする者» (w.«個別信用購入あつせん関係受領契約に係る取引» c) =
    «個別信用購入あつせん業者» ∧
  «個別信用購入あつせん関係受領契約である» w.«to個別信用購入あつせん関係受領契約の事実» c ∧
  «特定契約に係る個別信用購入あつせん関係販売契約等» w.«to特定契約の事実»
    (w.«個別信用購入あつせん関係受領契約に係る取引» c)

instance (w : «第三十五条の三の五の事実») (p : Ref «民法».«人») (c : Ref «個別信用購入あつせん関係受領契約») :
    Decidable («第一項の場合» w p c) := by
  unfold «第一項の場合»; infer_instance

/-- 第一項: 個別信用購入あつせん業者は、特定契約であつて個別信用購入あつせん関係販売契約又は個別信用
購入あつせん関係役務提供契約に該当するものに係る個別信用購入あつせん関係受領契約を締結しようとする
場合には、その契約の締結に先立つて、府令で定めるところにより、個別信用購入あつせん関係販売業者又は
個別信用購入あつせん関係役務提供事業者による第三十五条の三の七各号のいずれかに該当する行為の有無に
関する事項であつて府令で定める事項を調査しなければならない（業者が負い、特定の者に対して負うものではない。）。 -/
@[provision "35_3_5/1", term "個別信用購入あつせん業者は、次の各号のいずれかに該当する契約（第三十五条の三の七において「特定契約」という。）であつて、個別信用購入あつせんに係る販売の方法により商品若しくは指定権利を販売する契約（以下「個別信用購入あつせん関係販売契約」という。）又は個別信用購入あつせんに係る提供の方法により役務を提供する契約（以下「個別信用購入あつせん関係役務提供契約」という。）に該当するものに係る個別信用購入あつせん関係受領契約を締結しようとする場合には、その契約の締結に先立つて、経済産業省令・内閣府令で定めるところにより、個別信用購入あつせん関係販売業者又は個別信用購入あつせん関係役務提供事業者による同条各号のいずれかに該当する行為の有無に関する事項であつて経済産業省令・内閣府令で定める事項を調査しなければならない" en "an individual credit purchase intermediary shall, when intending to conclude a related receipt contract relating to a specified contract that is a related sales contract or related service contract, investigate, prior to concluding it and as specified by ordinance, the matters specified by ordinance concerning whether the related seller or related service provider committed acts falling under any item of Article 35-3-7"]
def «第一項の義務» (w : «第三十五条の三の五の事実») («個別信用購入あつせん業者» : Ref «民法».«人»)
    (c : Ref «個別信用購入あつせん関係受領契約») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一項の場合» w «個別信用購入あつせん業者» c then
    some { obligor := .person «個別信用購入あつせん業者», owedTo := .none,
           deadline := .inAdvanceOf (w.«個別信用購入あつせん関係受領契約の締結の日» c) }
  else none

/-- 第一項の義務が生じたときは、契約の締結に先立つて、業者がその取引の販売業者等について、府令で定める事項を
府令で定めるところにより調査した。 -/
@[provision "35_3_5/1", term "その契約の締結に先立つて、経済産業省令・内閣府令で定めるところにより、個別信用購入あつせん関係販売業者又は個別信用購入あつせん関係役務提供事業者による同条各号のいずれかに該当する行為の有無に関する事項であつて経済産業省令・内閣府令で定める事項を調査" en "investigating, prior to concluding that contract and as specified by ordinance, the matters specified by ordinance concerning whether the related seller or related service provider committed acts falling under any item of that Article"]
def «第一項の義務を履行した» (w : «第三十五条の三の五の事実») («個別信用購入あつせん業者» : Ref «民法».«人»)
    (c : Ref «個別信用購入あつせん関係受領契約») : Prop :=
  ∀ d ∈ («第一項の義務» w «個別信用購入あつせん業者» c).toList,
    ∃ s ∈ w.«受領契約のためにした勧誘に係る調査» c,
      w.«勧誘に係る調査をした者» s = «個別信用購入あつせん業者» ∧
      w.«勧誘に係る調査の対象» s = w.«販売業者等» (w.«個別信用購入あつせん関係受領契約に係る取引» c) ∧
      d.deadline.metBy (w.«勧誘に係る調査をした日» s) false = true ∧
      «勧誘に係る府令で定める事項を調査した» w s ∧
      «府令で定めるところによる勧誘に係る調査» w s

instance (w : «第三十五条の三の五の事実») (p : Ref «民法».«人») (c : Ref «個別信用購入あつせん関係受領契約») :
    Decidable («第一項の義務を履行した» w p c) := by
  unfold «第一項の義務を履行した»; infer_instance

/-! ## 第二項 -/

/-- 第二項: 個別信用購入あつせん業者は、府令で定めるところにより、前項の規定による調査に関する記録を
作成し、これを保存しなければならない（第一項の調査義務が生じた場合に生じ、保存は継続する。）。 -/
@[provision "35_3_5/2", term "個別信用購入あつせん業者は、経済産業省令・内閣府令で定めるところにより、前項の規定による調査に関する記録を作成し、これを保存しなければならない" en "an individual credit purchase intermediary shall, as specified by ordinance, prepare records of the investigation under the preceding paragraph and retain them"]
def «第二項の義務» (w : «第三十五条の三の五の事実») («個別信用購入あつせん業者» : Ref «民法».«人»)
    (c : Ref «個別信用購入あつせん関係受領契約») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第一項の場合» w «個別信用購入あつせん業者» c then
    some { obligor := .person «個別信用購入あつせん業者», owedTo := .none, deadline := .continuing }
  else none

/-- 第二項の義務が生じているときは、業者がその受領契約のためにその取引の販売業者等についてした調査について、
府令で定めるところにより、調査に関する記録を作成し保存している。 -/
@[provision "35_3_5/2", term "経済産業省令・内閣府令で定めるところにより、前項の規定による調査に関する記録を作成し、これを保存" en "preparing and retaining, as specified by ordinance, records of the investigation under the preceding paragraph"]
def «第二項の義務を履行している» (w : «第三十五条の三の五の事実»)
    («個別信用購入あつせん業者» : Ref «民法».«人») (c : Ref «個別信用購入あつせん関係受領契約») : Prop :=
  ∀ _d ∈ («第二項の義務» w «個別信用購入あつせん業者» c).toList,
    ∃ s ∈ w.«受領契約のためにした勧誘に係る調査» c,
      w.«勧誘に係る調査をした者» s = «個別信用購入あつせん業者» ∧
      w.«勧誘に係る調査の対象» s = w.«販売業者等» (w.«個別信用購入あつせん関係受領契約に係る取引» c) ∧
      w.«勧誘に係る調査に関する記録を作成し保存している» s = true ∧
      w.«勧誘に係る調査の記録の作成及び保存が府令で定めるところによる» s = true

instance (w : «第三十五条の三の五の事実») (p : Ref «民法».«人») (c : Ref «個別信用購入あつせん関係受領契約») :
    Decidable («第二項の義務を履行している» w p c) := by
  unfold «第二項の義務を履行している»; infer_instance

end «第三十五条の三の五»

end «割賦販売法»
