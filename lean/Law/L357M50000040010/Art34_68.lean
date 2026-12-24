import Horei
import Law.L129AC0000000089.Persons
import Law.L325AC0000000147.Nationality
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art52_62
import Law.L356AC0000000059.Art52_63
import Law.L357M50000040010.Art34_66
import Law.L357M50000040010.Art34_65_2

/-! # 銀行法施行規則 第三十四条の六十八（指定申請書の添付書類）

法第五十二条の六十三第二項第五号（経理的な基礎を明らかにする書類）、第六号（第八号の要件を証する
書類）及び第七号（その他の書類）の「内閣府令で定めるもの」を定める。

* 本条の `«第一項の書類が添付されている»`、`«第二項の書類が添付されている»`、`«第三項の書類が添付されている»` は、
  法第五十二条の六十三の `«経理的な基礎を明らかにする内閣府令で定める書類»`、
  `«第八号の要件を証する内閣府令で定める書類»`、`«第二項第七号_その他内閣府令で定める書類»` に答える（defines）。
* 第一項第一号の「申請の日の属する事業年度に設立された法人」は、申請者が法第五十二条の六十二第一項第一号の法人で
  あつて、設立の日（共通の事実 `«設立の日»`）がその事業年度の開始日から申請の日までの間にあるものとする。
* 第二項の「全ての銀行業関係業者」は第三十四条の六十五の二の `«第三十四条の六十五の二_全ての銀行業関係業者»`
  （同条括弧書「第三十四条の六十八第二項において同じ。」）、第三号の「銀行業関係業者」は同条の種別に限る
  `«第三十四条の六十五の二_銀行業関係業者»`（「以下この章において同じ。」）による。第三号の「送付した場合」は、
  第三十四条の六十六の交付の方法が `.«送付»` である場合とする。
* 第三項第一号・第二号の総株主等の議決権・親法人・子法人は、法第二条の議決権の数え方で判断する定義を置く（書面の
  記載の範囲を示すもので、添付の要否は左右しない。第三十四条の七十七が呼ぶ。）。
* 第三項第八号の「暴力団員等」（法第五十二条の六十九）は書面の内容を示すだけで、本条の結論を左右しないので
  定義を呼ばない。

読み方（関係による符号化。`Horei.Relation`）:

* 申請者・役員・銀行業関係業者は人（`Ref «民法».«人»`）、指定申請書は法第五十二条の六十三の実体
  （`«第五十二条の六十三の指定申請書»`）、申請は法第五十二条の六十二の実体、業務規程等の交付又は送付は第三十四条の
  六十六の実体である。各書類を添付したかは指定申請書の事実、役員についての書類（第三項第三号〜第六号）と送付に
  ついての書類（第二項第三号）は指定申請書と役員・交付の組の事実、到達したかは交付の事実、事業年度の開始日は申請の
  事実とする。申請者は指定申請書に係る申請をした者（`«第三十四条の六十八_申請者»`）である。状況
  `«第三十四条の六十八の事実»` は第三十四条の六十五の二・法第五十二条の六十三・法第二条（議決権）の状況を拡張する
  （参照符号化は申請者の記録を含む `«説明会による意見聴取»` と、書類の真偽・役員ごと・送付ごとの記録の一覧を一つの
  記録 `«内閣府令で定める添付書類»` に持ち、関係者を番号で照合していた。）。
* 第三項の役員は、法第五十二条の六十二の `«第五十二条の六十二_役員である»` 者と、役員が法人であるときのその職務を
  行うべき者（共通の事実 `«職務を行うべき者»`）とする（`«第三十四条の六十八_役員»`。参照符号化は職務を行うべき者を
  含めていなかつた。）。役員は状況の人から探す。
* 日本の国籍を有するかは共通の事実 `«日本の国籍を有する»` により国籍法の `«外国人»` で判断する。
* 第三項第五号の証明の対象（法第五十二条の六十二第一項第四号ロに該当しない）は同号ロの定義を呼ぶ定義として示す
  （判断の日は引数）。
* 参照符号化の `«第三十四条の六十八_第三十四条の六十五の二の事実»`・`«第三十四条の六十八_全ての銀行業関係業者»`
  （同条の事実の組立てとその呼出し）は、状況が同条の状況を拡張するのでなくなつた。 -/

open Horei «銀行法»

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 事実 -/

