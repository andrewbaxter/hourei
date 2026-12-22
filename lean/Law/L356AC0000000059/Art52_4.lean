import Horei
import Law.L129AC0000000089.Persons
import Law.L322AC0000000005.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art16_2
import Law.L356AC0000000059.Art52_2_11
import Law.L356AC0000000059.Art52_3

/-! # 銀行法 第五十二条の四（銀行議決権保有届出書等に関する特例）

銀行、有価証券関連業を営む金融商品取引業者、信託業法の免許を受けた信託会社その他の内閣府令で定める
者のうち基準日を届け出た者が、営業活動の支配を目的とせずに保有する議決権（特例対象議決権）について、
銀行議決権保有届出書（第一項）及び変更報告書（第二項）を基準日ごとにまとめて提出する特例を符号化する。

* 第一項: 特例対象議決権の定義、議決権保有割合が初めて百分の五を超える数となつた基準日の属する月の
  翌月十五日までに銀行議決権保有届出書を提出する義務（第五十二条の二の十一第一項の規定にかかわらず）。
* 第二項: 変更報告書を各号の区分に応じた日までに提出する義務。第一号〜第三号は月末（基準日を含む。）
  の状況ごとに、第四号は内閣府令で定める場合の事由ごとに判断する。当該議決権が特例対象議決権以外の
  議決権になる場合の変更は除く（その月末に特例対象議決権であることを要件とする。）。
* 第三項: 基準日（届け出た三月ごとの月の末日）。届け出た三月ごとの月は、その月を三で割つた余り（届け出て
  いなければ none）を入力とする。
* 第四項: 第二条第十一項の準用。保有する議決権の数は第二条の `«保有する議決権の数の合計»`（第十一項を
  含めて数える。）による。

読み方（関係による符号化。`Horei.Relation`）:

* 議決権の保有者と、当該議決権に係る株式の発行者である銀行又は銀行持株会社は、いずれも人
  （`Ref «民法».«人»`）である。銀行・銀行持株会社・総株主等の議決権・議決権の保有は第二条、銀行議決権大量保有者・
  国等・銀行議決権保有届出書は第五十二条の二の十一、変更報告書は第五十二条の三、金融商品取引業者・有価証券関連業・
  信託会社は第十六条の二の定義と事実を用いる。本条の状況 `«第五十二条の四の事実»` は第五十二条の三の事実と
  第十六条の二の `«第十六条の二の事実»` を拡張する。
* 旧符号化の月末の保有状況（各月末の `«関係者»` の記録の一覧）は、一の月末（基準日を含む。）の状況
  （`«第五十二条の四の事実»`）である。規定はその状況 `w` と判断する月の末日（`«月の末日»`。誰についての事実でも
  ないので規定の引数）を受け取る。状況の一覧を規定の引数とすることはしない（状況は人を含む値の中に置かない。）。
  そのため、他の時点の保有状況は次のとおり読む（旧符号化からの変更）:
  - 第二項第一号・第三号の比較の基は、条文のとおり「当該銀行議決権保有届出書に記載された議決権保有割合」
    「当該変更報告書に記載された議決権保有割合」であり、書類の事実（`«記載された議決権保有割合»`: 記載された
    議決権の数と総株主の議決権）とする（旧符号化はその基準日の月末の保有状況から計算していた。）。
  - 「前項の銀行議決権保有届出書に係る基準日」は届出書の事実（`«届出書に係る基準日»`）とし、保有者が銀行等に
    ついて提出した届出書（第五十二条の二の十一の `«提出した届出書»`）のうち第一項によるものがそれを持つ。
  - 「初めて百分の五を超える数となつた」は、その基準日に超えており、それより前の基準日に超えていたことがない
    （保有者と銀行等の間の事実 `«初めて百分の五を超える数となつた»`）こととする。
* 保有者についての事実（届け出た月の組、府令で定めるところによる届出、信託業法の免許、その他の内閣府令で定める者）、
  保有者と銀行等の間の事実（営業活動の支配の目的、府令で定める場合・基準・重要な変更）はその時点の状況の事実である。
  提出した届出書・変更報告書は、その時点の状況が挙げる（期限までに提出したものを含む。）。
* 提出した銀行議決権保有届出書は第五十二条の二の十一の実体（`«提出した銀行議決権保有届出書»`）であり、提出した日と
  様式は同条の事実、本条の記載事項・係る基準日・記載された議決権保有割合は本条の事実である。提出した変更報告書は
  第五十二条の三の実体（`«第五十二条の三の変更報告書»`）であり、提出した日と様式は同条の事実、特例対象議決権について
  保有者が銀行等について提出したもの、それに係る日（第一号・第三号の基準日、第二号の月の末日、第四号の事由の日）と
  記載された議決権保有割合は本条の事実である。
* 第三項の基準日は、第一項に規定する内閣府令で定める者が届け出たものに限る（その定義を呼ぶ。）。
* 第二項第四号の事由は実体（`«第五十二条の四第二項第四号の事由»`）である。第四号の義務は、第一項の届出書を提出した
  保有者について生じる（旧符号化は一覧に初めて百分の五を超える基準日があることとしていた。）。
* 「内閣府令で定める者」「内閣府令で定める場合」「内閣府令で定める基準」「内閣府令で定める事項」「内閣府令で定める日」・
  「内閣府令で定めるところにより」（様式）は委任事項とする。議決権保有割合の上限として「内閣府令で定める数」は誰に
  ついての事実でもないので、規定の引数（百分率）とし、委任事項の定義で読む。
* 信託業法第三条又は第五十三条第一項の免許（信託業法、未符号化）は一つの入力を読む定義とする（PLACEHOLDER）。
  旧符号化は「信託会社」を会社であることで判断していたが、第十六条の二の `«信託会社»`（信託業法第二条第二項）による
  （旧符号化の誤りを改めた。）。
* 議決権保有割合の比較（百分の五、内閣府令で定める数、百分の一以上の増減）は、`decide` で判断できるよう、
  議決権の数と総株主の議決権の積で比べる。
* 提出の義務は保有者が内閣総理大臣に対して負う（第五十二条の二の十一・第五十二条の三と同じ。）。
* 第五十二条の二の十一第一項の義務が本条の特例により適用されないことは、`«第五十二条の四第一項の特例が
  適用される»` で表す（同条の module は編集しない。）。
* 旧符号化の lint の除外（第四項の party）は、移行した木では報告されないので削つた。第四項は議決権の数え方を
  定めるだけで、それを用いる第一項・第二項の宣言が `«銀行議決権大量保有者»` で保有者の地位を確かめる。
-/


open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 実体 -/

/-- 第二項第四号: 前三号に準ずる場合に当たりうる一の事由。 -/
@[provision "52_4/2/4", term "前三号に準ずる場合" en "a case equivalent to the preceding three items", entity]
structure «第五十二条の四第二項第四号の事由» where
  deriving Repr, DecidableEq

/-- 第二項第一号・第三号: 書類（銀行議決権保有届出書又は変更報告書）に記載された議決権保有割合（その記載の基と
なる保有する議決権の数と総株主の議決権。人を含まない記録。）。 -/
@[provision "52_4/2/1", term "記載された議決権保有割合" en "voting rights holding ratio stated"]
structure «記載された議決権保有割合» where
  /-- 記載された保有する議決権の数。 -/
  «記載された保有する議決権の数» : Nat
  /-- 記載された当該銀行又は銀行持株会社の総株主の議決権。 -/
  «記載された総株主の議決権» : Nat
  deriving Repr, DecidableEq
