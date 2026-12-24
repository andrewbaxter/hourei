import Horei

/-!
# 民法 — 人（第三条・第二十二条・第二十三条・第三十三条・第三十五条・第三十六条・第八百八十二条）と、人について他の法令が問う共有の事実

権利義務の主体である「人」(`«人»`) と、人ごとの事実の束 (`«人の事実»`) をここに置く。他の法令の規律は、
対象となる者を `Ref «民法».«人»` で受け取り、その者の別（個人、法人、外国法人）や住所、死亡、設立の日を
`«人の事実»` で問い、自らは問わない。

民法が自ら定めるところ（この法律の文言に結び付けた宣言）:

* 第二十二条: 各人の生活の本拠がその者の住所（`«住所»`, `«生活の本拠»`, `«第二十二条_住所»`）。
* 第二十三条: 住所が知れないときの居所、日本に住所を有しない者の日本における居所（`«民法第二十三条の事実»`）。
  第二項の「日本人又は外国人」が個人（自然人）の文言である（`«人の種別».«個人»`, `«個人»`）。
* 第三十三条: 法人は法律の規定によらなければ成立しない（第一項）。法人の設立、組織、運営及び管理は法律の
  定めるところによる（第二項。`«設立の日»` はここの「設立」）。
* 第三十五条: 外国法人の成立の認許（第一項）と、認許された外国法人の私権（第二項。`«権利»`）。
* 第三十六条: 法人及び外国法人の登記。「法人及び外国法人」が法人（外国法人を含む。）の文言（`«法人»`）、
  「法人」「外国法人」が `«人の種別»` の文言である。
* 第八百八十二条: 相続は死亡によつて開始する（`«死亡した日»`）。

人について他の法令が問う共有の事実のうち、民法の文言にないもの（法人における地位、特別法上の金融機関の種類、
公的主体の別、解散・合併・職員など）は、それを定める法令（会社法、預金保険法、保険業法、銀行法施行令、民事訴訟法、
地方自治法、独立行政法人通則法等）の条文に結び付けている。このモジュールは `instrument` を複数回宣言する:
各 `instrument` 行以降の `provision` はその法令の条文を指す。名称と名前空間 `«民法»` は、これらを用いる三百余りの
モジュールのために変えていない。会社法・預金保険法・保険業法の条文はスナップショットの文言どおりである。
スナップショットのない法令（民事訴訟法、地方自治法、独立行政法人通則法、国立大学法人法、地方独立行政法人法、
郵政民営化関係の機構法、農林中央金庫法）の宣言は条文を未確認の `status "external"` の置き場所であり、その法令が符号化されたときに
置き換わる。適用側の法令の文言しかない事実（職員、常務に従事する、地位を退いた日等）は条文を持たない
`status "external"` の用語として置いてある。
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-! ## 人とその別 -/

/-- 権利義務の主体の別。個人（自然人。第二十三条第二項の「日本人又は外国人」）、法人（外国法人を除く。第三十六条の
「法人」）、外国法人（同条）、法人でない社団又は財団（民事訴訟法第二十九条）のいずれか一つ。 -/
@[provision "36/1"]
inductive «人の種別» where
  /-- 個人（自然人）。日本人又は外国人。 -/
  | «個人»
  /-- 法人（外国法人を除く。）。 -/
  | «内国法人»
  /-- 外国法人。 -/
  | «外国法人»
  /-- 法人でない社団又は財団（代表者又は管理人の定めのあるもの。民事訴訟法第二十九条）。個人でも法人でもない。 -/
  | «法人でない社団又は財団»
  deriving Repr, DecidableEq
attribute [provision "23/2", term "日本人" "外国人" en "a Japanese national or a foreigner (a natural person)"] «民法».«人の種別».«個人»
attribute [provision "36/1", term "法人" context "法人及び" en "juridical person (other than a foreign juridical person)"] «民法».«人の種別».«内国法人»
attribute [provision "36/1", term "外国法人" en "foreign juridical person"] «民法».«人の種別».«外国法人»

instrument "408AC0000000109" "408AC0000000109_20260624_508AC0000000046" "法律" "民事訴訟法"
attribute [provision "29", term "法人でない社団又は財団" en "association or foundation without legal personality" status "external"] «民法».«人の種別».«法人でない社団又は財団»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-- 権利義務の主体である一人の者（第二十二条の「各人」）。他の法令の規律は、対象となる者をこの構造で受け取る。 -/
@[provision "22/1", term "各人" en "each person", party]
structure «人» where
  /-- 個人、法人（外国法人を除く。）、外国法人、法人でない社団又は財団の別。 -/
  «種別» : «人の種別»
  deriving Repr, DecidableEq

/-- 住所（第二十二条）。人の生活の本拠であり、第二十三条により居所がこれとみなされることがある。 -/
@[provision "22/1", term "住所" en "domicile", entity]
structure «住所» where
  deriving Repr, DecidableEq

/-- 権利（第三十五条第二項）。認許された外国法人が有する私権の一つ一つ。 -/
@[provision "35/2", term "権利" context "特別の規定がある権利" en "right", entity]
structure «権利» where
  deriving Repr, DecidableEq

/-- 法人（外国法人を含む。第三十六条の「法人及び外国法人」）である。 -/
@[provision "36/1", term "法人及び外国法人" en "juridical persons and foreign juridical persons"]
def «法人» (p : «人») : Prop :=
  p.«種別» = «人の種別».«内国法人» ∨ p.«種別» = «人の種別».«外国法人»

