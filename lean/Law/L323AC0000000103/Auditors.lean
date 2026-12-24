import Horei
import Law.L129AC0000000089.Persons
import Law.L322AC0000000005.Organs

/-!
# 公認会計士法 — 第一条の三（定義）、第二条（公認会計士の業務）、第十六条の二（外国で資格を有する者の特例）、第十七条（登録の義務）

他の法令（銀行法、銀行法施行規則）は、書類の監査又は証明をした者が公認会計士（外国公認会計士を含む。）又は監査法人で
あるかを問う。その用語を定める本法の条文のうち、第一条の三、第二条、第十六条の二及び第十七条をここに符号化する。

* 他の法令が問う事実は `«監査人の事実»`（第十七条の登録、第十六条の二第一項の外国公認会計士名簿への登録、第一条の三
  第三項の監査法人の要件）に束ね、他の法令の状況はこれを `extends` して `«公認会計士»` `«外国公認会計士»` `«監査法人»`
  を呼ぶ。各条のその他の事実は条ごとの状況（`«第一条の三の事実»` `«第二条の事実»` `«第十六条の二の事実»`）が持ち、
  これらは `«監査人の事実»` を `extends` する。
* 第十七条第一項は、公認会計士となるには登録を受けなければならないと定める。登録を受けることを強制される者はいない
  （公認会計士とならない自由がある。）ので、これは公認会計士であることの要件として符号化し、義務（`Option Duty`）とは
  しない。
* 第十六条の二第六項が準用する第十八条の二から第二十条まで、第二十一条（第一項を除く。）、第二十二条、第二十四条から
  第三十四条の二まで及び第四十九条は未符号化であり、準用は一の実体として置くにとどめる。第十六条の二第一項の第四条
  各号、同条第五項第一号の第二十一条第一項各号、第一条の三第七項の第三十四条の三十五第一項も未符号化であり、該当
  するか（届出をしたか）を事実として問う。
-/

open Horei

namespace «公認会計士法»

instrument "323AC0000000103" "323AC0000000103_20261130_505AC0000000080" "法律" "公認会計士法"

/-! ## 他の法令が問う事実 -/

/-- 第十七条第一項の事実（人ごと）: 公認会計士となる資格と公認会計士名簿への登録。 -/
@[provision "17/1", situation]
structure «第十七条の事実» where
  /-- その者が公認会計士となる資格を有するか。 -/
  «公認会計士となる資格を有する» : Ref «民法».«人» → Bool
  /-- その者が公認会計士名簿に氏名、生年月日、事務所又は勤務先その他の内閣府令で定める事項の登録を受けたか。 -/
  «公認会計士名簿への登録を受けた» : Ref «民法».«人» → Bool
attribute [provision "17/1", term "公認会計士となる資格を有する" en "has the qualification to become a certified public accountant"] «公認会計士法».«第十七条の事実».«公認会計士となる資格を有する»
attribute [provision "17/1", term "公認会計士名簿に、氏名、生年月日、事務所又は勤務先その他の内閣府令で定める事項の登録（以下この章において単に「登録」という。）を受け" en "has received registration of name, date of birth, office or place of work and other matters specified by Cabinet Office Order in the certified public accountant register"] «公認会計士法».«第十七条の事実».«公認会計士名簿への登録を受けた»

/-- 第十六条の二第一項の登録の事実（人ごと）: 日本公認会計士協会による外国公認会計士名簿への登録。 -/
@[provision "16_2/1", situation]
structure «第十六条の二第一項の登録の事実» where
  /-- その者が日本公認会計士協会による外国公認会計士名簿への登録を受けたか。 -/
  «外国公認会計士名簿への登録を受けた» : Ref «民法».«人» → Bool
attribute [provision "16_2/1", term "日本公認会計士協会による外国公認会計士名簿への登録を受け" actor "日本公認会計士協会" en "has received registration in the foreign certified public accountant register by the Japanese Institute of Certified Public Accountants"] «公認会計士法».«第十六条の二第一項の登録の事実».«外国公認会計士名簿への登録を受けた»

/-- 第一条の三第三項の事実（人ごと）: 監査法人の要件。 -/
@[provision "1_3/3", situation]
structure «第一条の三第三項の事実» where
  /-- その者（法人）が次条第一項の業務を組織的に行うことを目的とするか。 -/
  «次条第一項の業務を組織的に行うことを目的とする» : Ref «民法».«人» → Bool
  /-- その者が公認会計士法に基づき設立された法人であるか。 -/
  «公認会計士法に基づき設立された法人である» : Ref «民法».«人» → Bool
attribute [provision "1_3/3", term "次条第一項の業務を組織的に行うことを目的として" en "for the purpose of performing the services of paragraph (1) of the following Article in an organized manner"] «公認会計士法».«第一条の三第三項の事実».«次条第一項の業務を組織的に行うことを目的とする»
attribute [provision "1_3/3", term "この法律に基づき設立された法人" en "a juridical person established under this Act"] «公認会計士法».«第一条の三第三項の事実».«公認会計士法に基づき設立された法人である»

/-- 監査人に関する事実（人ごと）: 他の法令の規律は、ある者が公認会計士、外国公認会計士又は監査法人であるかを
この状況で問い、自らは問わない（その状況がこれを `extends` する。）。 -/
@[provision "17", situation]
structure «監査人の事実» extends «第十七条の事実», «第十六条の二第一項の登録の事実», «第一条の三第三項の事実» where

