import Horei
import Law.L129AC0000000089.Persons

/-!
# 投資信託及び投資法人に関する法律 — 第二条（定義）

第二条の各項の定義を符号化する。他の法令（銀行法施行規則第一条の三・第十三条の六・第十七条の三）が用いる
投資信託委託会社（第十一項）・資産運用会社（第二十一項）はここで定義し、その者（`Ref «民法».«人»`）について問う。

* 実体: 信託（第一項）、資産（第一項の「その他の資産」）、取引（第六項）、証券（第七項）、勧誘（第八項）、
  社員の地位（第十四項）、第十七項の権利、金銭債権（第十九項）。投資法人・投資主・各会社は人である。
* 他の法律の定義（金融商品取引法の有価証券・デリバティブ取引・金融商品取引業者・投資運用業・適格機関投資家・
  特定投資家、信託業法の信託会社）は `status "external"` の事実として問う。政令・内閣府令への委任は
  `status "delegated"` の事実として問う。「類する」は判断を要する事項（`status "open"`）。
* 第一項・第二項の「政令で定める者」（指図・運用の権限の委託先）は、委託者の指図に基づくか・運用するかの事実の
  中に含めて問う（その指図・運用を含む。）。第四項の「有価証券関連デリバティブ取引のうち政令で定めるもの」も同じ。
* 「主として特定資産に対する投資として運用することを目的とする」（第一項）は信託の事実として一度問い、第二項も
  読む。第二項の「委託者の指図に基づかず」は第一項の「委託者の指図…に基づいて」の否定である。
* 「…の社員」「…の委託を受けて…業務を行う」のように他の者との関係で定める者は、民法の人の事実の「この状況の人」の
  中から探す。委託者指図型投資信託の委託者であること（第十一項）はその者の事実（委託者である信託）として問い、
  その信託の委託者（第一項）に挙げられていることを確かめる。
-/

open Horei

namespace «投資信託及び投資法人に関する法律»

instrument "326AC0100000198" "326AC0100000198_20260812_508AC0000000064" "法律" "投資信託及び投資法人に関する法律"

/-! ## 実体 -/

/-- 第一項: 信託（委託者指図型投資信託・委託者非指図型投資信託・外国投資信託であるかを問う対象）。 -/
@[provision "2/1", term "信託" context "目的とする信託であつて" en "trust", entity]
structure «信託» where
  deriving Repr, DecidableEq

/-- 第一項: 資産（特定資産であるかを問う対象）。 -/
@[provision "2/1", term "資産" context "その他の資産で" en "asset", entity]
structure «資産» where
  deriving Repr, DecidableEq

/-- 第六項: 取引（デリバティブ取引であるかを問う対象）。 -/
@[provision "2/6", term "取引" context "に規定するデリバティブ取引をいう" en "transaction", entity]
structure «取引» where
  deriving Repr, DecidableEq

/-- 第七項: 証券（受益証券・投資証券・新投資口予約権証券・投資法人債券であるかを問う対象）。 -/
@[provision "2/7", term "証券" context "受益権を表示する証券であつて" en "certificate", entity]
structure «証券» where
  deriving Repr, DecidableEq

/-- 第八項: 勧誘（公募・適格機関投資家私募等・一般投資家私募であるかを問う対象）。 -/
@[provision "2/8", term "勧誘" en "solicitation", entity]
structure «勧誘» where
  deriving Repr, DecidableEq

/-- 第十四項: 社員の地位（投資口であるかを問う対象）。 -/
@[provision "2/14", term "社員の地位" en "status of member", entity]
structure «社員の地位» where
  deriving Repr, DecidableEq

/-- 第十七項: 権利（新投資口予約権であるかを問う対象）。 -/
@[provision "2/17", term "権利" en "right", entity]
structure «第十七項の権利» where
  deriving Repr, DecidableEq

/-- 第十九項: 金銭債権（投資法人債であるかを問う対象）。 -/
@[provision "2/19", term "金銭債権" en "monetary claim", entity]
structure «金銭債権» where
  deriving Repr, DecidableEq

/-! ## 状況 -/

