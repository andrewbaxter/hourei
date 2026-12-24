import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59
import Law.L357CO0000000040.Art6
import Law.L322AC0000000054.Organs

/-! # 銀行法 第三十条（合併、会社分割又は事業の譲渡若しくは譲受けの認可等）

* 第一項: 銀行を当事者とする合併（存続会社又は新設会社が銀行であるものに限り、金融機関の合併及び
  転換に関する法律第三条の規定による合併を除く。この章において「合併」）は、内閣総理大臣の認可を
  受けなければ効力を生じない。
* 第二項・第三項: 銀行を当事者とする会社分割、事業の全部又は一部の譲渡又は譲受けも同じ。ただし
  政令で定めるもの（銀行法施行令第六条、`«銀行法施行令».«認可を要しない会社分割等»`）を除く。
* 第四項: 銀行が信用金庫等（信用金庫、信用協同組合又は労働金庫とその連合会）から事業を譲り受ける
  場合は、当該信用金庫等を会社とみなして私的独占の禁止及び公正取引の確保に関する法律（独占禁止法）
  第十六条を適用する。同条第一項（事業の譲受けの制限）及び第二項（事業等の譲受けの計画の事前届出）を、当該信用金庫等を
  会社（同条の「他の会社」）とみなした内容で符号化する（`applies`。「当該信用金庫等を会社とみなして」による読替え
  `reading "他の会社" "当該信用金庫等"` を置く。）。語は独占禁止法第十六条の原文（写しがある）から写す。同条の事実（重要部分、
  競争の実質的制限、不公正な取引方法、国内売上高、企業結合集団、届出の日）は欄とし、規則がその欄を直接読む。届出先の
  公正取引委員会は独占禁止法のプレースホルダー `«私的独占の禁止及び公正取引の確保に関する法律».«公正取引委員会»` による。
  第四項全体の適用は実体
  `«第三十条第四項の適用»` とする。同条第三項（第十条第八項から第十四項までの準用）及び同条に係る同法のその他の規定
  （排除措置命令、罰則等）は、`«第三十条第四項の場合»` に適用されるものとして本モジュールでは
  符号化しない。

読み方（関係による符号化。`Horei.Relation`）:

* 合併は、同じ当事者の間でも繰り返されうる一の行為として実体（`«合併»`）とし、その当事者、合併後存続し
  又は合併により設立される会社、認可を受けたかをその合併の事実として問う。会社分割と事業の譲渡又は譲受けは、
  銀行法施行令第六条が「政令で定めるもの」を判断する実体 `«銀行法施行令».«会社分割等»` を用い、会社分割か
  事業の譲渡又は譲受けかの別（`«会社分割等の別»`）、当事者、譲り渡す者・譲り受ける者、事業の範囲、認可を
  その会社分割等の事実とする（旧符号化では当事者を記録の中に持っていた。）。係る業務は施行令第六条の事実である。
* 当事者は人（`Ref «民法».«人»`）であり、銀行・会社であるかは第二条の `«銀行»`・`«会社»` でその人について
  判断する。一の事業の譲受けは、第三項の認可（銀行を当事者とする）と第四項の独占禁止法の適用（銀行が
  信用金庫等から譲り受ける）の双方について、同じ実体として判断される。
* 第四項の信用金庫等であるかの別は、事業を譲り渡す者（人）の事実（`«協同組織金融機関の別»`）として問う
  （旧符号化では取引の記録に持たせていた。）。独占禁止法第十六条の事実のうち、国内売上高合計額・国内売上高が
  政令で定める金額を超えるかは各当事者の事実、同一の企業結合集団に属するかは譲り受ける者と譲り渡す者の間の
  関係、重要部分・競争の実質的制限・不公正な取引方法・対象部分の国内売上高・譲受けの日・届出の日はその譲受け
  の事実とする。
* 独占禁止法第十六条第二項の届出義務は、譲り受ける銀行が公正取引委員会に対して負う
  （`Option (Duty …)`）。公正取引委員会は独占禁止法が設置する行政機関であり、同法が符号化されるまで本条で
  定数（`named% "公正取引委員会"`）として宣言する。
* 各項の内閣総理大臣の認可を受けたかはその合併・会社分割等の事実とする（認可の基準は第三十一条）。各項の認可
  の権限は本条が定める（`«第三十条第一項の認可の権限»` 等。第五十九条により権限を行う行政機関が定まる。）。

未符号化の参照先（プレースホルダー）:
* 金融機関の合併及び転換に関する法律第三条の規定による合併（`«第三十条第一項の合併転換法第三条の合併»`）。
* 信用金庫・信用金庫連合会（信用金庫法）、信用協同組合・信用協同組合連合会（協同組合による金融事業に
  関する法律）、労働金庫・労働金庫連合会（労働金庫法）。
* 独占禁止法第二条第九項（不公正な取引方法）、第十条第二項（企業結合集団）、第十六条第二項の
  政令で定める金額（同法施行令）。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第一項 合併 -/

/-- 第一項: 銀行を全部又は一部の当事者とする一の合併。 -/
@[provision "30/1", term "合併" context "「合併」という" en "merger", entity]
structure «合併» where
  deriving Repr, DecidableEq

/-- 第一項: 合併に関する事実（合併ごと）。 -/
@[provision "30/1", situation]
structure «第三十条第一項の合併の事実» extends «銀行の事実», «人及び法人の事実» where
  /-- 合併の当事者である会社（すべてを挙げる。それぞれが銀行であるかは第二条第一項の定義による。）。 -/
  «合併の当事者である会社» : Ref «合併» → List (Ref «民法».«人»)
  /-- 当該合併後存続する会社又は当該合併により設立される会社。 -/
  «合併後存続し又は合併により設立される会社» : Ref «合併» → Ref «民法».«人»
  /-- 金融機関の合併及び転換に関する法律第三条（合併）の規定による合併に該当するか（同法は未符号化）。 -/
  «金融機関の合併及び転換に関する法律第三条の規定による合併に該当する» : Ref «合併» → Bool
  /-- 第一項: 当該合併について内閣総理大臣の認可を受けたか。 -/
  «第三十条第一項の内閣総理大臣の認可を受けた» : Ref «合併» → Bool