/-! ## 第十七条（登録の義務） -/

/-- 第十七条第一項: 公認会計士となる資格を有する者が、公認会計士となるには、公認会計士名簿に登録を受けなければ
ならない。公認会計士である（資格を有し、登録を受けた）。 -/
@[provision "17/1", term "公認会計士となる資格を有する者が、公認会計士となるには、公認会計士名簿に、氏名、生年月日、事務所又は勤務先その他の内閣府令で定める事項の登録（以下この章において単に「登録」という。）を受けなければならない" en "a person qualified to become a certified public accountant must, to become one, be registered in the certified public accountant register"]
def «公認会計士» (w : «監査人の事実») («者» : Ref «民法».«人») : Prop :=
  w.«公認会計士となる資格を有する» «者» = true ∧ w.«公認会計士名簿への登録を受けた» «者» = true

instance (w : «監査人の事実») (a : Ref «民法».«人») : Decidable («公認会計士» w a) := by
  unfold «公認会計士»; infer_instance

/-! ## 第一条の三（定義） -/

/-- 第一条の三第一項の書類（財産目録、貸借対照表、損益計算書その他財務に関する書類、又はこれらの作成に代えて作成した
電磁的記録）。 -/
@[provision "1_3/1", term "書類" context "財務に関する書類" en "document", entity]
structure «書類» where
  deriving Repr, DecidableEq

/-- 第一条の三の事実: 財務書類、公表、有限責任監査法人・無限責任監査法人、特定社員、外国監査法人等。 -/
@[provision "1_3", situation]
structure «第一条の三の事実» extends «監査人の事実» where
  /-- 第一項: その書類が財産目録であるか。 -/
  «財産目録である» : Ref «書類» → Bool
  /-- 第一項: その書類が貸借対照表であるか。 -/
  «貸借対照表である» : Ref «書類» → Bool
  /-- 第一項: その書類が損益計算書であるか。 -/
  «損益計算書である» : Ref «書類» → Bool
  /-- 第一項: その書類がその他財務に関する書類であるか。 -/
  «その他財務に関する書類である» : Ref «書類» → Bool
  /-- 第一項: その記録が財産目録等の作成に代えて作成した電磁的記録であるか。 -/
  «作成に代えて作成した電磁的記録である» : Ref «書類» → Bool
  /-- 第一項: その記録が電子的方式で作られるか。 -/
  «電子的方式で作られる» : Ref «書類» → Bool
  /-- 第一項: その記録が磁気的方式で作られるか。 -/
  «磁気的方式で作られる» : Ref «書類» → Bool
  /-- 第一項: その記録がその他人の知覚によつては認識することができない方式で作られる記録であるか。 -/
  «その他人の知覚によつては認識することができない方式で作られる記録である» : Ref «書類» → Bool
  /-- 第一項: その記録が電子計算機による情報処理の用に供されるか。 -/
  «電子計算機による情報処理の用に供される» : Ref «書類» → Bool
  /-- 第二項: その者が公告をするか。 -/
  «公告をする» : Ref «民法».«人» → Bool
  /-- 第二項: その者がその他株主、債権者その他多数の者の知り得る状態に置くか。 -/
  «その他株主、債権者その他多数の者の知り得る状態に置く» : Ref «民法».«人» → Bool
  /-- 第四項: その法人の定款にその社員の全部を有限責任社員とする定めがあるか。 -/
  «その社員の全部を有限責任社員とする定款の定めがある» : Ref «民法».«人» → Bool
  /-- 第五項: その法人の定款にその社員の全部を無限責任社員とする定めがあるか。 -/
  «その社員の全部を無限責任社員とする定款の定めがある» : Ref «民法».«人» → Bool
  /-- 第六項: その監査法人の社員（全員）。 -/
  «監査法人の社員» : («当該監査法人» : Ref «民法».«人») → List (Ref «民法».«人»)
  /-- 第七項: その者が第三十四条の三十五第一項の規定による届出をしたか。 -/
  «第三十四条の三十五第一項の規定による届出をした» : Ref «民法».«人» → Bool
