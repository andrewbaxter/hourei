import Horei
import Law.L322AC0000000005.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art4
import Law.L356AC0000000059.Art47
import Law.L356AC0000000059.Art47_2
import Law.L357CO0000000040.Art9
import Law.L357CO0000000040.Art13

/-! # 銀行法施行規則 第二十八条（外国銀行の営業の免許の申請）

第一項（外国銀行が法第四十七条第一項の規定に基づき主たる外国銀行支店を定めて法第四条第一項の免許を
受けようとするときの免許申請書と添付書面）と第二項（内閣総理大臣の審査における配慮事項）を符号化する。

* 外国銀行・主たる外国銀行支店は法第四十七条の事実
  `«第四十七条の外国銀行の事実»` による。申請に係る外国銀行支店の資産（第二項第一号）は施行令第十三条の事実
  `«第十三条の外国銀行支店の資産の事実»` で問う。
* 免許を受けようとすることは、法第四十七条第一項の外国銀行が日本において銀行業を営もうとし、主たる外国銀行
  支店（本拠となる一の支店）を定めたこととする。免許申請書は免許そのものを受けるための申請であり、提出の時期の
  定めはないので `.continuing` とする。本項の手続は、法第四十七条第一項の「内閣府令で
  定めるところにより」に当たる（defines）。
* 添付書面は書面の種類 `«第二十八条の添付書面»` の一覧で問う。第十号の書面は外国銀行支店の設置が外国の行政機関
  の許可等を要する場合に限る。
* 第二項の審査は、法第四条第一項の免許の申請 `«銀行業の免許の申請»` のうち施行令第九条により外国銀行による
  申請（`«第九条_外国銀行による免許の申請»`）であるものについて、同条第二項の審査をしたか
  （`«第四条第二項の基準に適合するかどうかを審査した»`）で判断する。配慮の義務は期限の定めがないので
  `.continuing` とする。第一号の前段（資産の額が令第十三条第二項に規定する額以上）は令第十三条第一項により
  算定した額を法第四十七条の二の判断に入れて計算し、後段と第二号から第四号までは判断を要する事項
  （`status "open"`）とする。

読み方（関係による符号化。`Horei.Relation`）:

* 規定は状況 `«第二十八条の外国銀行の免許申請の事実»`（施行令第九条の法第四条の状況 `«第九条の第四条の事実»` と施行令第十三条の状況を
  拡張する。）と外国銀行（`Ref «民法».«人»`）を受け取り、第二項は免許の申請（`Ref «銀行業の免許の申請»`）も受け取る。
  参照符号化の申請の記録 `«第二十八条の免許の申請»`（外国銀行の事実の写し、法第四条の申請の写しを含む。）と配慮事項の
  判断の記録 `«第二十八条の配慮事項に関する判断»` はなくなり、許可等を要すること、添付した書面、提出したこと、
  配慮事項の判断は外国銀行についての事実、配慮したことは申請についての事実とした。
* 免許申請書の提出（第一項）は外国銀行が内閣総理大臣に対して負う義務（本条が提出先として内閣総理大臣を名指す。第一条の
  八と同じ。）、第二項の配慮は法第五十九条により法第四条第一項の免許の権限を行う行政機関が、審査と同じく外国銀行に
  対して負う義務とした（参照符号化は期限だけを返していた。）。
-/

-- lint: allow reference 28/1/7_2 第七号の二は法第四十七条の二の資産を国内において保有していることを証する書面の添付を求めるだけで、同条の判断（保有額が基準以上か）を用いない。保有額の判断は第二項第一号の定義が同条の定義を呼んでいる。

open Horei «銀行法» «銀行法施行令»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 申請に関する事実 -/