instance (p : «人») : Decidable («法人» p) := by
  unfold «法人»; infer_instance

/-- 外国法人（第三十五条第一項）である。 -/
@[provision "35/1", term "外国法人" context "外国法人は、国" en "foreign juridical person"]
def «外国法人» (p : «人») : Prop :=
  p.«種別» = «人の種別».«外国法人»

instance (p : «人») : Decidable («外国法人» p) := by
  unfold «外国法人»; infer_instance

/-- 個人（自然人。第二十三条第二項の、日本人又は外国人のいずれかである者）である。 -/
@[provision "23/2", term "その者が日本人又は外国人のいずれであるかを問わず" en "whether that person is a Japanese national or a foreigner (a natural person)"]
def «個人» (p : «人») : Prop :=
  p.«種別» = «人の種別».«個人»

instance (p : «人») : Decidable («個人» p) := by
  unfold «個人»; infer_instance

instrument "408AC0000000109" "408AC0000000109_20260624_508AC0000000046" "法律" "民事訴訟法"

/-- 法人でない社団又は財団で代表者又は管理人の定めがあるもの（民事訴訟法第二十九条）である。 -/
@[provision "29", term "法人でない社団又は財団で代表者又は管理人の定めがあるもの" en "association or foundation without legal personality for which a representative or administrator is designated" status "external"]
def «法人でない社団又は財団» (p : «人») : Prop :=
  p.«種別» = «人の種別».«法人でない社団又は財団»

instance (p : «人») : Decidable («法人でない社団又は財団» p) := by
  unfold «法人でない社団又は財団»; infer_instance

/-! ## 他の法令が定める別（置き場所） -/

instrument "322AC0000000067" "322AC0000000067_20261203_508AC0000000027" "法律" "地方自治法"

/-- 公的な主体の別（国、地方公共団体及び法律により直接に又は特別の設立行為をもつて設立される公的な法人）。各法令がこれらを
名指すときは、この別を問う。各別はそれを定める法令（地方自治法、独立行政法人通則法、国立大学法人法、地方独立行政法人法）の
置き場所である。 -/
@[provision "1_3"]
inductive «公的主体の別» where
  | «国»
  | «地方公共団体»
  /-- 独立行政法人通則法第二条第一項に規定する独立行政法人。 -/
  | «独立行政法人»
  /-- 国立大学法人法第二条第一項に規定する国立大学法人。 -/
  | «国立大学法人»
  /-- 国立大学法人法第二条第三項に規定する大学共同利用機関法人。 -/
  | «大学共同利用機関法人»
  /-- 地方独立行政法人法第二条第一項に規定する地方独立行政法人。 -/
  | «地方独立行政法人»
  /-- 公的な主体でない者（いずれでもない。法令の語ではない。）。 -/
  | «その他の者»
  deriving Repr, DecidableEq
attribute [provision "1_2/2", term "国" context "国は、前項" en "the State" status "external"] «民法».«公的主体の別».«国»
attribute [provision "1_3/1", term "地方公共団体" context "地方公共団体は、普通" en "local public entity" status "external"] «民法».«公的主体の別».«地方公共団体»
attribute [term "その他の者" en "none of these (not a public entity)" status "external"] «民法».«公的主体の別».«その他の者»

instrument "411AC0000000103" "411AC0000000103_20250601_504AC0000000068" "法律" "独立行政法人通則法"
attribute [provision "2/1", term "独立行政法人" en "incorporated administrative agency" status "external"] «民法».«公的主体の別».«独立行政法人»

instrument "415AC0000000112" "415AC0000000112_20250601_504AC0000000068" "法律" "国立大学法人法"
attribute [provision "2/1", term "国立大学法人" en "national university corporation" status "external"] «民法».«公的主体の別».«国立大学法人»
attribute [provision "2/3", term "大学共同利用機関法人" en "inter-university research institute corporation" status "external"] «民法».«公的主体の別».«大学共同利用機関法人»

instrument "415AC0000000118" "415AC0000000118_20260924_506AC0000000065" "法律" "地方独立行政法人法"
attribute [provision "2/1", term "地方独立行政法人" en "local incorporated administrative agency" status "external"] «民法».«公的主体の別».«地方独立行政法人»

instrument "346AC0000000034" "346AC0000000034_20260812_508AC0000000064" "法律" "預金保険法"

/-- 特別の法律により設立される金融機関の種類（その者の設立の根拠法による。銀行であるかは免許による別の事実。）。
預金保険法第二条第一項が掲げるもの、銀行法施行令第十六条の八第一項が掲げるもの（農業協同組合、漁業協同組合等）、
保険業法第二条第七項の外国保険会社等、独立行政法人郵便貯金簡易生命保険管理・郵便局ネットワーク支援機構の別。 -/
@[provision "2/1"]
inductive «特別法上の金融機関の種類» where
  | «株式会社商工組合中央金庫»
  | «信用金庫»
  | «信用金庫連合会»
  | «信用協同組合»
  /-- 中小企業等協同組合法第九条の九第一項第一号の事業を行う協同組合連合会（信用協同組合連合会）。 -/
  | «信用協同組合連合会»
  | «労働金庫»
  | «労働金庫連合会»
  | «農林中央金庫»
  | «農業協同組合»
  | «農業協同組合連合会»
  | «漁業協同組合»
  | «漁業協同組合連合会»
  | «水産加工業協同組合»
  | «水産加工業協同組合連合会»
  /-- 外国保険会社等（保険業法第二条第七項）。 -/
  | «外国保険会社等»
  /-- 独立行政法人郵便貯金簡易生命保険管理・郵便局ネットワーク支援機構。 -/
  | «郵便貯金簡易生命保険管理・郵便局ネットワーク支援機構»
  /-- いずれでもない（法令の語ではない。）。 -/
  | «いずれでもない»
  deriving Repr, DecidableEq
