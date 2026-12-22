import Horei
import Law.L323AC0000000120.Organs
import Law.L356AC0000000059.Art2
import Law.L356AC0000000059.Art59

/-! # 銀行法 第五十二条の六十一の十六（業務改善命令）

* 第一項: 内閣総理大臣は、電子決済等代行業者の電子決済等代行業の健全かつ適切な運営を確保するため必要がある
  と認めるときは、当該電子決済等代行業者に対し、その必要の限度において、業務の内容及び方法の変更その他監督上
  必要な措置を命ずることができる。

読み方（関係による符号化。`Horei.Relation`）:

* 一の業務改善命令は実体（`«第五十二条の六十一の十六の業務改善命令»`）であり、内閣総理大臣の認定、必要の限度、
  命ずる措置はその命令の事実として問う。規定は、命令の相手方である電子決済等代行業者を `Ref «民法».«人»` と
  して、命令を `Ref` として受け取る。旧符号化では運営の確保が問題となる者と命令の相手方とを別の記録として持ち、
  両者の番号が等しいことを確かめていたが、「当該電子決済等代行業者に対し」により同じ人であるから、一の人の
  参照とする。
* 電子決済等代行業者は第二条第二十二項（`«電子決済等代行業者»`）による。「必要があると認める」「その必要の限度に
  おいて」「監督上必要な措置」は判断を要する事項（`status "open"`）として入力とする。
* 本条は内閣総理大臣の権限（「できる」）であり、命令をすることができるかを `Prop` で表し、命令をする行政機関を
  第五十九条で定める。命令に違反した場合の罰則は罰則の条にあり、本条では符号化しない。
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 事実 -/

/-- 第一項: 内閣総理大臣が電子決済等代行業者に対してする一の業務改善命令。 -/
@[provision "52_61_16/1", term "業務の内容及び方法の変更その他監督上必要な措置を命ずる"
    en "ordering changes to the content and methods of business or other measures necessary for supervision", entity]
structure «第五十二条の六十一の十六の業務改善命令» where
  deriving Repr, DecidableEq

/-- 第一項: 命ずる措置。 -/
@[provision "52_61_16/1", term "業務の内容及び方法の変更その他監督上必要な措置" en "changes to the content and methods of business or other measures necessary for supervision"]
inductive «第五十二条の六十一の十六の命ずる措置» where
  /-- 業務の内容及び方法の変更。 -/
  | «業務の内容及び方法の変更»
  /-- その他の措置（監督上必要なものであるかは別に問う。）。 -/
  | «その他の措置»
  deriving Repr, DecidableEq
attribute [provision "52_61_16/1", term "業務の内容及び方法の変更" en "changes to the content and methods of business"] «銀行法».«第五十二条の六十一の十六の命ずる措置».«業務の内容及び方法の変更»
attribute [provision "52_61_16/1", term "その他監督上必要な措置" en "other measures necessary for supervision"] «銀行法».«第五十二条の六十一の十六の命ずる措置».«その他の措置»

/-- 第五十二条の六十一の十六の判断に必要な、業務改善命令に関する事実。電子決済等代行業者であるかは第二条の
事実で、命令をする行政機関は第五十九条の事実で判断する。 -/
@[provision "52_61_16/1", situation]
structure «第五十二条の六十一の十六の命令の事実» extends «電子決済等代行業の事実», «権限の委任の事実» where
  /-- 内閣総理大臣が、命令の相手方の電子決済等代行業の健全かつ適切な運営を確保するため必要があると認めたか
  （判断を要する事項）。 -/
  «第五十二条の六十一の十六_電子決済等代行業の健全かつ適切な運営を確保するため必要があると認めた» :
    Ref «第五十二条の六十一の十六の業務改善命令» → Bool
  /-- 命令が、その必要の限度においてするものであるか（判断を要する事項）。 -/
  «第五十二条の六十一の十六_命令がその必要の限度においてのものである» :
    Ref «第五十二条の六十一の十六の業務改善命令» → Bool
  /-- 命ずる措置。 -/
  «第五十二条の六十一の十六_命ずる措置» :
    Ref «第五十二条の六十一の十六の業務改善命令» → «第五十二条の六十一の十六の命ずる措置»
  /-- 命ずる措置が監督上必要なものであるか（判断を要する事項）。業務の内容及び方法の変更以外の措置に
  限つて問う。 -/
  «第五十二条の六十一の十六_命ずる措置が監督上必要である» : Ref «第五十二条の六十一の十六の業務改善命令» → Bool
