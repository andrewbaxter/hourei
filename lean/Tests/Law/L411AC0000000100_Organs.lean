import Law.L411AC0000000100.Organs

open Horei «国土交通省設置法»

namespace «Tests_国土交通省設置法_Organs»

/-- 第二条第二項「国土交通省の長は、国土交通大臣とする」。 -/
example : «国土交通省の長» «国土交通大臣» := by decide
example : ¬ «国土交通省の長» «国土交通省» := by decide

#vector «国土交通省の長» «国土交通大臣»

end «Tests_国土交通省設置法_Organs»