attribute [provision "2/1/9", term "株式会社商工組合中央金庫" en "Shoko Chukin Bank, Ltd." status "external"] «民法».«特別法上の金融機関の種類».«株式会社商工組合中央金庫»
attribute [provision "2/1/3", term "信用金庫" en "shinkin bank" status "external"] «民法».«特別法上の金融機関の種類».«信用金庫»
attribute [provision "2/1/6", term "信用金庫連合会" en "federation of shinkin banks" status "external"] «民法».«特別法上の金融機関の種類».«信用金庫連合会»
attribute [provision "2/1/4", term "信用協同組合" en "credit cooperative" status "external"] «民法».«特別法上の金融機関の種類».«信用協同組合»
attribute [provision "2/1/7", term "中小企業等協同組合法（昭和二十四年法律第百八十一号）第九条の九第一項第一号の事業を行う協同組合連合会" en "federation of cooperatives conducting the business under Article 9-9(1)(i) of the Small and Medium-Sized Enterprise Cooperatives Act" status "external"] «民法».«特別法上の金融機関の種類».«信用協同組合連合会»
attribute [provision "2/1/5", term "労働金庫" en "labor bank" status "external"] «民法».«特別法上の金融機関の種類».«労働金庫»
attribute [provision "2/1/8", term "労働金庫連合会" en "federation of labor banks" status "external"] «民法».«特別法上の金融機関の種類».«労働金庫連合会»
attribute [term "いずれでもない" en "none of these" status "external"] «民法».«特別法上の金融機関の種類».«いずれでもない»

instrument "357CO0000000040" "357CO0000000040_20260525_507CO0000000244" "政令" "銀行法施行令"
attribute [provision "16_8/1/5", term "農業協同組合（農業協同組合法第十条第一項第三号の事業を行うものに限る。）" en "agricultural cooperative (limited to one conducting the business under Article 10(1)(iii) of the Agricultural Cooperatives Act)" status "external"] «民法».«特別法上の金融機関の種類».«農業協同組合»
attribute [provision "16_8/1/5", term "農業協同組合連合会（同号の事業を行うものに限る。）" en "federation of agricultural cooperatives (limited to one conducting the business under that item)" status "external"] «民法».«特別法上の金融機関の種類».«農業協同組合連合会»
attribute [provision "16_8/1/6", term "漁業協同組合（水産業協同組合法第十一条第一項第四号の事業を行うものに限る。）" en "fishery cooperative (limited to one conducting the business under Article 11(1)(iv) of the Fishery Cooperatives Act)" status "external"] «民法».«特別法上の金融機関の種類».«漁業協同組合»
attribute [provision "16_8/1/6", term "漁業協同組合連合会（同法第八十七条第一項第四号の事業を行うものに限る。）" en "federation of fishery cooperatives (limited to one conducting the business under Article 87(1)(iv) of that Act)" status "external"] «民法».«特別法上の金融機関の種類».«漁業協同組合連合会»
attribute [provision "16_8/1/6", term "水産加工業協同組合（同法第九十三条第一項第二号の事業を行うものに限る。）" en "fishery processing cooperative (limited to one conducting the business under Article 93(1)(ii) of that Act)" status "external"] «民法».«特別法上の金融機関の種類».«水産加工業協同組合»
attribute [provision "16_8/1/6", term "水産加工業協同組合連合会（同法第九十七条第一項第二号の事業を行うものに限る。）" en "federation of fishery processing cooperatives (limited to one conducting the business under Article 97(1)(ii) of that Act)" status "external"] «民法».«特別法上の金融機関の種類».«水産加工業協同組合連合会»

instrument "413AC0000000093" "413AC0000000093_20260812_508AC0000000064" "法律" "農林中央金庫法"
attribute [provision "1", term "農林中央金庫" en "Norinchukin Bank" status "external"] «民法».«特別法上の金融機関の種類».«農林中央金庫»

instrument "407AC0000000105" "407AC0000000105_20260812_508AC0000000064" "法律" "保険業法"
attribute [provision "2/7", term "外国保険会社等" context "「外国保険会社等」" en "foreign insurance company, etc." status "external"] «民法».«特別法上の金融機関の種類».«外国保険会社等»

instrument "417AC0000000101" "417AC0000000101_20261218_508AC0000000098" "法律" "独立行政法人郵便貯金簡易生命保険管理・郵便局ネットワーク支援機構法"
attribute [provision "1", term "独立行政法人郵便貯金簡易生命保険管理・郵便局ネットワーク支援機構" en "Organization for Postal Savings, Postal Life Insurance and Post Office Network" status "external"] «民法».«特別法上の金融機関の種類».«郵便貯金簡易生命保険管理・郵便局ネットワーク支援機構»

instrument "417AC0000000086" "417AC0000000086_20260812_508AC0000000064" "法律" "会社法"