attribute [provision "30/1", term "全部又は一部の当事者" en "the parties (all or some of which are banks)"] «銀行法».«第三十条第一項の合併の事実».«合併の当事者である会社»
attribute [provision "30/1", term "当該合併後存続する会社又は当該合併により設立される会社" en "the company surviving the merger or the company incorporated through the merger"] «銀行法».«第三十条第一項の合併の事実».«合併後存続し又は合併により設立される会社»
attribute [provision "30/1", term "金融機関の合併及び転換に関する法律第三条（合併）の規定による合併" en "merger under Article 3 (Merger) of the Act on Mergers and Conversions of Financial Institutions" status "external"] «銀行法».«第三十条第一項の合併の事実».«金融機関の合併及び転換に関する法律第三条の規定による合併に該当する»
attribute [provision "30/1", term "内閣総理大臣の認可を受け" en "receives the authorization of the Prime Minister"] «銀行法».«第三十条第一項の合併の事実».«第三十条第一項の内閣総理大臣の認可を受けた»

/-- 第一項: 合併を認可する権限。 -/
@[provision "30/1", term "認可" en "authority to authorize a merger"]
def «第三十条第一項の認可の権限» : Ref «権限» := named% "銀行法第三十条第一項の認可"

-- PLACEHOLDER 343AC0000000086:3 «第三十条第一項の合併転換法第三条の合併»
/-- 第一項括弧書: 金融機関の合併及び転換に関する法律第三条（合併）の規定による合併に該当する
（同法が符号化されるまでは入力）。 -/
@[provision "30/1", term "金融機関の合併及び転換に関する法律第三条（合併）の規定による合併"
    en "merger under Article 3 (Merger) of the Act on Mergers and Conversions of Financial Institutions"
    status "external"]
def «第三十条第一項の合併転換法第三条の合併» (w : «第三十条第一項の合併の事実») («合併» : Ref «合併») :
    Prop :=
  w.«金融機関の合併及び転換に関する法律第三条の規定による合併に該当する» «合併» = true

instance (w : «第三十条第一項の合併の事実») (x : Ref «合併») :
    Decidable («第三十条第一項の合併転換法第三条の合併» w x) := by
  unfold «第三十条第一項の合併転換法第三条の合併»; infer_instance

/-- 第一項: 「合併」とは、銀行を全部又は一部の当事者とする合併（当該合併後存続する会社又は当該合併に
より設立される会社が銀行であるものに限るものとし、金融機関の合併及び転換に関する法律第三条の規定による
合併に該当するものを除く。）をいう（この章において同じ。）。 -/
@[provision "30/1", term "銀行を全部又は一部の当事者とする合併（当該合併後存続する会社又は当該合併により設立される会社が銀行であるものに限るものとし、金融機関の合併及び転換に関する法律第三条（合併）の規定による合併に該当するものを除く。以下この章において「合併」という" en "a merger to which a bank is party in whole or in part (limited to one where the surviving or incorporated company is a bank, excluding a merger under Article 3 of the Act on Mergers and Conversions of Financial Institutions; \"merger\" in this Chapter)"]
def «第三十条第一項の合併» (w : «第三十条第一項の合併の事実») («合併» : Ref «合併») : Prop :=
  (∃ p ∈ w.«合併の当事者である会社» «合併», «銀行» w.«to銀行の事実» p) ∧
  «会社» w.«to人及び法人の事実» (w.«合併後存続し又は合併により設立される会社» «合併») ∧
  «銀行» w.«to銀行の事実» (w.«合併後存続し又は合併により設立される会社» «合併») ∧
  ¬ «第三十条第一項の合併転換法第三条の合併» w «合併»

instance (w : «第三十条第一項の合併の事実») (x : Ref «合併») : Decidable («第三十条第一項の合併» w x) := by
  unfold «第三十条第一項の合併»; infer_instance

/-- 第一項: 当該合併について内閣総理大臣の認可を受けた。 -/
@[provision "30/1", term "内閣総理大臣の認可を受け" en "receives the authorization of the Prime Minister"]
def «第三十条第一項の認可を受けた» (w : «第三十条第一項の合併の事実») («合併» : Ref «合併») : Prop :=
  w.«第三十条第一項の内閣総理大臣の認可を受けた» «合併» = true

instance (w : «第三十条第一項の合併の事実») (x : Ref «合併») : Decidable («第三十条第一項の認可を受けた» w x) := by
  unfold «第三十条第一項の認可を受けた»; infer_instance

/-- 第一項: 合併は、内閣総理大臣の認可を受けなければ、その効力を生じない。 -/
@[provision "30/1", term "銀行を全部又は一部の当事者とする合併（当該合併後存続する会社又は当該合併により設立される会社が銀行であるものに限るものとし、金融機関の合併及び転換に関する法律第三条（合併）の規定による合併に該当するものを除く。以下この章において「合併」という。）は、内閣総理大臣の認可を受けなければ、その効力を生じない" en "a merger does not take effect without the authorization of the Prime Minister"]
def «第三十条第一項_合併の効力が生じない» (w : «第三十条第一項の合併の事実») («合併» : Ref «合併») : Prop :=
  «第三十条第一項の合併» w «合併» ∧ ¬ «第三十条第一項の認可を受けた» w «合併»

instance (w : «第三十条第一項の合併の事実») (x : Ref «合併») :
    Decidable («第三十条第一項_合併の効力が生じない» w x) := by
  unfold «第三十条第一項_合併の効力が生じない»; infer_instance

/-! ## 第二項・第三項 会社分割、事業の譲渡又は譲受け -/

/-- 第二項・第三項: 一の会社分割等が会社分割か、事業の全部又は一部の譲渡又は譲受けかの別。 -/
@[provision "30"]
inductive «第三十条の会社分割等の別» where
  /-- 第二項: 会社分割。 -/
  | «会社分割»
  /-- 第三項: 事業の全部又は一部の譲渡又は譲受け。 -/
  | «事業の譲渡又は譲受け»
  deriving Repr, DecidableEq