/-- 第二条の事実。民法の人の事実を併せ持つ（投資法人・会社・社員は人であり、他の者との関係で定める者は「この状況の人」の
中から探す。）。 -/
@[provision "2", situation]
structure «投資信託委託会社等の事実» extends «民法».«人の事実» where
  /-- 第一項: その信託の委託者（すべてを挙げる。）。 -/
  «信託の委託者» : Ref «信託» → List (Ref «民法».«人»)
  /-- 第一項: その信託が、信託財産を委託者の指図（政令で定める者に指図に係る権限の全部又は一部を委託する場合における
  当該政令で定める者の指図を含む。）に基づいて運用するものであるか。 -/
  «信託財産を委託者の指図に基づいて運用する» : Ref «信託» → Bool
  /-- 第一項・第二項: その信託が、主として特定資産に対する投資として運用することを目的とするか（第二項の、政令で定める者に
  運用に係る権限の一部を委託する場合における当該政令で定める者による運用を含む。）。 -/
  «主として特定資産に対する投資として運用することを目的とする» : Ref «信託» → Bool
  /-- 第一項: その資産が不動産であるか。 -/
  «不動産である» : Ref «資産» → Bool
  /-- 第一項: その資産が、投資を容易にすることが必要であるものとして政令で定めるものであるか。 -/
  «投資を容易にすることが必要であるものとして政令で定める資産である» : Ref «資産» → Bool
  /-- 第一項・第二項: その信託がこの法律に基づき設定されたか。 -/
  «この法律に基づき設定された» : Ref «信託» → Bool
  /-- 第一項: その信託が、その受益権を分割して複数の者に取得させることを目的とするか。 -/
  «その受益権を分割して複数の者に取得させることを目的とする» : Ref «信託» → Bool
  /-- 第二項: その信託の受託者。 -/
  «信託の受託者» : Ref «信託» → Ref «民法».«人»
  /-- 第二項: その信託が、一個の信託約款に基づいて、受託者が複数の委託者との間に締結する信託契約により受け入れた金銭を、
  合同して運用するものであるか。 -/
  «一個の信託約款に基づいて受託者が複数の委託者との間に締結する信託契約により受け入れた金銭を合同して運用する» :
    Ref «信託» → Bool
  /-- 第四項: その信託が、主として有価証券（金融商品取引法第二条第二項のみなし有価証券を除く。）に対する投資として運用
  すること（有価証券関連デリバティブ取引のうち政令で定めるものを行うことを含む。）を目的とするか。 -/
  «主として有価証券に対する投資として運用することを目的とする» : Ref «信託» → Bool
  /-- 第四項: その信託が、証券投資信託として政令で定めるものであるか。 -/
  «第四項の政令で定めるものである» : Ref «信託» → Bool
  /-- 第五項: その資産が金融商品取引法第二条第一項に規定する有価証券であるか。 -/
  «金融商品取引法第二条第一項に規定する有価証券である» : Ref «資産» → Bool
  /-- 第五項: その資産が金融商品取引法第二条第二項の規定により有価証券とみなされる権利であるか。 -/
  «同条第二項の規定により有価証券とみなされる権利である» : Ref «資産» → Bool
  /-- 第六項: その取引が金融商品取引法第二条第二十項に規定するデリバティブ取引であるか。 -/
  «金融商品取引法第二条第二十項に規定するデリバティブ取引である» : Ref «取引» → Bool
  /-- 第七項: その証券が、その信託（投資信託）に係る信託契約に基づく受益権を表示するか。 -/
  «投資信託に係る信託契約に基づく受益権を表示する» : Ref «証券» → Ref «信託» → Bool
  /-- 第七項: その証券をこの法律の規定により発行した者。 -/
  «この法律の規定により発行した者» : Ref «証券» → Ref «民法».«人»
  /-- 第七項: その証券が、受益証券に類する、その信託（外国投資信託）に係る証券であるか。 -/
  «これに類する外国投資信託に係る証券である» : Ref «証券» → Ref «信託» → Bool
  /-- 第八項: その勧誘が、新たに発行される受益証券の取得の申込みの勧誘であるか。 -/
  «新たに発行される受益証券の取得の申込みの勧誘である» : Ref «勧誘» → Bool
  /-- 第八項: その勧誘が、新たに発行される受益証券の取得の申込みの勧誘に類するものとして内閣府令で定めるものであるか。 -/
  «これに類するものとして内閣府令で定めるものである» : Ref «勧誘» → Bool
  /-- 第八項: その勧誘が、多数の者を相手方として行う場合として政令で定める場合に該当するか。 -/
  «多数の者を相手方として行う場合として政令で定める場合に該当する» : Ref «勧誘» → Bool
  /-- 第九項: その勧誘の相手方（すべてを挙げる。）。 -/
  «勧誘の相手方» : Ref «勧誘» → List (Ref «民法».«人»)
  /-- 第九項第一号: その者が適格機関投資家（金融商品取引法第二条第三項第一号）であるか。 -/
  «適格機関投資家である» : Ref «民法».«人» → Bool
  /-- 第九項第一号: その勧誘が、適格機関投資家のみを相手方として行う場合で政令で定める場合に該当するか。 -/
  «第九項第一号の政令で定める場合に該当する» : Ref «勧誘» → Bool
  /-- 第九項第二号: その者が金融商品取引法第二条第三十一項に規定する特定投資家であるか。 -/
  «金融商品取引法第二条第三十一項に規定する特定投資家である» : Ref «民法».«人» → Bool
  /-- 第九項第二号: その者が、金融商品取引法第三十四条の三第四項又は第六項の規定により特定投資家とみなされる者のうち
  内閣府令で定める者であるか。 -/
  «特定投資家とみなされる者のうち内閣府令で定める者である» : Ref «民法».«人» → Bool
  /-- 第九項第二号: その者が、金融商品取引法第三十四条の二第五項又は第八項の規定により特定投資家以外の顧客とみなされる者の
  うち内閣府令で定める者であるか。 -/
  «特定投資家以外の顧客とみなされる者のうち内閣府令で定める者である» : Ref «民法».«人» → Bool
  /-- 第九項第二号: その勧誘が、特定投資家のみを相手方として行う場合で政令で定める場合に該当するか。 -/
  «第九項第二号の政令で定める場合に該当する» : Ref «勧誘» → Bool
  /-- 第十一項: その者が委託者である委託者指図型投資信託（すべてを挙げる。）。 -/
  «委託者である委託者指図型投資信託» : Ref «民法».«人» → List (Ref «信託»)
  /-- 第十一項: その者が金融商品取引法第二条第九項に規定する金融商品取引業者であるか。 -/
  «金融商品取引法第二条第九項に規定する金融商品取引業者である» : Ref «民法».«人» → Bool
  /-- 第十一項: その者が金融商品取引法第二十八条第四項に規定する投資運用業を行うか。 -/
  «同法第二十八条第四項に規定する投資運用業を行う» : Ref «民法».«人» → Bool
  /-- 第十一項: その者が信託会社であるか。 -/
  «第二条第十一項の信託会社である» : Ref «民法».«人» → Bool
  /-- 第十二項: その者（社団）が、資産を主として特定資産に対する投資として運用することを目的とするか。 -/
  «資産を主として特定資産に対する投資として運用することを目的とする» : Ref «民法».«人» → Bool
  /-- 第十二項: その者がこの法律に基づき設立された社団であるか。 -/
  «この法律に基づき設立された社団である» : Ref «民法».«人» → Bool
  /-- 第十三項: その者が第百八十七条の登録を受けたか。 -/
  «第百八十七条の登録を受けた» : Ref «民法».«人» → Bool
  /-- 第十四項: その社員の地位に係る法人（投資法人であるかを問う。）。 -/
  «社員の地位に係る投資法人» : Ref «社員の地位» → Ref «民法».«人»
  /-- 第十四項: その社員の地位が均等の割合的単位に細分化されたものであるか。 -/
  «均等の割合的単位に細分化された» : Ref «社員の地位» → Bool
  /-- 第十五項: その証券がその投資口を表示するか。 -/
  «投資口を表示する» : Ref «証券» → Ref «社員の地位» → Bool
  /-- 第十六項: その者（投資法人）の社員（すべてを挙げる。）。 -/
  «投資法人の社員» : Ref «民法».«人» → List (Ref «民法».«人»)
  /-- 第十七項: その権利を行使する相手方（投資法人であるかを問う。）。 -/
  «行使の相手方である投資法人» : Ref «第十七項の権利» → Ref «民法».«人»
  /-- 第十七項: その権利が、行使することにより当該投資法人の発行する投資口の交付を受けることができるものであるか。 -/
  «当該投資法人の発行する投資口の交付を受けることができる» : Ref «第十七項の権利» → Bool
  /-- 第十八項: その証券がその新投資口予約権を表示するか。 -/
  «新投資口予約権を表示する» : Ref «証券» → Ref «第十七項の権利» → Bool
  /-- 第十九項: その金銭債権が、この法律の規定により投資法人が行う割当てにより発生したものであるか。 -/
  «この法律の規定により投資法人が行う割当てにより発生する» : Ref «金銭債権» → Bool
  /-- 第十九項: その金銭債権の債務者（投資法人であるかを問う。）。 -/
  «投資法人債の債務者» : Ref «金銭債権» → Ref «民法».«人»
  /-- 第十九項: その金銭債権が、第百三十九条の三第一項各号に掲げる事項についての定めに従い償還されるものであるか。 -/
  «第百三十九条の三第一項各号に掲げる事項についての定めに従い償還される» : Ref «金銭債権» → Bool
  /-- 第二十項: その証券がその投資法人債を表示するか。 -/
  «投資法人債を表示する» : Ref «証券» → Ref «金銭債権» → Bool
  /-- 第二十一項: その者（第一引数）が、その法人（第二引数）の委託を受けてその資産の運用に係る業務を行うか。 -/
  «委託を受けてその資産の運用に係る業務を行う» : Ref «民法».«人» → Ref «民法».«人» → Bool
  /-- 第二十二項: その者（第一引数）が、その法人（第二引数）の委託を受けてその資産の保管に係る業務を行うか。 -/
  «委託を受けてその資産の保管に係る業務を行う» : Ref «民法».«人» → Ref «民法».«人» → Bool
  /-- 第二十三項: その者（第一引数）が、その法人（第二引数）の委託を受けてその資産の運用及び保管に係る業務以外の業務に
  係る事務を行うか。 -/
  «委託を受けてその資産の運用及び保管に係る業務以外の業務に係る事務を行う» :
    Ref «民法».«人» → Ref «民法».«人» → Bool
  /-- 第二十四項: その信託が外国において外国の法令に基づいて設定されたか。 -/
  «外国において外国の法令に基づいて設定された» : Ref «信託» → Bool
  /-- 第二十四項: その信託が投資信託に類するか。 -/
  «投資信託に類する» : Ref «信託» → Bool
  /-- 第二十五項: その者が外国の法令に準拠して設立されたか。 -/
  «外国の法令に準拠して設立された» : Ref «民法».«人» → Bool
  /-- 第二十五項: その者が法人たる社団であるか。 -/
  «法人たる社団である» : Ref «民法».«人» → Bool
  /-- 第二十五項: その者が権利能力のない社団であるか。 -/
  «権利能力のない社団である» : Ref «民法».«人» → Bool
  /-- 第二十五項: その者が、投資証券、新投資口予約権証券又は投資法人債券に類する証券を発行するか。 -/
  «投資証券、新投資口予約権証券又は投資法人債券に類する証券を発行する» : Ref «民法».«人» → Bool