attribute [provision "52_2_11/1/1", term "銀行議決権大量保有者の保有する当該銀行議決権大量保有者がその総株主の議決権の百分の五を超える議決権の保有者である銀行又は銀行持株会社の議決権の数" en "number of voting rights held (as stated, the numerator of the holding ratio)"] «銀行法».«記載された議決権保有割合».«記載された保有する議決権の数»
attribute [provision "52_2_11/1/1", term "当該銀行又は当該銀行持株会社の総株主の議決権" en "voting rights of all shareholders (as stated, the denominator of the holding ratio)"] «銀行法».«記載された議決権保有割合».«記載された総株主の議決権»

/-- 第四項: 第二条第十一項の規定は、第一項及び第二項の場合において銀行議決権大量保有者が保有する特例対象議決権
について準用する。 -/
@[provision "52_4/4", term "第二条第十一項の規定は、第一項及び第二項の場合において銀行議決権大量保有者が保有する特例対象議決権について準用する" en "Article 2(11) applies mutatis mutandis to voting rights subject to special provisions held by a large-volume holder of bank voting rights in the cases of paragraphs (1) and (2)", entity]
structure «第五十二条の四第四項の準用» where
  deriving Repr, DecidableEq

/-! ## 状況 -/

/-- 第五十二条の四の判断に必要な、一の時点（月の末日又は判断の時点）における事実（第五十二条の三の事実と
第十六条の二の会社の事実を拡張する。）。 -/
@[provision "52_4", situation]
structure «第五十二条の四の事実» extends «第五十二条の三の事実», «第十六条の二の事実» where
  /-- 第三項: その者が内閣総理大臣に届出をした三月ごとの月（その月を三で割つた余り。届け出ていなければ none）。 -/
  «内閣総理大臣に届出をした三月ごとの月» : Ref «民法».«人» → Option Nat
  /-- 第三項: その者が基準日の届出を内閣府令で定めるところにより行つたか（委任事項）。 -/
  «基準日の届出を内閣府令で定めるところにより行つた» : Ref «民法».«人» → Bool
  /-- 第一項: その者が信託業法第三条又は第五十三条第一項の免許を受けているか（信託会社である場合に限つて
  問う。）。 -/
  «信託業法第三条又は第五十三条第一項の免許を受けている» : Ref «民法».«人» → Bool
  /-- 第一項: その者がその他の内閣府令で定める者に該当するか（委任事項）。 -/
  «第五十二条の四第一項のその他の内閣府令で定める者に該当する» : Ref «民法».«人» → Bool
  /-- 第一項: 保有者が、当該議決権に係る株式の発行者である銀行又は銀行持株会社の営業活動を支配することを保有の
  目的とするか。 -/
  «発行者の営業活動を支配することを保有の目的とする» :
    («保有者» : Ref «民法».«人») → («銀行又は銀行持株会社» : Ref «民法».«人») → Bool
  /-- 第一項括弧書: その時点において、保有者の当該銀行等の議決権について、保有の態様その他の事情を勘案して
  内閣府令で定める場合に該当するか（委任事項）。 -/
  «保有の態様その他の事情を勘案して内閣府令で定める場合に該当する» :
    («保有者» : Ref «民法».«人») → («銀行又は銀行持株会社» : Ref «民法».«人») → Bool
  /-- 第二項第一号: その時点（基準日）において、銀行議決権保有届出書に記載された内閣府令で定めるものに重要な
  変更があつたか（委任事項）。 -/
  «銀行議決権保有届出書の内閣府令で定めるものの重要な変更がある» :
    («保有者» : Ref «民法».«人») → («銀行又は銀行持株会社» : Ref «民法».«人») → Bool
  /-- 第二項第二号: その時点（月の末日）において、議決権保有割合が大幅に増加し又は減少した場合として内閣府令で
  定める基準に該当することとなつたか（委任事項）。 -/
  «議決権保有割合の大幅な増減の内閣府令で定める基準に該当することとなつた» :
    («保有者» : Ref «民法».«人») → («銀行又は銀行持株会社» : Ref «民法».«人») → Bool
  /-- 第二項第三号: その時点（基準日）において、変更報告書に記載された内閣府令で定めるものに重要な変更が
  あつたか（委任事項）。 -/
  «変更報告書の内閣府令で定めるものの重要な変更がある» :
    («保有者» : Ref «民法».«人») → («銀行又は銀行持株会社» : Ref «民法».«人») → Bool
  /-- 第一項: その時点の基準日に、保有者の当該銀行等の議決権保有割合が初めて百分の五を超える数となつたか（それ
  より前の基準日において百分の五を超える数となつていたことがない。）。 -/
  «初めて百分の五を超える数となつた» :
    («保有者» : Ref «民法».«人») → («銀行又は銀行持株会社» : Ref «民法».«人») → Bool
  /-- 第一項・第二項: 届出書が第一項の特例対象議決権に係る銀行議決権保有届出書であるときは、それに係る基準日
  （第五十二条の二の十一第一項による届出書であれば none）。 -/
  «届出書に係る基準日» : Ref «提出した銀行議決権保有届出書» → Option Date
  /-- 第二項第一号: 届出書に記載された議決権保有割合。 -/
  «届出書に記載された議決権保有割合» : Ref «提出した銀行議決権保有届出書» → «記載された議決権保有割合»
  /-- 第二項第三号: 変更報告書に記載された議決権保有割合。 -/
  «変更報告書に記載された議決権保有割合» : Ref «第五十二条の三の変更報告書» → «記載された議決権保有割合»
  /-- 第一項: 届出書がその基準日における当該議決権の保有状況に関する事項であつて内閣府令で定めるものを記載して
  いるか（委任事項）。 -/
  «基準日における保有状況に関する内閣府令で定める事項の記載がある» : Ref «提出した銀行議決権保有届出書» → Bool
  /-- 第二項: 保有者がその銀行等の特例対象議決権について提出した変更報告書（すべてを挙げる。）。 -/
  «特例対象議決権に係る提出した変更報告書» :
    («保有者» : Ref «民法».«人») → («銀行又は銀行持株会社» : Ref «民法».«人») →
      List (Ref «第五十二条の三の変更報告書»)
  /-- 第二項: 変更報告書に係る日（第一号・第三号の基準日、第二号の月の末日、第四号の事由の日）。 -/
  «変更報告書に係る日» : Ref «第五十二条の三の変更報告書» → Date
  /-- 第二項第四号: 保有者のその銀行等の議決権について生じた、前三号に準ずる場合に当たりうる事由（すべてを
  挙げる。）。 -/
  «第二項第四号の事由» :
    («保有者» : Ref «民法».«人») → («銀行又は銀行持株会社» : Ref «民法».«人») →
      List (Ref «第五十二条の四第二項第四号の事由»)
  /-- 第二項第四号: 事由の生じた日。 -/
  «第四号の事由の生じた日» : Ref «第五十二条の四第二項第四号の事由» → Date
  /-- 第二項第四号: 前三号に準ずる場合として内閣府令で定める場合に該当するか（委任事項）。 -/
  «前三号に準ずる場合として内閣府令で定める場合に該当する» : Ref «第五十二条の四第二項第四号の事由» → Bool
  /-- 第二項第四号: 内閣府令で定める日（提出の期限、委任事項）。 -/
  «第四号の内閣府令で定める日» : Ref «第五十二条の四第二項第四号の事由» → Date