/-- 法人における地位（会社法、一般社団法人及び一般財団法人に関する法律その他の法人の根拠法が定める機関の地位）。会社法
第九百四十三条第一項第三号の「理事等（理事、取締役、執行役、業務を執行する社員、監事若しくは監査役又はこれらに準ずる者）」
と、同法が別に定める地位（会計参与、会計監査人、監査等委員、監査委員、清算人、無限責任社員、有限責任社員、日本における
代表者）、民事訴訟法第二十九条の代表者又は管理人。各法令の「役員」は、この地位のうちどれに就いている者をいうかの定義である。 -/
@[provision "943/1/3"]
inductive «法人における地位» where
  /-- 取締役。 -/
  | «取締役»
  /-- 執行役。 -/
  | «執行役»
  /-- 会計参与。 -/
  | «会計参与»
  /-- 監査役。 -/
  | «監査役»
  /-- 監査等委員（会社法第三百三十一条第三項）。取締役でもある者は両方の地位に就く。 -/
  | «監査等委員»
  /-- 監査委員（会社法第四百条第四項）。取締役でもある者は両方の地位に就く。 -/
  | «監査委員»
  /-- 会計監査人。 -/
  | «会計監査人»
  /-- 理事。 -/
  | «理事»
  /-- 監事。 -/
  | «監事»
  /-- 無限責任社員（持分会社。会社法第五百七十六条第一項第五号）。 -/
  | «無限責任社員»
  /-- 有限責任社員（持分会社。会社法第五百七十六条第一項第五号）。 -/
  | «有限責任社員»
  /-- 業務を執行する社員（会社法第五百九十八条第一項）。 -/
  | «業務を執行する社員»
  /-- 清算人（会社法第四百七十八条第一項）。 -/
  | «清算人»
  /-- 代表者又は管理人（法人でない社団又は財団。民事訴訟法第二十九条）。 -/
  | «代表者又は管理人»
  /-- 日本における代表者（外国会社。会社法第八百十七条第一項）。 -/
  | «日本における代表者»
  /-- これらに準ずる者（外国の法令上これらと同様に取り扱われている者を含む。）。 -/
  | «これらに準ずる者»
  deriving Repr, DecidableEq
attribute [provision "329/1", term "取締役" en "director" status "external"] «民法».«法人における地位».«取締役»
attribute [provision "402/1", term "執行役" en "executive officer" status "external"] «民法».«法人における地位».«執行役»
attribute [provision "329/1", term "会計参与" en "accounting advisor" status "external"] «民法».«法人における地位».«会計参与»
attribute [provision "329/1", term "監査役" en "company auditor" status "external"] «民法».«法人における地位».«監査役»
attribute [provision "331/3", term "監査等委員" context "監査等委員である" en "audit and supervisory committee member" status "external"] «民法».«法人における地位».«監査等委員»
attribute [provision "400/4", term "監査委員" context "「監査委員」" en "audit committee member" status "external"] «民法».«法人における地位».«監査委員»
attribute [provision "329/1", term "会計監査人" en "accounting auditor" status "external"] «民法».«法人における地位».«会計監査人»
attribute [provision "943/1/3", term "理事" context "（理事、" en "director (of a non-company juridical person)" status "external"] «民法».«法人における地位».«理事»
attribute [provision "943/1/3", term "監事" en "auditor (of a non-company juridical person)" status "external"] «民法».«法人における地位».«監事»
attribute [provision "576/1/5", term "無限責任社員" en "unlimited liability partner" status "external"] «民法».«法人における地位».«無限責任社員»
attribute [provision "576/1/5", term "有限責任社員" en "limited liability partner" status "external"] «民法».«法人における地位».«有限責任社員»
attribute [provision "598/1", term "業務を執行する社員" context "法人が業務を執行する社員" en "partner who executes business" status "external"] «民法».«法人における地位».«業務を執行する社員»
attribute [provision "478/1", term "清算人" en "liquidator" status "external"] «民法».«法人における地位».«清算人»
attribute [provision "817/1", term "日本における代表者" context "日本における代表者を定め" en "representative in Japan" status "external"] «民法».«法人における地位».«日本における代表者»
attribute [provision "943/1/3", term "これらに準ずる者" en "person equivalent to these" status "external"] «民法».«法人における地位».«これらに準ずる者»

instrument "408AC0000000109" "408AC0000000109_20260624_508AC0000000046" "法律" "民事訴訟法"
attribute [provision "29", term "代表者又は管理人" en "representative or administrator" status "external"] «民法».«法人における地位».«代表者又は管理人»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-! ## 民法の各条の事実 -/

/-- 第二十三条（居所）の事実。 -/
@[provision "23", situation]
structure «民法第二十三条の事実» where
  /-- 第二項: その者が日本に住所を有するか（法人にあつては本店又は主たる事務所の所在地）。 -/
  «国内に住所を有する» : Ref «人» → Bool
  /-- 第二項: その者が日本における居所を有するか。 -/
  «国内に居所を有する» : Ref «人» → Bool
  /-- 第二項: その者（個人）が日本人（日本の国籍を有する者）であるか。有しない個人は外国人。 -/
  «日本の国籍を有する» : Ref «人» → Bool
  /-- 第一項: その者の住所が知れないか。 -/
  «住所が知れない» : Ref «人» → Bool
  /-- 第一項: その者の居所（ないときは none）。 -/
  «居所» : Ref «人» → Option (Ref «住所»)
  /-- 第二項ただし書: 準拠法を定める法律に従いその者の住所地法によるべき場合か。 -/
  «準拠法を定める法律に従いその者の住所地法によるべき» : Ref «人» → Bool