/-- 第三十四条の六十八の判断に必要な、指定申請書に添付した書類に関する事実（第三十四条の六十五の二の意見聴取の事実、
法第五十二条の六十三の指定申請の事実、法第二条の議決権の保有の事実を拡張する。）。 -/
@[provision "34_68", situation]
structure «第三十四条の六十八の事実» extends «第三十四条の六十五の二の事実», «第五十二条の六十三の指定申請の事実»,
    «子会社の事実» where
  /-- 第一項第一号: その申請の日の属する事業年度の開始日。 -/
  «第三十四条の六十八_申請の日の属する事業年度の開始日» : Ref «第五十二条の六十二第一項の指定の申請» → Date
  /-- 第一項第一号: 直前の事業年度の貸借対照表（これに準ずるものを含む。）を添付したか。 -/
  «直前の事業年度の貸借対照表を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第一項第一号: 直前の事業年度の収支計算書若しくは損益計算書（これらに準ずるものを含む。）を添付したか。 -/
  «直前の事業年度の収支計算書又は損益計算書を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第一項第一号: 当該事業年度末の財産目録（これに準ずるものを含む。）を添付したか。 -/
  «当該事業年度末の財産目録を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第一項第一号括弧書: 設立時における財産目録（これに準ずるものを含む。）を添付したか。 -/
  «設立時における財産目録を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第一項第二号: 指定後における収支の見込みを記載した書類を添付したか。 -/
  «収支の見込みを記載した書類を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第二項第一号: 全ての銀行業関係業者に対して交付し、又は送付した業務規程等を添付したか。 -/
  «交付し又は送付した業務規程等を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第二項第二号: 業務規程等を交付し、又は送付した年月日及び方法を証する書類を添付したか。 -/
  «交付し又は送付した年月日及び方法を証する書類を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第二項第三号: 送付した業務規程等がその銀行業関係業者に到達したか。 -/
  «送付した業務規程等が到達した» : Ref «第三十四条の六十六の業務規程等の交付» → Bool
  /-- 第二項第三号イ: その送付について、到達した年月日を証する書類を添付したか。 -/
  «到達した年月日を証する書類を添付» :
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») → («送付» : Ref «第三十四条の六十六の業務規程等の交付») →
      Bool
  /-- 第二項第三号ロ: その送付について、通常の送付方法によつて到達しなかつた原因を証する書類を添付したか。 -/
  «到達しなかつた原因を証する書類を添付» :
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») → («送付» : Ref «第三十四条の六十六の業務規程等の交付») →
      Bool
  /-- 第三項第一号: 総株主等の議決権の百分の五以上の議決権を保有している者の氏名又は商号若しくは名称、住所又は
  主たる営業所若しくは事務所の所在地及びその保有する議決権の数を記載した書面を添付したか。 -/
  «百分の五以上の議決権の保有者を記載した書面を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第三項第二号: 親法人及び子法人の商号又は名称、主たる営業所又は事務所の所在地及び事業の内容を記載した書面を
  添付したか。 -/
  «親法人及び子法人を記載した書面を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第三項第三号: その役員の住民票の抄本又はこれに代わる書面を添付したか。 -/
  «住民票の抄本又はこれに代わる書面を添付» :
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») → («役員» : Ref «民法».«人») → Bool
  /-- 第三項第三号括弧書: 役員が法人であるとき、当該役員の登記事項証明書又はこれに代わる書面を添付したか。 -/
  «登記事項証明書又はこれに代わる書面を添付» :
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») → («役員» : Ref «民法».«人») → Bool
  /-- 第三項第四号: その役員の旧氏及び名を当該役員の氏名に併せて指定申請書に記載したか。 -/
  «旧氏及び名を併せて記載した» :
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») → («役員» : Ref «民法».«人») → Bool
  /-- 第四号: 前号に掲げる書類が当該役員の旧氏及び名を証するものであるか。 -/
  «前号の書類が旧氏及び名を証する» :
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») → («役員» : Ref «民法».«人») → Bool
  /-- 第四号: 当該旧氏及び名を証する書面を添付したか。 -/
  «旧氏及び名を証する書面を添付» :
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») → («役員» : Ref «民法».«人») → Bool
  /-- 第五号: 役員が法第五十二条の六十二第一項第四号ロに該当しない旨の官公署の証明書を添付したか。 -/
  «第四号ロに該当しない旨の官公署の証明書を添付» :
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») → («役員» : Ref «民法».«人») → Bool
  /-- 第五号括弧書: 同号ロに該当しない者であることを当該役員が誓約する書面を添付したか。 -/
  «第四号ロに該当しない旨の誓約書を添付» :
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») → («役員» : Ref «民法».«人») → Bool
  /-- 第六号: 役員の履歴書を添付したか。 -/
  «履歴書を添付» : («指定申請書» : Ref «第五十二条の六十三の指定申請書») → («役員» : Ref «民法».«人») → Bool
  /-- 第六号括弧書: 役員が法人である場合、当該役員の沿革を記載した書面を添付したか。 -/
  «沿革を記載した書面を添付» :
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») → («役員» : Ref «民法».«人») → Bool
  /-- 第三項第七号: 紛争解決委員の候補者並びに役員等の確保の状況及び配置の状況を記載した書面を添付したか。 -/
  «役員等の確保及び配置の状況を記載した書面を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第三項第八号: 役員等が暴力団員等でないことを当該役員等が誓約する書面を添付したか。 -/
  «暴力団員等でないことの誓約書を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
  /-- 第三項第九号: その他参考となるべき事項を記載した書類を添付したか。 -/
  «参考となるべき事項を記載した書類を添付» : Ref «第五十二条の六十三の指定申請書» → Bool
