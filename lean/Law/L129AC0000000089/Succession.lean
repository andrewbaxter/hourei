import Horei
import Law.L129AC0000000089.Persons

/-!
# 民法 — 一般承継: placeholder

General succession (相続・合併) between persons. Provisions that mention 一般承継人 ask this shared fact instead of
declaring their own. The articles (民法 第八百九十六条, 会社法 第七百五十条 等) have not been checked against a snapshot.
-/

open Horei

namespace «民法»

instrument "129AC0000000089" "" "法律" "民法"

/-- 一般承継に関する事実。 -/
@[provision "896", situation]
structure «一般承継の事実» where
  /-- その者（第一引数）がその者（第二引数）の一般承継人（相続人、合併後存続し又は合併により設立された法人等）であるか。 -/
  «一般承継人である» : («一般承継人» : Ref «人») → («被承継人» : Ref «人») → Bool := fun _ _ => false

end «民法»
