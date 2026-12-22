import Horei
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art5

/-! # 銀行法施行規則 第五条（資本金の額の減少の認可の申請）

銀行が法第五条第三項の資本金の額の減少の認可を受けようとするときに、認可申請書に第一号〜第六号の書面を
添付して金融庁長官等に提出する義務を符号化する。

関係による符号化（`Horei.Relation`）:
* 銀行は人（`Ref «民法».«人»`）であり、認可を受けようとする資本金の額の減少は法第五条の実体
  （`«第五条第三項の資本金の額の減少»`）である。認可を受けようとすることは法第五条第三項の
  `«第五条第三項の認可を受ける義務»` がその銀行とその減少について生じることで判断する（銀行であることを
  含む。）。
* 認可申請書は実体（`«施行規則第五条の認可申請書»`）であり、その減少について提出した認可申請書をすべて
  挙げる。提出先（行政機関）と添付した書面はその申請書についての事実である。
* 「金融庁長官等」（金融庁長官、財務局長又は福岡財務支局長）は本条で定義される略称であり、行政機関について
  の定義 `«金融庁長官等»` とする（以後の条も用いる。）。金融庁長官は金融庁設置法の定数、福岡財務支局長は本条が
  名指す定数（`named% "福岡財務支局長"`）である。財務局長は複数あり、まだ定数がない（銀行法施行令第十七条の二
  が列挙する。）ので、行政機関についての事実 `«財務局長である»` として問う（`«金融庁長官等の事実»`。以後の条は
  この状況を拡張する。）。
* 第五号の公告の方法、異議を述べた債権者及び第六号の株式の併合はその減少についての事実である。異議を述べた
  債権者は人であり、その減少について異議を述べた債権者をすべて挙げる（参照版では「ある」かの真偽値であつた。）。
  第五号の書面は、会社法第四百四十九条第三項の方法による公告をしたか、異議を述べた債権者があるかによつて
  求める書面が変わる。第六号の書面は、株券発行会社が株式の併合をする場合に限り、公告をしたことを証する書面又は
  株券を発行していないことを証する書面のいずれかを求める。
* 株券発行会社（会社法第百十七条第七項）は未符号化であり、銀行についての一つの事実を読む外部の定義とする
  （PLACEHOLDER。会社法の `«会社»` にはまだこの事実がない。）。
* 認可申請書の提出には期限の定めがないので `Deadline.continuing` とする。義務は銀行が負い、法第五条第三項の
  認可の権限を行う行政機関（法第五十九条）に対して負う。
* 参照版の `-- lint: allow party 5/1/5`（第二十二条の異議を述べた債権者との区別）は、移行先で第二十二条が未移行
  のため削除した。本号の異議を述べた債権者は資本金の額の減少（会社法第四百四十九条第二項の公告及び催告）に
  対するものであり、合併についての第二十二条のものとは別の手続である。 -/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 金融庁長官等 -/

/-- 第五条第一項: 福岡財務支局長。 -/
@[provision "5/1", term "福岡財務支局長" en "Director-General of the Fukuoka Local Finance Branch Bureau"
    status "external"]
def «福岡財務支局長» : Ref «国家行政組織法».«行政機関» := named% "福岡財務支局長"

/-- 金融庁長官等の別を判断するのに必要な、行政機関についての事実。 -/
@[provision "5/1", situation]
structure «金融庁長官等の事実» where
  /-- 第五条第一項: その行政機関が財務局長であるか。 -/
  «財務局長である» : Ref «国家行政組織法».«行政機関» → Bool := fun _ => false
attribute [provision "5/1", term "財務局長" en "Director-General of a Local Finance Bureau" status "external"] «銀行法施行規則».«金融庁長官等の事実».«財務局長である»

/-- 第五条第一項: 財務局長（財務局の長。いずれの財務局長であるかは問わない。）。 -/
@[provision "5/1", term "財務局長" en "Director-General of a Local Finance Bureau" status "external"]
def «財務局長» (w : «金融庁長官等の事実») («行政機関» : Ref «国家行政組織法».«行政機関») : Prop :=
  w.«財務局長である» «行政機関» = true