attribute [provision "34_68/1/1", term "申請の日の属する事業年度" en "the business year that includes the date of the application (by its first day)" context "当該申請の日の属する事業年度に設立された"] «銀行法施行規則».«第三十四条の六十八の事実».«第三十四条の六十八_申請の日の属する事業年度の開始日»
attribute [provision "34_68/1/1", term "直前の事業年度の貸借対照表" en "the balance sheet for the immediately preceding business year"] «銀行法施行規則».«第三十四条の六十八の事実».«直前の事業年度の貸借対照表を添付»
attribute [provision "34_68/1/1", term "収支計算書若しくは損益計算書" en "statement of income and expenditure or profit and loss statement"] «銀行法施行規則».«第三十四条の六十八の事実».«直前の事業年度の収支計算書又は損益計算書を添付»
attribute [provision "34_68/1/1", term "当該事業年度末の財産目録" en "the inventory of assets as of the end of that business year"] «銀行法施行規則».«第三十四条の六十八の事実».«当該事業年度末の財産目録を添付»
attribute [provision "34_68/1/1", term "その設立時における財産目録" en "the inventory of assets as of its incorporation"] «銀行法施行規則».«第三十四条の六十八の事実».«設立時における財産目録を添付»
attribute [provision "34_68/1/2", term "法第五十二条の六十二第一項の規定による指定後における収支の見込みを記載した書類" en "a document stating the projected income and expenditure after the designation under Article 52-62(1) of the Act"] «銀行法施行規則».«第三十四条の六十八の事実».«収支の見込みを記載した書類を添付»
attribute [provision "34_68/2/1", term "交付し、又は送付した業務規程等" en "the operational rules, etc. delivered or sent"] «銀行法施行規則».«第三十四条の六十八の事実».«交付し又は送付した業務規程等を添付»
attribute [provision "34_68/2/2", term "年月日及び方法を証する書類" en "a document certifying the date and method"] «銀行法施行規則».«第三十四条の六十八の事実».«交付し又は送付した年月日及び方法を証する書類を添付»
attribute [provision "34_68/2/3/1", term "到達した" en "has reached the bank-related business operator" context "到達した場合"] «銀行法施行規則».«第三十四条の六十八の事実».«送付した業務規程等が到達した»
attribute [provision "34_68/2/3/1", term "到達した年月日" en "the date of arrival"] «銀行法施行規則».«第三十四条の六十八の事実».«到達した年月日を証する書類を添付»
attribute [provision "34_68/2/3/2", term "通常の送付方法によつて到達しなかつた原因" en "the reason it did not arrive by the ordinary method of sending"] «銀行法施行規則».«第三十四条の六十八の事実».«到達しなかつた原因を証する書類を添付»
attribute [provision "34_68/3/1", term "申請者の総株主等の議決権（総株主、総社員、総会員、総組合員又は総出資者の議決権をいう。次号及び第三十四条の七十七第二項において同じ。）の百分の五以上の議決権を保有している者の氏名又は商号若しくは名称、住所又は主たる営業所若しくは事務所の所在地及びその保有する議決権の数を記載した書面" en "a document stating the names or trade names, addresses or locations of principal offices, and numbers of voting rights held, of persons holding five percent or more of the voting rights of all shareholders, etc. (the voting rights of all shareholders, members, partners or investors) of the applicant"] «銀行法施行規則».«第三十四条の六十八の事実».«百分の五以上の議決権の保有者を記載した書面を添付»
attribute [provision "34_68/3/2", term "申請者の親法人（申請者の総株主等の議決権の過半数を保有している法人その他の団体をいう。）及び子法人（申請者が総株主等の議決権の過半数を保有している法人その他の団体をいう。）の商号又は名称、主たる営業所又は事務所の所在地及び事業の内容を記載した書面" en "a document stating the trade names or names, locations of principal offices and business content of the applicant's parent juridical persons (entities holding a majority of its voting rights) and subsidiary juridical persons (entities in which it holds a majority of the voting rights)"] «銀行法施行規則».«第三十四条の六十八の事実».«親法人及び子法人を記載した書面を添付»
attribute [provision "34_68/3/3", term "住民票の抄本" en "an extract of the resident record"] «銀行法施行規則».«第三十四条の六十八の事実».«住民票の抄本又はこれに代わる書面を添付»
attribute [provision "34_68/3/3", term "当該役員の登記事項証明書" en "the officer's certificate of registered matters"] «銀行法施行規則».«第三十四条の六十八の事実».«登記事項証明書又はこれに代わる書面を添付»
attribute [provision "34_68/3/4", term "役員の旧氏及び名を当該役員の氏名に併せて法第五十二条の六十三第一項の指定申請書に記載した" en "has stated the officer's former surname and given name together with the officer's name in the application for designation"] «銀行法施行規則».«第三十四条の六十八の事実».«旧氏及び名を併せて記載した»
attribute [provision "34_68/3/4", term "前号に掲げる書類が当該役員の旧氏及び名を証する" en "the documents in the preceding item certify the officer's former surname and given name"] «銀行法施行規則».«第三十四条の六十八の事実».«前号の書類が旧氏及び名を証する»
attribute [provision "34_68/3/4", term "当該旧氏及び名を証する書面" en "a document certifying the former surname and given name"] «銀行法施行規則».«第三十四条の六十八の事実».«旧氏及び名を証する書面を添付»
attribute [provision "34_68/3/5", term "役員が法第五十二条の六十二第一項第四号ロに該当しない旨の官公署の証明書" en "a certificate from a public agency that the officer does not fall under Article 52-62(1)(iv)(b) of the Act"] «銀行法施行規則».«第三十四条の六十八の事実».«第四号ロに該当しない旨の官公署の証明書を添付»
attribute [provision "34_68/3/5", term "同号ロに該当しない者であることを当該役員が誓約する書面" en "a written pledge by the officer that the officer does not fall under (b) of that item"] «銀行法施行規則».«第三十四条の六十八の事実».«第四号ロに該当しない旨の誓約書を添付»
attribute [provision "34_68/3/6", term "役員の履歴書" en "the officer's resume"] «銀行法施行規則».«第三十四条の六十八の事実».«履歴書を添付»
attribute [provision "34_68/3/6", term "当該役員の沿革を記載した書面" en "a document describing the officer's history"] «銀行法施行規則».«第三十四条の六十八の事実».«沿革を記載した書面を添付»
attribute [provision "34_68/3/7", term "紛争解決委員（法第五十二条の六十四第一項に規定する紛争解決委員をいう。第三十四条の七十五第二項第三号において同じ。）の候補者並びに紛争解決等業務に関する知識及び経験を有する役員及び職員（以下この号及び次号並びに第三十四条の七十七において「役員等」という。）の確保の状況並びに当該役員等の配置の状況を記載した書面" en "a document stating the status of securing candidates for dispute resolution commissioners and officers and employees with knowledge and experience in dispute resolution operations (officers, etc.), and of assigning those officers, etc."] «銀行法施行規則».«第三十四条の六十八の事実».«役員等の確保及び配置の状況を記載した書面を添付»
attribute [provision "34_68/3/8", term "役員等が、暴力団員等（法第五十二条の六十九に規定する暴力団員等をいう。第三十四条の七十七第一項第二号において同じ。）でないことを当該役員等が誓約する書面" en "a written pledge by the officers, etc. that they are not organized crime group members, etc. (as prescribed in Article 52-69 of the Act)"] «銀行法施行規則».«第三十四条の六十八の事実».«暴力団員等でないことの誓約書を添付»
attribute [provision "34_68/3/9", term "その他参考となるべき事項を記載した書類" en "a document stating other matters for reference"] «銀行法施行規則».«第三十四条の六十八の事実».«参考となるべき事項を記載した書類を添付»