attribute [provision "1_3/1", term "財産目録" en "inventory of property"] «公認会計士法».«第一条の三の事実».«財産目録である»
attribute [provision "1_3/1", term "貸借対照表" en "balance sheet"] «公認会計士法».«第一条の三の事実».«貸借対照表である»
attribute [provision "1_3/1", term "損益計算書" en "profit and loss statement"] «公認会計士法».«第一条の三の事実».«損益計算書である»
attribute [provision "1_3/1", term "その他財務に関する書類" en "other documents concerning finance"] «公認会計士法».«第一条の三の事実».«その他財務に関する書類である»
attribute [provision "1_3/1", term "これらの作成に代えて電磁的記録（電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるものをいう。以下同じ。）を作成する場合における当該電磁的記録を含む" en "including an electronic or magnetic record prepared in place of preparing those documents"] «公認会計士法».«第一条の三の事実».«作成に代えて作成した電磁的記録である»
attribute [provision "1_3/1", term "電子的方式" en "electronic form"] «公認会計士法».«第一条の三の事実».«電子的方式で作られる»
attribute [provision "1_3/1", term "磁気的方式" en "magnetic form"] «公認会計士法».«第一条の三の事実».«磁気的方式で作られる»
attribute [provision "1_3/1", term "その他人の知覚によつては認識することができない方式で作られる記録" en "a record made in any other form that cannot be perceived by the human senses"] «公認会計士法».«第一条の三の事実».«その他人の知覚によつては認識することができない方式で作られる記録である»
attribute [provision "1_3/1", term "電子計算機による情報処理の用に供される" en "used for information processing by computer"] «公認会計士法».«第一条の三の事実».«電子計算機による情報処理の用に供される»
attribute [provision "1_3/2", term "公告をする" en "gives public notice"] «公認会計士法».«第一条の三の事実».«公告をする»
attribute [provision "1_3/2", term "その他株主、債権者その他多数の者の知り得る状態に置く" en "otherwise makes it available to shareholders, creditors and many other persons"] «公認会計士法».«第一条の三の事実».«その他株主、債権者その他多数の者の知り得る状態に置く»
attribute [provision "1_3/4", term "その社員の全部を有限責任社員とする定款の定めのある" en "whose articles of incorporation provide that all of its members are limited liability members"] «公認会計士法».«第一条の三の事実».«その社員の全部を有限責任社員とする定款の定めがある»
attribute [provision "1_3/5", term "その社員の全部を無限責任社員とする定款の定めのある" en "whose articles of incorporation provide that all of its members are unlimited liability members"] «公認会計士法».«第一条の三の事実».«その社員の全部を無限責任社員とする定款の定めがある»
attribute [provision "1_3/6", term "監査法人の社員" en "members of the audit firm"] «公認会計士法».«第一条の三の事実».«監査法人の社員»
attribute [provision "1_3/7", term "第三十四条の三十五第一項の規定による届出をした" en "has made the notification under Article 34-35(1)"] «公認会計士法».«第一条の三の事実».«第三十四条の三十五第一項の規定による届出をした»

/-- 第一条の三第一項括弧書: 電磁的記録（電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で
作られる記録であつて、電子計算機による情報処理の用に供されるもの）である。 -/
@[provision "1_3/1", term "電磁的記録（電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるものをいう。以下同じ。）" en "electronic or magnetic record: a record made in electronic, magnetic or any other form that cannot be perceived by the human senses and used for information processing by computer"]
def «電磁的記録» (w : «第一条の三の事実») («記録» : Ref «書類») : Prop :=
  (w.«電子的方式で作られる» «記録» = true ∨ w.«磁気的方式で作られる» «記録» = true ∨
      w.«その他人の知覚によつては認識することができない方式で作られる記録である» «記録» = true) ∧
    w.«電子計算機による情報処理の用に供される» «記録» = true

instance (w : «第一条の三の事実») (r : Ref «書類») : Decidable («電磁的記録» w r) := by
  unfold «電磁的記録»; infer_instance

/-- 第一条の三第一項: 財務書類（財産目録、貸借対照表、損益計算書その他財務に関する書類。これらの作成に代えて電磁的記録を
作成する場合における当該電磁的記録を含む。）である。 -/
@[provision "1_3/1", term "この法律において「財務書類」とは、財産目録、貸借対照表、損益計算書その他財務に関する書類（これらの作成に代えて電磁的記録（電子的方式、磁気的方式その他人の知覚によつては認識することができない方式で作られる記録であつて、電子計算機による情報処理の用に供されるものをいう。以下同じ。）を作成する場合における当該電磁的記録を含む。）をいう" en "financial documents: an inventory of property, a balance sheet, a profit and loss statement or other documents concerning finance, including an electronic or magnetic record prepared in place of them"]
def «財務書類» (w : «第一条の三の事実») («書類» : Ref «書類») : Prop :=
  w.«財産目録である» «書類» = true ∨ w.«貸借対照表である» «書類» = true ∨ w.«損益計算書である» «書類» = true ∨
    w.«その他財務に関する書類である» «書類» = true ∨
    (w.«作成に代えて作成した電磁的記録である» «書類» = true ∧ «電磁的記録» w «書類»)

instance (w : «第一条の三の事実») (d : Ref «書類») : Decidable («財務書類» w d) := by
  unfold «財務書類»; infer_instance

/-- 第一条の三第二項: 公表する（公告をすることその他株主、債権者その他多数の者の知り得る状態に置く）。 -/
@[provision "1_3/2", term "この法律において「公表する」とは、公告をすることその他株主、債権者その他多数の者の知り得る状態に置くことをいう" en "to publish: to give public notice or otherwise make it available to shareholders, creditors and many other persons"]
def «公表する» (w : «第一条の三の事実») («者» : Ref «民法».«人») : Prop :=
  w.«公告をする» «者» = true ∨ w.«その他株主、債権者その他多数の者の知り得る状態に置く» «者» = true

instance (w : «第一条の三の事実») (a : Ref «民法».«人») : Decidable («公表する» w a) := by
  unfold «公表する»; infer_instance