attribute [provision "2/1", term "委託者" context "信託財産を委託者の指図" en "settlor"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«信託の委託者»
attribute [provision "2/1", term "信託財産を委託者の指図（政令で定める者に指図に係る権限の全部又は一部を委託する場合における当該政令で定める者の指図を含む。）に基づいて" en "manages the trust property based on the instructions of the settlor (including those of a person specified by Cabinet Order to whom all or part of the authority to instruct is entrusted)"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«信託財産を委託者の指図に基づいて運用する»
attribute [provision "2/1", term "主として有価証券、不動産その他の資産で投資を容易にすることが必要であるものとして政令で定めるもの（以下「特定資産」という。）に対する投資として運用することを目的とする" en "whose purpose is to manage mainly as investment in specified assets"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«主として特定資産に対する投資として運用することを目的とする»
attribute [provision "2/1", term "不動産" en "real property"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«不動産である»
attribute [provision "2/1", term "投資を容易にすることが必要であるものとして政令で定めるもの" en "specified by Cabinet Order as an asset for which facilitation of investment is necessary" status "delegated"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«投資を容易にすることが必要であるものとして政令で定める資産である»
attribute [provision "2/1", term "この法律に基づき設定され" en "created under this Act"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«この法律に基づき設定された»
attribute [provision "2/1", term "その受益権を分割して複数の者に取得させることを目的とする" en "whose purpose is to divide its beneficial interests and have them acquired by two or more persons"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«その受益権を分割して複数の者に取得させることを目的とする»
attribute [provision "2/2", term "受託者" en "trustee"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«信託の受託者»
attribute [provision "2/2", term "一個の信託約款に基づいて、受託者が複数の委託者との間に締結する信託契約により受け入れた金銭を、合同して" en "jointly manages, under one set of trust terms, the money received under trust contracts the trustee concludes with two or more settlors"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«一個の信託約款に基づいて受託者が複数の委託者との間に締結する信託契約により受け入れた金銭を合同して運用する»
attribute [provision "2/4", term "主として有価証券（金融商品取引法（昭和二十三年法律第二十五号）第二条第二項の規定により有価証券とみなされる同項各号に掲げる権利を除く。第七条及び第四十八条において同じ。）に対する投資として運用すること（同法第二十八条第八項第六号に規定する有価証券関連デリバティブ取引のうち政令で定めるものを行うことを含む。第七条及び第四十八条において同じ。）を目的とする" en "whose purpose is to manage mainly as investment in securities (excluding deemed securities under Article 2(2) of the Financial Instruments and Exchange Act; including securities-related derivatives transactions specified by Cabinet Order)"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«主として有価証券に対する投資として運用することを目的とする»
attribute [provision "2/4", term "政令で定めるもの" context "政令で定めるものをいう" en "specified by Cabinet Order" status "delegated"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«第四項の政令で定めるものである»
attribute [provision "2/5", term "金融商品取引法第二条第一項に規定する有価証券" en "securities under Article 2(1) of the Financial Instruments and Exchange Act" status "external"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«金融商品取引法第二条第一項に規定する有価証券である»
attribute [provision "2/5", term "同条第二項の規定により有価証券とみなされる権利" en "rights deemed to be securities under Article 2(2) of that Act" status "external"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«同条第二項の規定により有価証券とみなされる権利である»
attribute [provision "2/6", term "この法律において「デリバティブ取引」とは、金融商品取引法第二条第二十項に規定するデリバティブ取引をいう" en "in this Act, \"derivatives transaction\" means a derivatives transaction under Article 2(20) of the Financial Instruments and Exchange Act" status "external"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«金融商品取引法第二条第二十項に規定するデリバティブ取引である»
attribute [provision "2/7", term "投資信託に係る信託契約に基づく受益権を表示する" en "represents a beneficial interest under the trust contract of the investment trust"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«投資信託に係る信託契約に基づく受益権を表示する»
attribute [provision "2/7", term "この法律の規定により発行する" en "the person who issued it under this Act"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«この法律の規定により発行した者»
attribute [provision "2/7", term "これに類する外国投資信託に係る証券" en "a similar certificate pertaining to a foreign investment trust" status "open"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«これに類する外国投資信託に係る証券である»
attribute [provision "2/8", term "新たに発行される受益証券の取得の申込みの勧誘" en "solicitation of applications to acquire newly issued beneficiary certificates"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«新たに発行される受益証券の取得の申込みの勧誘である»
attribute [provision "2/8", term "これに類するものとして内閣府令で定めるもの" en "specified by Cabinet Office Order as similar to it" status "delegated"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«これに類するものとして内閣府令で定めるものである»
attribute [provision "2/8", term "多数の者を相手方として行う場合として政令で定める場合" en "a case specified by Cabinet Order as one made to many persons" status "delegated"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«多数の者を相手方として行う場合として政令で定める場合に該当する»
attribute [provision "2/9/1", term "相手方として行う" en "the persons to whom the solicitation is made"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«勧誘の相手方»
attribute [provision "2/9/1", term "適格機関投資家（金融商品取引法第二条第三項第一号に規定する適格機関投資家をいう" en "qualified institutional investor (under Article 2(3)(i) of the Financial Instruments and Exchange Act)" status "external"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«適格機関投資家である»
attribute [provision "2/9/1", term "政令で定める場合" en "a case specified by Cabinet Order" status "delegated"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«第九項第一号の政令で定める場合に該当する»
attribute [provision "2/9/2", term "金融商品取引法第二条第三十一項に規定する特定投資家" en "professional investor under Article 2(31) of the Financial Instruments and Exchange Act" status "external"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«金融商品取引法第二条第三十一項に規定する特定投資家である»
attribute [provision "2/9/2", term "同法第三十四条の三第四項（同法第三十四条の四第六項において準用する場合を含む。）又は同法第三十四条の三第六項（同法第三十四条の四第六項において準用する場合を含む。）の規定により特定投資家とみなされる者のうち内閣府令で定める者" en "a person deemed a professional investor under Article 34-3(4) or (6) of that Act and specified by Cabinet Office Order" status "delegated"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«特定投資家とみなされる者のうち内閣府令で定める者である»
attribute [provision "2/9/2", term "同法第三十四条の二第五項又は第八項の規定により特定投資家以外の顧客とみなされる者のうち内閣府令で定める者" en "a person deemed a customer other than a professional investor under Article 34-2(5) or (8) of that Act and specified by Cabinet Office Order" status "delegated"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«特定投資家以外の顧客とみなされる者のうち内閣府令で定める者である»
attribute [provision "2/9/2", term "政令で定める場合" en "a case specified by Cabinet Order" status "delegated"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«第九項第二号の政令で定める場合に該当する»
attribute [provision "2/11", term "委託者指図型投資信託の委託者である" en "the settlor-instructed investment trusts of which the person is the settlor"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«委託者である委託者指図型投資信託»
attribute [provision "2/11", term "金融商品取引法第二条第九項に規定する金融商品取引業者" en "financial instruments business operator under Article 2(9) of the Financial Instruments and Exchange Act" status "external"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«金融商品取引法第二条第九項に規定する金融商品取引業者である»
attribute [provision "2/11", term "同法第二十八条第四項に規定する投資運用業を行う" en "engages in investment management business under Article 28(4) of that Act" status "external"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«同法第二十八条第四項に規定する投資運用業を行う»
attribute [provision "2/11", term "信託会社" en "trust company" status "external"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«第二条第十一項の信託会社である»
attribute [provision "2/12", term "資産を主として特定資産に対する投資として運用することを目的として" en "with the purpose of managing its assets mainly as investment in specified assets"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«資産を主として特定資産に対する投資として運用することを目的とする»
attribute [provision "2/12", term "この法律に基づき設立された社団" en "an association established under this Act"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«この法律に基づき設立された社団である»
attribute [provision "2/13", term "第百八十七条の登録を受けた" en "has obtained registration under Article 187"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«第百八十七条の登録を受けた»
attribute [provision "2/14", term "投資法人" en "the investment corporation of which it is a status of member"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«社員の地位に係る投資法人»
attribute [provision "2/14", term "均等の割合的単位に細分化され" en "divided into equal proportional units"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«均等の割合的単位に細分化された»
attribute [provision "2/15", term "投資口を表示する" en "represents the investment unit"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«投資口を表示する»
attribute [provision "2/16", term "社員" en "members"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«投資法人の社員»
attribute [provision "2/17", term "投資法人に対して行使すること" en "the investment corporation against which the right is exercised"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«行使の相手方である投資法人»
attribute [provision "2/17", term "当該投資法人の発行する投資口の交付を受けることができる" en "entitles the holder to delivery of investment units issued by that investment corporation"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«当該投資法人の発行する投資口の交付を受けることができる»
attribute [provision "2/18", term "新投資口予約権を表示する" en "represents the investment unit subscription right"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«新投資口予約権を表示する»
attribute [provision "2/19", term "この法律の規定により投資法人が行う割当てにより発生する" en "arises from an allotment made by an investment corporation under this Act"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«この法律の規定により投資法人が行う割当てにより発生する»
attribute [provision "2/19", term "当該投資法人を債務者とする" en "the investment corporation that is its obligor"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«投資法人債の債務者»
attribute [provision "2/19", term "第百三十九条の三第一項各号に掲げる事項についての定めに従い償還され" en "redeemed in accordance with the terms on the matters listed in the items of Article 139-3(1)"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«第百三十九条の三第一項各号に掲げる事項についての定めに従い償還される»
attribute [provision "2/20", term "投資法人債を表示する" en "represents the investment corporation bond"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«投資法人債を表示する»
attribute [provision "2/21", term "委託を受けてその資産の運用に係る業務を行う" en "carries on, under entrustment, the business of managing its assets"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«委託を受けてその資産の運用に係る業務を行う»
attribute [provision "2/22", term "委託を受けてその資産の保管に係る業務を行う" en "carries on, under entrustment, the business of custody of its assets"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«委託を受けてその資産の保管に係る業務を行う»
attribute [provision "2/23", term "委託を受けてその資産の運用及び保管に係る業務以外の業務に係る事務を行う" en "carries on, under entrustment, administrative work for business other than management and custody of its assets"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«委託を受けてその資産の運用及び保管に係る業務以外の業務に係る事務を行う»
attribute [provision "2/24", term "外国において外国の法令に基づいて設定された" en "created in a foreign state under foreign laws"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«外国において外国の法令に基づいて設定された»
attribute [provision "2/24", term "投資信託に類する" en "similar to an investment trust" status "open"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«投資信託に類する»
attribute [provision "2/25", term "外国の法令に準拠して設立された" en "established in conformity with foreign laws"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«外国の法令に準拠して設立された»
attribute [provision "2/25", term "法人たる社団" en "an association that is a juridical person"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«法人たる社団である»
attribute [provision "2/25", term "権利能力のない社団" en "an association without legal capacity"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«権利能力のない社団である»
attribute [provision "2/25", term "投資証券、新投資口予約権証券又は投資法人債券に類する証券を発行する" en "issues certificates similar to investment securities, investment unit subscription right certificates or investment corporation bond certificates" status "open"] «投資信託及び投資法人に関する法律».«投資信託委託会社等の事実».«投資証券、新投資口予約権証券又は投資法人債券に類する証券を発行する»

/-! ## 第五項・第六項 有価証券・デリバティブ取引 -/

/-- 第五項: 有価証券。 -/
@[provision "2/5", term "この法律において「有価証券」とは、金融商品取引法第二条第一項に規定する有価証券又は同条第二項の規定により有価証券とみなされる権利をいう" en "in this Act, \"securities\" means securities under Article 2(1) of the Financial Instruments and Exchange Act or rights deemed to be securities under Article 2(2) of that Act"]
def «有価証券» (w : «投資信託委託会社等の事実») (a : Ref «資産») : Prop :=
  w.«金融商品取引法第二条第一項に規定する有価証券である» a = true ∨
    w.«同条第二項の規定により有価証券とみなされる権利である» a = true

instance (w : «投資信託委託会社等の事実») (a : Ref «資産») : Decidable («有価証券» w a) := by
  unfold «有価証券»; infer_instance

/-! ## 第一項〜第四項 投資信託 -/

/-- 第一項: 特定資産（有価証券、不動産その他の資産で投資を容易にすることが必要であるものとして政令で定めるもの）。
有価証券・不動産はその例であり、政令で定めるものに当たる。 -/
@[provision "2/1", term "有価証券、不動産その他の資産で投資を容易にすることが必要であるものとして政令で定めるもの（以下「特定資産」という" en "securities, real property and other assets specified by Cabinet Order as assets for which facilitation of investment is necessary (\"specified assets\")"]
def «特定資産» (w : «投資信託委託会社等の事実») (a : Ref «資産») : Prop :=
  «有価証券» w a ∨ w.«不動産である» a = true ∨
    w.«投資を容易にすることが必要であるものとして政令で定める資産である» a = true

instance (w : «投資信託委託会社等の事実») (a : Ref «資産») : Decidable («特定資産» w a) := by
  unfold «特定資産»; infer_instance

/-- 第一項: 委託者指図型投資信託。 -/
@[provision "2/1", term "この法律において「委託者指図型投資信託」とは、信託財産を委託者の指図（政令で定める者に指図に係る権限の全部又は一部を委託する場合における当該政令で定める者の指図を含む。）に基づいて主として有価証券、不動産その他の資産で投資を容易にすることが必要であるものとして政令で定めるもの（以下「特定資産」という。）に対する投資として運用することを目的とする信託であつて、この法律に基づき設定され、かつ、その受益権を分割して複数の者に取得させることを目的とするものをいう" en "in this Act, \"settlor-instructed investment trust\" means a trust whose purpose is to manage the trust property, based on the settlor's instructions, mainly as investment in specified assets, which is created under this Act and whose purpose is to divide its beneficial interests and have them acquired by two or more persons"]
def «委託者指図型投資信託» (w : «投資信託委託会社等の事実») (t : Ref «信託») : Prop :=
  w.«信託財産を委託者の指図に基づいて運用する» t = true ∧
    w.«主として特定資産に対する投資として運用することを目的とする» t = true ∧
    w.«この法律に基づき設定された» t = true ∧
    w.«その受益権を分割して複数の者に取得させることを目的とする» t = true

instance (w : «投資信託委託会社等の事実») (t : Ref «信託») : Decidable («委託者指図型投資信託» w t) := by
  unfold «委託者指図型投資信託»; infer_instance

/-- 第二項: 委託者非指図型投資信託。「委託者の指図に基づかず」は第一項の「委託者の指図…に基づいて」の否定。 -/
@[provision "2/2", term "この法律において「委託者非指図型投資信託」とは、一個の信託約款に基づいて、受託者が複数の委託者との間に締結する信託契約により受け入れた金銭を、合同して、委託者の指図に基づかず主として特定資産に対する投資として運用（政令で定める者に運用に係る権限の一部を委託する場合における当該政令で定める者による運用を含む。）することを目的とする信託であつて、この法律に基づき設定されるものをいう" en "in this Act, \"non-settlor-instructed investment trust\" means a trust whose purpose is to jointly manage, under one set of trust terms, the money the trustee receives under trust contracts with two or more settlors, mainly as investment in specified assets without the settlors' instructions, and which is created under this Act"]
def «委託者非指図型投資信託» (w : «投資信託委託会社等の事実») (t : Ref «信託») : Prop :=
  w.«一個の信託約款に基づいて受託者が複数の委託者との間に締結する信託契約により受け入れた金銭を合同して運用する» t = true ∧
    ¬ w.«信託財産を委託者の指図に基づいて運用する» t = true ∧
    w.«主として特定資産に対する投資として運用することを目的とする» t = true ∧
    w.«この法律に基づき設定された» t = true

instance (w : «投資信託委託会社等の事実») (t : Ref «信託») : Decidable («委託者非指図型投資信託» w t) := by
  unfold «委託者非指図型投資信託»; infer_instance

/-- 第三項: 投資信託。 -/
@[provision "2/3", term "この法律において「投資信託」とは、委託者指図型投資信託及び委託者非指図型投資信託をいう" en "in this Act, \"investment trust\" means a settlor-instructed investment trust or a non-settlor-instructed investment trust"]
def «投資信託» (w : «投資信託委託会社等の事実») (t : Ref «信託») : Prop :=
  «委託者指図型投資信託» w t ∨ «委託者非指図型投資信託» w t

instance (w : «投資信託委託会社等の事実») (t : Ref «信託») : Decidable («投資信託» w t) := by
  unfold «投資信託»; infer_instance

/-- 第四項: 証券投資信託。 -/
@[provision "2/4", term "この法律において「証券投資信託」とは、委託者指図型投資信託のうち主として有価証券（金融商品取引法（昭和二十三年法律第二十五号）第二条第二項の規定により有価証券とみなされる同項各号に掲げる権利を除く。第七条及び第四十八条において同じ。）に対する投資として運用すること（同法第二十八条第八項第六号に規定する有価証券関連デリバティブ取引のうち政令で定めるものを行うことを含む。第七条及び第四十八条において同じ。）を目的とするものであつて、政令で定めるものをいう" en "in this Act, \"securities investment trust\" means a settlor-instructed investment trust whose purpose is to manage mainly as investment in securities and which is specified by Cabinet Order"]
def «証券投資信託» (w : «投資信託委託会社等の事実») (t : Ref «信託») : Prop :=
  «委託者指図型投資信託» w t ∧
    w.«主として有価証券に対する投資として運用することを目的とする» t = true ∧
    w.«第四項の政令で定めるものである» t = true

instance (w : «投資信託委託会社等の事実») (t : Ref «信託») : Decidable («証券投資信託» w t) := by
  unfold «証券投資信託»; infer_instance

/-! ## 第二十四項 外国投資信託 -/

/-- 第二十四項: 外国投資信託。 -/
@[provision "2/24", term "この法律において「外国投資信託」とは、外国において外国の法令に基づいて設定された信託で、投資信託に類するものをいう" en "in this Act, \"foreign investment trust\" means a trust created in a foreign state under foreign laws that is similar to an investment trust"]
def «外国投資信託» (w : «投資信託委託会社等の事実») (t : Ref «信託») : Prop :=
  w.«外国において外国の法令に基づいて設定された» t = true ∧ w.«投資信託に類する» t = true

instance (w : «投資信託委託会社等の事実») (t : Ref «信託») : Decidable («外国投資信託» w t) := by
  unfold «外国投資信託»; infer_instance

/-! ## 第七項 受益証券 -/

/-- 第七項: 受益証券（その信託についての）。投資信託に係る信託契約に基づく受益権を表示する証券であつて、委託者指図型に
あつては委託者が、委託者非指図型にあつては受託者が、この法律の規定により発行するもの、又はこれに類する外国投資信託に
係る証券。 -/
@[provision "2/7", term "この法律において「受益証券」とは、投資信託に係る信託契約に基づく受益権を表示する証券であつて、委託者指図型投資信託にあつては委託者が、委託者非指図型投資信託にあつては受託者が、この法律の規定により発行するもの又はこれに類する外国投資信託に係る証券をいう" en "in this Act, \"beneficiary certificate\" means a certificate representing a beneficial interest under the trust contract of an investment trust, issued under this Act by the settlor (settlor-instructed) or the trustee (non-settlor-instructed), or a similar certificate pertaining to a foreign investment trust"]
def «受益証券» (w : «投資信託委託会社等の事実») (t : Ref «信託») (c : Ref «証券») : Prop :=
  («投資信託» w t ∧ w.«投資信託に係る信託契約に基づく受益権を表示する» c t = true ∧
      («委託者指図型投資信託» w t → w.«この法律の規定により発行した者» c ∈ w.«信託の委託者» t) ∧
      («委託者非指図型投資信託» w t → w.«この法律の規定により発行した者» c = w.«信託の受託者» t)) ∨
    («外国投資信託» w t ∧ w.«これに類する外国投資信託に係る証券である» c t = true)

instance (w : «投資信託委託会社等の事実») (t : Ref «信託») (c : Ref «証券») : Decidable («受益証券» w t c) := by
  unfold «受益証券»; infer_instance

/-! ## 第八項〜第十項 公募・私募 -/

/-- 第八項: 新たに発行される受益証券の取得の申込みの勧誘（これに類するものとして内閣府令で定めるものを含む。以下同じ。）。 -/
@[provision "2/8", term "新たに発行される受益証券の取得の申込みの勧誘（これに類するものとして内閣府令で定めるものを含む。以下同じ" en "solicitation of applications to acquire newly issued beneficiary certificates (including what is specified by Cabinet Office Order as similar to it)"]
def «新たに発行される受益証券の取得の申込みの勧誘» (w : «投資信託委託会社等の事実») (s : Ref «勧誘») : Prop :=
  w.«新たに発行される受益証券の取得の申込みの勧誘である» s = true ∨
    w.«これに類するものとして内閣府令で定めるものである» s = true

instance (w : «投資信託委託会社等の事実») (s : Ref «勧誘») :
    Decidable («新たに発行される受益証券の取得の申込みの勧誘» w s) := by
  unfold «新たに発行される受益証券の取得の申込みの勧誘»; infer_instance

/-- 第九項第一号: 適格機関投資家のみを相手方として行う場合で政令で定める場合。 -/
@[provision "2/9/1", term "適格機関投資家（金融商品取引法第二条第三項第一号に規定する適格機関投資家をいう。）のみを相手方として行う場合で政令で定める場合" en "a case specified by Cabinet Order in which the solicitation is made only to qualified institutional investors"]
def «第九項第一号» (w : «投資信託委託会社等の事実») (s : Ref «勧誘») : Prop :=
  (∀ p ∈ w.«勧誘の相手方» s, w.«適格機関投資家である» p = true) ∧
    w.«第九項第一号の政令で定める場合に該当する» s = true

instance (w : «投資信託委託会社等の事実») (s : Ref «勧誘») : Decidable («第九項第一号» w s) := by
  unfold «第九項第一号»; infer_instance

/-- 第九項第二号: 特定投資家（金融商品取引法第二条第三十一項に規定する特定投資家をいい、同法の規定により特定投資家とみなされる者の
うち内閣府令で定める者を含み、特定投資家以外の顧客とみなされる者のうち内閣府令で定める者を除く。）。 -/
@[provision "2/9/2", term "特定投資家（金融商品取引法第二条第三十一項に規定する特定投資家をいい、同法第三十四条の三第四項（同法第三十四条の四第六項において準用する場合を含む。）又は同法第三十四条の三第六項（同法第三十四条の四第六項において準用する場合を含む。）の規定により特定投資家とみなされる者のうち内閣府令で定める者を含み、同法第三十四条の二第五項又は第八項の規定により特定投資家以外の顧客とみなされる者のうち内閣府令で定める者を除く" en "professional investor (under Article 2(31) of the Financial Instruments and Exchange Act, including persons deemed professional investors under Article 34-3(4) or (6) and specified by Cabinet Office Order, and excluding persons deemed customers other than professional investors under Article 34-2(5) or (8) and specified by Cabinet Office Order)"]
def «第九項第二号の特定投資家» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  (w.«金融商品取引法第二条第三十一項に規定する特定投資家である» p = true ∨
      w.«特定投資家とみなされる者のうち内閣府令で定める者である» p = true) ∧
    ¬ w.«特定投資家以外の顧客とみなされる者のうち内閣府令で定める者である» p = true

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («第九項第二号の特定投資家» w p) := by
  unfold «第九項第二号の特定投資家»; infer_instance

/-- 第九項第二号: 特定投資家のみを相手方として行う場合で政令で定める場合。 -/
@[provision "2/9/2", term "特定投資家（金融商品取引法第二条第三十一項に規定する特定投資家をいい、同法第三十四条の三第四項（同法第三十四条の四第六項において準用する場合を含む。）又は同法第三十四条の三第六項（同法第三十四条の四第六項において準用する場合を含む。）の規定により特定投資家とみなされる者のうち内閣府令で定める者を含み、同法第三十四条の二第五項又は第八項の規定により特定投資家以外の顧客とみなされる者のうち内閣府令で定める者を除く。）のみを相手方として行う場合で政令で定める場合" en "a case specified by Cabinet Order in which the solicitation is made only to professional investors"]
def «第九項第二号» (w : «投資信託委託会社等の事実») (s : Ref «勧誘») : Prop :=
  (∀ p ∈ w.«勧誘の相手方» s, «第九項第二号の特定投資家» w p) ∧
    w.«第九項第二号の政令で定める場合に該当する» s = true

instance (w : «投資信託委託会社等の事実») (s : Ref «勧誘») : Decidable («第九項第二号» w s) := by
  unfold «第九項第二号»; infer_instance

/-- 第九項: 適格機関投資家私募等。 -/
@[provision "2/9", term "この法律において「適格機関投資家私募等」とは、新たに発行される受益証券の取得の申込みの勧誘のうち、次に掲げる場合に該当するものをいう" en "in this Act, \"private placement with qualified institutional investors, etc.\" means a solicitation of applications to acquire newly issued beneficiary certificates that falls under any of the following cases"]
def «適格機関投資家私募等» (w : «投資信託委託会社等の事実») (s : Ref «勧誘») : Prop :=
  «新たに発行される受益証券の取得の申込みの勧誘» w s ∧ («第九項第一号» w s ∨ «第九項第二号» w s)

instance (w : «投資信託委託会社等の事実») (s : Ref «勧誘») : Decidable («適格機関投資家私募等» w s) := by
  unfold «適格機関投資家私募等»; infer_instance

/-- 第八項: 公募。 -/
@[provision "2/8", term "この法律において「公募」とは、新たに発行される受益証券の取得の申込みの勧誘（これに類するものとして内閣府令で定めるものを含む。以下同じ。）のうち、多数の者を相手方として行う場合として政令で定める場合に該当するもの（適格機関投資家私募等を除く。）をいう" en "in this Act, \"public offering\" means a solicitation of applications to acquire newly issued beneficiary certificates that falls under a case specified by Cabinet Order as one made to many persons (excluding private placements with qualified institutional investors, etc.)"]
def «公募» (w : «投資信託委託会社等の事実») (s : Ref «勧誘») : Prop :=
  «新たに発行される受益証券の取得の申込みの勧誘» w s ∧
    w.«多数の者を相手方として行う場合として政令で定める場合に該当する» s = true ∧
    ¬ «適格機関投資家私募等» w s

instance (w : «投資信託委託会社等の事実») (s : Ref «勧誘») : Decidable («公募» w s) := by
  unfold «公募»; infer_instance

/-- 第十項: 一般投資家私募。 -/
@[provision "2/10", term "この法律において「一般投資家私募」とは、新たに発行される受益証券の取得の申込みの勧誘のうち、公募又は適格機関投資家私募等のいずれにも該当しないものをいう" en "in this Act, \"private placement with general investors\" means a solicitation of applications to acquire newly issued beneficiary certificates that is neither a public offering nor a private placement with qualified institutional investors, etc."]
def «一般投資家私募» (w : «投資信託委託会社等の事実») (s : Ref «勧誘») : Prop :=
  «新たに発行される受益証券の取得の申込みの勧誘» w s ∧ ¬ «公募» w s ∧ ¬ «適格機関投資家私募等» w s

instance (w : «投資信託委託会社等の事実») (s : Ref «勧誘») : Decidable («一般投資家私募» w s) := by
  unfold «一般投資家私募»; infer_instance

/-! ## 第十一項 投資信託委託会社 -/

/-- 第十一項: 金融商品取引業者（金融商品取引法第二条第九項に規定する金融商品取引業者のうち、投資運用業を行う者に限り、
信託会社を除く。第二百八条第二項第二号を除き、以下同じ。）。 -/
@[provision "2/11", term "金融商品取引業者（金融商品取引法第二条第九項に規定する金融商品取引業者（同法第二十八条第四項に規定する投資運用業を行う者に限り、信託会社を除く。）をいう。第二百八条第二項第二号を除き、以下同じ" en "financial instruments business operator (a financial instruments business operator under Article 2(9) of the Financial Instruments and Exchange Act that engages in investment management business under Article 28(4) of that Act, excluding trust companies)"]
def «金融商品取引業者» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  w.«金融商品取引法第二条第九項に規定する金融商品取引業者である» p = true ∧
    w.«同法第二十八条第四項に規定する投資運用業を行う» p = true ∧
    ¬ w.«第二条第十一項の信託会社である» p = true

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («金融商品取引業者» w p) := by
  unfold «金融商品取引業者»; infer_instance

/-- 第十一項: 投資信託委託会社（委託者指図型投資信託の委託者である金融商品取引業者）。 -/
@[provision "2/11", term "この法律において「投資信託委託会社」とは、委託者指図型投資信託の委託者である金融商品取引業者（金融商品取引法第二条第九項に規定する金融商品取引業者（同法第二十八条第四項に規定する投資運用業を行う者に限り、信託会社を除く。）をいう。第二百八条第二項第二号を除き、以下同じ。）をいう" en "in this Act, \"investment trust management company\" means a financial instruments business operator that is the settlor of a settlor-instructed investment trust"]
def «投資信託委託会社» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  (∃ t ∈ w.«委託者である委託者指図型投資信託» p, «委託者指図型投資信託» w t ∧ p ∈ w.«信託の委託者» t) ∧
    «金融商品取引業者» w p

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («投資信託委託会社» w p) := by
  unfold «投資信託委託会社»; infer_instance

/-! ## 第十二項〜第二十項 投資法人・投資口・投資法人債 -/

/-- 第十二項: 投資法人。 -/
@[provision "2/12", term "この法律において「投資法人」とは、資産を主として特定資産に対する投資として運用することを目的として、この法律に基づき設立された社団をいう" en "in this Act, \"investment corporation\" means an association established under this Act with the purpose of managing its assets mainly as investment in specified assets"]
def «投資法人» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  w.«資産を主として特定資産に対する投資として運用することを目的とする» p = true ∧
    w.«この法律に基づき設立された社団である» p = true

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («投資法人» w p) := by
  unfold «投資法人»; infer_instance

/-- 第十三項: 登録投資法人。 -/
@[provision "2/13", term "この法律において「登録投資法人」とは、第百八十七条の登録を受けた投資法人をいう" en "in this Act, \"registered investment corporation\" means an investment corporation that has obtained registration under Article 187"]
def «登録投資法人» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  «投資法人» w p ∧ w.«第百八十七条の登録を受けた» p = true

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («登録投資法人» w p) := by
  unfold «登録投資法人»; infer_instance

/-- 第十四項: 投資口。 -/
@[provision "2/14", term "この法律において「投資口」とは、均等の割合的単位に細分化された投資法人の社員の地位をいう" en "in this Act, \"investment unit\" means the status of member of an investment corporation divided into equal proportional units"]
def «投資口» (w : «投資信託委託会社等の事実») (u : Ref «社員の地位») : Prop :=
  w.«均等の割合的単位に細分化された» u = true ∧ «投資法人» w (w.«社員の地位に係る投資法人» u)

instance (w : «投資信託委託会社等の事実») (u : Ref «社員の地位») : Decidable («投資口» w u) := by
  unfold «投資口»; infer_instance

/-- 第十五項: 投資証券（その投資口についての）。 -/
@[provision "2/15", term "この法律において「投資証券」とは、投資口を表示する証券をいう" en "in this Act, \"investment security\" means a certificate representing an investment unit"]
def «投資証券» (w : «投資信託委託会社等の事実») (u : Ref «社員の地位») (c : Ref «証券») : Prop :=
  «投資口» w u ∧ w.«投資口を表示する» c u = true

instance (w : «投資信託委託会社等の事実») (u : Ref «社員の地位») (c : Ref «証券») : Decidable («投資証券» w u c) := by
  unfold «投資証券»; infer_instance

/-- 第十六項: 投資主（投資法人の社員）。この状況の人のうち投資法人であるものの社員である。 -/
@[provision "2/16", term "この法律において「投資主」とは、投資法人の社員をいう" en "in this Act, \"investor\" means a member of an investment corporation"]
def «投資主» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  ∃ c ∈ w.«この状況の人», «投資法人» w c ∧ p ∈ w.«投資法人の社員» c

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («投資主» w p) := by
  unfold «投資主»; infer_instance

/-- 第十七項: 新投資口予約権。 -/
@[provision "2/17", term "この法律において「新投資口予約権」とは、投資法人に対して行使することにより当該投資法人の発行する投資口の交付を受けることができる権利をいう" en "in this Act, \"investment unit subscription right\" means a right whose exercise against an investment corporation entitles the holder to delivery of investment units issued by that investment corporation"]
def «新投資口予約権» (w : «投資信託委託会社等の事実») (r : Ref «第十七項の権利») : Prop :=
  «投資法人» w (w.«行使の相手方である投資法人» r) ∧
    w.«当該投資法人の発行する投資口の交付を受けることができる» r = true

instance (w : «投資信託委託会社等の事実») (r : Ref «第十七項の権利») : Decidable («新投資口予約権» w r) := by
  unfold «新投資口予約権»; infer_instance

/-- 第十八項: 新投資口予約権証券（その新投資口予約権についての）。 -/
@[provision "2/18", term "この法律において「新投資口予約権証券」とは、新投資口予約権を表示する証券をいう" en "in this Act, \"investment unit subscription right certificate\" means a certificate representing an investment unit subscription right"]
def «新投資口予約権証券» (w : «投資信託委託会社等の事実») (r : Ref «第十七項の権利») (c : Ref «証券») : Prop :=
  «新投資口予約権» w r ∧ w.«新投資口予約権を表示する» c r = true

instance (w : «投資信託委託会社等の事実») (r : Ref «第十七項の権利») (c : Ref «証券») :
    Decidable («新投資口予約権証券» w r c) := by
  unfold «新投資口予約権証券»; infer_instance

/-- 第十九項: 投資法人債。 -/
@[provision "2/19", term "この法律において「投資法人債」とは、この法律の規定により投資法人が行う割当てにより発生する当該投資法人を債務者とする金銭債権であつて、第百三十九条の三第一項各号に掲げる事項についての定めに従い償還されるものをいう" en "in this Act, \"investment corporation bond\" means a monetary claim against an investment corporation arising from an allotment it makes under this Act, redeemed in accordance with the terms on the matters listed in the items of Article 139-3(1)"]
def «投資法人債» (w : «投資信託委託会社等の事実») (d : Ref «金銭債権») : Prop :=
  w.«この法律の規定により投資法人が行う割当てにより発生する» d = true ∧
    «投資法人» w (w.«投資法人債の債務者» d) ∧
    w.«第百三十九条の三第一項各号に掲げる事項についての定めに従い償還される» d = true

instance (w : «投資信託委託会社等の事実») (d : Ref «金銭債権») : Decidable («投資法人債» w d) := by
  unfold «投資法人債»; infer_instance

/-- 第二十項: 投資法人債券（その投資法人債についての）。 -/
@[provision "2/20", term "この法律において「投資法人債券」とは、投資法人債を表示する証券をいう" en "in this Act, \"investment corporation bond certificate\" means a certificate representing an investment corporation bond"]
def «投資法人債券» (w : «投資信託委託会社等の事実») (d : Ref «金銭債権») (c : Ref «証券») : Prop :=
  «投資法人債» w d ∧ w.«投資法人債を表示する» c d = true

instance (w : «投資信託委託会社等の事実») (d : Ref «金銭債権») (c : Ref «証券») : Decidable («投資法人債券» w d c) := by
  unfold «投資法人債券»; infer_instance

/-! ## 第二十一項〜第二十三項 資産運用会社・資産保管会社・一般事務受託者 -/

/-- 第二十一項: 資産運用会社。この状況の人のうち登録投資法人であるものの委託を受けてその資産の運用に係る業務を行う
金融商品取引業者。 -/
@[provision "2/21", term "この法律において「資産運用会社」とは、登録投資法人の委託を受けてその資産の運用に係る業務を行う金融商品取引業者をいう" en "in this Act, \"asset management company\" means a financial instruments business operator that carries on the business of managing the assets of a registered investment corporation under its entrustment"]
def «資産運用会社» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  (∃ c ∈ w.«この状況の人», «登録投資法人» w c ∧ w.«委託を受けてその資産の運用に係る業務を行う» p c = true) ∧
    «金融商品取引業者» w p

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («資産運用会社» w p) := by
  unfold «資産運用会社»; infer_instance

/-- 第二十二項: 資産保管会社。 -/
@[provision "2/22", term "この法律において「資産保管会社」とは、登録投資法人の委託を受けてその資産の保管に係る業務を行う法人をいう" en "in this Act, \"asset custody company\" means a juridical person that carries on the business of custody of the assets of a registered investment corporation under its entrustment"]
def «資産保管会社» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  (∃ c ∈ w.«この状況の人», «登録投資法人» w c ∧ w.«委託を受けてその資産の保管に係る業務を行う» p c = true) ∧
    «民法».«法人» (w.«人としての事実» p)

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («資産保管会社» w p) := by
  unfold «資産保管会社»; infer_instance

/-- 第二十三項: 一般事務受託者。 -/
@[provision "2/23", term "この法律において「一般事務受託者」とは、投資法人の委託を受けてその資産の運用及び保管に係る業務以外の業務に係る事務を行う者をいう" en "in this Act, \"administrative agent\" means a person that carries on, under entrustment by an investment corporation, administrative work for business other than the management and custody of its assets"]
def «一般事務受託者» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  ∃ c ∈ w.«この状況の人», «投資法人» w c ∧
    w.«委託を受けてその資産の運用及び保管に係る業務以外の業務に係る事務を行う» p c = true

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («一般事務受託者» w p) := by
  unfold «一般事務受託者»; infer_instance

/-! ## 第二十五項 外国投資法人 -/

/-- 第二十五項: 外国投資法人。 -/
@[provision "2/25", term "この法律において「外国投資法人」とは、外国の法令に準拠して設立された法人たる社団又は権利能力のない社団で、投資証券、新投資口予約権証券又は投資法人債券に類する証券を発行するものをいう" en "in this Act, \"foreign investment corporation\" means an association that is a juridical person, or an association without legal capacity, established in conformity with foreign laws, that issues certificates similar to investment securities, investment unit subscription right certificates or investment corporation bond certificates"]
def «外国投資法人» (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Prop :=
  w.«外国の法令に準拠して設立された» p = true ∧
    (w.«法人たる社団である» p = true ∨ w.«権利能力のない社団である» p = true) ∧
    w.«投資証券、新投資口予約権証券又は投資法人債券に類する証券を発行する» p = true

instance (w : «投資信託委託会社等の事実») (p : Ref «民法».«人») : Decidable («外国投資法人» w p) := by
  unfold «外国投資法人»; infer_instance

end «投資信託及び投資法人に関する法律»
