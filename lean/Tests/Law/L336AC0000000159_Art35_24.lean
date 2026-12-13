import Law

open Horei «割賦販売法» «割賦販売法».«第三十五条の二十四»

namespace «割賦販売法第三十五条の二十四のテスト»

/-- 内国法人。 -/
def «法人» : «民法».«人» := ⟨.«内国法人»⟩
/-- 認定割賦販売協会。 -/
def «協会A» : «協会の事実» := ⟨«法人», true, [], [], true⟩
/-- 認定を受けていない社団。 -/
def «未認定の社団» : «協会の事実» := ⟨«法人», true, [], [], false⟩

/-- 改善が必要で、違反もある協会。 -/
def «運営A» : «協会の業務の運営の事実» := ⟨«協会A», true, true⟩
/-- 問題のない協会。 -/
def «運営B» : «協会の業務の運営の事実» := ⟨«協会A», false, false⟩

example : «第一項の命令をすることができる» «運営A» := by decide
example : ¬ «第一項の命令をすることができる» «運営B» := by decide
example : ¬ «第一項の命令をすることができる» { «運営A» with «協会» := «未認定の社団» } := by decide
example : «第一項の命令が要件を満たす» «運営A» ⟨true⟩ := by decide
example : ¬ «第一項の命令が要件を満たす» «運営A» ⟨false⟩ := by decide
example : ¬ «第一項の命令が要件を満たす» «運営B» ⟨true⟩ := by decide

example : «第二項の取消しをすることができる» «運営A» := by decide
example : ¬ «第二項の取消しをすることができる» «運営B» := by decide
example : ¬ «第二項の取消しをすることができる» { «運営A» with «協会» := «未認定の社団» } := by decide

#vector «第一項の命令をすることができる» «運営A»
#vector «第一項の命令をすることができる» «運営B»
#vector «第一項の命令が要件を満たす» «運営A» ⟨true⟩
#vector «第一項の命令が要件を満たす» «運営A» ⟨false⟩
#vector «第二項の取消しをすることができる» «運営A»
#vector «第二項の取消しをすることができる» «運営B»

end «割賦販売法第三十五条の二十四のテスト»
