import Law.L357CO0000000040.Art14_5

open Horei «銀行法» «銀行法施行令»

namespace «Tests_L357CO0000000040_Art14_5»

/-- 第一項: 通常の方法による広告で、損失のおそれがあり、第一項の事項を全て表示したもの。 -/
def «第十四条の五の全表示広告» : «第十四条の五の広告の表示» :=
  ⟨.«その他の方法» false, true, true, true, true, true, true, false⟩

/-- 第一項: 損失のおそれがない広告で、第一号・第三号のみ表示したもの。 -/
def «第十四条の五のおそれなき広告» : «第十四条の五の広告の表示» :=
  ⟨.«その他の方法» false, false, true, false, false, false, true, false⟩

/-- 第二項: 基幹放送事業者の放送設備による放送で、おそれがある旨と第二項第二号の事項を表示したもの。 -/
def «第十四条の五の放送広告» : «第十四条の五の広告の表示» :=
  ⟨.«基幹放送事業者の放送設備により放送をさせる方法», true, false, false, true, false, false, true⟩

-- 第一項
example : «第十四条の五_政令で定める事項を表示した» «第十四条の五の全表示広告» := by decide
example : «第十四条の五_政令で定める事項を表示した» «第十四条の五のおそれなき広告» := by decide
-- 第一号のみ欠く
example : ¬ «第十四条の五_政令で定める事項を表示した»
    ⟨.«その他の方法» false, true, false, true, true, true, true, false⟩ := by decide
-- 第二号イのみ欠く
example : ¬ «第十四条の五_政令で定める事項を表示した»
    ⟨.«その他の方法» false, true, true, false, true, true, true, false⟩ := by decide
-- 第二号ロ（理由）のみ欠く
example : ¬ «第十四条の五_政令で定める事項を表示した»
    ⟨.«その他の方法» false, true, true, true, true, false, true, false⟩ := by decide
-- 第三号のみ欠く
example : ¬ «第十四条の五_政令で定める事項を表示した»
    ⟨.«その他の方法» false, true, true, true, true, true, false, false⟩ := by decide
-- 放送広告の表示内容は、通常の方法では足りない
example : ¬ «第十四条の五_政令で定める事項を表示した»
    ⟨.«その他の方法» false, true, false, false, true, false, false, true⟩ := by decide

-- 第二項
example : «第十四条の五第二項_放送等の方法による場合» «第十四条の五の放送広告» := by decide
example : ¬ «第十四条の五第二項_放送等の方法による場合» «第十四条の五の全表示広告» := by decide
example : «第十四条の五_政令で定める事項を表示した» «第十四条の五の放送広告» := by decide
-- 内閣府令で定める準ずる方法
example : «第十四条の五_政令で定める事項を表示した»
    ⟨.«その他の方法» true, true, false, false, true, false, false, true⟩ := by decide
-- 第二項第一号を欠く
example : ¬ «第十四条の五_政令で定める事項を表示した»
    ⟨.«基幹放送事業者の放送設備により放送をさせる方法», true, true, true, false, true, true, true⟩ := by decide
-- 第二項第二号を欠く
example : ¬ «第十四条の五_政令で定める事項を表示した»
    ⟨.«基幹放送事業者の放送設備により放送をさせる方法», true, true, true, true, true, true, false⟩ := by decide
-- おそれがなければ第二項第一号は要しない
example : «第十四条の五_政令で定める事項を表示した»
    ⟨.«基幹放送事業者の放送設備により放送をさせる方法», false, false, false, false, false, false, true⟩ := by
  decide

#vector «第十四条の五_政令で定める事項を表示した» «第十四条の五の全表示広告»
#vector «第十四条の五_政令で定める事項を表示した» «第十四条の五のおそれなき広告»
#vector «第十四条の五_政令で定める事項を表示した» «第十四条の五の放送広告»
#vector «第十四条の五_政令で定める事項を表示した»
  ⟨.«その他の方法» false, true, true, false, true, true, true, false⟩
#vector «第十四条の五_政令で定める事項を表示した»
  ⟨.«基幹放送事業者の放送設備により放送をさせる方法», true, true, true, true, true, true, false⟩

end «Tests_L357CO0000000040_Art14_5»