attribute [provision "30/2", term "会社分割" en "company split"] «銀行法».«第三十条の会社分割等の別».«会社分割»
attribute [provision "30/3", term "事業の全部又は一部の譲渡又は譲受け" en "transfer or acquisition of all or part of a business"] «銀行法».«第三十条の会社分割等の別».«事業の譲渡又は譲受け»

/-- 第三項: 譲渡又は譲受けの対象が事業の全部か一部か。 -/
@[provision "30/3", term "全部又は一部" en "all or part (of the business)"]
inductive «第三十条の譲渡される事業の範囲» where
  /-- 事業の全部。 -/
  | «全部»
  /-- 事業の一部。 -/
  | «一部»
  deriving Repr, DecidableEq
attribute [provision "30/3", term "全部" en "all"] «銀行法».«第三十条の譲渡される事業の範囲».«全部»
attribute [provision "30/3", term "一部" en "part"] «銀行法».«第三十条の譲渡される事業の範囲».«一部»

/-- 第二項・第三項: 会社分割又は事業の譲渡若しくは譲受けに関する事実（会社分割等ごと）。それが係る業務は
銀行法施行令第六条の事実である。 -/
@[provision "30", situation]
structure «第三十条の会社分割等の事実» extends «銀行の事実», «銀行法施行令».«第六条の事実» where
  /-- 会社分割か、事業の全部又は一部の譲渡又は譲受けかの別。 -/
  «会社分割等の別» : Ref «銀行法施行令».«会社分割等» → «第三十条の会社分割等の別»
  /-- 第二項: 会社分割の当事者である会社（分割会社及び承継会社。すべてを挙げる。会社分割である場合に限つて
  問う。）。 -/
  «会社分割の当事者である会社» : Ref «銀行法施行令».«会社分割等» → List (Ref «民法».«人»)
  /-- 第二項: 当該会社分割について内閣総理大臣の認可を受けたか（会社分割である場合に限つて問う。）。 -/
  «第三十条第二項の内閣総理大臣の認可を受けた» : Ref «銀行法施行令».«会社分割等» → Bool
  /-- 第三項: 事業を譲り渡す者（事業の譲渡又は譲受けである場合に限つて問う。）。 -/
  «事業を譲り渡す者» : Ref «銀行法施行令».«会社分割等» → Ref «民法».«人»
  /-- 第三項: 事業を譲り受ける者（事業の譲渡又は譲受けである場合に限つて問う。）。 -/
  «事業を譲り受ける者» : Ref «銀行法施行令».«会社分割等» → Ref «民法».«人»
  /-- 第三項: 譲渡又は譲受けの対象が事業の全部か一部か。 -/
  «譲渡又は譲受けの対象となる事業の範囲» : Ref «銀行法施行令».«会社分割等» → «第三十条の譲渡される事業の範囲»
  /-- 第三項: 当該譲渡又は譲受けについて内閣総理大臣の認可を受けたか（事業の譲渡又は譲受けである場合に限つて
  問う。）。 -/
  «第三十条第三項の内閣総理大臣の認可を受けた» : Ref «銀行法施行令».«会社分割等» → Bool
attribute [provision "30/3", term "事業の全部又は一部" en "scope of the business transferred or acquired (all or part)"] «銀行法».«第三十条の会社分割等の事実».«譲渡又は譲受けの対象となる事業の範囲»
attribute [provision "30/2", term "当事者" en "the parties (to the company split)"] «銀行法».«第三十条の会社分割等の事実».«会社分割の当事者である会社»
attribute [provision "30/2", term "内閣総理大臣の認可を受け" en "receives the authorization of the Prime Minister"] «銀行法».«第三十条の会社分割等の事実».«第三十条第二項の内閣総理大臣の認可を受けた»
attribute [provision "30/3", term "事業の全部又は一部の譲渡" en "(the one who makes) the transfer of all or part of the business"] «銀行法».«第三十条の会社分割等の事実».«事業を譲り渡す者»
attribute [provision "30/3", term "事業の全部又は一部の" "譲受け" en "(the one who makes) the acquisition of all or part of the business"] «銀行法».«第三十条の会社分割等の事実».«事業を譲り受ける者»
attribute [provision "30/3", term "内閣総理大臣の認可を受け" en "receives the authorization of the Prime Minister"] «銀行法».«第三十条の会社分割等の事実».«第三十条第三項の内閣総理大臣の認可を受けた»

/-- 第二項: 会社分割を認可する権限。 -/
@[provision "30/2", term "認可" en "authority to authorize a company split"]
def «第三十条第二項の認可の権限» : Ref «権限» := named% "銀行法第三十条第二項の認可"

/-- 第三項: 事業の全部又は一部の譲渡又は譲受けを認可する権限。 -/
@[provision "30/3", term "認可" en "authority to authorize a transfer or acquisition of business"]
def «第三十条第三項の認可の権限» : Ref «権限» := named% "銀行法第三十条第三項の認可"

/-! ### 第二項 会社分割 -/