/-- 第一条の三第三項: 監査法人（次条第一項の業務を組織的に行うことを目的として、この法律に基づき設立された法人）である。 -/
@[provision "1_3/3", term "この法律において「監査法人」とは、次条第一項の業務を組織的に行うことを目的として、この法律に基づき設立された法人をいう" en "audit firm: a juridical person established under this Act for the purpose of performing the services of Article 2(1) in an organized manner"]
def «監査法人» (w : «監査人の事実») («者» : Ref «民法».«人») : Prop :=
  w.«次条第一項の業務を組織的に行うことを目的とする» «者» = true ∧
    w.«公認会計士法に基づき設立された法人である» «者» = true

instance (w : «監査人の事実») (a : Ref «民法».«人») : Decidable («監査法人» w a) := by
  unfold «監査法人»; infer_instance

/-- 第一条の三第四項: 有限責任監査法人（その社員の全部を有限責任社員とする定款の定めのある監査法人）である。 -/
@[provision "1_3/4", term "この法律において「有限責任監査法人」とは、その社員の全部を有限責任社員とする定款の定めのある監査法人をいう" en "limited liability audit firm: an audit firm whose articles of incorporation provide that all of its members are limited liability members"]
def «有限責任監査法人» (w : «第一条の三の事実») («者» : Ref «民法».«人») : Prop :=
  «監査法人» w.«to監査人の事実» «者» ∧ w.«その社員の全部を有限責任社員とする定款の定めがある» «者» = true

instance (w : «第一条の三の事実») (a : Ref «民法».«人») : Decidable («有限責任監査法人» w a) := by
  unfold «有限責任監査法人»; infer_instance

/-- 第一条の三第五項: 無限責任監査法人（その社員の全部を無限責任社員とする定款の定めのある監査法人）である。 -/
@[provision "1_3/5", term "この法律において「無限責任監査法人」とは、その社員の全部を無限責任社員とする定款の定めのある監査法人をいう" en "unlimited liability audit firm: an audit firm whose articles of incorporation provide that all of its members are unlimited liability members"]
def «無限責任監査法人» (w : «第一条の三の事実») («者» : Ref «民法».«人») : Prop :=
  «監査法人» w.«to監査人の事実» «者» ∧ w.«その社員の全部を無限責任社員とする定款の定めがある» «者» = true

instance (w : «第一条の三の事実») (a : Ref «民法».«人») : Decidable («無限責任監査法人» w a) := by
  unfold «無限責任監査法人»; infer_instance

/-- 第十六条の二第五項: 外国公認会計士（第一項の登録を受けた者）である。 -/
@[provision "16_2/5", term "第一項の登録を受けた者（以下「外国公認会計士」という。）" en "foreign certified public accountant: a person registered under paragraph (1)"]
def «外国公認会計士» (w : «監査人の事実») («者» : Ref «民法».«人») : Prop :=
  w.«外国公認会計士名簿への登録を受けた» «者» = true

instance (w : «監査人の事実») (a : Ref «民法».«人») : Decidable («外国公認会計士» w a) := by
  unfold «外国公認会計士»; infer_instance

/-- 第一条の三第六項: 特定社員（監査法人の社員のうち、公認会計士及び外国公認会計士以外の者）である。 -/
@[provision "1_3/6", term "この法律において「特定社員」とは、監査法人の社員のうち、公認会計士及び外国公認会計士（第十六条の二第五項に規定する外国公認会計士をいう。）以外の者をいう" en "specified member: a member of an audit firm other than a certified public accountant or a foreign certified public accountant"]
def «特定社員» (w : «第一条の三の事実») («当該監査法人» «社員» : Ref «民法».«人») : Prop :=
  «監査法人» w.«to監査人の事実» «当該監査法人» ∧ «社員» ∈ w.«監査法人の社員» «当該監査法人» ∧
    ¬ «公認会計士» w.«to監査人の事実» «社員» ∧ ¬ «外国公認会計士» w.«to監査人の事実» «社員»

instance (w : «第一条の三の事実») (f a : Ref «民法».«人») : Decidable («特定社員» w f a) := by
  unfold «特定社員»; infer_instance

/-- 第一条の三第七項: 外国監査法人等（第三十四条の三十五第一項の規定による届出をした者）である。 -/
@[provision "1_3/7", term "この法律において「外国監査法人等」とは、第三十四条の三十五第一項の規定による届出をした者をいう" en "foreign audit firm, etc.: a person who has made the notification under Article 34-35(1)"]
def «外国監査法人等» (w : «第一条の三の事実») («者» : Ref «民法».«人») : Prop :=
  w.«第三十四条の三十五第一項の規定による届出をした» «者» = true

instance (w : «第一条の三の事実») (a : Ref «民法».«人») : Decidable («外国監査法人等» w a) := by
  unfold «外国監査法人等»; infer_instance

/-! ## 第二条（公認会計士の業務） -/

/-- 第二条第一項の業（公認会計士が業とする一の業務）。 -/
@[provision "2/1", term "業" en "business", entity]
structure «業» where
  deriving Repr, DecidableEq