attribute [provision "23/2", term "日本に住所を有し" en "has a domicile in Japan"] «民法».«民法第二十三条の事実».«国内に住所を有する»
attribute [provision "23/2", term "日本における居所" en "residence in Japan"] «民法».«民法第二十三条の事実».«国内に居所を有する»
attribute [provision "23/2", term "日本人" en "Japanese national"] «民法».«民法第二十三条の事実».«日本の国籍を有する»
attribute [provision "23/1", term "住所が知れない" en "the domicile is unknown"] «民法».«民法第二十三条の事実».«住所が知れない»
attribute [provision "23/1", term "居所" en "residence"] «民法».«民法第二十三条の事実».«居所»
attribute [provision "23/2", term "準拠法を定める法律に従いその者の住所地法によるべき" en "the law of the person's domicile governs under the act determining the applicable law" status "external"] «民法».«民法第二十三条の事実».«準拠法を定める法律に従いその者の住所地法によるべき»

/-- 第三十三条（法人の成立等）の事実。 -/
@[provision "33", situation]
structure «民法第三十三条の事実» where
  /-- 第一項: その者（法人）がこの法律その他の法律の規定により成立したか。 -/
  «この法律その他の法律の規定により成立した» : Ref «人» → Bool
  /-- 第二項: その者（法人等）が設立された日（個人、又は不明のときは none）。 -/
  «設立の日» : Ref «人» → Option Date
  /-- 第二項: その者（法人）の設立、組織、運営及び管理がこの法律その他の法律の定めるところによつているか。 -/
  «この法律その他の法律の定めるところによる» : Ref «人» → Bool
attribute [provision "33/1", term "この法律その他の法律の規定によ" en "under the provisions of this Act or other Acts"] «民法».«民法第三十三条の事実».«この法律その他の法律の規定により成立した»
attribute [provision "33/2", term "設立" en "establishment"] «民法».«民法第三十三条の事実».«設立の日»
attribute [provision "33/2", term "この法律その他の法律の定めるところによる" en "as provided for by this Act and other Acts"] «民法».«民法第三十三条の事実».«この法律その他の法律の定めるところによる»

/-- 第三十五条（外国法人）の事実。 -/
@[provision "35", situation]
structure «民法第三十五条の事実» where
  /-- 第一項: その外国法人が国（外国の国家）であるか。 -/
  «外国である» : Ref «人» → Bool
  /-- 第一項: その外国法人が国の行政区画であるか。 -/
  «国の行政区画である» : Ref «人» → Bool
  /-- 第一項: その外国法人が外国会社であるか。 -/
  «外国会社である» : Ref «人» → Bool
  /-- 第一項ただし書: その外国法人が法律又は条約の規定により認許されたか。 -/
  «法律又は条約の規定により認許された» : Ref «人» → Bool
  /-- 第二項ただし書: その権利が外国人が享有することのできない権利か。 -/
  «外国人が享有することのできない» : Ref «権利» → Bool
  /-- 第二項ただし書: その権利について法律又は条約中に特別の規定があるか。 -/
  «法律又は条約中に特別の規定がある» : Ref «権利» → Bool
attribute [provision "35/1", term "国" context "は、国、" en "a (foreign) state"] «民法».«民法第三十五条の事実».«外国である»
attribute [provision "35/1", term "国の行政区画" en "administrative division of a state"] «民法».«民法第三十五条の事実».«国の行政区画である»
attribute [provision "35/1", term "外国会社" en "foreign company"] «民法».«民法第三十五条の事実».«外国会社である»
attribute [provision "35/1", term "法律又は条約の規定により認許された" en "recognized under the provisions of an act or a treaty"] «民法».«民法第三十五条の事実».«法律又は条約の規定により認許された»
attribute [provision "35/2", term "外国人が享有することのできない" en "which foreigners cannot enjoy"] «民法».«民法第三十五条の事実».«外国人が享有することのできない»
attribute [provision "35/2", term "法律又は条約中に特別の規定がある" en "for which an act or a treaty has special provisions"] «民法».«民法第三十五条の事実».«法律又は条約中に特別の規定がある»

/-- 第三十六条（登記）の事実。 -/
@[provision "36/1", situation]
structure «民法第三十六条の事実» where
  /-- その法人又は外国法人がこの法律その他の法令の定めるところにより登記をしたか。 -/
  «この法律その他の法令の定めるところにより登記をした» : Ref «人» → Bool
attribute [provision "36/1", term "この法律その他の法令の定めるところにより、登記をする" en "registers as provided for by this Act and other laws and regulations"] «民法».«民法第三十六条の事実».«この法律その他の法令の定めるところにより登記をした»

/-- 第八百八十二条（相続開始の原因）の事実。 -/
@[provision "882/1", situation]
structure «民法第八百八十二条の事実» where
  /-- その者（個人）が死亡した日（死亡していなければ none）。 -/
  «死亡した日» : Ref «人» → Option Date
attribute [provision "882/1", term "死亡" en "death"] «民法».«民法第八百八十二条の事実».«死亡した日»

instrument "417AC0000000086" "417AC0000000086_20260812_508AC0000000064" "法律" "会社法"

/-! ## 会社法の各条の事実（人について他の法令が問う共有の事実の置き場所） -/

/-- 会社法第九百四十三条第一項第三号（理事等）の事実。法人における地位。 -/
@[provision "943/1/3", situation]
structure «会社法第九百四十三条の事実» where
  /-- その者（第二引数）がその法人（第一引数）において就いている地位（挙げたものがすべてである。）。各法令の
  「役員」「取締役等」は、この地位で定める。ある法人の役員は、この状況の人のうちこの地位に就いている者である。 -/
  «就いている地位» : («法人» : Ref «人») → («者» : Ref «人») → List «法人における地位»