attribute [provision "52_61_16/1", term "電子決済等代行業者の電子決済等代行業の健全かつ適切な運営を確保するため必要があると認める" actor "内閣総理大臣" en "deems it necessary to ensure the sound and appropriate operation of the electronic payment intermediary services of the electronic payment intermediary service provider" status "open"] «銀行法».«第五十二条の六十一の十六の命令の事実».«第五十二条の六十一の十六_電子決済等代行業の健全かつ適切な運営を確保するため必要があると認めた»
attribute [provision "52_61_16/1", term "その必要の限度において" en "to the extent necessary" status "open"] «銀行法».«第五十二条の六十一の十六の命令の事実».«第五十二条の六十一の十六_命令がその必要の限度においてのものである»
attribute [provision "52_61_16/1", term "業務の内容及び方法の変更その他監督上必要な措置" en "the measure ordered"] «銀行法».«第五十二条の六十一の十六の命令の事実».«第五十二条の六十一の十六_命ずる措置»
attribute [provision "52_61_16/1", term "監督上必要な措置" en "measures necessary for supervision" status "open"] «銀行法».«第五十二条の六十一の十六の命令の事実».«第五十二条の六十一の十六_命ずる措置が監督上必要である»

/-! ## 第一項 -/

/-- 第一項: 業務の内容及び方法の変更その他監督上必要な措置を命ずる権限。 -/
@[provision "52_61_16/1", term "当該電子決済等代行業者に対し、その必要の限度において、業務の内容及び方法の変更その他監督上必要な措置を命ずることができる"
    en "may order that electronic payment intermediary service provider, to the extent necessary, to change the content and methods of its business or take other measures necessary for supervision"]
def «第五十二条の六十一の十六の命令の権限» : Ref «権限» := named% "銀行法第五十二条の六十一の十六の命令"

/-- 第一項: 電子決済等代行業者の電子決済等代行業の健全かつ適切な運営を確保するため必要があると認めるとき
（判断を要する事項）。 -/
@[provision "52_61_16/1",
    term "電子決済等代行業者の電子決済等代行業の健全かつ適切な運営を確保するため必要があると認めるとき" actor "内閣総理大臣" en "when deeming it necessary to ensure the sound and appropriate operation of the electronic payment intermediary services of an electronic payment intermediary service provider" status "open"]
def «第五十二条の六十一の十六の必要があると認める» (w : «第五十二条の六十一の十六の命令の事実»)
    («命令» : Ref «第五十二条の六十一の十六の業務改善命令») : Prop :=
  w.«第五十二条の六十一の十六_電子決済等代行業の健全かつ適切な運営を確保するため必要があると認めた» «命令» = true

instance (w : «第五十二条の六十一の十六の命令の事実») (o : Ref «第五十二条の六十一の十六の業務改善命令») :
    Decidable («第五十二条の六十一の十六の必要があると認める» w o) := by
  unfold «第五十二条の六十一の十六の必要があると認める»; infer_instance

/-- 第一項: その必要の限度において（判断を要する事項）。 -/
@[provision "52_61_16/1", term "その必要の限度において"
    en "to the extent necessary" status "open"]
def «第五十二条の六十一の十六の必要の限度において» (w : «第五十二条の六十一の十六の命令の事実»)
    («命令» : Ref «第五十二条の六十一の十六の業務改善命令») : Prop :=
  w.«第五十二条の六十一の十六_命令がその必要の限度においてのものである» «命令» = true

instance (w : «第五十二条の六十一の十六の命令の事実») (o : Ref «第五十二条の六十一の十六の業務改善命令») :
    Decidable («第五十二条の六十一の十六の必要の限度において» w o) := by
  unfold «第五十二条の六十一の十六の必要の限度において»; infer_instance