instance (w : «金融庁長官等の事実») (o : Ref «国家行政組織法».«行政機関») : Decidable («財務局長» w o) := by
  unfold «財務局長»; infer_instance

/-- 第五条第一項: 「金融庁長官等」とは、金融庁長官、財務局長又は福岡財務支局長をいう。 -/
@[provision "5/1", term "金融庁長官、財務局長又は福岡財務支局長（以下「金融庁長官等」という"
    en "the Commissioner of the Financial Services Agency, a Director-General of a Local Finance Bureau or the Director-General of the Fukuoka Local Finance Branch Bureau (hereinafter the \"Commissioner of the Financial Services Agency, etc.\")"]
def «金融庁長官等» (w : «金融庁長官等の事実») («行政機関» : Ref «国家行政組織法».«行政機関») : Prop :=
  «行政機関» = «金融庁設置法».«金融庁長官» ∨ «財務局長» w «行政機関» ∨ «行政機関» = «福岡財務支局長»

instance (w : «金融庁長官等の事実») (o : Ref «国家行政組織法».«行政機関») : Decidable («金融庁長官等» w o) := by
  unfold «金融庁長官等»; infer_instance

/-! ## 事実 -/

/-- 第五条第一項各号: 資本金の額の減少の認可申請書に添付する書面の種類。 -/
@[provision "5/1", term "次に掲げる書面" en "the following documents"]
inductive «資本金の額の減少の認可申請の添付書面» where
  /-- 第一号: 理由書。 -/
  | «理由書»
  /-- 第二号: 資本金の額の減少の方法を記載した書面。 -/
  | «資本金の額の減少の方法を記載した書面»
  /-- 第三号: 株主総会の議事録その他必要な手続があつたことを証する書面。 -/
  | «株主総会の議事録その他必要な手続があつたことを証する書面»
  /-- 第四号: 最近の日計表。 -/
  | «最近の日計表»
  /-- 第五号: 会社法第四百四十九条第二項の規定による公告及び催告をしたことを証する書面。 -/
  | «会社法第四百四十九条第二項の公告及び催告をしたことを証する書面»
  /-- 第五号括弧書: 同条第三項の規定により公告を官報のほか時事に関する事項を掲載する日刊新聞紙又は電子
  公告によつてした場合の、これらの方法による公告をしたことを証する書面。 -/
  | «会社法第四百四十九条第三項の方法による公告をしたことを証する書面»
  /-- 第五号: 異議を述べた債権者に対し弁済し若しくは相当の担保を提供し若しくは当該債権者に弁済を受け
  させることを目的として相当の財産を信託したこと又は当該資本金の額の減少をしても当該債権者を害する
  おそれがないことを証する書面。 -/
  | «異議を述べた債権者に対する弁済等又は債権者を害するおそれがないことを証する書面»
  /-- 第六号: 会社法第二百十九条第一項本文の規定による公告をしたことを証する書面。 -/
  | «会社法第二百十九条第一項本文の公告をしたことを証する書面»
  /-- 第六号: 当該株式の全部について株券を発行していないことを証する書面。 -/
  | «株式の全部について株券を発行していないことを証する書面»
  deriving Repr, DecidableEq