/-- 第一項各号: 免許申請書に添付する書面の種類。 -/
@[provision "28/1", term "書面" en "documents"]
inductive «第二十八条の添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号: 定款又は当該外国銀行の性質を識別するに足りる書面。 -/
  | «定款又は外国銀行の性質を識別するに足りる書面»
  /-- 第三号: 当該外国銀行の主たる営業所の存在を証明する書面。 -/
  | «外国銀行の主たる営業所の存在を証明する書面»
  /-- 第四号: 当該外国銀行の代表権を有する役員の資格を証明する書面。 -/
  | «外国銀行の代表権を有する役員の資格を証明する書面»
  /-- 第五号: 当該申請に係る外国銀行支店の位置を記載した書面。 -/
  | «外国銀行支店の位置を記載した書面»
  /-- 第六号: 当該申請に係る外国銀行支店の事業開始後三事業年度における収支の見込みを記載した書面。 -/
  | «外国銀行支店の事業開始後三事業年度における収支の見込みを記載した書面»
  /-- 第七号: 当該外国銀行支店の日本における代表者の履歴書。 -/
  | «日本における代表者の履歴書»
  /-- 第七号の二: 当該外国銀行支店が法第四十七条の二に規定する資本金に対応する資産を国内において保有して
  いることを証する書面。 -/
  | «資本金に対応する資産を国内において保有していることを証する書面»
  /-- 第八号: 当該外国銀行の主要な株主又は持分を保有する者（主要株主等）の氏名、住所又は居所、国籍及び職業
  （主要株主等が法人その他の団体である場合には、その名称、主たる営業所又は事務所の所在地及び営んでいる事業の
  内容）並びにその保有する株式の数又は出資の金額を記載した書面。 -/
  | «主要株主等の氏名等及び保有する株式の数又は出資の金額を記載した書面»
  /-- 第九号: 当該外国銀行の最終の貸借対照表、損益計算書及び株主資本等変動計算書その他最近における業務、
  財産及び損益の状況を知ることができる書面。 -/
  | «外国銀行の最終の貸借対照表等»
  /-- 第十号: 当該申請に係る外国銀行支店の設置について外国の行政機関の許可、認可その他の行為（許可等）が
  あつたことを証明する書面。 -/
  | «外国の行政機関の許可等があつたことを証明する書面»
  /-- 第十一号: その他法第四条第二項及び第三項の規定による審査をするため参考となるべき事項を記載した書面。 -/
  | «審査をするため参考となるべき事項を記載した書面»
  deriving Repr, DecidableEq