/-! ## 申請者 -/

/-- 第一項第一号括弧書: 申請者（法第五十二条の六十二第一項の規定による指定を受けようとする者）: 指定申請書に係る
申請をした者。 -/
@[provision "34_68/1/1", term "同項の規定による指定を受けようとする者（第三項において「申請者」という"
    en "person seeking the designation under that paragraph (the \"applicant\")"]
def «第三十四条の六十八_申請者» (w : «第三十四条の六十八の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Ref «民法».«人» :=
  w.«指定の申請をした者» (w.«指定申請書に係る申請» «指定申請書»)

/-! ## 第一項（法第五十二条の六十三第二項第五号） -/

/-- 第一項第一号括弧書: 申請者が、申請の日の属する事業年度に設立された法人（法第五十二条の六十二第一項第一号に
規定する法人）である。 -/
@[provision "34_68/1/1", term "申請の日の属する事業年度に設立された法人"
    en "juridical person established in the business year of the application"]
def «申請の日の属する事業年度に設立された法人» (w : «第三十四条の六十八の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  «第一号_法人である» w.«to第五十二条の六十二の事実» («第三十四条の六十八_申請者» w «指定申請書») ∧
  ∃ d ∈ (w.«設立の日» («第三十四条の六十八_申請者» w «指定申請書»)).toList,
    w.«第三十四条の六十八_申請の日の属する事業年度の開始日» (w.«指定申請書に係る申請» «指定申請書») ≤ d ∧
    d ≤ w.«指定の申請の日» (w.«指定申請書に係る申請» «指定申請書»)

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») :
    Decidable («申請の日の属する事業年度に設立された法人» w s) := by
  unfold «申請の日の属する事業年度に設立された法人»; infer_instance

/-- 第一項第一号: 申請の日の属する事業年度の直前の事業年度の貸借対照表、収支計算書若しくは損益計算書及び当該
事業年度末の財産目録又はこれらに準ずるもの（申請者が申請の日の属する事業年度に設立された法人である場合には、
その設立時における財産目録又はこれに準ずるもの）が添付されている。 -/
@[provision "34_68/1/1", term "法第五十二条の六十二第一項の申請の日の属する事業年度の直前の事業年度の貸借対照表、収支計算書若しくは損益計算書及び当該事業年度末の財産目録又はこれらに準ずるもの（同項の規定による指定を受けようとする者（第三項において「申請者」という。）が当該申請の日の属する事業年度に設立された法人（同条第一項第一号に規定する法人をいう。第三十四条の七十四第三項第三号において同じ。）である場合には、その設立時における財産目録又はこれに準ずるもの）"
    en "the balance sheet, statement of income and expenditure or profit and loss statement for the business year immediately preceding the business year that includes the date of the application, and the inventory of assets as of the end of that business year, or equivalents (the inventory of assets as of incorporation, or an equivalent, where the applicant is a juridical person established in the business year that includes the date of the application)"]
def «第一項第一号_財務書類» (w : «第三十四条の六十八の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書») :
    Prop :=
  if «申請の日の属する事業年度に設立された法人» w «指定申請書» then
    w.«設立時における財産目録を添付» «指定申請書» = true
  else
    w.«直前の事業年度の貸借対照表を添付» «指定申請書» = true ∧
    w.«直前の事業年度の収支計算書又は損益計算書を添付» «指定申請書» = true ∧
    w.«当該事業年度末の財産目録を添付» «指定申請書» = true

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第一項第一号_財務書類» w s) := by
  unfold «第一項第一号_財務書類»; infer_instance