/-- 第二条の事実: 公認会計士の業務。 -/
@[provision "2", situation]
structure «第二条の事実» extends «監査人の事実» where
  /-- 第一項: その者が業とする業務（全部）。 -/
  «業とする» : Ref «民法».«人» → List (Ref «業»)
  /-- 第一項: その業務を他人の求めに応じて行うか。 -/
  «他人の求めに応じ» : Ref «業» → Bool
  /-- 第一項: その業務を報酬を得て行うか。 -/
  «報酬を得て» : Ref «業» → Bool
  /-- 第一項: その業務が財務書類の監査又は証明をすることであるか。 -/
  «財務書類の監査又は証明をする» : Ref «業» → Bool
  /-- 第二項: その業務を公認会計士の名称を用いて行うか。 -/
  «公認会計士の名称を用いて» : Ref «業» → Bool
  /-- 第二項: その業務が財務書類の調製をすることであるか。 -/
  «財務書類の調製をする» : Ref «業» → Bool
  /-- 第二項: その業務が財務に関する調査若しくは立案をすることであるか。 -/
  «財務に関する調査若しくは立案をする» : Ref «業» → Bool
  /-- 第二項: その業務が財務に関する相談に応ずることであるか。 -/
  «財務に関する相談に応ずる» : Ref «業» → Bool
  /-- 第二項ただし書: その業務が他の法律においてその業務を行うことが制限されている事項であるか。 -/
  «他の法律においてその業務を行うことが制限されている事項である» : Ref «業» → Bool
  /-- 第三項: その者（第一引数）が他の公認会計士又は監査法人（第二引数）の補助者として第一項の業務に従事するか。 -/
  «補助者として同項の業務に従事する» : («補助者» : Ref «民法».«人») → («他の公認会計士又は監査法人» : Ref «民法».«人») → Bool
attribute [provision "2/1", term "業とする" en "carries on as a business"] «公認会計士法».«第二条の事実».«業とする»
attribute [provision "2/1", term "他人の求めに応じ" en "at the request of others"] «公認会計士法».«第二条の事実».«他人の求めに応じ»
attribute [provision "2/1", term "報酬を得て" en "for remuneration"] «公認会計士法».«第二条の事実».«報酬を得て»
attribute [provision "2/1", term "財務書類の監査又は証明をする" en "audits or certifies financial documents"] «公認会計士法».«第二条の事実».«財務書類の監査又は証明をする»
attribute [provision "2/2", term "公認会計士の名称を用いて" en "using the title of certified public accountant"] «公認会計士法».«第二条の事実».«公認会計士の名称を用いて»
attribute [provision "2/2", term "財務書類の調製をし" en "prepares financial documents"] «公認会計士法».«第二条の事実».«財務書類の調製をする»
attribute [provision "2/2", term "財務に関する調査若しくは立案をし" en "conducts investigations or planning concerning finance"] «公認会計士法».«第二条の事実».«財務に関する調査若しくは立案をする»
attribute [provision "2/2", term "財務に関する相談に応ずる" en "gives consultation concerning finance"] «公認会計士法».«第二条の事実».«財務に関する相談に応ずる»
attribute [provision "2/2", term "他の法律においてその業務を行うことが制限されている事項" en "matters for which performing the services is restricted by other Acts"] «公認会計士法».«第二条の事実».«他の法律においてその業務を行うことが制限されている事項である»
attribute [provision "2/3", term "補助者として同項の業務に従事する" en "engages in the services of that paragraph as an assistant"] «公認会計士法».«第二条の事実».«補助者として同項の業務に従事する»

/-- 第二条第一項: 公認会計士は、他人の求めに応じ報酬を得て、財務書類の監査又は証明をすることを業とする。その業務が
公認会計士の第一項の業務である。 -/
@[provision "2/1", term "公認会計士は、他人の求めに応じ報酬を得て、財務書類の監査又は証明をすることを業とする" en "a certified public accountant carries on the business of auditing or certifying financial documents for remuneration at the request of others"]
def «第二条第一項_公認会計士の業務» (w : «第二条の事実») («公認会計士である者» : Ref «民法».«人») («業務» : Ref «業») : Prop :=
  «公認会計士» w.«to監査人の事実» «公認会計士である者» ∧ «業務» ∈ w.«業とする» «公認会計士である者» ∧
    w.«他人の求めに応じ» «業務» = true ∧ w.«報酬を得て» «業務» = true ∧
    w.«財務書類の監査又は証明をする» «業務» = true

instance (w : «第二条の事実») (a : Ref «民法».«人») (b : Ref «業») :
    Decidable («第二条第一項_公認会計士の業務» w a b) := by
  unfold «第二条第一項_公認会計士の業務»; infer_instance

/-- 第二条第二項: 公認会計士は、前項に規定する業務のほか、公認会計士の名称を用いて、他人の求めに応じ報酬を得て、財務書類の
調製をし、財務に関する調査若しくは立案をし、又は財務に関する相談に応ずることを業とすることができる。ただし、他の法律に
おいてその業務を行うことが制限されている事項については、この限りでない。 -/
@[provision "2/2", term "公認会計士は、前項に規定する業務のほか、公認会計士の名称を用いて、他人の求めに応じ報酬を得て、財務書類の調製をし、財務に関する調査若しくは立案をし、又は財務に関する相談に応ずることを業とすることができる。ただし、他の法律においてその業務を行うことが制限されている事項については、この限りでない" en "a certified public accountant may, besides the services of the preceding paragraph, carry on the business of preparing financial documents, conducting investigations or planning concerning finance, or giving consultation concerning finance, for remuneration at the request of others, using the title of certified public accountant, except for matters restricted by other Acts"]
def «第二条第二項_業とすることができる» (w : «第二条の事実») («公認会計士である者» : Ref «民法».«人») («業務» : Ref «業») : Prop :=
  «公認会計士» w.«to監査人の事実» «公認会計士である者» ∧ «業務» ∈ w.«業とする» «公認会計士である者» ∧
    w.«公認会計士の名称を用いて» «業務» = true ∧ w.«他人の求めに応じ» «業務» = true ∧ w.«報酬を得て» «業務» = true ∧
    (w.«財務書類の調製をする» «業務» = true ∨ w.«財務に関する調査若しくは立案をする» «業務» = true ∨
      w.«財務に関する相談に応ずる» «業務» = true) ∧
    w.«他の法律においてその業務を行うことが制限されている事項である» «業務» = false

