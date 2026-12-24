import Horei

/-! # 民法 第百三十八条（期間の計算の通則）

期間の計算方法は、法令若しくは裁判上の命令に特別の定めがある場合又は法律行為に別段の定めがある場合を除き、
この章（第百三十九条〜第百四十三条）の規定に従う。特別の定め・別段の定めの有無は事実として問い、この章の
規定に従うかを定める。他の法令の期間の規定は、特別の定めがない限りこの章の定義（第百四十条〜第百四十三条）
を呼ぶ。
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "129AC0000000089_20260624_508AC0000000045" "法律" "民法"

/-- 第百三十八条: 一の期間の計算方法について、特別の定め又は別段の定めがあるかに関する事実。 -/
@[provision "138/1", term "期間の計算方法" en "method of computing a period"]
structure «期間の計算方法の事実» where
  /-- 法令若しくは裁判上の命令に、その期間の計算方法について特別の定めがあるか。 -/
  «法令若しくは裁判上の命令に特別の定めがある» : Bool
  /-- 法律行為に、その期間の計算方法について別段の定めがあるか。 -/
  «法律行為に別段の定めがある» : Bool
  deriving Repr, DecidableEq
attribute [provision "138/1", term "法令若しくは裁判上の命令に特別の定めがある場合" en "where a law or regulation or a judicial order provides otherwise"] «民法».«期間の計算方法の事実».«法令若しくは裁判上の命令に特別の定めがある»
attribute [provision "138/1", term "法律行為に別段の定めがある場合" en "where a juridical act provides otherwise"] «民法».«期間の計算方法の事実».«法律行為に別段の定めがある»

/-- 第百三十八条: 期間の計算方法は、法令若しくは裁判上の命令に特別の定めがある場合又は法律行為に別段の定めが
ある場合を除き、この章の規定に従う。 -/
@[provision "138/1", term "期間の計算方法は、法令若しくは裁判上の命令に特別の定めがある場合又は法律行為に別段の定めがある場合を除き、この章の規定に従う" en "the method of computing a period follows this Chapter, except where a law or regulation or a judicial order provides otherwise or a juridical act provides otherwise"]
def «期間の計算はこの章の規定に従う» (x : «期間の計算方法の事実») : Prop :=
  ¬ (x.«法令若しくは裁判上の命令に特別の定めがある» = true ∨ x.«法律行為に別段の定めがある» = true)

instance (x : «期間の計算方法の事実») : Decidable («期間の計算はこの章の規定に従う» x) := by
  unfold «期間の計算はこの章の規定に従う»; infer_instance

end «民法»