attribute [provision "28/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«第二十八条の添付書面».«理由書»
attribute [provision "28/1/2", term "定款又は当該外国銀行の性質を識別するに足りる書面" en "articles of incorporation or a document sufficient to identify the nature of the foreign bank"] «銀行法施行規則».«第二十八条の添付書面».«定款又は外国銀行の性質を識別するに足りる書面»
attribute [provision "28/1/3", term "当該外国銀行の主たる営業所の存在を証明する書面" en "a document proving the existence of the foreign bank's principal business office"] «銀行法施行規則».«第二十八条の添付書面».«外国銀行の主たる営業所の存在を証明する書面»
attribute [provision "28/1/4", term "当該外国銀行の代表権を有する役員の資格を証明する書面" en "a document proving the qualification of the foreign bank's officers with power of representation"] «銀行法施行規則».«第二十八条の添付書面».«外国銀行の代表権を有する役員の資格を証明する書面»
attribute [provision "28/1/5", term "当該申請に係る外国銀行支店の位置を記載した書面" en "a document stating the location of the foreign bank branch to which the application relates"] «銀行法施行規則».«第二十八条の添付書面».«外国銀行支店の位置を記載した書面»
attribute [provision "28/1/6", term "当該申請に係る外国銀行支店の事業開始後三事業年度における収支の見込みを記載した書面" en "a document stating the projected income and expenditure of the branch for the three business years after commencing business"] «銀行法施行規則».«第二十八条の添付書面».«外国銀行支店の事業開始後三事業年度における収支の見込みを記載した書面»
attribute [provision "28/1/7", term "当該外国銀行支店の日本における代表者の履歴書" en "the résumé of the branch's representative in Japan"] «銀行法施行規則».«第二十八条の添付書面».«日本における代表者の履歴書»
attribute [provision "28/1/7_2", term "当該外国銀行支店が法第四十七条の二に規定する資本金に対応する資産を国内において保有していることを証する書面" en "a document proving that the branch holds in Japan assets corresponding to the stated capital under Article 47-2 of the Act"] «銀行法施行規則».«第二十八条の添付書面».«資本金に対応する資産を国内において保有していることを証する書面»
attribute [provision "28/1/8", term "当該外国銀行の主要な株主又は持分を保有する者（以下この号において「主要株主等」という。）の氏名、住所又は居所、国籍及び職業（主要株主等が法人その他の団体である場合には、その名称、主たる営業所又は事務所の所在地及び営んでいる事業の内容）並びにその保有する株式の数又は出資の金額を記載した書面" en "a document stating the names, addresses or residences, nationalities and occupations of the foreign bank's major shareholders or equity holders (for an organization, its name, the location of its principal office and its business) and the number of shares or amount of contribution they hold"] «銀行法施行規則».«第二十八条の添付書面».«主要株主等の氏名等及び保有する株式の数又は出資の金額を記載した書面»
attribute [provision "28/1/9", term "当該外国銀行の最終の貸借対照表、損益計算書及び株主資本等変動計算書その他最近における業務、財産及び損益の状況を知ることができる書面" en "the foreign bank's latest balance sheet, profit and loss statement and statement of changes in shareholders' equity and other documents showing its recent business, assets and profit and loss"] «銀行法施行規則».«第二十八条の添付書面».«外国銀行の最終の貸借対照表等»
attribute [provision "28/1/10", term "当該許可等があつたことを証明する書面" en "a document proving that the permission, etc. has been given"] «銀行法施行規則».«第二十八条の添付書面».«外国の行政機関の許可等があつたことを証明する書面»
attribute [provision "28/1/11", term "その他法第四条第二項及び第三項の規定による審査をするため参考となるべき事項を記載した書面" en "other documents stating matters that serve as a reference for the examination under Article 4(2) and (3) of the Act"] «銀行法施行規則».«第二十八条の添付書面».«審査をするため参考となるべき事項を記載した書面»

/-- 外国銀行の営業の免許の申請に関する事実（施行令第九条の法第四条の状況と施行令第十三条の外国銀行支店の資産の
状況を拡張する。）。 -/
@[provision "28", situation]
structure «第二十八条の外国銀行の免許申請の事実» extends «第九条の第四条の事実», «第十三条の外国銀行支店の資産の事実» where
  /-- 第十号: 当該外国銀行の申請に係る外国銀行支店の設置が外国の行政機関の許可、認可その他の行為を要するもので
  あるか。 -/
  «第二十八条_外国銀行支店の設置が外国の行政機関の許可等を要する» : («外国銀行» : Ref «民法».«人») → Bool
  /-- 当該外国銀行が免許申請書に添付した書面。 -/
  «第二十八条_添付した書面» : («外国銀行» : Ref «民法».«人») → List «第二十八条の添付書面»
  /-- 当該外国銀行が免許申請書を金融庁長官を経由して内閣総理大臣に提出したか。 -/
  «第二十八条_免許申請書を金融庁長官を経由して内閣総理大臣に提出した» : («外国銀行» : Ref «民法».«人») → Bool
  /-- 第二項第一号後段: 当該外国銀行の外国銀行支店の資本金に対応する資産の額が、その営もうとする外国銀行支店の業務
  を健全かつ効率的に遂行するに足りる額であるか（判断を要する事項）。 -/
  «第二十八条_資産の額が外国銀行支店の業務を健全かつ効率的に遂行するに足りる» : («外国銀行» : Ref «民法».«人») → Bool
  /-- 第二項第二号: 事業開始後三事業年度を経過する日までの間に当該申請に係る外国銀行支店の一の事業年度における
  当期利益が見込まれるか（判断を要する事項）。 -/
  «第二十八条_三事業年度を経過する日までの間に一の事業年度における当期利益が見込まれる» :
    («外国銀行» : Ref «民法».«人») → Bool
  /-- 第二項第三号: 日本における代表者又は従業員の確保の状況、経営管理に係る体制等に照らし、申請をした外国銀行が
  外国銀行支店の業務を的確、公正かつ効率的に遂行することができるか（判断を要する事項）。 -/
  «第二十八条_外国銀行支店の業務を的確公正かつ効率的に遂行することができる» : («外国銀行» : Ref «民法».«人») → Bool
  /-- 第二項第三号: 申請をした外国銀行が十分な社会的な信用を有する者であるか（判断を要する事項）。 -/
  «第二十八条_外国銀行が十分な社会的な信用を有する» : («外国銀行» : Ref «民法».«人») → Bool
  /-- 第二項第四号: 当該申請に係る外国銀行支店の業務の内容及び方法が預金者等の保護その他信用秩序の維持の観点
  から適当であるか（判断を要する事項）。 -/
  «第二十八条_業務の内容及び方法が預金者等の保護その他信用秩序の維持の観点から適当である» :
    («外国銀行» : Ref «民法».«人») → Bool
  /-- 第二項: 内閣総理大臣がその申請の審査において第二項各号に掲げる事項に配慮したか（判断を要する事項）。 -/
  «第二十八条_内閣総理大臣が第二項各号の事項に配慮した» : Ref «銀行業の免許の申請» → Bool
attribute [provision "28/1/10", term "当該申請に係る外国銀行支店の設置が外国の行政機関の許可、認可その他の行為（以下この号及び第三十二条第二項において「許可等」という。）を要する" en "the establishment of the branch to which the application relates requires a permission, authorization or other act of a foreign administrative agency (permission, etc.)"] «銀行法施行規則».«第二十八条の外国銀行の免許申請の事実».«第二十八条_外国銀行支店の設置が外国の行政機関の許可等を要する»
attribute [provision "28/1", term "免許申請書に次に掲げる書面を添付" en "attaches the following documents to the licence application"] «銀行法施行規則».«第二十八条の外国銀行の免許申請の事実».«第二十八条_添付した書面»
attribute [provision "28/1", term "金融庁長官を経由して内閣総理大臣に提出" en "submits to the Prime Minister via the Commissioner of the Financial Services Agency"] «銀行法施行規則».«第二十八条の外国銀行の免許申請の事実».«第二十八条_免許申請書を金融庁長官を経由して内閣総理大臣に提出した»
attribute [provision "28/2/1", term "その営もうとする外国銀行支店の業務を健全かつ効率的に遂行するに足りる額" en "an amount sufficient to conduct the business of the branch it intends to operate soundly and efficiently" status "open"] «銀行法施行規則».«第二十八条の外国銀行の免許申請の事実».«第二十八条_資産の額が外国銀行支店の業務を健全かつ効率的に遂行するに足りる»
attribute [provision "28/2/2", term "事業開始後三事業年度を経過する日までの間に当該申請に係る外国銀行支店の一の事業年度における当期利益が見込まれる" en "net income for one business year of the branch is expected by the day on which three business years have elapsed after commencing business" status "open"] «銀行法施行規則».«第二十八条の外国銀行の免許申請の事実».«第二十八条_三事業年度を経過する日までの間に一の事業年度における当期利益が見込まれる»
attribute [provision "28/2/3", term "外国銀行支店の業務を的確、公正かつ効率的に遂行することができ" en "is able to conduct the branch's business properly, fairly and efficiently" status "open"] «銀行法施行規則».«第二十八条の外国銀行の免許申請の事実».«第二十八条_外国銀行支店の業務を的確公正かつ効率的に遂行することができる»
attribute [provision "28/2/3", term "十分な社会的な信用を有する者である" en "is a person with sufficient social credibility" status "open"] «銀行法施行規則».«第二十八条の外国銀行の免許申請の事実».«第二十八条_外国銀行が十分な社会的な信用を有する»
attribute [provision "28/2/4", term "当該申請に係る外国銀行支店の業務の内容及び方法が預金者等の保護その他信用秩序の維持の観点から適当である" en "the content and method of the branch's business are appropriate from the viewpoint of protecting depositors, etc. and otherwise maintaining credit order" status "open"] «銀行法施行規則».«第二十八条の外国銀行の免許申請の事実».«第二十八条_業務の内容及び方法が預金者等の保護その他信用秩序の維持の観点から適当である»
attribute [provision "28/2", term "次に掲げる事項に配慮" actor "内閣総理大臣" en "gives consideration to the following matters" status "open"] «銀行法施行規則».«第二十八条の外国銀行の免許申請の事実».«第二十八条_内閣総理大臣が第二項各号の事項に配慮した»

/-! ## 第一項 免許申請書の提出 -/

/-- 第一項: 外国銀行が、法第四十七条第一項の規定に基づきその主たる外国銀行支店を定めて法第四条第一項の規定
による営業の免許を受けようとする（日本において銀行業を営もうとし、本拠となる一の支店を定めた。）。 -/
@[provision "28/1", term "法第四十七条第一項の規定に基づきその主たる外国銀行支店（同項に規定する主たる外国銀行支店をいう。第三十七条第三項において同じ。）を定めて法第四条第一項の規定による営業の免許を受けようとする" en "seeks a business licence under Article 4(1) of the Act, designating its principal foreign bank branch (the principal foreign bank branch prescribed in Article 47(1) of the Act) under Article 47(1) of the Act"]
def «第二十八条第一項_主たる外国銀行支店を定めて免許を受けようとする» (w : «第二十八条の外国銀行の免許申請の事実»)
    («外国銀行» : Ref «民法».«人») : Prop :=
  «第四十七条第一項_外国銀行が日本において銀行業を営もうとする» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  «第四十七条第一項_本拠となる一の支店を定めた» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  («第四十七条_主たる外国銀行支店» w.«to第四十七条の外国銀行の事実» «外国銀行»).isSome = true

instance (w : «第二十八条の外国銀行の免許申請の事実») (f : Ref «民法».«人») :
    Decidable («第二十八条第一項_主たる外国銀行支店を定めて免許を受けようとする» w f) := by
  unfold «第二十八条第一項_主たる外国銀行支店を定めて免許を受けようとする»; infer_instance

/-- 第一項第十号: 当該申請に係る外国銀行支店の設置が外国の行政機関の許可、認可その他の行為（許可等）を要する
ものである場合には、当該許可等があつたことを証明する書面。要しない場合は添付を要しない。 -/
@[provision "28/1/10", term "当該申請に係る外国銀行支店の設置が外国の行政機関の許可、認可その他の行為（以下この号及び第三十二条第二項において「許可等」という。）を要するものである場合には、当該許可等があつたことを証明する書面" en "where the establishment of the branch requires a permission, authorization or other act of a foreign administrative agency (permission, etc.), a document proving that the permission, etc. has been given"]
def «第二十八条第一項第十号の書面» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人») :
    List «第二十八条の添付書面» :=
  if w.«第二十八条_外国銀行支店の設置が外国の行政機関の許可等を要する» «外国銀行» = true then
    [.«外国の行政機関の許可等があつたことを証明する書面»]
  else []