instance (w : «第二条の事実») (a : Ref «民法».«人») (b : Ref «業») :
    Decidable («第二条第二項_業とすることができる» w a b) := by
  unfold «第二条第二項_業とすることができる»; infer_instance

/-- 第二条第三項: 公認会計士又は監査法人である（外国公認会計士を含まない。）。 -/
@[provision "2/3", term "公認会計士又は監査法人" en "certified public accountant or audit firm"]
def «公認会計士又は監査法人» (w : «監査人の事実») («者» : Ref «民法».«人») : Prop :=
  «公認会計士» w «者» ∨ «監査法人» w «者»

instance (w : «監査人の事実») (a : Ref «民法».«人») : Decidable («公認会計士又は監査法人» w a) := by
  unfold «公認会計士又は監査法人»; infer_instance

/-- 第二条第三項: 第一項の規定は、公認会計士が他の公認会計士又は監査法人の補助者として同項の業務に従事することを
妨げない。 -/
@[provision "2/3", term "第一項の規定は、公認会計士が他の公認会計士又は監査法人の補助者として同項の業務に従事することを妨げない" en "paragraph (1) does not preclude a certified public accountant from engaging in the services of that paragraph as an assistant to another certified public accountant or an audit firm"]
def «第二条第三項_補助者として従事することを妨げない» (w : «第二条の事実»)
    («補助者» «他の公認会計士又は監査法人» : Ref «民法».«人») : Prop :=
  «公認会計士» w.«to監査人の事実» «補助者» ∧ «公認会計士又は監査法人» w.«to監査人の事実» «他の公認会計士又は監査法人» ∧
    w.«補助者として同項の業務に従事する» «補助者» «他の公認会計士又は監査法人» = true

instance (w : «第二条の事実») (a b : Ref «民法».«人») :
    Decidable («第二条第三項_補助者として従事することを妨げない» w a b) := by
  unfold «第二条第三項_補助者として従事することを妨げない»; infer_instance

/-! ## 第十六条の二（外国で資格を有する者の特例） -/

/-- 第十六条の二第二項の公認会計士・監査審査会。 -/
@[provision "16_2/2", term "公認会計士・監査審査会" en "Certified Public Accountants and Auditing Oversight Board"]
def «公認会計士・監査審査会» : Ref «国家行政組織法».«行政機関» := named% "公認会計士・監査審査会"

/-- 第十六条の二第五項の日本公認会計士協会。 -/
@[provision "16_2/5", term "日本公認会計士協会" en "Japanese Institute of Certified Public Accountants"]
def «日本公認会計士協会» : Ref «民法».«人» := named% "日本公認会計士協会"

/-- 第十六条の二の事実: 外国で資格を有する者の特例。第一項の「第二条に規定する業務」を第二条の事実で判断する。 -/
@[provision "16_2", situation]
structure «第十六条の二の事実» extends «第二条の事実» where
  /-- 第一項: その者が外国において公認会計士の資格に相当する資格を有するか。 -/
  «外国において公認会計士の資格に相当する資格を有する» : Ref «民法».«人» → Bool
  /-- 第一項: その者が会計に関連する日本国の法令について相当の知識を有するか（判断）。 -/
  «会計に関連する日本国の法令について相当の知識を有する» : Ref «民法».«人» → Bool
  /-- 第一項: その者が内閣総理大臣による資格の承認を受けたか。 -/
  «内閣総理大臣による資格の承認を受けた» : Ref «民法».«人» → Bool
  /-- 第一項ただし書: その者が第四条各号のいずれかに該当するか。 -/
  «第四条各号のいずれかに該当する» : Ref «民法».«人» → Bool
  /-- 第二項: 内閣総理大臣がその者について前項の資格の承認をする場合であるか。 -/
  «前項の資格の承認をする» : Ref «民法».«人» → Bool
  /-- 第三項: その者が前項の試験又は選考を受けようとするか。 -/
  «前項の試験又は選考を受けようとする» : Ref «民法».«人» → Bool
  /-- 第四項: その者が前項の規定により手数料を納付したか。 -/
  «前項の規定により手数料を納付した» : Ref «民法».«人» → Bool
  /-- 第五項第一号: その者が第二十一条第一項各号のいずれかに該当するか。 -/
  «第二十一条第一項各号のいずれかに該当する» : Ref «民法».«人» → Bool
  /-- 第五項第二号: その者が外国において公認会計士の資格に相当する資格を失つたか。 -/
  «外国において公認会計士の資格に相当する資格を失つた» : Ref «民法».«人» → Bool