attribute [provision "943/1/3", term "その業務を行う理事等" en "the directors, etc. who conduct its business" status "external"] «民法».«会社法第九百四十三条の事実».«就いている地位»

/-- 会社法第三百四十六条第一項（役員等に欠員を生じた場合の措置）の事実。地位を退いた日。 -/
@[provision "346/1", situation]
structure «会社法第三百四十六条の事実» where
  /-- その者（第二引数）がその法人（第一引数）のその地位を最後に退いた日（就いたことがなく、又は現に就いているときは none）。「…前三十日以内に役員であつた者」などの判断に用いる。 -/
  «地位を退いた日» : («法人» : Ref «人») → («者» : Ref «人») → «法人における地位» → Option Date
attribute [provision "346/1", term "退任" en "retirement from office" status "external"] «民法».«会社法第三百四十六条の事実».«地位を退いた日»

/-- 会社法第五百九十八条第一項（法人が業務を執行する社員である場合の特則）の事実。職務を行うべき者。 -/
@[provision "598/1", situation]
structure «会社法第五百九十八条の事実» where
  /-- 法人である役員（第二引数）がその法人（第一引数）の役員の職務を行うべき者として選任した者（第三引数）であるか（会社法第五百九十八条第一項等）。 -/
  «職務を行うべき者» : («法人» : Ref «人») → («法人である役員» : Ref «人») → («者» : Ref «人») → Bool
attribute [provision "598/1", term "職務を行うべき者" en "person to perform the duties" status "external"] «民法».«会社法第五百九十八条の事実».«職務を行うべき者»

/-- 会社法第二条第二号（外国会社）の事実。外国の団体であるか。 -/
@[provision "2/1/2", situation]
structure «会社法第二条の事実» where
  /-- その者（法人でない社団又は財団その他の団体）が外国の団体（外国の法令に準拠して設立された法人その他の外国の団体。会社法第二条第二号）であるか。 -/
  «外国の団体である» : Ref «人» → Bool
attribute [provision "2/1/2", term "外国の法令に準拠して設立された法人その他の外国の団体" en "juridical person established under foreign laws or other foreign organization" status "external"] «民法».«会社法第二条の事実».«外国の団体である»

/-- 会社法第四百七十一条（解散の事由）の事実。解散した日、合併により消滅した日。 -/
@[provision "471/1", situation]
structure «会社法第四百七十一条の事実» where
  /-- その者（法人）が解散した日（合併による解散を含まない。解散していなければ none。会社法第四百七十一条）。 -/
  «解散した日» : Ref «人» → Option Date
  /-- その者（法人）が合併により消滅した日（消滅していなければ none。会社法第四百七十一条第四号）。 -/
  «合併により消滅した日» : Ref «人» → Option Date
attribute [provision "471/1", term "解散" context "事由によって解散する" en "dissolution" status "external"] «民法».«会社法第四百七十一条の事実».«解散した日»
attribute [provision "471/1/4", term "合併により当該株式会社が消滅する" en "the company ceases to exist through a merger" status "external"] «民法».«会社法第四百七十一条の事実».«合併により消滅した日»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-! ## 人の事実（共有の束） -/

/-- 人に関する事実（人ごと）。第二十二条の各人の生活の本拠と、第二十三条・第三十三条・第三十五条・第三十六条・
第八百八十二条の事実を束ね、他の法令が人について問う共有の事実（法人における地位、職員、金融機関としての種類等）を
併せ持つ。他の法令の規律は、ある者の別（個人、法人、外国法人）等をこの状況で問い、自らは問わない（その状況がこれを
`extends` する。）。 -/
@[provision "22/1", situation]
structure «人の事実» extends «民法第二十三条の事実», «民法第三十三条の事実», «民法第三十五条の事実», «民法第三十六条の事実»,
    «民法第八百八十二条の事実», «会社法第九百四十三条の事実», «会社法第三百四十六条の事実», «会社法第五百九十八条の事実»,
    «会社法第二条の事実», «会社法第四百七十一条の事実» where
  /-- その者（各人）の別（個人、法人（外国法人を除く。）、外国法人）。 -/
  «人としての事実» : Ref «人» → «人»
  /-- この状況の人（すべて。挙げたものがすべてである。）。ある者を他の者を通じて定める規定（「当該銀行を子会社と
  する銀行持株会社」）は、この一覧の中から探す（構造の定義域。法令の語ではない。）。 -/
  «この状況の人» : List (Ref «人»)
  /-- 第二十二条: その者の生活の本拠（不明のときは none）。 -/
  «生活の本拠» : Ref «人» → Option (Ref «住所»)
  /-- その者（第二引数）がその法人（第一引数）の常務に従事しているか（銀行法第七条等の適用側の文言）。 -/
  «常務に従事する» : («法人» : Ref «人») → («者» : Ref «人») → Bool
  /-- その者（第三引数）が法人である役員（第二引数）のその法人（第一引数）における職務を行うべき者を最後に退いた日（そうであつたことがなく、又は現にそうであるときは none）。 -/
  «職務を行うべき者を退いた日» : («法人» : Ref «人») → («法人である役員» : Ref «人») → («者» : Ref «人») → Option Date
  /-- その者（第二引数）がその法人等（第一引数）の職員（役員以外の従業者）であるか（適用側の法令の文言）。 -/
  «法人の職員である» : («法人» : Ref «人») → («者» : Ref «人») → Bool
  /-- その者（第二引数）がその法人等（第一引数）の職員の職を最後に退いた日（職員であつたことがなく、又は現に職員であるときは none）。 -/
  «職員の職を退いた日» : («法人» : Ref «人») → («者» : Ref «人») → Option Date
  /-- その者の特別法上の金融機関としての種類（いずれでもなければ いずれでもない）。 -/
  «金融機関としての種類» : Ref «人» → «特別法上の金融機関の種類»
  /-- その者（第一引数）がその者（第二引数）に対して債務を負うか（第二引数が債権者である。民法第三編の債権債務関係。）。 -/
  «債務を負う» : («債務者» : Ref «人») → («債権者» : Ref «人») → Bool
  /-- その者の公的主体の別（国、地方公共団体、独立行政法人等。いずれでもなければ その他の者）。 -/
  «公的主体としての別» : Ref «人» → «公的主体の別»