/-- 第一項: 法第五十二条の六十三第二項第五号に規定する内閣府令で定めるもの（次に掲げる書類）が添付されている。 -/
@[provision "34_68/1", term "法第五十二条の六十三第二項第五号に規定する内閣府令で定めるものは、次に掲げる書類とする"
    en "the documents specified by Cabinet Office Order under Article 52-63(2)(v) of the Act are the following documents",
  defines «銀行法».«経理的な基礎を明らかにする内閣府令で定める書類»]
def «第一項の書類が添付されている» (w : «第三十四条の六十八の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  «第一項第一号_財務書類» w «指定申請書» ∧ w.«収支の見込みを記載した書類を添付» «指定申請書» = true

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第一項の書類が添付されている» w s) := by
  unfold «第一項の書類が添付されている»; infer_instance

/-! ## 第二項（法第五十二条の六十三第二項第六号） -/

/-- 第二項第一号: 第三十四条の六十六第一項第二号の規定により全ての銀行業関係業者に対して交付し、又は送付した
業務規程等が添付されている（全ての銀行業関係業者（状況の人のうち）に業務規程等を交付し、又は送付したものでなければ
ならない。）。 -/
@[provision "34_68/2/1", term "第三十四条の六十六第一項第二号の規定により全ての銀行業関係業者に対して交付し、又は送付した業務規程等"
    en "the operational rules, etc. delivered or sent to all bank-related business operators under Article 34-66(1)(ii)"]
def «第二項第一号_業務規程等» (w : «第三十四条の六十八の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書») :
    Prop :=
  w.«交付し又は送付した業務規程等を添付» «指定申請書» = true ∧
  ∀ p ∈ w.«この状況の人»,
    «第三十四条の六十五の二_全ての銀行業関係業者» w.«to第三十四条の六十五の二の事実»
        (w.«指定申請書に係る申請» «指定申請書») p →
      ∃ t ∈ w.«第三十四条の六十六_業務規程等の交付» (w.«指定申請書に係る申請» «指定申請書») p,
        «業務規程等» w.«to第三十四条の六十六の事実» t

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第二項第一号_業務規程等» w s) := by
  unfold «第二項第一号_業務規程等»; infer_instance

/-- 第二項第二号: 全ての銀行業関係業者に対して業務規程等を交付し、又は送付した年月日及び方法を証する書類が添付
されている（全ての銀行業関係業者に交付又は送付がある。）。 -/
@[provision "34_68/2/2", term "全ての銀行業関係業者に対して業務規程等を交付し、又は送付した年月日及び方法を証する書類"
    en "a document certifying the date and method of delivering or sending the operational rules, etc. to all bank-related business operators"]
def «第二項第二号_年月日及び方法» (w : «第三十四条の六十八の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書») :
    Prop :=
  w.«交付し又は送付した年月日及び方法を証する書類を添付» «指定申請書» = true ∧
  ∀ p ∈ w.«この状況の人»,
    «第三十四条の六十五の二_全ての銀行業関係業者» w.«to第三十四条の六十五の二の事実»
        (w.«指定申請書に係る申請» «指定申請書») p →
      (w.«第三十四条の六十六_業務規程等の交付» (w.«指定申請書に係る申請» «指定申請書») p).isEmpty = false

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第二項第二号_年月日及び方法» w s) := by
  unfold «第二項第二号_年月日及び方法»; infer_instance

/-- 第二項第三号イ: 到達した場合、到達した年月日を証する書類が添付されている。 -/
@[provision "34_68/2/3/1", term "到達した場合到達した年月日"
    en "where it arrived: the date of arrival"]
def «第三号イ_到達した年月日» (w : «第三十四条の六十八の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書»)
    («送付» : Ref «第三十四条の六十六の業務規程等の交付») : Prop :=
  w.«送付した業務規程等が到達した» «送付» = true → w.«到達した年月日を証する書類を添付» «指定申請書» «送付» = true

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書»)
    (t : Ref «第三十四条の六十六の業務規程等の交付») : Decidable («第三号イ_到達した年月日» w s t) := by
  unfold «第三号イ_到達した年月日»; infer_instance