attribute [provision "16_2/1", term "外国において公認会計士の資格に相当する資格を有し" en "holds in a foreign country a qualification equivalent to that of a certified public accountant"] «公認会計士法».«第十六条の二の事実».«外国において公認会計士の資格に相当する資格を有する»
attribute [provision "16_2/1", term "会計に関連する日本国の法令について相当の知識を有する" en "has considerable knowledge of Japanese laws and regulations related to accounting" status "open"] «公認会計士法».«第十六条の二の事実».«会計に関連する日本国の法令について相当の知識を有する»
attribute [provision "16_2/1", term "内閣総理大臣による資格の承認を受け" actor "内閣総理大臣" en "has received approval of the qualification by the Prime Minister"] «公認会計士法».«第十六条の二の事実».«内閣総理大臣による資格の承認を受けた»
attribute [provision "16_2/1", term "第四条各号のいずれかに該当する" en "falls under any of the items of Article 4"] «公認会計士法».«第十六条の二の事実».«第四条各号のいずれかに該当する»
attribute [provision "16_2/2", term "前項の資格の承認をする" actor "内閣総理大臣" en "the Prime Minister approves the qualification under the preceding paragraph"] «公認会計士法».«第十六条の二の事実».«前項の資格の承認をする»
attribute [provision "16_2/3", term "前項の試験又は選考を受けようとする" en "intends to take the examination or selection under the preceding paragraph"] «公認会計士法».«第十六条の二の事実».«前項の試験又は選考を受けようとする»
attribute [provision "16_2/4", term "前項の規定により納付した" en "has paid under the preceding paragraph"] «公認会計士法».«第十六条の二の事実».«前項の規定により手数料を納付した»
attribute [provision "16_2/5/1", term "第二十一条第一項各号のいずれかに該当するとき" en "falls under any of the items of Article 21(1)"] «公認会計士法».«第十六条の二の事実».«第二十一条第一項各号のいずれかに該当する»
attribute [provision "16_2/5/2", term "外国において公認会計士の資格に相当する資格を失つたとき" en "has lost the qualification equivalent to that of a certified public accountant in the foreign country"] «公認会計士法».«第十六条の二の事実».«外国において公認会計士の資格に相当する資格を失つた»

/-- 第十六条の二第一項: 第二条に規定する業務（財務書類の監査又は証明、財務書類の調製、財務に関する調査若しくは立案、
財務に関する相談）である。 -/
@[provision "16_2/1", term "第二条に規定する業務" en "the services provided for in Article 2"]
def «第二条に規定する業務» (w : «第二条の事実») («業務» : Ref «業») : Prop :=
  w.«財務書類の監査又は証明をする» «業務» = true ∨ w.«財務書類の調製をする» «業務» = true ∨
    w.«財務に関する調査若しくは立案をする» «業務» = true ∨ w.«財務に関する相談に応ずる» «業務» = true

instance (w : «第二条の事実») (b : Ref «業») : Decidable («第二条に規定する業務» w b) := by
  unfold «第二条に規定する業務»; infer_instance

/-- 第十六条の二第一項: 外国において公認会計士の資格に相当する資格を有し、かつ、会計に関連する日本国の法令について相当の
知識を有する者は、内閣総理大臣による資格の承認を受け、かつ、日本公認会計士協会による外国公認会計士名簿への登録を受けて、
第二条に規定する業務を行うことができる。ただし、第四条各号のいずれかに該当する者については、この限りでない。 -/
@[provision "16_2/1", term "外国において公認会計士の資格に相当する資格を有し、かつ、会計に関連する日本国の法令について相当の知識を有する者は、内閣総理大臣による資格の承認を受け、かつ、日本公認会計士協会による外国公認会計士名簿への登録を受けて、第二条に規定する業務を行うことができる。ただし、第四条各号のいずれかに該当する者については、この限りでない" en "a person holding an equivalent foreign qualification and considerable knowledge of Japanese accounting laws may, after approval by the Prime Minister and registration in the foreign CPA register by the JICPA, perform the services of Article 2, unless the person falls under any item of Article 4"]
def «第十六条の二第一項_第二条に規定する業務を行うことができる» (w : «第十六条の二の事実») («者» : Ref «民法».«人»)
    («業務» : Ref «業») : Prop :=
  w.«外国において公認会計士の資格に相当する資格を有する» «者» = true ∧
    w.«会計に関連する日本国の法令について相当の知識を有する» «者» = true ∧
    w.«内閣総理大臣による資格の承認を受けた» «者» = true ∧ w.«外国公認会計士名簿への登録を受けた» «者» = true ∧
    «業務» ∈ w.«業とする» «者» ∧ «第二条に規定する業務» w.«to第二条の事実» «業務» ∧
    w.«第四条各号のいずれかに該当する» «者» = false

instance (w : «第十六条の二の事実») (a : Ref «民法».«人») (b : Ref «業») :
    Decidable («第十六条の二第一項_第二条に規定する業務を行うことができる» w a b) := by
  unfold «第十六条の二第一項_第二条に規定する業務を行うことができる»; infer_instance