attribute [provision "22/1", term "各人" en "each person"] «民法».«人の事実».«人としての事実»
attribute [term "この状況の人" en "the persons of this situation (the domain; not statutory wording)"] «民法».«人の事実».«この状況の人»
attribute [provision "22/1", term "生活の本拠" en "the base of one's life"] «民法».«人の事実».«生活の本拠»
attribute [term "常務に従事する" en "engages in the ordinary business" status "external"] «民法».«人の事実».«常務に従事する»
attribute [term "職務を行うべき者を退いた日" en "date of ceasing to be the person to perform the duties" status "external"] «民法».«人の事実».«職務を行うべき者を退いた日»
attribute [term "法人の職員である" en "is an employee of the juridical person" status "external"] «民法».«人の事実».«法人の職員である»
attribute [term "職員の職を退いた日" en "date of leaving the position of employee" status "external"] «民法».«人の事実».«職員の職を退いた日»
attribute [term "債務を負う" en "owes an obligation to" status "external"] «民法».«人の事実».«債務を負う»

instrument "417AC0000000086" "417AC0000000086_20260812_508AC0000000064" "法律" "会社法"

/-- その者がその法人の通常の意味の役員である: 会社法第九百四十三条第一項第三号の「理事等」（理事、取締役、執行役、業務を執行する社員、
監事若しくは監査役又はこれらに準ずる者）のいずれかの地位又は会計参与（同法第三百二十九条第一項の役員）に就いている。役員の定義を
置かずに「役員」「役員であつた者」という他の法令の規定（銀行法施行規則第十四条の七、第三十四条の四十八、第三十四条の六十三の二十四、
第三十四条の七十一、第三十四条の七十二、割賦販売法第三十五条の二十二、第四十九条の二、第五十五条の二、銀行法施行令第十六条の八の二）が用いる。
会計参与を加える分は同号の文言を超えるので置き場所（`status "external"`）である。 -/
@[provision "943/1/3", term "理事等" context "理事等（理事、" en "directors, etc. (officers in the ordinary sense)" status "external"]
def «通常の意味の役員» (w : «人の事実») («法人» «者» : Ref «人») : Prop :=
  ∃ p ∈ w.«就いている地位» «法人» «者»,
    p ∈ [«法人における地位».«取締役», .«執行役», .«会計参与», .«監査役», .«理事», .«監事», .«業務を執行する社員», .«これらに準ずる者»]

instance (w : «人の事実») (h p : Ref «人») : Decidable («通常の意味の役員» w h p) := by
  unfold «通常の意味の役員»; infer_instance

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-! ## 第二十二条・第二十三条（住所） -/

/-- 第二十二条: 各人の生活の本拠をその者の住所とする。 -/
@[provision "22/1", term "各人の生活の本拠をその者の住所とする" en "the base of each person's life is that person's domicile"]
def «第二十二条_住所» (w : «人の事実») («者» : Ref «人») : Option (Ref «住所») :=
  w.«生活の本拠» «者»

/-- 第二十三条第一項: 住所が知れない場合には、居所を住所とみなす（知れているときは第二十二条による。）。 -/
@[provision "23/1", term "住所が知れない場合には、居所を住所とみなす" en "if the domicile is unknown, the residence is deemed to be the domicile"]
def «第二十三条第一項_住所» (w : «人の事実») («者» : Ref «人») : Option (Ref «住所») :=
  if w.«住所が知れない» «者» = true then w.«居所» «者» else «第二十二条_住所» w «者»

/-- 第二十三条第二項: 日本に住所を有しない者は、日本人又は外国人のいずれであるかを問わず、日本における居所をその者の住所と
みなす。ただし、準拠法を定める法律に従いその者の住所地法によるべき場合は、この限りでない。日本に住所を有し、又は日本に
おける居所が住所とみなされる。 -/
@[provision "23/2", term "日本に住所を有しない者は、その者が日本人又は外国人のいずれであるかを問わず、日本における居所をその者の住所とみなす。ただし、準拠法を定める法律に従いその者の住所地法によるべき場合は、この限りでない" en "a person without a domicile in Japan, whether Japanese or foreign, has their residence in Japan deemed to be their domicile, unless the law of their domicile governs under the act determining the applicable law"]
def «第二十三条第二項_日本における住所» (w : «人の事実») («者» : Ref «人») : Prop :=
  w.«国内に住所を有する» «者» = true ∨
    (w.«国内に居所を有する» «者» = true ∧ w.«準拠法を定める法律に従いその者の住所地法によるべき» «者» = false)

instance (w : «人の事実») (p : Ref «人») : Decidable («第二十三条第二項_日本における住所» w p) := by
  unfold «第二十三条第二項_日本における住所»; infer_instance

/-! ## 第三十三条（法人の成立等） -/