/-- 第二項第三号ロ: 到達しなかつた場合、通常の送付方法によつて到達しなかつた原因を証する書類が添付されている。 -/
@[provision "34_68/2/3/2", term "到達しなかつた場合通常の送付方法によつて到達しなかつた原因"
    en "where it did not arrive: the reason it did not arrive by the ordinary method of sending"]
def «第三号ロ_到達しなかつた原因» (w : «第三十四条の六十八の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書»)
    («送付» : Ref «第三十四条の六十六の業務規程等の交付») : Prop :=
  w.«送付した業務規程等が到達した» «送付» = false →
    w.«到達しなかつた原因を証する書類を添付» «指定申請書» «送付» = true

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書»)
    (t : Ref «第三十四条の六十六の業務規程等の交付») : Decidable («第三号ロ_到達しなかつた原因» w s t) := by
  unfold «第三号ロ_到達しなかつた原因»; infer_instance

/-- 第二項第三号: 業務規程等を送付した（第三十四条の六十六第一項第二号の交付又は送付の方法が送付）。 -/
@[provision "34_68/2/3", term "業務規程等を送付した"
    en "sent the operational rules, etc."]
def «第三十四条の六十八_送付した» (w : «第三十四条の六十八の事実»)
    («交付» : Ref «第三十四条の六十六の業務規程等の交付») : Prop :=
  w.«第三十四条の六十六_交付の方法» «交付» = .«送付»

instance (w : «第三十四条の六十八の事実») (t : Ref «第三十四条の六十六の業務規程等の交付») :
    Decidable («第三十四条の六十八_送付した» w t) := by
  unfold «第三十四条の六十八_送付した»; infer_instance

/-- 第二項第三号: 銀行業関係業者に対して業務規程等を送付した場合には、当該銀行業関係業者に対する業務規程等の到達の
有無及び到達に係る事実として、イ又はロに掲げる場合の区分に応じ当該イ又はロに定める事項を証する書類が添付されて
いる（銀行業関係業者は状況の人のうち、申請に係る種別のもの。）。 -/
@[provision "34_68/2/3", term "銀行業関係業者に対して業務規程等を送付した場合には、当該銀行業関係業者に対する業務規程等の到達の有無及び到達に係る事実として、次のイ又はロに掲げる場合の区分に応じ、当該イ又はロに定める事項を証する書類"
    en "where the operational rules, etc. were sent to a bank-related business operator, a document certifying, as to whether and how they reached that operator, the matters specified in (a) or (b) according to the case"]
def «第二項第三号_到達に係る事実» (w : «第三十四条の六十八の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書») :
    Prop :=
  ∀ p ∈ w.«この状況の人»,
    «第三十四条の六十五の二_銀行業関係業者» w.«to第三十四条の六十五の二の事実»
        (w.«指定申請書に係る申請» «指定申請書») p →
      ∀ t ∈ w.«第三十四条の六十六_業務規程等の交付» (w.«指定申請書に係る申請» «指定申請書») p,
        «第三十四条の六十八_送付した» w t →
          «第三号イ_到達した年月日» w «指定申請書» t ∧ «第三号ロ_到達しなかつた原因» w «指定申請書» t

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第二項第三号_到達に係る事実» w s) := by
  unfold «第二項第三号_到達に係る事実»; infer_instance

/-- 第二項: 法第五十二条の六十三第二項第六号に規定する内閣府令で定めるもの（次に掲げる書類）が添付されている。 -/
@[provision "34_68/2", term "法第五十二条の六十三第二項第六号に規定する内閣府令で定めるものは、次に掲げる書類とする"
    en "the documents specified by Cabinet Office Order under Article 52-63(2)(vi) of the Act are the following documents",
  defines «銀行法».«第八号の要件を証する内閣府令で定める書類»]
def «第二項の書類が添付されている» (w : «第三十四条の六十八の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  «第二項第一号_業務規程等» w «指定申請書» ∧ «第二項第二号_年月日及び方法» w «指定申請書» ∧
  «第二項第三号_到達に係る事実» w «指定申請書»

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第二項の書類が添付されている» w s) := by
  unfold «第二項の書類が添付されている»; infer_instance

/-! ## 第三項（法第五十二条の六十三第二項第七号） -/

/-- 第三項第一号: 申請者の総株主等の議決権（総株主、総社員、総会員、総組合員又は総出資者の議決権）の百分の五以上の
議決権を、その者が保有している。議決権の数え方は法第二条による。 -/
@[provision "34_68/3/1", term "百分の五以上の議決権を保有している者" en "holder of five percent or more of the voting rights of all shareholders etc."]
def «百分の五以上の議決権を保有している者» (w : «子会社の事実») («申請者» «議決権の保有者» : Ref «民法».«人») : Prop :=
  «保有する議決権の数» w «議決権の保有者» «申請者» * 100 ≥ «総株主等の議決権» w.«to人及び法人の事実» «申請者» * 5