/-- 第十六条の二第二項: 内閣総理大臣は、前項の資格の承認をする場合には、内閣府令で定めるところにより、公認会計士・監査
審査会をして試験又は選考を行わせるものとする（内閣総理大臣の義務。期限の定めはない。）。 -/
@[provision "16_2/2", term "内閣総理大臣は、前項の資格の承認をする場合には、内閣府令で定めるところにより、公認会計士・監査審査会をして試験又は選考を行わせるものとする" en "when approving the qualification, the Prime Minister has the Certified Public Accountants and Auditing Oversight Board conduct an examination or selection as specified by Cabinet Office Order"]
def «第十六条の二第二項_試験又は選考を行わせる義務» (w : «第十六条の二の事実») («者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if w.«前項の資格の承認をする» «者» = true then
    some { obligor := .organ «内閣法».«内閣総理大臣», owedTo := .none, deadline := .continuing }
  else none

/-- 第十六条の二第三項: 前項の試験又は選考を受けようとする者は、実費を勘案して政令で定める額の手数料を納付しなければ
ならない（期限の定めはない。）。 -/
@[provision "16_2/3", term "前項の試験又は選考を受けようとする者は、実費を勘案して政令で定める額の手数料を納付しなければならない" en "a person intending to take the examination or selection must pay a fee of the amount specified by Cabinet Order in consideration of actual costs"]
def «第十六条の二第三項_手数料の納付義務» (w : «第十六条の二の事実») («者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if w.«前項の試験又は選考を受けようとする» «者» = true then
    some { obligor := .person «者», owedTo := .none, deadline := .continuing }
  else none

/-- 第十六条の二第四項: 前項の規定により納付した手数料は、第二項の試験又は選考を受けなかつた場合においても、これを
還付しない。「受けなかつた場合においても」は、受けなかつたことが還付の理由にならないことを確認する文言であり、
還付しないことは納付したことだけで決まるので、受けなかつたかどうかは問わない。 -/
@[provision "16_2/4", term "前項の規定により納付した手数料は、第二項の試験又は選考を受けなかつた場合においても、これを還付しない" en "a fee paid under the preceding paragraph is not refunded even if the examination or selection was not taken"]
def «第十六条の二第四項_手数料を還付しない» (w : «第十六条の二の事実») («者» : Ref «民法».«人») : Prop :=
  w.«前項の規定により手数料を納付した» «者» = true

instance (w : «第十六条の二の事実») (a : Ref «民法».«人») :
    Decidable («第十六条の二第四項_手数料を還付しない» w a) := by
  unfold «第十六条の二第四項_手数料を還付しない»; infer_instance

/-- 第十六条の二第五項第一号: 第二十一条第一項各号のいずれかに該当するとき。 -/
@[provision "16_2/5/1", term "第二十一条第一項各号のいずれかに該当するとき" en "when the person falls under any of the items of Article 21(1)"]
def «第十六条の二第五項第一号» (w : «第十六条の二の事実») («者» : Ref «民法».«人») : Prop :=
  w.«第二十一条第一項各号のいずれかに該当する» «者» = true

instance (w : «第十六条の二の事実») (a : Ref «民法».«人») : Decidable («第十六条の二第五項第一号» w a) := by
  unfold «第十六条の二第五項第一号»; infer_instance

/-- 第十六条の二第五項第二号: 外国において公認会計士の資格に相当する資格を失つたとき。 -/
@[provision "16_2/5/2", term "外国において公認会計士の資格に相当する資格を失つたとき" en "when the person has lost the equivalent foreign qualification"]
def «第十六条の二第五項第二号» (w : «第十六条の二の事実») («者» : Ref «民法».«人») : Prop :=
  w.«外国において公認会計士の資格に相当する資格を失つた» «者» = true

instance (w : «第十六条の二の事実») (a : Ref «民法».«人») : Decidable («第十六条の二第五項第二号» w a) := by
  unfold «第十六条の二第五項第二号»; infer_instance

/-- 第十六条の二第五項: 外国公認会計士が次の各号のいずれかに該当する場合には、日本公認会計士協会は、同項の登録を抹消
しなければならない（期限の定めはない。）。 -/
@[provision "16_2/5", term "第一項の登録を受けた者（以下「外国公認会計士」という。）が次の各号のいずれかに該当する場合には、日本公認会計士協会は、同項の登録を抹消しなければならない" en "when a foreign certified public accountant falls under any of the following items, the Japanese Institute of Certified Public Accountants must cancel the registration"]
def «第十六条の二第五項_登録の抹消義務» (w : «第十六条の二の事実») («者» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «外国公認会計士» w.«to監査人の事実» «者» ∧ («第十六条の二第五項第一号» w «者» ∨ «第十六条の二第五項第二号» w «者») then
    some { obligor := .person «日本公認会計士協会», owedTo := .none, deadline := .continuing }
  else none

/-- 第十六条の二第六項: 第十八条の二から第二十条まで、第二十一条（第一項を除く。）、第二十二条、第二十四条から第三十四条の
二まで及び第四十九条の規定は、外国公認会計士について準用する（準用される規定は未符号化。）。 -/
@[provision "16_2/6", term "第十八条の二から第二十条まで、第二十一条（第一項を除く。）、第二十二条、第二十四条から第三十四条の二まで及び第四十九条の規定は、外国公認会計士について準用する" en "Articles 18-2 to 20, 21 (excluding paragraph (1)), 22, 24 to 34-2 and 49 apply mutatis mutandis to foreign certified public accountants", entity]
structure «第十六条の二第六項の準用» where
  deriving Repr, DecidableEq

end «公認会計士法»