/-- 第一項: 免許申請書に添付しなければならない書面（第一号から第十一号まで）。 -/
@[provision "28/1", term "次に掲げる書面" en "the following documents"]
def «第二十八条第一項の添付書面» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人») :
    List «第二十八条の添付書面» :=
  [.«理由書», .«定款又は外国銀行の性質を識別するに足りる書面», .«外国銀行の主たる営業所の存在を証明する書面», .«外国銀行の代表権を有する役員の資格を証明する書面»,
      .«外国銀行支店の位置を記載した書面», .«外国銀行支店の事業開始後三事業年度における収支の見込みを記載した書面», .«日本における代表者の履歴書»,
      .«資本金に対応する資産を国内において保有していることを証する書面», .«主要株主等の氏名等及び保有する株式の数又は出資の金額を記載した書面», .«外国銀行の最終の貸借対照表等»] ++
    «第二十八条第一項第十号の書面» w «外国銀行» ++ [.«審査をするため参考となるべき事項を記載した書面»]

/-- 第一項: 外国銀行は、主たる外国銀行支店を定めて法第四条第一項の規定による営業の免許を受けようとするときは、
免許申請書に次に掲げる書面を添付して金融庁長官を経由して内閣総理大臣に提出しなければならない。時期の定めは
ない（`.continuing`）。外国銀行が内閣総理大臣に対して負う。 -/
@[provision "28/1", term "外国銀行は、法第四十七条第一項の規定に基づきその主たる外国銀行支店（同項に規定する主たる外国銀行支店をいう。第三十七条第三項において同じ。）を定めて法第四条第一項の規定による営業の免許を受けようとするときは、免許申請書に次に掲げる書面を添付して金融庁長官を経由して内閣総理大臣に提出しなければならない" en "a foreign bank that seeks a business licence under Article 4(1) of the Act, designating its principal foreign bank branch under Article 47(1) of the Act, must submit a licence application with the following documents attached to the Prime Minister via the Commissioner of the Financial Services Agency"]
def «第二十八条第一項の免許申請書の提出義務» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十八条第一項_主たる外国銀行支店を定めて免許を受けようとする» w «外国銀行» then
    some { obligor := .person «外国銀行», owedTo := .organ «内閣法».«内閣総理大臣»
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 義務が生じていれば、各号の書面をすべて添付した免許申請書を、金融庁長官を経由して
内閣総理大臣に提出した。 -/
@[provision "28/1", defines «銀行法».«第四十七条第一項_内閣府令で定めるところによる»]
def «第二十八条第一項の提出義務を満たす» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  ∀ _d ∈ («第二十八条第一項の免許申請書の提出義務» w «外国銀行»).toList,
    w.«第二十八条_免許申請書を金融庁長官を経由して内閣総理大臣に提出した» «外国銀行» = true ∧
    ∀ s ∈ «第二十八条第一項の添付書面» w «外国銀行», s ∈ w.«第二十八条_添付した書面» «外国銀行»

instance (w : «第二十八条の外国銀行の免許申請の事実») (f : Ref «民法».«人») : Decidable («第二十八条第一項の提出義務を満たす» w f) := by
  unfold «第二十八条第一項の提出義務を満たす»; infer_instance

/-! ## 第二項 審査における配慮 -/

/-- 第二項第一号前段: 当該申請に係る外国銀行支店の法第四十七条の二に規定する資本金に対応する資産の額（令第
十三条第一項により算定したもの）が令第十三条第二項に規定する額以上である。 -/
@[provision "28/2/1", term "当該申請に係る外国銀行支店の法第四十七条の二に規定する資本金に対応する資産の額が令第十三条第二項に規定する額以上" en "the amount of assets corresponding to the stated capital under Article 47-2 of the Act of the branch to which the application relates is at least the amount prescribed in Article 13(2) of the Order"]
def «第二十八条第二項第一号_資産の額が令第十三条第二項に規定する額以上» (w : «第二十八条の外国銀行の免許申請の事実»)
    («外国銀行» : Ref «民法».«人») : Prop :=
  «第四十七条の二_政令で定める額以上の資産を国内において保有している» «第十三条第二項_政令で定める額»
    («第十三条_法第四十七条の二の事実» w.«to第十三条の外国銀行支店の資産の事実» «外国銀行») «外国銀行»

instance (w : «第二十八条の外国銀行の免許申請の事実») (f : Ref «民法».«人») :
    Decidable («第二十八条第二項第一号_資産の額が令第十三条第二項に規定する額以上» w f) := by
  unfold «第二十八条第二項第一号_資産の額が令第十三条第二項に規定する額以上»; infer_instance

/-- 第二項第一号後段: その資産の額が、その営もうとする外国銀行支店の業務を健全かつ効率的に遂行するに足りる額
であること（判断を要する事項）。 -/
@[provision "28/2/1", term "その営もうとする外国銀行支店の業務を健全かつ効率的に遂行するに足りる額"
    en "an amount sufficient to conduct the business of the branch it intends to operate soundly and efficiently" status "open"]
def «第二十八条第二項第一号_業務を健全かつ効率的に遂行するに足りる額» (w : «第二十八条の外国銀行の免許申請の事実»)
    («外国銀行» : Ref «民法».«人») : Prop :=
  w.«第二十八条_資産の額が外国銀行支店の業務を健全かつ効率的に遂行するに足りる» «外国銀行» = true

instance (w : «第二十八条の外国銀行の免許申請の事実») (f : Ref «民法».«人») :
    Decidable («第二十八条第二項第一号_業務を健全かつ効率的に遂行するに足りる額» w f) := by
  unfold «第二十八条第二項第一号_業務を健全かつ効率的に遂行するに足りる額»; infer_instance

/-- 第二項第一号: 資本金に対応する資産の額が令第十三条第二項に規定する額以上であり、かつ、その営もうとする
外国銀行支店の業務を健全かつ効率的に遂行するに足りる額であること。 -/
@[provision "28/2/1", term "当該申請に係る外国銀行支店の法第四十七条の二に規定する資本金に対応する資産の額が令第十三条第二項に規定する額以上であり、かつ、その営もうとする外国銀行支店の業務を健全かつ効率的に遂行するに足りる額であること" en "that the amount of assets corresponding to the stated capital of the branch is at least the amount prescribed in Article 13(2) of the Order and is an amount sufficient to conduct the business of the branch soundly and efficiently"]
def «第二十八条第二項第一号の事項» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  «第二十八条第二項第一号_資産の額が令第十三条第二項に規定する額以上» w «外国銀行» ∧
  «第二十八条第二項第一号_業務を健全かつ効率的に遂行するに足りる額» w «外国銀行»

instance (w : «第二十八条の外国銀行の免許申請の事実») (f : Ref «民法».«人») : Decidable («第二十八条第二項第一号の事項» w f) := by
  unfold «第二十八条第二項第一号の事項»; infer_instance

/-- 第二項第二号: 事業開始後三事業年度を経過する日までの間に当該申請に係る外国銀行支店の一の事業年度における
当期利益が見込まれること（判断を要する事項）。 -/
@[provision "28/2/2", term "事業開始後三事業年度を経過する日までの間に当該申請に係る外国銀行支店の一の事業年度における当期利益が見込まれること" en "that net income for one business year of the branch is expected by the day on which three business years have elapsed after commencing business"]
def «第二十八条第二項第二号の事項» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  w.«第二十八条_三事業年度を経過する日までの間に一の事業年度における当期利益が見込まれる» «外国銀行» = true

instance (w : «第二十八条の外国銀行の免許申請の事実») (f : Ref «民法».«人») : Decidable («第二十八条第二項第二号の事項» w f) := by
  unfold «第二十八条第二項第二号の事項»; infer_instance

/-- 第二項第三号: 当該申請に係る外国銀行支店の業務に関する十分な知識及び経験を有する日本における代表者又は
従業員の確保の状況、外国銀行支店の経営管理に係る体制等に照らし、当該申請をした外国銀行が外国銀行支店の業務を
的確、公正かつ効率的に遂行することができ、かつ、十分な社会的な信用を有する者であること（判断を要する事項）。 -/
@[provision "28/2/3", term "当該申請に係る外国銀行支店の業務に関する十分な知識及び経験を有する日本における代表者又は従業員の確保の状況、外国銀行支店の経営管理に係る体制等に照らし、当該申請をした外国銀行が外国銀行支店の業務を的確、公正かつ効率的に遂行することができ、かつ、十分な社会的な信用を有する者であること" en "that, in light of the status of securing a representative in Japan or employees with sufficient knowledge and experience of the branch's business, the branch's management control system, etc., the applicant foreign bank is able to conduct the branch's business properly, fairly and efficiently and is a person with sufficient social credibility"]
def «第二十八条第二項第三号の事項» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  «第四十七条_外国銀行である» w.«to第四十七条の外国銀行の事実» «外国銀行» ∧
  w.«第二十八条_外国銀行支店の業務を的確公正かつ効率的に遂行することができる» «外国銀行» = true ∧
  w.«第二十八条_外国銀行が十分な社会的な信用を有する» «外国銀行» = true

instance (w : «第二十八条の外国銀行の免許申請の事実») (f : Ref «民法».«人») : Decidable («第二十八条第二項第三号の事項» w f) := by
  unfold «第二十八条第二項第三号の事項»; infer_instance

/-- 第二項第四号: 当該申請に係る外国銀行支店の業務の内容及び方法が預金者等の保護その他信用秩序の維持の観点
から適当であること（判断を要する事項）。 -/
@[provision "28/2/4", term "当該申請に係る外国銀行支店の業務の内容及び方法が預金者等の保護その他信用秩序の維持の観点から適当であること" en "that the content and method of the branch's business are appropriate from the viewpoint of protecting depositors, etc. and otherwise maintaining credit order"]
def «第二十八条第二項第四号の事項» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  w.«第二十八条_業務の内容及び方法が預金者等の保護その他信用秩序の維持の観点から適当である» «外国銀行» = true

instance (w : «第二十八条の外国銀行の免許申請の事実») (f : Ref «民法».«人») : Decidable («第二十八条第二項第四号の事項» w f) := by
  unfold «第二十八条第二項第四号の事項»; infer_instance

/-- 第二項各号: 各号に掲げる事項のすべてが認められる。 -/
@[provision "28/2", term "次に掲げる事項" en "the following matters"]
def «第二十八条第二項各号の事項が認められる» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人») : Prop :=
  «第二十八条第二項第一号の事項» w «外国銀行» ∧ «第二十八条第二項第二号の事項» w «外国銀行» ∧
  «第二十八条第二項第三号の事項» w «外国銀行» ∧ «第二十八条第二項第四号の事項» w «外国銀行»