attribute [provision "5/1/1", term "理由書" en "statement of reasons"] «銀行法施行規則».«資本金の額の減少の認可申請の添付書面».«理由書»
attribute [provision "5/1/2", term "資本金の額の減少の方法を記載した書面" en "document stating the method of the reduction of stated capital"] «銀行法施行規則».«資本金の額の減少の認可申請の添付書面».«資本金の額の減少の方法を記載した書面»
attribute [provision "5/1/3", term "株主総会の議事録その他必要な手続があつたことを証する書面" en "minutes of the shareholders' meeting or other document proving that the necessary procedures were taken"] «銀行法施行規則».«資本金の額の減少の認可申請の添付書面».«株主総会の議事録その他必要な手続があつたことを証する書面»
attribute [provision "5/1/4", term "最近の日計表" en "latest daily balance sheet"] «銀行法施行規則».«資本金の額の減少の認可申請の添付書面».«最近の日計表»
attribute [provision "5/1/5", term "会社法第四百四十九条第二項の規定による公告及び催告" en "public notice and individual notice under Article 449(2) of the Companies Act (document proving them)"] «銀行法施行規則».«資本金の額の減少の認可申請の添付書面».«会社法第四百四十九条第二項の公告及び催告をしたことを証する書面»
attribute [provision "5/1/5", term "これらの方法による公告" en "public notice by those methods (document proving it)"] «銀行法施行規則».«資本金の額の減少の認可申請の添付書面».«会社法第四百四十九条第三項の方法による公告をしたことを証する書面»
attribute [provision "5/1/5", term "当該債権者に対し弁済し若しくは相当の担保を提供し若しくは当該債権者に弁済を受けさせることを目的として相当の財産を信託したこと又は当該資本金の額の減少をしても当該債権者を害するおそれがないことを証する書面" en "document proving that the bank has paid or provided reasonable security to the creditor, or entrusted reasonable property for the purpose of having the creditor receive payment, or that the reduction of stated capital is not likely to harm the creditor"] «銀行法施行規則».«資本金の額の減少の認可申請の添付書面».«異議を述べた債権者に対する弁済等又は債権者を害するおそれがないことを証する書面»
attribute [provision "5/1/6", term "会社法第二百十九条第一項本文の規定による公告をしたことを証する書面" en "document proving that public notice under the main clause of Article 219(1) of the Companies Act was given"] «銀行法施行規則».«資本金の額の減少の認可申請の添付書面».«会社法第二百十九条第一項本文の公告をしたことを証する書面»
attribute [provision "5/1/6", term "当該株式の全部について株券を発行していないことを証する書面" en "document proving that no share certificates have been issued for any of those shares"] «銀行法施行規則».«資本金の額の減少の認可申請の添付書面».«株式の全部について株券を発行していないことを証する書面»

/-- 第五条第一項: 資本金の額の減少の認可を受けるために提出した一の認可申請書。 -/
@[provision "5/1", term "認可申請書" en "application for authorization", entity]
structure «施行規則第五条の認可申請書» where
  deriving Repr, DecidableEq

/-- 第五条: 銀行の資本金の額の減少の認可の申請に関する事実。法第五条の事実と金融庁長官等の事実を拡張する。 -/
@[provision "5/1", situation]
structure «第五条の認可申請の事実» extends «第五条の事実», «金融庁長官等の事実» where
  /-- 第一項: その資本金の額の減少の認可を受けるために提出した認可申請書（すべてを挙げる。）。 -/
  «資本金の額の減少の認可申請書» : Ref «第五条第三項の資本金の額の減少» → List (Ref «施行規則第五条の認可申請書»)
  /-- 第一項: その認可申請書を提出した先の行政機関。 -/
  «資本金の額の減少の認可申請書を提出した先» : Ref «施行規則第五条の認可申請書» → Ref «国家行政組織法».«行政機関»
  /-- 第一項: その認可申請書に添付した書面。 -/
  «資本金の額の減少の認可申請書に添付した書面» :
    Ref «施行規則第五条の認可申請書» → List «資本金の額の減少の認可申請の添付書面»
  /-- 第五号括弧書: その資本金の額の減少について、会社法第四百四十九条第三項の規定により、公告を官報のほか
  時事に関する事項を掲載する日刊新聞紙又は電子公告によつてしたか。 -/
  «資本金の額の減少の公告を会社法第四百四十九条第三項の方法によりした» :
    Ref «第五条第三項の資本金の額の減少» → Bool
  /-- 第五号: その資本金の額の減少について異議を述べた債権者（すべてを挙げる。）。 -/
  «資本金の額の減少について異議を述べた債権者» :
    Ref «第五条第三項の資本金の額の減少» → List (Ref «民法».«人»)
  /-- 第六号: その資本金の額の減少に当たり株式の併合をするか。 -/
  «資本金の額の減少に当たり株式の併合をする» : Ref «第五条第三項の資本金の額の減少» → Bool
  /-- 第六号: その者が株券発行会社（会社法第百十七条第七項: その株式に係る株券を発行する旨の定款の定めが
  ある株式会社）であるか。株式の併合をする場合に限つて問う。 -/
  «株券発行会社である» : Ref «民法».«人» → Bool