/-- 第二項: 政令で定める会社分割（銀行法施行令第六条: 同条各号の業務のみに係るもの）。 -/
@[provision "30/2", term "政令で定めるもの" en "one specified by Cabinet Order (company split)" status "delegated"]
def «第三十条第二項の政令で定める会社分割» (w : «第三十条の会社分割等の事実»)
    («会社分割» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «銀行法施行令».«認可を要しない会社分割等» w.«to第六条の事実» «会社分割»

instance (w : «第三十条の会社分割等の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第二項の政令で定める会社分割» w x) := by
  unfold «第三十条第二項の政令で定める会社分割»; infer_instance

/-- 第二項: 銀行を当事者とする会社分割（政令で定めるものを除く。）。内閣総理大臣の認可を要する。 -/
@[provision "30/2", term "銀行を当事者とする会社分割は、政令で定めるものを除き" en "a company split to which a bank is a party, excluding one specified by Cabinet Order"]
def «第三十条第二項の認可を要する会社分割» (w : «第三十条の会社分割等の事実»)
    («会社分割» : Ref «銀行法施行令».«会社分割等») : Prop :=
  w.«会社分割等の別» «会社分割» = .«会社分割» ∧
  (∃ p ∈ w.«会社分割の当事者である会社» «会社分割», «銀行» w.«to銀行の事実» p) ∧
  ¬ «第三十条第二項の政令で定める会社分割» w «会社分割»

instance (w : «第三十条の会社分割等の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第二項の認可を要する会社分割» w x) := by
  unfold «第三十条第二項の認可を要する会社分割»; infer_instance

/-- 第二項: 当該会社分割について内閣総理大臣の認可を受けた。 -/
@[provision "30/2", term "内閣総理大臣の認可を受け" en "receives the authorization of the Prime Minister"]
def «第三十条第二項の認可を受けた» (w : «第三十条の会社分割等の事実»)
    («会社分割» : Ref «銀行法施行令».«会社分割等») : Prop :=
  w.«第三十条第二項の内閣総理大臣の認可を受けた» «会社分割» = true

instance (w : «第三十条の会社分割等の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第二項の認可を受けた» w x) := by
  unfold «第三十条第二項の認可を受けた»; infer_instance

/-- 第二項: 銀行を当事者とする会社分割は、政令で定めるものを除き、内閣総理大臣の認可を受けなければ、
その効力を生じない。 -/
@[provision "30/2", term "銀行を当事者とする会社分割は、政令で定めるものを除き、内閣総理大臣の認可を受けなければ、その効力を生じない" en "a company split to which a bank is a party, except one specified by Cabinet Order, does not take effect without the authorization of the Prime Minister"]
def «第三十条第二項_会社分割の効力が生じない» (w : «第三十条の会社分割等の事実»)
    («会社分割» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第三十条第二項の認可を要する会社分割» w «会社分割» ∧ ¬ «第三十条第二項の認可を受けた» w «会社分割»

instance (w : «第三十条の会社分割等の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第二項_会社分割の効力が生じない» w x) := by
  unfold «第三十条第二項_会社分割の効力が生じない»; infer_instance

/-! ### 第三項 事業の譲渡又は譲受け -/

/-- 第三項: 銀行を当事者とする事業の全部又は一部の譲渡又は譲受け（譲り渡す者又は譲り受ける者が銀行）。 -/
@[provision "30/3", term "銀行を当事者とする事業の全部又は一部の譲渡又は譲受け" en "a transfer or acquisition of all or part of a business to which a bank is a party"]
def «第三十条第三項の銀行を当事者とする事業の譲渡又は譲受け» (w : «第三十条の会社分割等の事実»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  w.«会社分割等の別» «事業の譲渡又は譲受け» = .«事業の譲渡又は譲受け» ∧
  («銀行» w.«to銀行の事実» (w.«事業を譲り渡す者» «事業の譲渡又は譲受け») ∨
    «銀行» w.«to銀行の事実» (w.«事業を譲り受ける者» «事業の譲渡又は譲受け»))

instance (w : «第三十条の会社分割等の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第三項の銀行を当事者とする事業の譲渡又は譲受け» w x) := by
  unfold «第三十条第三項の銀行を当事者とする事業の譲渡又は譲受け»; infer_instance

/-- 第三項: 政令で定める事業の譲渡又は譲受け（銀行法施行令第六条: 同条各号の業務のみに係るもの）。 -/
@[provision "30/3", term "政令で定めるもの" en "one specified by Cabinet Order (transfer or acquisition of a business)" status "delegated"]
def «第三十条第三項の政令で定める事業の譲渡又は譲受け» (w : «第三十条の会社分割等の事実»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «銀行法施行令».«認可を要しない会社分割等» w.«to第六条の事実» «事業の譲渡又は譲受け»

instance (w : «第三十条の会社分割等の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第三項の政令で定める事業の譲渡又は譲受け» w x) := by
  unfold «第三十条第三項の政令で定める事業の譲渡又は譲受け»; infer_instance

/-- 第三項: 銀行を当事者とする事業の全部又は一部の譲渡又は譲受け（政令で定めるものを除く。）。
内閣総理大臣の認可を要する。 -/
@[provision "30/3", term "銀行を当事者とする事業の全部又は一部の譲渡又は譲受けは、政令で定めるものを除き" en "a transfer or acquisition of all or part of a business to which a bank is a party, excluding one specified by Cabinet Order"]
def «第三十条第三項の認可を要する事業の譲渡又は譲受け» (w : «第三十条の会社分割等の事実»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第三十条第三項の銀行を当事者とする事業の譲渡又は譲受け» w «事業の譲渡又は譲受け» ∧
  ¬ «第三十条第三項の政令で定める事業の譲渡又は譲受け» w «事業の譲渡又は譲受け»

instance (w : «第三十条の会社分割等の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第三項の認可を要する事業の譲渡又は譲受け» w x) := by
  unfold «第三十条第三項の認可を要する事業の譲渡又は譲受け»; infer_instance

/-- 第三項: 当該譲渡又は譲受けについて内閣総理大臣の認可を受けた。 -/
@[provision "30/3", term "内閣総理大臣の認可を受け" en "receives the authorization of the Prime Minister"]
def «第三十条第三項の認可を受けた» (w : «第三十条の会社分割等の事実»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  w.«第三十条第三項の内閣総理大臣の認可を受けた» «事業の譲渡又は譲受け» = true

instance (w : «第三十条の会社分割等の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第三項の認可を受けた» w x) := by
  unfold «第三十条第三項の認可を受けた»; infer_instance

/-- 第三項: 銀行を当事者とする事業の全部又は一部の譲渡又は譲受けは、政令で定めるものを除き、
内閣総理大臣の認可を受けなければ、その効力を生じない。 -/
@[provision "30/3", term "銀行を当事者とする事業の全部又は一部の譲渡又は譲受けは、政令で定めるものを除き、内閣総理大臣の認可を受けなければ、その効力を生じない" en "a transfer or acquisition of all or part of a business to which a bank is a party, except one specified by Cabinet Order, does not take effect without the authorization of the Prime Minister"]
def «第三十条第三項_事業の譲渡又は譲受けの効力が生じない» (w : «第三十条の会社分割等の事実»)
    («事業の譲渡又は譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第三十条第三項の認可を要する事業の譲渡又は譲受け» w «事業の譲渡又は譲受け» ∧
  ¬ «第三十条第三項の認可を受けた» w «事業の譲渡又は譲受け»

instance (w : «第三十条の会社分割等の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第三項_事業の譲渡又は譲受けの効力が生じない» w x) := by
  unfold «第三十条第三項_事業の譲渡又は譲受けの効力が生じない»; infer_instance

/-! ## 第四項 信用金庫等からの事業の譲受け（独占禁止法第十六条の適用） -/

-- PLACEHOLDER 326AC1000000238:2 «第三十条第四項の協同組織金融機関の別».«信用金庫又は信用金庫連合会»
-- PLACEHOLDER 324AC0000000183:2 «第三十条第四項の協同組織金融機関の別».«信用協同組合又は信用協同組合連合会»
-- PLACEHOLDER 328AC0100000227:3 «第三十条第四項の協同組織金融機関の別».«労働金庫又は労働金庫連合会»
/-- 第四項: その者が信用金庫、信用協同組合若しくは労働金庫又はこれらの法人をもつて組織する連合会であるかの別
（互いに排他的である。それぞれ信用金庫法・協同組合による金融事業に関する法律・労働金庫法による。同法が
符号化されるまでは入力とする。）。 -/
@[provision "30/4", term "信用金庫、信用協同組合又は労働金庫（これらの法人をもつて組織する連合会を含む" en "shinkin bank, credit cooperative or labour bank (including federations of them)" status "external"]
inductive «第三十条第四項の協同組織金融機関の別» where
  /-- 信用金庫又は信用金庫連合会（信用金庫法）。 -/
  | «信用金庫又は信用金庫連合会»
  /-- 信用協同組合又は信用協同組合連合会（協同組合による金融事業に関する法律）。 -/
  | «信用協同組合又は信用協同組合連合会»
  /-- 労働金庫又は労働金庫連合会（労働金庫法）。 -/
  | «労働金庫又は労働金庫連合会»
  deriving Repr, DecidableEq
attribute [provision "30/4", term "信用金庫" context "銀行が信用金庫、" en "shinkin bank (including a federation of shinkin banks)"] «銀行法».«第三十条第四項の協同組織金融機関の別».«信用金庫又は信用金庫連合会»
attribute [provision "30/4", term "信用協同組合" en "credit cooperative (including a federation of credit cooperatives)"] «銀行法».«第三十条第四項の協同組織金融機関の別».«信用協同組合又は信用協同組合連合会»
attribute [provision "30/4", term "労働金庫" en "labour bank (including a federation of labour banks)"] «銀行法».«第三十条第四項の協同組織金融機関の別».«労働金庫又は労働金庫連合会»

/-- 第四項: 独占禁止法第十六条の適用に必要な、信用金庫等からの事業の譲受けとその当事者に関する事実。
銀行が信用金庫等から事業を譲り受ける場合に限つて問う。 -/
@[provision "30/4", situation]
structure «第三十条第四項の事実» extends «第三十条の会社分割等の事実», «人及び法人の事実» where
  /-- その者が信用金庫、信用協同組合若しくは労働金庫又はこれらの連合会であるかの別（そのいずれでもなければ
  `none`）。 -/
  «協同組織金融機関の別» : Ref «民法».«人» → Option «第三十条第四項の協同組織金融機関の別»
  /-- 独占禁止法第十六条第一項第一号・第二項第二号: 譲り受ける事業の一部が、譲り渡す信用金庫等の事業の重要部分で
  あるか（評価を要する。事業の一部の譲受けである場合に限つて問う。）。 -/
  «譲り受ける一部が信用金庫等の事業の重要部分である» : Ref «銀行法施行令».«会社分割等» → Bool
  /-- 独占禁止法第十六条第一項: 当該譲受けをすることにより、一定の取引分野における競争を実質的に制限することとなるか
  （評価を要する。）。 -/
  «信用金庫等の事業の譲受けにより一定の取引分野における競争を実質的に制限することとなる» :
    Ref «銀行法施行令».«会社分割等» → Bool
  /-- 独占禁止法第十六条第一項: 不公正な取引方法（同法第二条第九項。未符号化）により当該譲受けをするか。 -/
  «不公正な取引方法により信用金庫等の事業の譲受けをする» : Ref «銀行法施行令».«会社分割等» → Bool
  /-- 独占禁止法第十六条第二項: その者（事業を譲り受ける会社）に係る国内売上高合計額が、二百億円を下回らない範囲内に
  おいて政令で定める金額を超えるか（同法施行令が定める。）。 -/
  «国内売上高合計額が政令で定める金額を超える» : Ref «民法».«人» → Bool
  /-- 独占禁止法第十六条第二項第一号: その者（事業を譲り渡す信用金庫等）の国内売上高が、三十億円を下回らない範囲内に
  おいて政令で定める金額を超えるか（事業の全部の譲受けである場合に限つて問う。）。 -/
  «国内売上高が政令で定める金額を超える» : Ref «民法».«人» → Bool
  /-- 独占禁止法第十六条第二項第二号: 譲受けの対象部分に係る国内売上高が、三十億円を下回らない範囲内において政令で
  定める金額を超えるか（事業の重要部分の譲受けである場合に限つて問う。）。 -/
  «信用金庫等からの譲受けの対象部分に係る国内売上高が政令で定める金額を超える» :
    Ref «銀行法施行令».«会社分割等» → Bool
  /-- 独占禁止法第十六条第二項ただし書: 譲受けをしようとする会社と譲渡をしようとする者が同一の企業結合集団（同法
  第十条第二項。未符号化）に属するか。 -/
  «同一の企業結合集団に属する» :
    («譲受けをしようとする会社» : Ref «民法».«人») → («譲渡をしようとする者» : Ref «民法».«人») → Bool
  /-- 信用金庫等の事業の譲受けをする日。 -/
  «信用金庫等の事業の譲受けをする日» : Ref «銀行法施行令».«会社分割等» → Date
  /-- 独占禁止法第十六条第二項: 事業等の譲受けに関する計画を公正取引委員会に届け出た日。届け出ていなければ none。 -/
  «信用金庫等の事業の譲受けに関する計画を公正取引委員会に届け出た日» :
    Ref «銀行法施行令».«会社分割等» → Option Date
attribute [provision "30/4", term "信用金庫、信用協同組合又は労働金庫（これらの法人をもつて組織する連合会を含む。以下この章において「信用金庫等」という" en "which of shinkin bank, credit cooperative or labour bank (or their federation) the person is; \"shinkin banks, etc.\""] «銀行法».«第三十条第四項の事実».«協同組織金融機関の別»
attribute [provision "30/4", term "事業の全部又は一部を譲り受ける" en "(the date on which the bank) acquires all or part of the business"] «銀行法».«第三十条第四項の事実».«信用金庫等の事業の譲受けをする日»
attribute [provision "30/4", applies "322AC0000000054:16/1/1" reading "他の会社" "当該信用金庫等", term "重要部分" en "substantial part (of the business of the shinkin bank, etc.)" status "open"] «銀行法».«第三十条第四項の事実».«譲り受ける一部が信用金庫等の事業の重要部分である»
attribute [provision "30/4", applies "322AC0000000054:16/1" reading "他の会社" "当該信用金庫等", term "一定の取引分野における競争を実質的に制限することとなる" en "would substantially restrain competition in a particular field of trade" status "open"] «銀行法».«第三十条第四項の事実».«信用金庫等の事業の譲受けにより一定の取引分野における競争を実質的に制限することとなる»
-- PLACEHOLDER 322AC0000000054:2/9 «第三十条第四項の事実».«不公正な取引方法により信用金庫等の事業の譲受けをする»
attribute [provision "30/4", applies "322AC0000000054:16/1" reading "他の会社" "当該信用金庫等", term "不公正な取引方法により" en "by unfair trade practices" status "external"] «銀行法».«第三十条第四項の事実».«不公正な取引方法により信用金庫等の事業の譲受けをする»
attribute [provision "30/4", applies "322AC0000000054:16/2" reading "他の会社" "当該信用金庫等", term "その会社に係る国内売上高合計額が二百億円を下回らない範囲内において政令で定める金額を超える" en "the total domestic sales of the company exceed the amount specified by Cabinet Order within a range of not less than twenty billion yen" status "delegated"] «銀行法».«第三十条第四項の事実».«国内売上高合計額が政令で定める金額を超える»
attribute [provision "30/4", applies "322AC0000000054:16/2/1" reading "他の会社" "当該信用金庫等", term "国内売上高が三十億円を下回らない範囲内において政令で定める金額を超える" en "whose domestic sales exceed the amount specified by Cabinet Order within a range of not less than three billion yen" status "delegated"] «銀行法».«第三十条第四項の事実».«国内売上高が政令で定める金額を超える»
attribute [provision "30/4", applies "322AC0000000054:16/2/2" reading "他の会社" "当該信用金庫等", term "当該譲受けの対象部分に係る国内売上高が三十億円を下回らない範囲内において政令で定める金額を超える" en "the domestic sales of the acquired part exceed the amount specified by Cabinet Order within a range of not less than three billion yen" status "delegated"] «銀行法».«第三十条第四項の事実».«信用金庫等からの譲受けの対象部分に係る国内売上高が政令で定める金額を超える»
-- PLACEHOLDER 322AC0000000054:10/2 «第三十条第四項の事実».«同一の企業結合集団に属する»
attribute [provision "30/4", applies "322AC0000000054:16/2" reading "他の会社" "当該信用金庫等", term "事業等の譲受けをしようとする会社及び当該事業等の譲渡をしようとする会社が同一の企業結合集団に属する" en "the company intending to acquire the business, etc. and the company intending to transfer it belong to the same combined group" status "external"] «銀行法».«第三十条第四項の事実».«同一の企業結合集団に属する»
attribute [provision "30/4", applies "322AC0000000054:16/2" reading "他の会社" "当該信用金庫等", term "事業又は事業上の固定資産（以下この条において「事業等」という。）の譲受けに関する計画を公正取引委員会に届け出" en "notified the plan for the acquisition of the business, etc. to the Japan Fair Trade Commission (its date)"] «銀行法».«第三十条第四項の事実».«信用金庫等の事業の譲受けに関する計画を公正取引委員会に届け出た日»

/-- 第四項: 「信用金庫等」とは、信用金庫、信用協同組合又は労働金庫（これらの法人をもつて組織する
連合会を含む。）をいう（この章において同じ。）。 -/
@[provision "30/4", term "信用金庫、信用協同組合又は労働金庫（これらの法人をもつて組織する連合会を含む。以下この章において「信用金庫等」という" en "shinkin bank, credit cooperative or labour bank (including federations of them; \"shinkin banks, etc.\" in this Chapter)"]
def «信用金庫等» (w : «第三十条第四項の事実») (p : Ref «民法».«人») : Prop :=
  (w.«協同組織金融機関の別» p).isSome = true

instance (w : «第三十条第四項の事実») (p : Ref «民法».«人») : Decidable («信用金庫等» w p) := by
  unfold «信用金庫等»; infer_instance

/-- 第四項: 銀行が信用金庫等から事業の全部又は一部を譲り受ける場合においては、当該信用金庫等を会社とみなして、
独占禁止法第十六条（事業の譲受け等の制限）及び同条に係る同法の規定を適用する（その適用。適用される規定は
`applies` を持つ定義が符号化する。）。 -/
@[provision "30/4", term "銀行が信用金庫、信用協同組合又は労働金庫（これらの法人をもつて組織する連合会を含む。以下この章において「信用金庫等」という。）から事業の全部又は一部を譲り受ける場合においては、当該信用金庫等を会社とみなして、私的独占の禁止及び公正取引の確保に関する法律（昭和二十二年法律第五十四号）第十六条（事業の譲受け等の制限）及び同条に係る同法の規定を適用する" en "where a bank acquires all or part of the business from a shinkin bank, etc., the shinkin bank, etc. is deemed a company and Article 16 of the Antimonopoly Act and the provisions of that Act related to it apply", entity]
structure «第三十条第四項の適用» where
  deriving Repr, DecidableEq

/-- 第四項: 銀行が信用金庫等から事業の全部又は一部を譲り受ける場合。この場合は、当該信用金庫等を会社と
みなして、独占禁止法第十六条及び同条に係る同法の規定を適用する。 -/
@[provision "30/4", term "銀行が信用金庫、信用協同組合又は労働金庫（これらの法人をもつて組織する連合会を含む。以下この章において「信用金庫等」という。）から事業の全部又は一部を譲り受ける場合においては" en "where a bank acquires all or part of the business from a shinkin bank, etc."]
def «第三十条第四項の場合» (w : «第三十条第四項の事実») («事業の譲受け» : Ref «銀行法施行令».«会社分割等») :
    Prop :=
  w.«会社分割等の別» «事業の譲受け» = .«事業の譲渡又は譲受け» ∧
  «銀行» w.«to銀行の事実» (w.«事業を譲り受ける者» «事業の譲受け») ∧
  «信用金庫等» w (w.«事業を譲り渡す者» «事業の譲受け»)

instance (w : «第三十条第四項の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第四項の場合» w x) := by
  unfold «第三十条第四項の場合»; infer_instance

/-- 第四項（独占禁止法第十六条第一項第一号の適用）: 銀行が、会社とみなされる当該信用金庫等の事業の全部又は
重要部分の譲受けをする。 -/
@[provision "30/4", applies "322AC0000000054:16/1/1" reading "他の会社" "当該信用金庫等", term "当該信用金庫等の事業の全部又は重要部分の譲受け"
    en "(applied Art. 16(1)(i), the shinkin bank, etc. deemed a company) acquisition of the whole or a substantial part of the business of the shinkin bank, etc."]
def «第三十条第四項_独占禁止法第十六条第一項第一号の譲受け» (w : «第三十条第四項の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第三十条第四項の場合» w «事業の譲受け» ∧
  «会社» w.«to人及び法人の事実» (w.«事業を譲り受ける者» «事業の譲受け») ∧
  (w.«譲渡又は譲受けの対象となる事業の範囲» «事業の譲受け» = .«全部» ∨
    (w.«譲渡又は譲受けの対象となる事業の範囲» «事業の譲受け» = .«一部» ∧
      w.«譲り受ける一部が信用金庫等の事業の重要部分である» «事業の譲受け» = true))

instance (w : «第三十条第四項の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第四項_独占禁止法第十六条第一項第一号の譲受け» w x) := by
  unfold «第三十条第四項_独占禁止法第十六条第一項第一号の譲受け»; infer_instance

/-- 第四項（独占禁止法第十六条第一項の適用）: 会社（銀行）は、当該信用金庫等の事業の全部又は重要部分の譲受けを
することにより一定の取引分野における競争を実質的に制限することとなる場合には当該譲受けをしてはならず、及び
不公正な取引方法により当該譲受けをしてはならない。この定義は、当該譲受けが禁止されるものに当たることをいう。 -/
@[provision "30/4", applies "322AC0000000054:16/1" reading "他の会社" "当該信用金庫等",
    term "会社は、次に掲げる行為をすることにより、一定の取引分野における競争を実質的に制限することとなる場合には、当該行為をしてはならず、及び不公正な取引方法により次に掲げる行為をしてはならない"
    en "(applied Art. 16(1), the shinkin bank, etc. deemed a company) a company must not acquire the business where it would substantially restrain competition in a particular field of trade, nor by unfair trade practices"]
def «第三十条第四項_独占禁止法第十六条第一項により禁止される譲受け» (w : «第三十条第四項の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第三十条第四項_独占禁止法第十六条第一項第一号の譲受け» w «事業の譲受け» ∧
  (w.«信用金庫等の事業の譲受けにより一定の取引分野における競争を実質的に制限することとなる» «事業の譲受け» = true ∨
    w.«不公正な取引方法により信用金庫等の事業の譲受けをする» «事業の譲受け» = true)

instance (w : «第三十条第四項の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第四項_独占禁止法第十六条第一項により禁止される譲受け» w x) := by
  unfold «第三十条第四項_独占禁止法第十六条第一項により禁止される譲受け»; infer_instance

/-- 第四項（独占禁止法第十六条第二項第一号の適用）: 国内売上高が政令で定める金額を超える当該信用金庫等の事業の
全部の譲受けをしようとする場合。 -/
@[provision "30/4", applies "322AC0000000054:16/2/1" reading "他の会社" "当該信用金庫等",
    term "国内売上高が三十億円を下回らない範囲内において政令で定める金額を超える当該信用金庫等の事業の全部の譲受けをしようとする場合"
    en "(applied Art. 16(2)(i)) where it intends to acquire the whole of the business of the shinkin bank, etc. whose domestic sales exceed the amount specified by Cabinet Order"]
def «第三十条第四項_独占禁止法第十六条第二項第一号に該当する» (w : «第三十条第四項の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第三十条第四項の場合» w «事業の譲受け» ∧
  w.«譲渡又は譲受けの対象となる事業の範囲» «事業の譲受け» = .«全部» ∧
  w.«国内売上高が政令で定める金額を超える» (w.«事業を譲り渡す者» «事業の譲受け») = true

instance (w : «第三十条第四項の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第四項_独占禁止法第十六条第二項第一号に該当する» w x) := by
  unfold «第三十条第四項_独占禁止法第十六条第二項第一号に該当する»; infer_instance

/-- 第四項（独占禁止法第十六条第二項第二号の適用）: 当該信用金庫等の事業の重要部分の譲受けをしようとする場合で
あつて、当該譲受けの対象部分に係る国内売上高が政令で定める金額を超えるとき（事業上の固定資産の譲受けは、第四項
の事業の譲受けに当たらない。）。 -/
@[provision "30/4", applies "322AC0000000054:16/2/2" reading "他の会社" "当該信用金庫等",
    term "当該信用金庫等の事業の重要部分又は事業上の固定資産の全部若しくは重要部分の譲受けをしようとする場合であつて、当該譲受けの対象部分に係る国内売上高が三十億円を下回らない範囲内において政令で定める金額を超えるとき"
    en "(applied Art. 16(2)(ii)) where it intends to acquire a substantial part of the business of the shinkin bank, etc. and the domestic sales of the acquired part exceed the amount specified by Cabinet Order"]
def «第三十条第四項_独占禁止法第十六条第二項第二号に該当する» (w : «第三十条第四項の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第三十条第四項の場合» w «事業の譲受け» ∧
  w.«譲渡又は譲受けの対象となる事業の範囲» «事業の譲受け» = .«一部» ∧
  w.«譲り受ける一部が信用金庫等の事業の重要部分である» «事業の譲受け» = true ∧
  w.«信用金庫等からの譲受けの対象部分に係る国内売上高が政令で定める金額を超える» «事業の譲受け» = true

instance (w : «第三十条第四項の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第四項_独占禁止法第十六条第二項第二号に該当する» w x) := by
  unfold «第三十条第四項_独占禁止法第十六条第二項第二号に該当する»; infer_instance

/-- 第四項（独占禁止法第十六条第二項各号の適用）: 第一号又は第二号に該当する。 -/
@[provision "30/4", applies "322AC0000000054:16/2" reading "他の会社" "当該信用金庫等", term "次の各号のいずれかに該当する場合"
    en "(applied Art. 16(2)) where it falls under any of the items"]
def «第三十条第四項_独占禁止法第十六条第二項各号に該当する» (w : «第三十条第四項の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  «第三十条第四項_独占禁止法第十六条第二項第一号に該当する» w «事業の譲受け» ∨
  «第三十条第四項_独占禁止法第十六条第二項第二号に該当する» w «事業の譲受け»

instance (w : «第三十条第四項の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第四項_独占禁止法第十六条第二項各号に該当する» w x) := by
  unfold «第三十条第四項_独占禁止法第十六条第二項各号に該当する»; infer_instance

/-- 第四項（独占禁止法第十六条第二項の適用）: 会社（銀行）であつて国内売上高合計額が政令で定める金額を超えるものは、
同項各号のいずれかに該当する場合には、公正取引委員会規則で定めるところにより、あらかじめ事業等の譲受けに関する
計画を公正取引委員会に届け出なければならない。ただし、当該銀行と当該信用金庫等が同一の企業結合集団に属する場合は、
この限りでない。義務を負うのは譲り受ける銀行であり、公正取引委員会に対して負う。 -/
@[provision "30/4", applies "322AC0000000054:16/2" reading "他の会社" "当該信用金庫等",
    term "会社であつて、その会社に係る国内売上高合計額が二百億円を下回らない範囲内において政令で定める金額を超えるものは、次の各号のいずれかに該当する場合には、公正取引委員会規則で定めるところにより、あらかじめ事業又は事業上の固定資産（以下この条において「事業等」という。）の譲受けに関する計画を公正取引委員会に届け出なければならない。ただし、事業等の譲受けをしようとする会社及び当該事業等の譲渡をしようとする会社が同一の企業結合集団に属する場合は、この限りでない"
    en "(applied Art. 16(2), the shinkin bank, etc. deemed a company) duty to notify the plan for the acquisition to the Japan Fair Trade Commission in advance, unless both belong to the same combined group"]
def «第三十条第四項_独占禁止法第十六条第二項の届出義務» (w : «第三十条第四項の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第三十条第四項_独占禁止法第十六条第二項各号に該当する» w «事業の譲受け» ∧
      «会社» w.«to人及び法人の事実» (w.«事業を譲り受ける者» «事業の譲受け») ∧
      w.«国内売上高合計額が政令で定める金額を超える» (w.«事業を譲り受ける者» «事業の譲受け») = true ∧
      ¬ (w.«同一の企業結合集団に属する» (w.«事業を譲り受ける者» «事業の譲受け»)
        (w.«事業を譲り渡す者» «事業の譲受け») = true) then
    some { obligor := .person (w.«事業を譲り受ける者» «事業の譲受け»)
           owedTo := .organ «私的独占の禁止及び公正取引の確保に関する法律».«公正取引委員会»
           deadline := .inAdvanceOf (w.«信用金庫等の事業の譲受けをする日» «事業の譲受け») }
  else none

/-- 第四項（独占禁止法第十六条第二項の適用）: 届出義務が生ずる場合に、譲受けの日までに計画を公正取引委員会に
届け出た（届出義務の関数であり、それ自身の span を持たない。）。 -/
@[provision "30/4"]
def «第三十条第四項_独占禁止法第十六条第二項の届出義務を満たす» (w : «第三十条第四項の事実»)
    («事業の譲受け» : Ref «銀行法施行令».«会社分割等») : Prop :=
  ∀ d ∈ («第三十条第四項_独占禁止法第十六条第二項の届出義務» w «事業の譲受け»).toList,
    ∃ f ∈ (w.«信用金庫等の事業の譲受けに関する計画を公正取引委員会に届け出た日» «事業の譲受け»).toList,
      d.deadline.metBy f false = true

instance (w : «第三十条第四項の事実») (x : Ref «銀行法施行令».«会社分割等») :
    Decidable («第三十条第四項_独占禁止法第十六条第二項の届出義務を満たす» w x) := by
  unfold «第三十条第四項_独占禁止法第十六条第二項の届出義務を満たす»; infer_instance

/-! ## 第三十条の事実 -/

/-- 第三十条のすべての規定が読む事実（後続の条は、必要な部分の状況又はこれを拡張する。）。 -/
@[provision "30", situation]
structure «第三十条の事実» extends «第三十条第一項の合併の事実», «第三十条第四項の事実»

end «銀行法»