instance (w : «第二十八条の外国銀行の免許申請の事実») (f : Ref «民法».«人») :
    Decidable («第二十八条第二項各号の事項が認められる» w f) := by
  unfold «第二十八条第二項各号の事項が認められる»; infer_instance

/-- 第二項: 内閣総理大臣が、前項の免許の申請（外国銀行による法第四条第一項の免許の申請）に係る法第四条第二項の
規定による審査をする。 -/
@[provision "28/2", term "前項の免許の申請に係る法第四条第二項の規定による審査をする" en "conducts the examination under Article 4(2) of the Act concerning the licence application under the preceding paragraph"]
def «第二十八条第二項_前項の免許の申請に係る審査をする» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Prop :=
  «第二十八条第一項_主たる外国銀行支店を定めて免許を受けようとする» w «外国銀行» ∧
  w.«第二十八条_免許申請書を金融庁長官を経由して内閣総理大臣に提出した» «外国銀行» = true ∧
  «第九条_外国銀行による免許の申請» w.«to第九条の第四条の事実» «外国銀行» «申請» ∧
  («第四条第二項の審査義務» w.«to銀行業の免許の事実» «外国銀行» «申請»).isSome = true ∧
  w.«第四条第二項の基準に適合するかどうかを審査した» «申請» = true

