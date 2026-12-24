import Law.L411AC0000000098.Organs

open Horei «農林水産省設置法»

namespace «Tests_農林水産省設置法_Organs»

/-- 第二条第二項「農林水産省の長は、農林水産大臣とする」。 -/
example : «農林水産省の長» «農林水産大臣» := by decide
example : ¬ «農林水産省の長» «農林水産省» := by decide

#vector «農林水産省の長» «農林水産大臣»

end «Tests_農林水産省設置法_Organs»