attribute [provision "5/1", term "認可申請書" en "application for authorization submitted"] «銀行法施行規則».«第五条の認可申請の事実».«資本金の額の減少の認可申請書»
attribute [provision "5/1", term "金融庁長官、財務局長又は福岡財務支局長（以下「金融庁長官等」という。）に提出" en "submit to the Commissioner of the Financial Services Agency, etc. (the authority submitted to)"] «銀行法施行規則».«第五条の認可申請の事実».«資本金の額の減少の認可申請書を提出した先»
attribute [provision "5/1", term "次に掲げる書面を添付" en "attach the following documents (documents attached)"] «銀行法施行規則».«第五条の認可申請の事実».«資本金の額の減少の認可申請書に添付した書面»
attribute [provision "5/1/5", term "公告を官報のほか時事に関する事項を掲載する日刊新聞紙又は電子公告によつてした" en "gave public notice in a daily newspaper reporting current affairs or by electronic public notice in addition to the Official Gazette"] «銀行法施行規則».«第五条の認可申請の事実».«資本金の額の減少の公告を会社法第四百四十九条第三項の方法によりした»
attribute [provision "5/1/5", term "異議を述べた債権者" en "creditors who raised objections"] «銀行法施行規則».«第五条の認可申請の事実».«資本金の額の減少について異議を述べた債権者»
attribute [provision "5/1/6", term "株式の併合をする" en "carries out a consolidation of shares"] «銀行法施行規則».«第五条の認可申請の事実».«資本金の額の減少に当たり株式の併合をする»
attribute [provision "5/1/6", term "株券発行会社" en "company issuing share certificates" status "external"] «銀行法施行規則».«第五条の認可申請の事実».«株券発行会社である»

/-! ## 他の法令の概念 -/

-- PLACEHOLDER 417AC0000000086:117/7 «施行規則第五条_株券発行会社»
/-- 株券発行会社（会社法第百十七条第七項: その株式（種類株式発行会社にあつては、全部の種類の株式）に係る
株券を発行する旨の定款の定めがある株式会社）。同法が符号化されるまでは入力とする。 -/
@[provision "5/1/6", term "株券発行会社" en "company issuing share certificates" status "external"]
def «施行規則第五条_株券発行会社» (w : «第五条の認可申請の事実») («会社» : Ref «民法».«人») : Prop :=
  w.«株券発行会社である» «会社» = true

instance (w : «第五条の認可申請の事実») (p : Ref «民法».«人») : Decidable («施行規則第五条_株券発行会社» w p) := by
  unfold «施行規則第五条_株券発行会社»; infer_instance

/-! ## 第一項 -/

/-- 第一項: 銀行が、法第五条第三項の規定による資本金の額の減少の認可を受けようとする（その銀行とその減少に
ついて同項の認可を受ける義務が生じる。）。 -/
@[provision "5/1", term "法第五条第三項の規定による資本金の額の減少の認可を受けようとする"
    en "intends to obtain authorization of a reduction of stated capital under Article 5(3) of the Act"]