attribute [provision "52_4/3", term "届出をした三月ごとの月" en "months at three-month intervals notified to the Prime Minister"] «銀行法».«第五十二条の四の事実».«内閣総理大臣に届出をした三月ごとの月»
attribute [provision "52_4/3", term "内閣府令で定めるところにより" en "has notified in the manner specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の四の事実».«基準日の届出を内閣府令で定めるところにより行つた»
attribute [provision "52_4/1", term "信託業法第三条又は第五十三条第一項の免許を受けたもの" en "holds a licence under Article 3 or Article 53(1) of the Trust Business Act"] «銀行法».«第五十二条の四の事実».«信託業法第三条又は第五十三条第一項の免許を受けている»
attribute [provision "52_4/1", term "その他の内閣府令で定める者" en "is another person specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の四の事実».«第五十二条の四第一項のその他の内閣府令で定める者に該当する»
attribute [provision "52_4/1", term "営業活動を支配することを保有の目的とし" en "holds the voting rights for the purpose of controlling the business activities of the issuer"] «銀行法».«第五十二条の四の事実».«発行者の営業活動を支配することを保有の目的とする»
attribute [provision "52_4/1", term "保有の態様その他の事情を勘案して内閣府令で定める場合" en "is a case specified by Cabinet Office Ordinance in consideration of the manner of holding and other circumstances"] «銀行法».«第五十二条の四の事実».«保有の態様その他の事情を勘案して内閣府令で定める場合に該当する»
attribute [provision "52_4/2/1", term "同項に規定する内閣府令で定めるものの重要な変更があつた" en "there has been a material change in the matters specified by Cabinet Office Ordinance stated in the notification of holding"] «銀行法».«第五十二条の四の事実».«銀行議決権保有届出書の内閣府令で定めるものの重要な変更がある»
attribute [provision "52_4/2/2", term "議決権保有割合が大幅に増加し又は減少した場合として内閣府令で定める基準" en "has come to meet the criteria specified by Cabinet Office Ordinance for a substantial increase or decrease"] «銀行法».«第五十二条の四の事実».«議決権保有割合の大幅な増減の内閣府令で定める基準に該当することとなつた»
attribute [provision "52_4/2/3", term "前項に規定する内閣府令で定めるものの重要な変更があつた" en "there has been a material change in the matters specified by Cabinet Office Ordinance stated in the change report"] «銀行法».«第五十二条の四の事実».«変更報告書の内閣府令で定めるものの重要な変更がある»
attribute [provision "52_4/1", term "初めて" en "for the first time"] «銀行法».«第五十二条の四の事実».«初めて百分の五を超える数となつた»
attribute [provision "52_4/2/1", term "銀行議決権保有届出書に係る基準日" en "record date of the notification of holding"] «銀行法».«第五十二条の四の事実».«届出書に係る基準日»
attribute [provision "52_4/2/1", term "当該銀行議決権保有届出書に記載された議決権保有割合" en "voting rights holding ratio stated in the notification of holding"] «銀行法».«第五十二条の四の事実».«届出書に記載された議決権保有割合»
attribute [provision "52_4/2/3", term "当該変更報告書に記載された議決権保有割合" en "voting rights holding ratio stated in the change report"] «銀行法».«第五十二条の四の事実».«変更報告書に記載された議決権保有割合»
attribute [provision "52_4/1", term "当該議決権の保有状況に関する事項であつて、内閣府令で定めるもの" en "states the matters concerning the holding status specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の四の事実».«基準日における保有状況に関する内閣府令で定める事項の記載がある»
attribute [provision "52_4/2", term "特例対象議決権に係る変更報告書" en "change reports submitted for voting rights subject to special provisions"] «銀行法».«第五十二条の四の事実».«特例対象議決権に係る提出した変更報告書»
attribute [provision "52_4/2/3", term "変更報告書に係る基準日" en "record date to which the change report relates"] «銀行法».«第五十二条の四の事実».«変更報告書に係る日»
attribute [provision "52_4/2", term "次の各号に掲げる場合" en "cases listed in the items (events that may be cases under item (iv))"] «銀行法».«第五十二条の四の事実».«第二項第四号の事由»
attribute [provision "52_4/2/4", term "前三号に準ずる場合" en "date on which the case arose"] «銀行法».«第五十二条の四の事実».«第四号の事由の生じた日»
attribute [provision "52_4/2/4", term "前三号に準ずる場合として内閣府令で定める場合" en "is a case specified by Cabinet Office Ordinance as equivalent to the preceding three items"] «銀行法».«第五十二条の四の事実».«前三号に準ずる場合として内閣府令で定める場合に該当する»
attribute [provision "52_4/2/4", term "内閣府令で定める日" en "date specified by Cabinet Office Ordinance"] «銀行法».«第五十二条の四の事実».«第四号の内閣府令で定める日»

/-! ## 他の法令・未符号化の規定の概念 -/

-- PLACEHOLDER 416AC0000000154:3 «信託業法第三条又は第五十三条第一項の免許を受けた者»
/-- 第一項: 信託業法第三条又は第五十三条第一項の免許を受けたもの。同法が符号化されるまでは入力とする。 -/
@[provision "52_4/1", term "信託業法第三条又は第五十三条第一項の免許を受けたもの" en
    "one licensed under Article 3 or Article 53(1) of the Trust Business Act" status "external"]
def «信託業法第三条又は第五十三条第一項の免許を受けた者» (w : «第五十二条の四の事実») (p : Ref «民法».«人») : Prop :=
  w.«信託業法第三条又は第五十三条第一項の免許を受けている» p = true

instance (w : «第五十二条の四の事実») (p : Ref «民法».«人») :
    Decidable («信託業法第三条又は第五十三条第一項の免許を受けた者» w p) := by
  unfold «信託業法第三条又は第五十三条第一項の免許を受けた者»; infer_instance

/-! ## 第二項 変更報告書の様式 -/

/-- 第二項: 内閣府令で定めるところにより作成した変更報告書である（第五十二条の三第一項の定義による。同条第二項の
譲渡の相手方等の記載は本条の特例の報告書については問わない。）。 -/
@[provision "52_4/2", term "内閣府令で定めるところにより"
    en "in the manner specified by Cabinet Office Ordinance"]
def «特例の変更報告書を内閣府令で定めるところにより作成した» (w : «第五十二条の四の事実»)
    (r : Ref «第五十二条の三の変更報告書») : Prop :=
  «変更報告書が内閣府令で定めるところにより作成された» w.«to第五十二条の三の事実» r

instance (w : «第五十二条の四の事実») (r : Ref «第五十二条の三の変更報告書») :
    Decidable («特例の変更報告書を内閣府令で定めるところにより作成した» w r) := by
  unfold «特例の変更報告書を内閣府令で定めるところにより作成した»; infer_instance

/-! ## 第四項 議決権の数え方 -/

/-- 第四項: 第二条第十一項の規定は、第一項及び第二項の場合において銀行議決権大量保有者が保有する特例対象
議決権について準用する。保有者が会社について保有する議決権の数。 -/
@[provision "52_4/4", term "銀行議決権大量保有者が保有する特例対象議決権" en "voting rights subject to special provisions held by a large-volume holder of bank voting rights", applies "2/11"]
def «第五十二条の四の保有する議決権の数» (w : «子会社の事実») («保有者» «会社» : Ref «民法».«人») : Nat :=
  «保有する議決権の数の合計» w [«保有者»] «会社»

/-! ## 第一項 特例対象議決権 -/

/-- 第一項: その他の内閣府令で定める者（委任事項）。 -/
@[provision "52_4/1", term "その他の内閣府令で定める者" en "other person specified by Cabinet Office Ordinance" status "delegated"]
def «第五十二条の四第一項のその他の内閣府令で定める者» (w : «第五十二条の四の事実») («保有者» : Ref «民法».«人») :
    Prop :=
  w.«第五十二条の四第一項のその他の内閣府令で定める者に該当する» «保有者» = true

instance (w : «第五十二条の四の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の四第一項のその他の内閣府令で定める者» w p) := by
  unfold «第五十二条の四第一項のその他の内閣府令で定める者»; infer_instance

/-- 第一項: 銀行、金融商品取引業者（有価証券関連業を営む者に限る。）、信託会社（信託業法第三条又は第五十三条
第一項の免許を受けたものに限る。）その他の内閣府令で定める者。 -/
@[provision "52_4/1", term "銀行、金融商品取引業者（有価証券関連業を営む者に限る。）、信託会社（信託業法第三条又は第五十三条第一項の免許を受けたものに限る。）その他の内閣府令で定める者" en "a bank, a financial instruments business operator (limited to one engaged in securities-related business), a trust company (limited to one licensed under Article 3 or Article 53(1) of the Trust Business Act) or another person specified by Cabinet Office Ordinance"]
def «第五十二条の四第一項に規定する内閣府令で定める者» (w : «第五十二条の四の事実») («保有者» : Ref «民法».«人») :
    Prop :=
  «銀行» w.«to銀行の事実» «保有者» ∨
  («金融商品取引業者» w.«to第十六条の二の事実» «保有者» ∧
    «有価証券関連業を営む» w.«to第十六条の二の事実» «保有者») ∨
  («信託会社» w.«to第十六条の二の事実» «保有者» ∧
    «信託業法第三条又は第五十三条第一項の免許を受けた者» w «保有者») ∨
  «第五十二条の四第一項のその他の内閣府令で定める者» w «保有者»

instance (w : «第五十二条の四の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の四第一項に規定する内閣府令で定める者» w p) := by
  unfold «第五十二条の四第一項に規定する内閣府令で定める者»; infer_instance

/-! ## 第三項 基準日 -/

/-- 第三項: 日 d がその月の末日であつて、届け出た三月ごとの月（三で割つた余りが g の月）に属する。 -/
@[provision "52_4/3", term "届出をした三月ごとの月の末日" en "last day of each of the months at three-month intervals notified"]
def «届け出た三月ごとの月の末日» (g : Option Nat) (d : Date) : Prop :=
  d.day = Date.daysInMonth d.year d.month ∧ ∃ r ∈ g.toList, d.month % 3 = r % 3

instance (g : Option Nat) (d : Date) : Decidable («届け出た三月ごとの月の末日» g d) := by
  unfold «届け出た三月ごとの月の末日»; infer_instance

/-- 第三項: 前二項の基準日とは、第一項に規定する内閣府令で定める者が内閣府令で定めるところにより内閣総理
大臣に届出をした三月ごとの月の末日をいう。日 d が保有者の基準日である。 -/
@[provision "52_4/3", term "前二項の基準日とは、第一項に規定する内閣府令で定める者が内閣府令で定めるところにより内閣総理大臣に届出をした三月ごとの月の末日をいう" en "the record date in the preceding two paragraphs means the last day of each of the months at three-month intervals notified to the Prime Minister, in the manner specified by Cabinet Office Ordinance, by a person specified by Cabinet Office Ordinance under paragraph (1)"]
def «第五十二条の四の基準日» (w : «第五十二条の四の事実») («保有者» : Ref «民法».«人») (d : Date) : Prop :=
  «第五十二条の四第一項に規定する内閣府令で定める者» w «保有者» ∧
  w.«基準日の届出を内閣府令で定めるところにより行つた» «保有者» = true ∧
  «届け出た三月ごとの月の末日» (w.«内閣総理大臣に届出をした三月ごとの月» «保有者») d

instance (w : «第五十二条の四の事実») (p : Ref «民法».«人») (d : Date) :
    Decidable («第五十二条の四の基準日» w p d) := by
  unfold «第五十二条の四の基準日»; infer_instance

/-- 第一項: 基準日を内閣総理大臣に届け出た者である。 -/
@[provision "52_4/1", term "基準日を内閣総理大臣に届け出た者" en "person who has notified the Prime Minister of the record dates"]
def «基準日を内閣総理大臣に届け出た者» (w : «第五十二条の四の事実») («保有者» : Ref «民法».«人») : Prop :=
  (w.«内閣総理大臣に届出をした三月ごとの月» «保有者»).isSome ∧
  w.«基準日の届出を内閣府令で定めるところにより行つた» «保有者» = true

instance (w : «第五十二条の四の事実») (p : Ref «民法».«人») : Decidable («基準日を内閣総理大臣に届け出た者» w p) := by
  unfold «基準日を内閣総理大臣に届け出た者»; infer_instance

/-- 第二項第二号: 月の末日（判断する月末。規定の引数）。 -/
@[provision "52_4/2/2", term "月の末日" en "last day of the month"]
def «第五十二条の四の月の末日» («月の末日» : Date) : Date := «月の末日»

/-- 第一項: 当該議決権に係る株式の発行者である銀行又は銀行持株会社（第五十二条の二の十一の定義による。）。 -/
@[provision "52_4/1", term "当該議決権に係る株式の発行者である銀行又は銀行持株会社"
    en "bank or bank holding company that issued the shares"]
def «第五十二条の四の発行者である銀行又は銀行持株会社» (w : «第五十二条の四の事実»)
    («銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  «銀行法».«銀行又は銀行持株会社» w.«to持株会社の事実» «銀行又は銀行持株会社»

instance (w : «第五十二条の四の事実») (c : Ref «民法».«人») :
    Decidable («第五十二条の四の発行者である銀行又は銀行持株会社» w c) := by
  unfold «第五十二条の四の発行者である銀行又は銀行持株会社»; infer_instance

/-- 第一項括弧書: 議決権保有割合について内閣府令で定める数（百分率。誰についての事実でもないので規定の引数とし、
府令が符号化されるまではその値を読む。委任事項）。 -/
@[provision "52_4/1", term "内閣府令で定める数" en "the number specified by Cabinet Office Ordinance" status "delegated"]
def «特例対象議決権の上限として内閣府令で定める数の百分率» («内閣府令で定める数» : Nat) : Nat :=
  «内閣府令で定める数»

/-- 第一項括弧書: 議決権保有割合が内閣府令で定める数を超えた場合（その時点において。議決権の数の百倍を総株主の
議決権と百分率の積と比べる。）。 -/
@[provision "52_4/1", term "議決権保有割合が内閣府令で定める数を超えた場合" en "case where the voting rights holding ratio exceeds the number specified by Cabinet Office Ordinance"]
def «議決権保有割合が内閣府令で定める数を超えた場合» («内閣府令で定める数» : Nat) (w : «第五十二条の四の事実»)
    («保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  «第五十二条の四の保有する議決権の数» w.«to子会社の事実» «保有者» «銀行又は銀行持株会社» * 100 >
    «総株主等の議決権» w.«to人及び法人の事実» «銀行又は銀行持株会社» *
      «特例対象議決権の上限として内閣府令で定める数の百分率» «内閣府令で定める数»

instance (n : Nat) (w : «第五十二条の四の事実») (h c : Ref «民法».«人») :
    Decidable («議決権保有割合が内閣府令で定める数を超えた場合» n w h c) := by
  unfold «議決権保有割合が内閣府令で定める数を超えた場合»; infer_instance

/-- 第一項括弧書: 保有の態様その他の事情を勘案して内閣府令で定める場合（委任事項）。 -/
@[provision "52_4/1", term "保有の態様その他の事情を勘案して内閣府令で定める場合" en
    "case specified by Cabinet Office Ordinance in consideration of the manner of holding and other circumstances"
    status "delegated"]
def «保有の態様その他の事情を勘案して内閣府令で定める場合» (w : «第五十二条の四の事実»)
    («保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«保有の態様その他の事情を勘案して内閣府令で定める場合に該当する» «保有者» «銀行又は銀行持株会社» = true

instance (w : «第五十二条の四の事実») (h c : Ref «民法».«人») :
    Decidable («保有の態様その他の事情を勘案して内閣府令で定める場合» w h c) := by
  unfold «保有の態様その他の事情を勘案して内閣府令で定める場合»; infer_instance

/-- 第一項: 「特例対象議決権」とは、内閣府令で定める者のうち基準日を内閣総理大臣に届け出た者が保有する議決権
で当該議決権に係る株式の発行者である銀行又は銀行持株会社の営業活動を支配することを保有の目的としないもの
（議決権保有割合が内閣府令で定める数を超えた場合及び保有の態様その他の事情を勘案して内閣府令で定める場合を
除く。）をいう。状況 w の時点において、保有者が銀行等について保有する議決権が特例対象議決権である。 -/
@[provision "52_4/1", term "銀行、金融商品取引業者（有価証券関連業を営む者に限る。）、信託会社（信託業法第三条又は第五十三条第一項の免許を受けたものに限る。）その他の内閣府令で定める者のうち基準日を内閣総理大臣に届け出た者が保有する議決権で当該議決権に係る株式の発行者である銀行又は銀行持株会社の営業活動を支配することを保有の目的としないもの（議決権保有割合が内閣府令で定める数を超えた場合及び保有の態様その他の事情を勘案して内閣府令で定める場合を除く。以下この条において「特例対象議決権」という" en "voting rights held by a bank, a financial instruments business operator, a trust company or another person specified by Cabinet Office Ordinance that has notified the record dates, not held for the purpose of controlling the business activities of the issuing bank or bank holding company (excluding the specified cases); referred to as voting rights subject to special provisions"]
def «特例対象議決権» («内閣府令で定める数» : Nat) (w : «第五十二条の四の事実»)
    («保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  unless'
    («第五十二条の四第一項に規定する内閣府令で定める者» w «保有者» ∧
      «基準日を内閣総理大臣に届け出た者» w «保有者» ∧
      «第五十二条の四の発行者である銀行又は銀行持株会社» w «銀行又は銀行持株会社» ∧
      w.«発行者の営業活動を支配することを保有の目的とする» «保有者» «銀行又は銀行持株会社» = false)
    («議決権保有割合が内閣府令で定める数を超えた場合» «内閣府令で定める数» w «保有者» «銀行又は銀行持株会社» ∨
      «保有の態様その他の事情を勘案して内閣府令で定める場合» w «保有者» «銀行又は銀行持株会社»)

instance (n : Nat) (w : «第五十二条の四の事実») (h c : Ref «民法».«人») :
    Decidable («特例対象議決権» n w h c) := by
  unfold «特例対象議決権»; infer_instance

/-! ## 第一項 銀行議決権保有届出書の提出 -/

/-- 第一項: 基準日 d（その日の状況 w）は議決権保有割合が初めて百分の五を超える数となつた基準日である（d が保有者の
基準日であり、その日に当該銀行等について銀行議決権大量保有者であつて、それより前の基準日に超えていたことはない。）。 -/
@[provision "52_4/1", term "議決権保有割合が初めて百分の五を超える数となつた基準日" en "the record date on which the voting rights holding ratio first exceeded five percent"]
def «議決権保有割合が初めて百分の五を超える数となつた基準日» (w : «第五十二条の四の事実») (d : Date)
    («保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  «第五十二条の四の基準日» w «保有者» d ∧
  «銀行議決権大量保有者» w.«to銀行議決権の保有者の事実» «保有者» «銀行又は銀行持株会社» ∧
  w.«初めて百分の五を超える数となつた» «保有者» «銀行又は銀行持株会社» = true

instance (w : «第五十二条の四の事実») (d : Date) (h c : Ref «民法».«人») :
    Decidable («議決権保有割合が初めて百分の五を超える数となつた基準日» w d h c) := by
  unfold «議決権保有割合が初めて百分の五を超える数となつた基準日»; infer_instance

/-- 第一項・第二項: 日 d の属する月の翌月十五日。 -/
@[provision "52_4/1", term "当該基準日の属する月の翌月十五日" en "the fifteenth day of the month following the month in which the record date falls"]
def «第五十二条の四の翌月十五日» (d : Date) : Date :=
  let n := (Date.mk d.year d.month 1).addMonths 1
  ⟨n.year, n.month, 15⟩

/-- 第一項: 特例対象議決権に係る銀行議決権保有届出書は、第五十二条の二の十一第一項の規定にかかわらず、
議決権保有割合が初めて百分の五を超える数となつた基準日における当該議決権の保有状況に関する事項であつて内閣
府令で定めるものを記載したものを、内閣府令で定めるところにより、当該基準日の属する月の翌月十五日までに、
内閣総理大臣に提出しなければならない（保有者が内閣総理大臣に対して負う。）。w はその基準日（`«月の末日»`）の
状況。 -/
@[provision "52_4/1", term "銀行、金融商品取引業者（有価証券関連業を営む者に限る。）、信託会社（信託業法第三条又は第五十三条第一項の免許を受けたものに限る。）その他の内閣府令で定める者のうち基準日を内閣総理大臣に届け出た者が保有する議決権で当該議決権に係る株式の発行者である銀行又は銀行持株会社の営業活動を支配することを保有の目的としないもの（議決権保有割合が内閣府令で定める数を超えた場合及び保有の態様その他の事情を勘案して内閣府令で定める場合を除く。以下この条において「特例対象議決権」という。）に係る銀行議決権保有届出書は、第五十二条の二の十一第一項の規定にかかわらず、議決権保有割合が初めて百分の五を超える数となつた基準日における当該議決権の保有状況に関する事項であつて、内閣府令で定めるものを記載したものを、内閣府令で定めるところにより、当該基準日の属する月の翌月十五日までに、内閣総理大臣に提出しなければならない" en "the notification of holding of bank voting rights for voting rights subject to special provisions shall be submitted to the Prime Minister, notwithstanding Article 52-2-11(1), stating the prescribed matters as of the record date on which the holding ratio first exceeded five percent, by the fifteenth day of the following month"]
def «第五十二条の四第一項の銀行議決権保有届出書の提出義務» («内閣府令で定める数» : Nat) (w : «第五十二条の四の事実»)
    («月の末日» : Date) («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «特例対象議決権» «内閣府令で定める数» w «銀行議決権大量保有者» «銀行又は銀行持株会社» ∧
      «議決権保有割合が初めて百分の五を超える数となつた基準日» w «月の末日» «銀行議決権大量保有者»
        «銀行又は銀行持株会社» then
    some { obligor := .person «銀行議決権大量保有者», owedTo := .organ «内閣法».«内閣総理大臣»,
           deadline := .between «月の末日» («第五十二条の四の翌月十五日» «月の末日») }
  else none

/-- 第一項: 当該基準日における当該議決権の保有状況に関する事項であつて内閣府令で定めるものを記載した届出書で
ある（委任事項）。 -/
@[provision "52_4/1", term "当該議決権の保有状況に関する事項であつて、内閣府令で定めるもの" en "matters concerning the holding status of the voting rights specified by Cabinet Office Ordinance" status "delegated"]
def «基準日における保有状況に関する内閣府令で定める事項を記載した» (w : «第五十二条の四の事実»)
    (f : Ref «提出した銀行議決権保有届出書») : Prop :=
  w.«基準日における保有状況に関する内閣府令で定める事項の記載がある» f = true

instance (w : «第五十二条の四の事実») (f : Ref «提出した銀行議決権保有届出書») :
    Decidable («基準日における保有状況に関する内閣府令で定める事項を記載した» w f) := by
  unfold «基準日における保有状況に関する内閣府令で定める事項を記載した»; infer_instance

/-- 第一項: 内閣府令で定めるところにより作成した（特例対象議決権に係る銀行議決権保有届出書の様式等。委任事項。
第五十二条の二の十一の届出書の事実による。）。 -/
@[provision "52_4/1", term "内閣府令で定めるところにより" en "in the manner specified by Cabinet Office Ordinance" status "delegated"]
def «特例の銀行議決権保有届出書を内閣府令で定めるところにより作成した» (w : «第五十二条の四の事実»)
    (f : Ref «提出した銀行議決権保有届出書») : Prop :=
  w.«内閣府令で定めるところにより作成した» f = true

instance (w : «第五十二条の四の事実») (f : Ref «提出した銀行議決権保有届出書») :
    Decidable («特例の銀行議決権保有届出書を内閣府令で定めるところにより作成した» w f) := by
  unfold «特例の銀行議決権保有届出書を内閣府令で定めるところにより作成した»; infer_instance

/-- 第一項: 基準日 d における保有状況に関する内閣府令で定める事項を記載した届出書である（その届出書に係る基準日が
d である。）。 -/
@[provision "52_4/1", term "議決権保有割合が初めて百分の五を超える数となつた基準日における当該議決権の保有状況に関する事項であつて、内閣府令で定めるものを記載したもの" en "one stating the matters specified by Cabinet Office Ordinance concerning the holding status as of the record date on which the ratio first exceeded five percent"]
def «特例対象議決権に係る銀行議決権保有届出書の記載事項» (w : «第五十二条の四の事実») (d : Date)
    (f : Ref «提出した銀行議決権保有届出書») : Prop :=
  w.«届出書に係る基準日» f = some d ∧
  «基準日における保有状況に関する内閣府令で定める事項を記載した» w f

instance (w : «第五十二条の四の事実») (d : Date) (f : Ref «提出した銀行議決権保有届出書») :
    Decidable («特例対象議決権に係る銀行議決権保有届出書の記載事項» w d f) := by
  unfold «特例対象議決権に係る銀行議決権保有届出書の記載事項»; infer_instance

/-- 第一項の義務を満たす: 基準日（`«月の末日»`）に義務が生じていれば、保有者がその銀行等について提出した届出書の
うちに、記載事項を記載し、内閣府令で定めるところにより作成し、期限内に提出したものがある。 -/
@[provision "52_4/1"]
def «第五十二条の四第一項の銀行議決権保有届出書の提出義務を満たす» («内閣府令で定める数» : Nat)
    (w : «第五十二条の四の事実») («月の末日» : Date)
    («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  ∀ d ∈ («第五十二条の四第一項の銀行議決権保有届出書の提出義務» «内閣府令で定める数» w «月の末日»
      «銀行議決権大量保有者» «銀行又は銀行持株会社»).toList,
    ∃ f ∈ w.«提出した届出書» «銀行議決権大量保有者» «銀行又は銀行持株会社»,
      d.deadline.metBy (w.«銀行議決権保有届出書を提出した日» f) false = true ∧
      «特例対象議決権に係る銀行議決権保有届出書の記載事項» w «月の末日» f ∧
      «特例の銀行議決権保有届出書を内閣府令で定めるところにより作成した» w f

instance (n : Nat) (w : «第五十二条の四の事実») (d : Date) (h c : Ref «民法».«人») :
    Decidable («第五十二条の四第一項の銀行議決権保有届出書の提出義務を満たす» n w d h c) := by
  unfold «第五十二条の四第一項の銀行議決権保有届出書の提出義務を満たす»; infer_instance

/-- 第一項「第五十二条の二の十一第一項の規定にかかわらず」: 基準日（`«月の末日»`）が特例対象議決権について議決権
保有割合が初めて百分の五を超える数となつた基準日であり、銀行議決権保有届出書は第五十二条の二の十一第一項（五日
以内）によらず本項により提出する。 -/
@[provision "52_4/1", term "第五十二条の二の十一第一項の規定にかかわらず" en "notwithstanding Article 52-2-11(1)"]
def «第五十二条の四第一項の特例が適用される» («内閣府令で定める数» : Nat) (w : «第五十二条の四の事実»)
    («月の末日» : Date) («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  «特例対象議決権» «内閣府令で定める数» w «銀行議決権大量保有者» «銀行又は銀行持株会社» ∧
  «議決権保有割合が初めて百分の五を超える数となつた基準日» w «月の末日» «銀行議決権大量保有者» «銀行又は銀行持株会社»

instance (n : Nat) (w : «第五十二条の四の事実») (d : Date) (h c : Ref «民法».«人») :
    Decidable («第五十二条の四第一項の特例が適用される» n w d h c) := by
  unfold «第五十二条の四第一項の特例が適用される»; infer_instance

/-! ## 第二項 変更報告書の提出 -/

/-- 第二項第一号: 当該銀行議決権保有届出書に記載された議決権保有割合 r0 から、状況 w における議決権保有割合が
百分の一以上増加し又は減少した（|c1/t1 − c0/t0| ≥ 1/100 を 100 × |c1·t0 − c0·t1| ≥ t0·t1 で比べる。第三号も
同じ計算による。）。 -/
@[provision "52_4/2/1", term "議決権保有割合が当該銀行議決権保有届出書に記載された議決権保有割合より百分の一以上増加し又は減少した" en "the voting rights holding ratio has increased or decreased by one percent or more from the ratio stated"]
def «議決権保有割合が百分の一以上増加し又は減少した» (r0 : «記載された議決権保有割合») (w : «第五十二条の四の事実»)
    («保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  let c0 := r0.«記載された保有する議決権の数»
  let t0 := r0.«記載された総株主の議決権»
  let c1 := «第五十二条の四の保有する議決権の数» w.«to子会社の事実» «保有者» «銀行又は銀行持株会社»
  let t1 := «総株主等の議決権» w.«to人及び法人の事実» «銀行又は銀行持株会社»
  100 * ((c1 * t0 : Int) - (c0 * t1 : Int)).natAbs ≥ t0 * t1

instance (r0 : «記載された議決権保有割合») (w : «第五十二条の四の事実») (h c : Ref «民法».«人») :
    Decidable («議決権保有割合が百分の一以上増加し又は減少した» r0 w h c) := by
  unfold «議決権保有割合が百分の一以上増加し又は減少した»; infer_instance

/-- 第二項第一号: 前項の銀行議決権保有届出書に係る基準日の後の基準日 d（その日の状況 w）における議決権保有割合が
当該銀行議決権保有届出書に記載された議決権保有割合より百分の一以上増加し又は減少した場合その他の同項に規定する
内閣府令で定めるものの重要な変更があつた場合。 -/
@[provision "52_4/2/1", term "前項の銀行議決権保有届出書に係る基準日の後の基準日における議決権保有割合が当該銀行議決権保有届出書に記載された議決権保有割合より百分の一以上増加し又は減少した場合その他の同項に規定する内閣府令で定めるものの重要な変更があつた場合" en "case where, on a later record date, the ratio has increased or decreased by one percent or more from that stated in the notification, or another material change has occurred"]
def «第五十二条の四第二項第一号の場合» (w : «第五十二条の四の事実») (d : Date)
    («保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  «第五十二条の四の基準日» w «保有者» d ∧
  ∃ f ∈ w.«提出した届出書» «保有者» «銀行又は銀行持株会社»,
    ∃ d0 ∈ (w.«届出書に係る基準日» f).toList, d0 < d ∧
      («議決権保有割合が百分の一以上増加し又は減少した» (w.«届出書に記載された議決権保有割合» f) w «保有者»
          «銀行又は銀行持株会社» ∨
        w.«銀行議決権保有届出書の内閣府令で定めるものの重要な変更がある» «保有者» «銀行又は銀行持株会社» = true)

instance (w : «第五十二条の四の事実») (d : Date) (h c : Ref «民法».«人») :
    Decidable («第五十二条の四第二項第一号の場合» w d h c) := by
  unfold «第五十二条の四第二項第一号の場合»; infer_instance

/-- 第二項第一号に定める日: 当該後の基準日 d の属する月の翌月十五日。 -/
@[provision "52_4/2/1", term "当該後の基準日の属する月の翌月十五日" en "the fifteenth day of the month following the month in which the later record date falls"]
def «第五十二条の四第二項第一号に定める日» (d : Date) : Date := «第五十二条の四の翌月十五日» d

/-- 第二項第二号: 当該銀行議決権保有届出書に係る基準日の属する月の後の月の末日において議決権保有割合が
大幅に増加し又は減少した場合として内閣府令で定める基準に該当することとなつた場合（委任事項）。 -/
@[provision "52_4/2/2", term "議決権保有割合が大幅に増加し又は減少した場合として内閣府令で定める基準" en
    "criteria specified by Cabinet Office Ordinance for a substantial increase or decrease in the voting rights holding ratio"
    status "delegated"]
def «月末に議決権保有割合の大幅な増減の内閣府令で定める基準に該当する» (w : «第五十二条の四の事実»)
    («保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  w.«議決権保有割合の大幅な増減の内閣府令で定める基準に該当することとなつた» «保有者» «銀行又は銀行持株会社» = true

instance (w : «第五十二条の四の事実») (h c : Ref «民法».«人») :
    Decidable («月末に議決権保有割合の大幅な増減の内閣府令で定める基準に該当する» w h c) := by
  unfold «月末に議決権保有割合の大幅な増減の内閣府令で定める基準に該当する»; infer_instance

/-- 第二項第二号: 当該銀行議決権保有届出書に係る基準日の属する月の後の月の末日 d（その日の状況 w）において、
議決権保有割合が大幅に増加し又は減少した場合として内閣府令で定める基準に該当することとなつた場合（月の後先は
年と月の通し番号で比べる。）。 -/
@[provision "52_4/2/2", term "当該銀行議決権保有届出書に係る基準日の属する月の後の月の末日において議決権保有割合が大幅に増加し又は減少した場合として内閣府令で定める基準に該当することとなつた場合" en "case where, at the end of a month after the month of the record date of the notification, the criteria for a substantial increase or decrease have come to be met"]
def «第五十二条の四第二項第二号の場合» (w : «第五十二条の四の事実») (d : Date)
    («保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  («第五十二条の四の月の末日» d).day =
    Date.daysInMonth («第五十二条の四の月の末日» d).year («第五十二条の四の月の末日» d).month ∧
  (∃ f ∈ w.«提出した届出書» «保有者» «銀行又は銀行持株会社», ∃ d0 ∈ (w.«届出書に係る基準日» f).toList,
    d0.year * 12 + d0.month < («第五十二条の四の月の末日» d).year * 12 + («第五十二条の四の月の末日» d).month) ∧
  «月末に議決権保有割合の大幅な増減の内閣府令で定める基準に該当する» w «保有者» «銀行又は銀行持株会社»

instance (w : «第五十二条の四の事実») (d : Date) (h c : Ref «民法».«人») :
    Decidable («第五十二条の四第二項第二号の場合» w d h c) := by
  unfold «第五十二条の四第二項第二号の場合»; infer_instance

/-- 第二項第二号に定める日: 当該末日 d の属する月の翌月十五日。 -/
@[provision "52_4/2/2", term "当該末日の属する月の翌月十五日" en "the fifteenth day of the month following the month in which that last day falls"]
def «第五十二条の四第二項第二号に定める日» (d : Date) : Date := «第五十二条の四の翌月十五日» d

/-- 第二項第三号: 変更報告書に係る基準日の後の基準日 d（その日の状況 w）における議決権保有割合が当該変更報告書に
記載された議決権保有割合より百分の一以上増加し又は減少した場合その他の前項に規定する内閣府令で定めるものの
重要な変更があつた場合。 -/
@[provision "52_4/2/3", term "変更報告書に係る基準日の後の基準日における議決権保有割合が当該変更報告書に記載された議決権保有割合より百分の一以上増加し又は減少した場合その他の前項に規定する内閣府令で定めるものの重要な変更があつた場合" en "case where, on a record date after that of a change report, the ratio has increased or decreased by one percent or more from that stated in the change report, or another material change has occurred"]
def «第五十二条の四第二項第三号の場合» (w : «第五十二条の四の事実») (d : Date)
    («保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  «第五十二条の四の基準日» w «保有者» d ∧
  ∃ r ∈ w.«特例対象議決権に係る提出した変更報告書» «保有者» «銀行又は銀行持株会社»,
    «特例の変更報告書を内閣府令で定めるところにより作成した» w r ∧
    «第五十二条の四の基準日» w «保有者» (w.«変更報告書に係る日» r) ∧
    w.«変更報告書に係る日» r < d ∧
    («議決権保有割合が百分の一以上増加し又は減少した» (w.«変更報告書に記載された議決権保有割合» r) w «保有者»
        «銀行又は銀行持株会社» ∨
      w.«変更報告書の内閣府令で定めるものの重要な変更がある» «保有者» «銀行又は銀行持株会社» = true)

instance (w : «第五十二条の四の事実») (d : Date) (h c : Ref «民法».«人») :
    Decidable («第五十二条の四第二項第三号の場合» w d h c) := by
  unfold «第五十二条の四第二項第三号の場合»; infer_instance

/-- 第二項第三号に定める日: 当該後の基準日 d の属する月の翌月十五日。 -/
@[provision "52_4/2/3", term "当該後の基準日の属する月の翌月十五日" en "the fifteenth day of the month following the month in which the later record date falls"]
def «第五十二条の四第二項第三号に定める日» (d : Date) : Date := «第五十二条の四の翌月十五日» d

/-- 第二項（第一号〜第三号）: 特例対象議決権に係る変更報告書（当該議決権が特例対象議決権以外の議決権になる
場合の変更に係るものを除く。）は、各号に定める日（当該後の基準日又は当該末日の属する月の翌月十五日）までに、
内閣府令で定めるところにより、内閣総理大臣に提出しなければならない（保有者が内閣総理大臣に対して負う。）。w は
その基準日又は末日（`«月の末日»`）の状況（その時点で特例対象議決権であることを要する。）。 -/
@[provision "52_4/2", term "特例対象議決権に係る変更報告書（当該議決権が特例対象議決権以外の議決権になる場合の変更に係るものを除く。）は、次の各号に掲げる場合の区分に応じ当該各号に定める日までに、内閣府令で定めるところにより、内閣総理大臣に提出しなければならない" en "a change report for voting rights subject to special provisions (excluding one concerning a change by which they cease to be such) shall be submitted to the Prime Minister by the date specified in each item, in the manner specified by Cabinet Office Ordinance"]
def «第五十二条の四第二項の変更報告書の提出義務» («内閣府令で定める数» : Nat) (w : «第五十二条の四の事実»)
    («月の末日» : Date) («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if «特例対象議決権» «内閣府令で定める数» w «銀行議決権大量保有者» «銀行又は銀行持株会社» then
    if «第五十二条の四第二項第一号の場合» w «月の末日» «銀行議決権大量保有者» «銀行又は銀行持株会社» then
      some { obligor := .person «銀行議決権大量保有者», owedTo := .organ «内閣法».«内閣総理大臣»,
             deadline := .between «月の末日» («第五十二条の四第二項第一号に定める日» «月の末日») }
    else if «第五十二条の四第二項第二号の場合» w «月の末日» «銀行議決権大量保有者» «銀行又は銀行持株会社» then
      some { obligor := .person «銀行議決権大量保有者», owedTo := .organ «内閣法».«内閣総理大臣»,
             deadline := .between «月の末日» («第五十二条の四第二項第二号に定める日» «月の末日») }
    else if «第五十二条の四第二項第三号の場合» w «月の末日» «銀行議決権大量保有者» «銀行又は銀行持株会社» then
      some { obligor := .person «銀行議決権大量保有者», owedTo := .organ «内閣法».«内閣総理大臣»,
             deadline := .between «月の末日» («第五十二条の四第二項第三号に定める日» «月の末日») }
    else none
  else none

/-- 第二項第四号: 前三号に準ずる場合として内閣府令で定める場合（委任事項）。 -/
@[provision "52_4/2/4", term "前三号に準ずる場合として内閣府令で定める場合" en
    "case specified by Cabinet Office Ordinance as equivalent to the preceding three items"
    status "delegated"]
def «第五十二条の四第二項第四号の場合» (w : «第五十二条の四の事実») (e : Ref «第五十二条の四第二項第四号の事由») : Prop :=
  w.«前三号に準ずる場合として内閣府令で定める場合に該当する» e = true

instance (w : «第五十二条の四の事実») (e : Ref «第五十二条の四第二項第四号の事由») :
    Decidable («第五十二条の四第二項第四号の場合» w e) := by
  unfold «第五十二条の四第二項第四号の場合»; infer_instance

/-- 第二項第四号: 前三号に準ずる場合として内閣府令で定める場合には、内閣府令で定める日までに変更報告書を
提出しなければならない（前項の銀行議決権保有届出書を提出した特例対象議決権であることを要する。保有者が内閣総理
大臣に対して負う。）。 -/
@[provision "52_4/2/4", term "前三号に準ずる場合として内閣府令で定める場合内閣府令で定める日" en "in a case specified by Cabinet Office Ordinance as equivalent to the preceding three items, by the date specified by Cabinet Office Ordinance"]
def «第五十二条の四第二項第四号の変更報告書の提出義務» (w : «第五十二条の四の事実»)
    («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») (e : Ref «第五十二条の四第二項第四号の事由») :
    Option (Duty «民法».«人» «国家行政組織法».«行政機関») :=
  if (∃ f ∈ w.«提出した届出書» «銀行議決権大量保有者» «銀行又は銀行持株会社», (w.«届出書に係る基準日» f).isSome) ∧
      «第五十二条の四第二項第四号の場合» w e then
    some { obligor := .person «銀行議決権大量保有者», owedTo := .organ «内閣法».«内閣総理大臣»,
           deadline := .between (w.«第四号の事由の生じた日» e) (w.«第四号の内閣府令で定める日» e) }
  else none

/-- 第二項第四号の義務を満たす: 事由について義務が生じていれば、保有者がその銀行等について提出した変更報告書の
うちに、その事由の日に係り、内閣府令で定める日までに提出し、内閣府令で定めるところにより作成したものがある。 -/
@[provision "52_4/2/4"]
def «第五十二条の四第二項第四号の変更報告書の提出義務を満たす» (w : «第五十二条の四の事実»)
    («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») (e : Ref «第五十二条の四第二項第四号の事由») :
    Prop :=
  ∀ d ∈ («第五十二条の四第二項第四号の変更報告書の提出義務» w «銀行議決権大量保有者» «銀行又は銀行持株会社» e).toList,
    ∃ r ∈ w.«特例対象議決権に係る提出した変更報告書» «銀行議決権大量保有者» «銀行又は銀行持株会社»,
      w.«変更報告書に係る日» r = w.«第四号の事由の生じた日» e ∧
      d.deadline.metBy (w.«変更報告書を提出した日» r) false = true ∧
      «特例の変更報告書を内閣府令で定めるところにより作成した» w r

instance (w : «第五十二条の四の事実») (h c : Ref «民法».«人») (e : Ref «第五十二条の四第二項第四号の事由») :
    Decidable («第五十二条の四第二項第四号の変更報告書の提出義務を満たす» w h c e) := by
  unfold «第五十二条の四第二項第四号の変更報告書の提出義務を満たす»; infer_instance

/-- 第二項の義務を満たす: 基準日又は月の末日（`«月の末日»`）に義務が生じていれば、保有者がその銀行等について
提出した変更報告書のうちに、その日に係り、期限内に提出し、内閣府令で定めるところにより作成したものがあり、
かつ、第四号の事由ごとにその義務を満たす。 -/
@[provision "52_4/2"]
def «第五十二条の四第二項の変更報告書の提出義務を満たす» («内閣府令で定める数» : Nat) (w : «第五十二条の四の事実»)
    («月の末日» : Date) («銀行議決権大量保有者» «銀行又は銀行持株会社» : Ref «民法».«人») : Prop :=
  (∀ d ∈ («第五十二条の四第二項の変更報告書の提出義務» «内閣府令で定める数» w «月の末日» «銀行議決権大量保有者»
      «銀行又は銀行持株会社»).toList,
    ∃ r ∈ w.«特例対象議決権に係る提出した変更報告書» «銀行議決権大量保有者» «銀行又は銀行持株会社»,
      w.«変更報告書に係る日» r = «月の末日» ∧
      d.deadline.metBy (w.«変更報告書を提出した日» r) false = true ∧
      «特例の変更報告書を内閣府令で定めるところにより作成した» w r) ∧
  ∀ e ∈ w.«第二項第四号の事由» «銀行議決権大量保有者» «銀行又は銀行持株会社»,
    «第五十二条の四第二項第四号の変更報告書の提出義務を満たす» w «銀行議決権大量保有者» «銀行又は銀行持株会社» e

instance (n : Nat) (w : «第五十二条の四の事実») (d : Date) (h c : Ref «民法».«人») :
    Decidable («第五十二条の四第二項の変更報告書の提出義務を満たす» n w d h c) := by
  unfold «第五十二条の四第二項の変更報告書の提出義務を満たす»; infer_instance

end «銀行法»