/-- 第三十三条第一項: 法人は、この法律その他の法律の規定によらなければ、成立しない。法人であつてその規定により
成立していないもの。 -/
@[provision "33/1", term "法人は、この法律その他の法律の規定によらなければ、成立しない" en "a juridical person is not formed except under the provisions of this Act or other Acts"]
def «第三十三条第一項_成立しない» (w : «人の事実») («者» : Ref «人») : Prop :=
  «法人» (w.«人としての事実» «者») ∧ w.«この法律その他の法律の規定により成立した» «者» = false

instance (w : «人の事実») (p : Ref «人») : Decidable («第三十三条第一項_成立しない» w p) := by
  unfold «第三十三条第一項_成立しない»; infer_instance

/-- 第三十三条第二項: 公益を目的とする法人、営利事業を営むことを目的とする法人その他の法人の設立、組織、運営及び管理は、
この法律その他の法律の定めるところによる。 -/
@[provision "33/2", term "学術、技芸、慈善、祭祀し、宗教その他の公益を目的とする法人、営利事業を営むことを目的とする法人その他の法人の設立、組織、運営及び管理については、この法律その他の法律の定めるところによる" en "the establishment, organization, operation and administration of juridical persons for public benefit, for profit and other juridical persons are as provided for by this Act and other Acts"]
def «第三十三条第二項_法人の設立、組織、運営及び管理» (w : «人の事実») («者» : Ref «人») : Prop :=
  «法人» (w.«人としての事実» «者») → w.«この法律その他の法律の定めるところによる» «者» = true

instance (w : «人の事実») (p : Ref «人») : Decidable («第三十三条第二項_法人の設立、組織、運営及び管理» w p) := by
  unfold «第三十三条第二項_法人の設立、組織、運営及び管理»; infer_instance

/-! ## 第三十五条（外国法人） -/

/-- 第三十五条第一項: 外国法人は、国、国の行政区画及び外国会社を除き、その成立を認許しない。ただし、法律又は条約の規定に
より認許された外国法人は、この限りでない。 -/
@[provision "35/1", term "外国法人は、国、国の行政区画及び外国会社を除き、その成立を認許しない。ただし、法律又は条約の規定により認許された外国法人は、この限りでない" en "the formation of a foreign juridical person is not recognized, except for a state, its administrative divisions and foreign companies, and except one recognized under an act or a treaty"]
def «第三十五条第一項_成立を認許しない» (w : «人の事実») («者» : Ref «人») : Prop :=
  «外国法人» (w.«人としての事実» «者») ∧
    w.«外国である» «者» = false ∧ w.«国の行政区画である» «者» = false ∧ w.«外国会社である» «者» = false ∧
    w.«法律又は条約の規定により認許された» «者» = false

instance (w : «人の事実») (p : Ref «人») : Decidable («第三十五条第一項_成立を認許しない» w p) := by
  unfold «第三十五条第一項_成立を認許しない»; infer_instance

/-- 第三十五条第二項: 前項の規定により認許された外国法人は、日本において成立する同種の法人と同一の私権を有する。ただし、
外国人が享有することのできない権利及び法律又は条約中に特別の規定がある権利については、この限りでない。その外国法人が
その権利を有する。 -/
@[provision "35/2", term "前項の規定により認許された外国法人は、日本において成立する同種の法人と同一の私権を有する。ただし、外国人が享有することのできない権利及び法律又は条約中に特別の規定がある権利については、この限りでない" en "a recognized foreign juridical person has the same private rights as a juridical person of the same kind formed in Japan, except rights foreigners cannot enjoy and rights for which an act or a treaty has special provisions"]
def «第三十五条第二項_私権» (w : «人の事実») («者» : Ref «人») («権利» : Ref «権利») : Prop :=
  «外国法人» (w.«人としての事実» «者») ∧ ¬ «第三十五条第一項_成立を認許しない» w «者» ∧
    w.«外国人が享有することのできない» «権利» = false ∧ w.«法律又は条約中に特別の規定がある» «権利» = false

instance (w : «人の事実») (p : Ref «人») (r : Ref «権利») : Decidable («第三十五条第二項_私権» w p r) := by
  unfold «第三十五条第二項_私権»; infer_instance

/-! ## 第三十六条（登記） -/

/-- 第三十六条: 法人及び外国法人は、この法律その他の法令の定めるところにより、登記をするものとする。 -/
@[provision "36/1", term "法人及び外国法人は、この法律その他の法令の定めるところにより、登記をするものとする" en "juridical persons and foreign juridical persons register as provided for by this Act and other laws and regulations"]
def «第三十六条_登記» (w : «人の事実») («者» : Ref «人») : Prop :=
  «法人» (w.«人としての事実» «者») → w.«この法律その他の法令の定めるところにより登記をした» «者» = true

instance (w : «人の事実») (p : Ref «人») : Decidable («第三十六条_登記» w p) := by
  unfold «第三十六条_登記»; infer_instance

/-! ## 第八百八十二条（相続開始の原因） -/

/-- 第八百八十二条: 相続は、死亡によって開始する。その者について相続が開始した。 -/
@[provision "882/1", term "相続は、死亡によって開始する" en "succession commences upon death"]
def «相続の開始» (w : «人の事実») («被相続人» : Ref «人») : Prop :=
  (w.«死亡した日» «被相続人»).isSome = true

instance (w : «人の事実») (p : Ref «人») : Decidable («相続の開始» w p) := by
  unfold «相続の開始»; infer_instance

end «民法»