instance (w : «子会社の事実») (p h : Ref «民法».«人») : Decidable («百分の五以上の議決権を保有している者» w p h) := by
  unfold «百分の五以上の議決権を保有している者»; infer_instance

/-- 第三項第二号: 親法人（申請者の総株主等の議決権の過半数を保有している法人その他の団体）。 -/
@[provision "34_68/3/2", term "親法人" en "parent juridical person"]
def «親法人» (w : «子会社の事実») («申請者» «親法人» : Ref «民法».«人») : Prop :=
  «過半数の議決権を保有する» w [«親法人»] «申請者»

instance (w : «子会社の事実») (p q : Ref «民法».«人») : Decidable («親法人» w p q) := by
  unfold «親法人»; infer_instance

/-- 第三項第二号: 子法人（申請者が総株主等の議決権の過半数を保有している法人その他の団体）。 -/
@[provision "34_68/3/2", term "子法人" en "subsidiary juridical person"]
def «子法人» (w : «子会社の事実») («申請者» «子法人» : Ref «民法».«人») : Prop :=
  «過半数の議決権を保有する» w [«申請者»] «子法人»

instance (w : «子会社の事実») (p c : Ref «民法».«人») : Decidable («子法人» w p c) := by
  unfold «子法人»; infer_instance

/-- 第三項第三号括弧書: 役員（役員が法人であるときは、その職務を行うべき者を含む。以下この項、第三十四条の七十一及び
第三十四条の七十二において同じ。）: その者が申請者の役員（法第五十二条の六十二の役員）であり、又は申請者の法人である
役員の職務を行うべき者である（状況の人から探す。）。 -/
@[provision "34_68/3/3", term "役員（役員が法人であるときは、その職務を行うべき者を含む。以下この項、第三十四条の七十一及び第三十四条の七十二において同じ。）"
    en "officer (including, where the officer is a juridical person, the person who is to perform its duties; the same applies hereinafter in this paragraph and Articles 34-71 and 34-72)"]
def «第三十四条の六十八_役員» (w : «第五十二条の六十二の事実») («申請者» «役員» : Ref «民法».«人») : Prop :=
  «第五十二条の六十二_役員である» w «申請者» «役員» ∨
  ∃ q ∈ w.«この状況の人», «第五十二条の六十二_役員である» w «申請者» q ∧ «民法».«法人» (w.«人としての事実» q) ∧
    w.«職務を行うべき者» «申請者» q «役員» = true

instance (w : «第五十二条の六十二の事実») (p r : Ref «民法».«人») : Decidable («第三十四条の六十八_役員» w p r) := by
  unfold «第三十四条の六十八_役員»; infer_instance

/-- 第三項第三号: 役員の住民票の抄本（役員が法人であるときは、当該役員の登記事項証明書）又はこれに代わる書面が添付
されている。 -/
@[provision "34_68/3/3", term "役員（役員が法人であるときは、その職務を行うべき者を含む。以下この項、第三十四条の七十一及び第三十四条の七十二において同じ。）の住民票の抄本（役員が法人であるときは、当該役員の登記事項証明書）又はこれに代わる書面"
    en "an extract of the resident record of the officer (where the officer is a juridical person, its certificate of registered matters) or a substitute document"]
def «第三号_住民票の抄本等» (w : «第三十四条の六十八の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書»)
    («役員» : Ref «民法».«人») : Prop :=
  if «民法».«法人» (w.«人としての事実» «役員») then w.«登記事項証明書又はこれに代わる書面を添付» «指定申請書» «役員» = true
  else w.«住民票の抄本又はこれに代わる書面を添付» «指定申請書» «役員» = true

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») (r : Ref «民法».«人») :
    Decidable («第三号_住民票の抄本等» w s r) := by
  unfold «第三号_住民票の抄本等»; infer_instance

/-- 第三項第四号: 役員の旧氏及び名を当該役員の氏名に併せて指定申請書に記載した場合において、前号に掲げる書類が当該
役員の旧氏及び名を証するものでないときは、当該旧氏及び名を証する書面が添付されている（前号の書類が添付されていな
ければ、旧氏及び名を証するものでない。）。 -/
@[provision "34_68/3/4", term "役員の旧氏及び名を当該役員の氏名に併せて法第五十二条の六十三第一項の指定申請書に記載した場合において、前号に掲げる書類が当該役員の旧氏及び名を証するものでないときは、当該旧氏及び名を証する書面"
    en "where the officer's former surname and given name are stated in the application together with the officer's name and the documents in the preceding item do not certify them, a document certifying them"]
def «第四号_旧氏及び名» (w : «第三十四条の六十八の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書»)
    («役員» : Ref «民法».«人») : Prop :=
  w.«旧氏及び名を併せて記載した» «指定申請書» «役員» = true ∧
      ¬ («第三号_住民票の抄本等» w «指定申請書» «役員» ∧
        w.«前号の書類が旧氏及び名を証する» «指定申請書» «役員» = true) →
    w.«旧氏及び名を証する書面を添付» «指定申請書» «役員» = true

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») (r : Ref «民法».«人») :
    Decidable («第四号_旧氏及び名» w s r) := by
  unfold «第四号_旧氏及び名»; infer_instance