def «施行規則第五条第一項の申請者» (w : «第五条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («減少» : Ref «第五条第三項の資本金の額の減少») : Prop :=
  «銀行法».«銀行» w.«to銀行の事実» «銀行» ∧
  («第五条第三項の認可を受ける義務» w.«to第五条の事実» «銀行» «減少»).isSome = true

instance (w : «第五条の認可申請の事実») (b : Ref «民法».«人») (r : Ref «第五条第三項の資本金の額の減少») :
    Decidable («施行規則第五条第一項の申請者» w b r) := by
  unfold «施行規則第五条第一項の申請者»; infer_instance

/-- 第五号: 会社法第四百四十九条第二項の規定による公告及び催告（同条第三項の規定により公告を官報のほか
時事に関する事項を掲載する日刊新聞紙又は電子公告によつてした場合にあつては、これらの方法による公告）を
したこと並びに異議を述べた債権者があるときは、当該債権者に対し弁済し若しくは相当の担保を提供し若しくは
当該債権者に弁済を受けさせることを目的として相当の財産を信託したこと又は当該資本金の額の減少をしても
当該債権者を害するおそれがないことを証する書面を添付した。 -/
@[provision "5/1/5", term "会社法第四百四十九条第二項の規定による公告及び催告（同条第三項の規定により公告を官報のほか時事に関する事項を掲載する日刊新聞紙又は電子公告によつてした場合にあつては、これらの方法による公告）をしたこと並びに異議を述べた債権者があるときは、当該債権者に対し弁済し若しくは相当の担保を提供し若しくは当該債権者に弁済を受けさせることを目的として相当の財産を信託したこと又は当該資本金の額の減少をしても当該債権者を害するおそれがないことを証する書面"
    en "document proving that public notice and individual notice under Article 449(2) of the Companies Act (or public notice by the methods under paragraph (3) of that Article) were given and, where creditors raised objections, that they were paid, given security or had property entrusted for them, or that the reduction is not likely to harm them"]
def «施行規則第五条第一項第五号の書面を添付した» (w : «第五条の認可申請の事実»)
    («減少» : Ref «第五条第三項の資本金の額の減少») («認可申請書» : Ref «施行規則第五条の認可申請書») : Prop :=
  (if w.«資本金の額の減少の公告を会社法第四百四十九条第三項の方法によりした» «減少» then
    .«会社法第四百四十九条第三項の方法による公告をしたことを証する書面» ∈
      w.«資本金の額の減少の認可申請書に添付した書面» «認可申請書»
  else
    .«会社法第四百四十九条第二項の公告及び催告をしたことを証する書面» ∈
      w.«資本金の額の減少の認可申請書に添付した書面» «認可申請書») ∧
  ((w.«資本金の額の減少について異議を述べた債権者» «減少»).isEmpty = false →
    .«異議を述べた債権者に対する弁済等又は債権者を害するおそれがないことを証する書面» ∈
      w.«資本金の額の減少の認可申請書に添付した書面» «認可申請書»)

instance (w : «第五条の認可申請の事実») (r : Ref «第五条第三項の資本金の額の減少»)
    (a : Ref «施行規則第五条の認可申請書») :
    Decidable («施行規則第五条第一項第五号の書面を添付した» w r a) := by
  unfold «施行規則第五条第一項第五号の書面を添付した»; infer_instance

/-- 第六号: 株券発行会社が株式の併合をする場合には、会社法第二百十九条第一項本文の規定による公告をした
ことを証する書面又は当該株式の全部について株券を発行していないことを証する書面を添付した（その場合で
なければ求めない。）。 -/
@[provision "5/1/6", term "株券発行会社が株式の併合をする場合には、会社法第二百十九条第一項本文の規定による公告をしたことを証する書面又は当該株式の全部について株券を発行していないことを証する書面"
    en "where a company issuing share certificates carries out a consolidation of shares, a document proving that public notice under the main clause of Article 219(1) of the Companies Act was given or that no share certificates have been issued for any of those shares"]
def «施行規則第五条第一項第六号の書面を添付した» (w : «第五条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («減少» : Ref «第五条第三項の資本金の額の減少») («認可申請書» : Ref «施行規則第五条の認可申請書») : Prop :=
  (w.«資本金の額の減少に当たり株式の併合をする» «減少» = true ∧ «施行規則第五条_株券発行会社» w «銀行») →
    (.«会社法第二百十九条第一項本文の公告をしたことを証する書面» ∈
        w.«資本金の額の減少の認可申請書に添付した書面» «認可申請書» ∨
      .«株式の全部について株券を発行していないことを証する書面» ∈
        w.«資本金の額の減少の認可申請書に添付した書面» «認可申請書»)

instance (w : «第五条の認可申請の事実») (b : Ref «民法».«人») (r : Ref «第五条第三項の資本金の額の減少»)
    (a : Ref «施行規則第五条の認可申請書») :
    Decidable («施行規則第五条第一項第六号の書面を添付した» w b r a) := by
  unfold «施行規則第五条第一項第六号の書面を添付した»; infer_instance

/-- 第一項各号: 認可申請書に次に掲げる書面（第一号〜第六号）をすべて添付した。第一号〜第四号はその書面を
添付したことだけを求める。 -/
@[provision "5/1", term "認可申請書に次に掲げる書面を添付" en "attach the following documents to the application for authorization"]
def «施行規則第五条第一項の書面をすべて添付した» (w : «第五条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («減少» : Ref «第五条第三項の資本金の額の減少») («認可申請書» : Ref «施行規則第五条の認可申請書») : Prop :=
  .«理由書» ∈ w.«資本金の額の減少の認可申請書に添付した書面» «認可申請書» ∧
  .«資本金の額の減少の方法を記載した書面» ∈ w.«資本金の額の減少の認可申請書に添付した書面» «認可申請書» ∧
  .«株主総会の議事録その他必要な手続があつたことを証する書面» ∈
    w.«資本金の額の減少の認可申請書に添付した書面» «認可申請書» ∧
  .«最近の日計表» ∈ w.«資本金の額の減少の認可申請書に添付した書面» «認可申請書» ∧
  «施行規則第五条第一項第五号の書面を添付した» w «減少» «認可申請書» ∧
  «施行規則第五条第一項第六号の書面を添付した» w «銀行» «減少» «認可申請書»

instance (w : «第五条の認可申請の事実») (b : Ref «民法».«人») (r : Ref «第五条第三項の資本金の額の減少»)
    (a : Ref «施行規則第五条の認可申請書») :
    Decidable («施行規則第五条第一項の書面をすべて添付した» w b r a) := by
  unfold «施行規則第五条第一項の書面をすべて添付した»; infer_instance

/-- 第一項: 銀行は、法第五条第三項の規定による資本金の額の減少の認可を受けようとするときは、認可申請書に
次に掲げる書面を添付して金融庁長官等に提出しなければならない。期限の定めはない。銀行が、その認可の権限を
行う行政機関（法第五十九条）に対して負う。 -/
@[provision "5/1", term "銀行は、法第五条第三項の規定による資本金の額の減少の認可を受けようとするときは、認可申請書に次に掲げる書面を添付して金融庁長官、財務局長又は福岡財務支局長（以下「金融庁長官等」という。）に提出しなければならない"
    en "a bank intending to obtain authorization of a reduction of stated capital under Article 5(3) of the Act must submit an application for authorization with the following documents attached to the Commissioner of the Financial Services Agency, a Director-General of a Local Finance Bureau or the Director-General of the Fukuoka Local Finance Branch Bureau"]
def «施行規則第五条第一項の提出義務» (w : «第五条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («減少» : Ref «第五条第三項の資本金の額の減少») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «施行規則第五条第一項の申請者» w «銀行» «減少» then
    some { obligor := .person «銀行»
           owedTo := .organ («権限を行う行政機関» w.«to権限の委任の事実» «第五条第三項の認可の権限» «銀行»)
           deadline := .continuing }
  else none

/-- 第一項の義務を満たす: 各号の書面を添付した認可申請書を金融庁長官等に提出した（義務が生じない場合を
含む。）。 -/
@[provision "5/1"]
def «施行規則第五条第一項の提出義務を満たす» (w : «第五条の認可申請の事実») («銀行» : Ref «民法».«人»)
    («減少» : Ref «第五条第三項の資本金の額の減少») : Prop :=
  ∀ _d ∈ («施行規則第五条第一項の提出義務» w «銀行» «減少»).toList,
    ∃ a ∈ w.«資本金の額の減少の認可申請書» «減少»,
      «金融庁長官等» w.«to金融庁長官等の事実» (w.«資本金の額の減少の認可申請書を提出した先» a) ∧
      «施行規則第五条第一項の書面をすべて添付した» w «銀行» «減少» a

instance (w : «第五条の認可申請の事実») (b : Ref «民法».«人») (r : Ref «第五条第三項の資本金の額の減少») :
    Decidable («施行規則第五条第一項の提出義務を満たす» w b r) := by
  unfold «施行規則第五条第一項の提出義務を満たす»; infer_instance

end «銀行法施行規則»