/-- 第一項: 監督上必要な措置（判断を要する事項）。業務の内容及び方法の変更は、その例示として常に含まれる。 -/
@[provision "52_61_16/1", term "監督上必要な措置"
    en "measures necessary for supervision" status "open"]
def «第五十二条の六十一の十六の監督上必要な措置» (w : «第五十二条の六十一の十六の命令の事実»)
    («命令» : Ref «第五十二条の六十一の十六の業務改善命令») : Prop :=
  w.«第五十二条の六十一の十六_命ずる措置» «命令» = .«業務の内容及び方法の変更» ∨
  w.«第五十二条の六十一の十六_命ずる措置が監督上必要である» «命令» = true

instance (w : «第五十二条の六十一の十六の命令の事実») (o : Ref «第五十二条の六十一の十六の業務改善命令») :
    Decidable («第五十二条の六十一の十六の監督上必要な措置» w o) := by
  unfold «第五十二条の六十一の十六の監督上必要な措置»; infer_instance

/-- 第一項: 命令の相手方が電子決済等代行業者である（運営の確保が問題となる当該電子決済等代行業者自身に
対してする。）。 -/
@[provision "52_61_16/1", term "当該電子決済等代行業者に対し" en "against that electronic payment intermediary service provider"]
def «第五十二条の六十一の十六の相手方» (w : «第五十二条の六十一の十六の命令の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Prop :=
  «銀行法».«電子決済等代行業者» w.«to電子決済等代行業の事実» «電子決済等代行業者»

instance (w : «第五十二条の六十一の十六の命令の事実») (p : Ref «民法».«人») :
    Decidable («第五十二条の六十一の十六の相手方» w p) := by
  unfold «第五十二条の六十一の十六の相手方»; infer_instance

/-- 第一項: 内閣総理大臣は、電子決済等代行業者の電子決済等代行業の健全かつ適切な運営を確保するため必要がある
と認めるときは、当該電子決済等代行業者に対し、その必要の限度において、業務の内容及び方法の変更その他監督上
必要な措置を命ずることができる。 -/
@[provision "52_61_16/1", term "内閣総理大臣は、電子決済等代行業者の電子決済等代行業の健全かつ適切な運営を確保するため必要があると認めるときは、当該電子決済等代行業者に対し、その必要の限度において、業務の内容及び方法の変更その他監督上必要な措置を命ずることができる"
    en "the Prime Minister may, when deeming it necessary to ensure the sound and appropriate operation of the electronic payment intermediary services of an electronic payment intermediary service provider, order that provider, to the extent necessary, to change the content and methods of its business or take other measures necessary for supervision"]
def «第五十二条の六十一の十六_監督上必要な措置を命ずることができる» (w : «第五十二条の六十一の十六の命令の事実»)
    («電子決済等代行業者» : Ref «民法».«人») («命令» : Ref «第五十二条の六十一の十六の業務改善命令») : Prop :=
  «第五十二条の六十一の十六の相手方» w «電子決済等代行業者» ∧
  «第五十二条の六十一の十六の必要があると認める» w «命令» ∧
  «第五十二条の六十一の十六の必要の限度において» w «命令» ∧
  «第五十二条の六十一の十六の監督上必要な措置» w «命令»

instance (w : «第五十二条の六十一の十六の命令の事実») (p : Ref «民法».«人»)
    (o : Ref «第五十二条の六十一の十六の業務改善命令») :
    Decidable («第五十二条の六十一の十六_監督上必要な措置を命ずることができる» w p o) := by
  unfold «第五十二条の六十一の十六_監督上必要な措置を命ずることができる»; infer_instance

/-- 第一項: 命令をする行政機関（第五十九条により、この権限を当該電子決済等代行業者について行う行政機関）。 -/
@[provision "52_61_16/1", term "内閣総理大臣" en "the Prime Minister (the organ exercising the power under Article 59)"]
def «第五十二条の六十一の十六の命令をする行政機関» (w : «第五十二条の六十一の十六の命令の事実»)
    («電子決済等代行業者» : Ref «民法».«人») : Ref «国家行政組織法».«行政機関» :=
  «権限を行う行政機関» w.«to権限の委任の事実» «第五十二条の六十一の十六の命令の権限» «電子決済等代行業者»

end «銀行法»