instance (w : «第二十八条の外国銀行の免許申請の事実») (f : Ref «民法».«人») (a : Ref «銀行業の免許の申請») :
    Decidable («第二十八条第二項_前項の免許の申請に係る審査をする» w f a) := by
  unfold «第二十八条第二項_前項の免許の申請に係る審査をする»; infer_instance

/-- 第二項: 内閣総理大臣は、前項の免許の申請に係る法第四条第二項の規定による審査をするときは、次に掲げる事項に
配慮するものとする。期限の定めはない。義務を負うのは法第五十九条により法第四条第一項の免許の権限を行う行政機関
であり、審査と同じく外国銀行に対して負う。 -/
@[provision "28/2", term "内閣総理大臣は、前項の免許の申請に係る法第四条第二項の規定による審査をするときは、次に掲げる事項に配慮するものとする" en "when conducting the examination under Article 4(2) of the Act concerning the licence application under the preceding paragraph, the Prime Minister is to give consideration to the following matters"]
def «第二十八条第二項の配慮義務» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «第二十八条第二項_前項の免許の申請に係る審査をする» w «外国銀行» «申請» then
    some { obligor := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第四条第一項の免許の権限» «外国銀行»)
           owedTo := .person «外国銀行», deadline := .continuing }
  else none

/-- 第二項の義務を満たす: 義務が生じていれば、内閣総理大臣が各号の事項に配慮した（判断を要する事項）。 -/
@[provision "28/2"]
def «第二十八条第二項の配慮義務を満たす» (w : «第二十八条の外国銀行の免許申請の事実») («外国銀行» : Ref «民法».«人»)
    («申請» : Ref «銀行業の免許の申請») : Prop :=
  ∀ _d ∈ («第二十八条第二項の配慮義務» w «外国銀行» «申請»).toList,
    w.«第二十八条_内閣総理大臣が第二項各号の事項に配慮した» «申請» = true

instance (w : «第二十八条の外国銀行の免許申請の事実») (f : Ref «民法».«人») (a : Ref «銀行業の免許の申請») :
    Decidable («第二十八条第二項の配慮義務を満たす» w f a) := by
  unfold «第二十八条第二項の配慮義務を満たす»; infer_instance

end «銀行法施行規則»