/-- 第三項第五号: 証明又は誓約の対象。役員が法第五十二条の六十二第一項第四号ロ（破産手続開始の決定を受けて復権を
得ない者等）に該当しない（判断の日において）。 -/
@[provision "34_68/3/5", term "役員が法第五十二条の六十二第一項第四号ロに該当しない"
    en "the officer does not fall under Article 52-62(1)(iv)(b) of the Act"]
def «第四号ロに該当しない» («基準日» : Date) (w : «第五十二条の六十二の事実») («役員» : Ref «民法».«人») : Prop :=
  ¬ «第四号ロ_復権を得ない» «基準日» w «役員»

instance («基準日» : Date) (w : «第五十二条の六十二の事実») (r : Ref «民法».«人») :
    Decidable («第四号ロに該当しない» «基準日» w r) := by
  unfold «第四号ロに該当しない»; infer_instance

/-- 第三項第五号: 役員が法第五十二条の六十二第一項第四号ロに該当しない旨の官公署の証明書（役員が日本の国籍を有しない
場合には、同号ロに該当しない者であることを当該役員が誓約する書面）が添付されている。国籍は個人である役員についてのみ
問う。 -/
@[provision "34_68/3/5", term "役員が法第五十二条の六十二第一項第四号ロに該当しない旨の官公署の証明書（役員が日本の国籍を有しない場合には、同号ロに該当しない者であることを当該役員が誓約する書面）"
    en "a certificate from a public agency that the officer does not fall under Article 52-62(1)(iv)(b) of the Act (where the officer does not have Japanese nationality, a written pledge by the officer)"]
def «第五号_第四号ロ非該当の証明» (w : «第三十四条の六十八の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書»)
    («役員» : Ref «民法».«人») : Prop :=
  if «民法».«個人» (w.«人としての事実» «役員») ∧ «国籍法».«外国人» ⟨w.«日本の国籍を有する»⟩ «役員» then
    w.«第四号ロに該当しない旨の誓約書を添付» «指定申請書» «役員» = true
  else
    w.«第四号ロに該当しない旨の官公署の証明書を添付» «指定申請書» «役員» = true

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») (r : Ref «民法».«人») :
    Decidable («第五号_第四号ロ非該当の証明» w s r) := by
  unfold «第五号_第四号ロ非該当の証明»; infer_instance

/-- 第三項第六号: 役員の履歴書（役員が法人である場合には、当該役員の沿革を記載した書面）が添付されている。 -/
@[provision "34_68/3/6", term "役員の履歴書（役員が法人である場合には、当該役員の沿革を記載した書面）"
    en "the officer's resume (where the officer is a juridical person, a document describing its history)"]
def «第六号_履歴書» (w : «第三十四条の六十八の事実») («指定申請書» : Ref «第五十二条の六十三の指定申請書»)
    («役員» : Ref «民法».«人») : Prop :=
  if «民法».«法人» (w.«人としての事実» «役員») then w.«沿革を記載した書面を添付» «指定申請書» «役員» = true
  else w.«履歴書を添付» «指定申請書» «役員» = true

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») (r : Ref «民法».«人») :
    Decidable («第六号_履歴書» w s r) := by
  unfold «第六号_履歴書»; infer_instance

/-- 第三項: 法第五十二条の六十三第二項第七号に規定する内閣府令で定める書類（次に掲げる書類）が添付されている。 -/
@[provision "34_68/3", term "法第五十二条の六十三第二項第七号に規定する内閣府令で定める書類は、次に掲げる書類とする"
    en "the documents specified by Cabinet Office Order under Article 52-63(2)(vii) of the Act are the following documents",
  defines «銀行法».«第二項第七号_その他内閣府令で定める書類»]
def «第三項の書類が添付されている» (w : «第三十四条の六十八の事実»)
    («指定申請書» : Ref «第五十二条の六十三の指定申請書») : Prop :=
  w.«百分の五以上の議決権の保有者を記載した書面を添付» «指定申請書» = true ∧
  w.«親法人及び子法人を記載した書面を添付» «指定申請書» = true ∧
  (∀ r ∈ w.«この状況の人»,
    «第三十四条の六十八_役員» w.«to第五十二条の六十二の事実» («第三十四条の六十八_申請者» w «指定申請書») r →
      «第三号_住民票の抄本等» w «指定申請書» r ∧ «第四号_旧氏及び名» w «指定申請書» r ∧
      «第五号_第四号ロ非該当の証明» w «指定申請書» r ∧ «第六号_履歴書» w «指定申請書» r) ∧
  w.«役員等の確保及び配置の状況を記載した書面を添付» «指定申請書» = true ∧
  w.«暴力団員等でないことの誓約書を添付» «指定申請書» = true ∧
  w.«参考となるべき事項を記載した書類を添付» «指定申請書» = true

instance (w : «第三十四条の六十八の事実») (s : Ref «第五十二条の六十三の指定申請書») :
    Decidable («第三項の書類が添付されている» w s) := by
  unfold «第三項の書類が添付されている»; infer_instance

end «銀行法施行規則»
