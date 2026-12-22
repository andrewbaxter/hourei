import Horei

/-! # 銀行法 第五十八条（内閣府令への委任）

この法律に定めるもののほか、免許、許可、認可、承認、登録、認定又は指定に関する申請の
手続、書類の提出の手続その他この法律を実施するため必要な事項を内閣府令（銀行法施行規則）
に委任する。委任された内容は同府令の各条で符号化されるので、ここでは、ある手続が
内閣府令で定めるところに適合するかを `status "delegated"` の入力一つとして置く。

関係による符号化（`Horei.Relation`）: 一の手続（申請の手続、書類の提出の手続等）は、同じ者について
繰り返されうるので実体（`«この法律を実施するための手続»`）とし、府令への適合はその手続についての
事実（`«第五十八条の手続の事実»`）として問う。 -/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-! ## 第五十八条（内閣府令への委任） -/

/-- 第五十八条: この法律の規定による処分に関する申請の手続、書類の提出の手続その他この法律を
実施するため必要な事項についての一の手続。 -/
@[provision "58/1", term "この法律の規定による免許、許可、認可、承認、登録、認定又は指定に関する申請の手続、書類の提出の手続その他この法律を実施するため必要な事項" en "procedures for applications for licences, permissions, authorizations, approvals, registrations, certifications or designations under this Act, procedures for submission of documents and other matters necessary for the implementation of this Act", entity]
structure «この法律を実施するための手続» where
  deriving Repr, DecidableEq

/-- 第五十八条の判断に必要な、この法律を実施するための手続に関する事実（手続ごと）。 -/
@[provision "58/1", situation]
structure «第五十八条の手続の事実» where
  /-- 当該手続が、内閣府令で定めるところ（申請の手続、書類の提出の手続その他この法律を
  実施するため必要な事項）に適合しているか（委任事項）。 -/
  «内閣府令で定めるところに適合する» : Ref «この法律を実施するための手続» → Bool
attribute [provision "58/1", term "この法律に定めるもののほか、この法律の規定による免許、許可、認可、承認、登録、認定又は指定に関する申請の手続、書類の提出の手続その他この法律を実施するため必要な事項は、内閣府令で定める" en "conforms to what Cabinet Office Order prescribes for these matters"] «銀行法».«第五十八条の手続の事実».«内閣府令で定めるところに適合する»

/-- 第五十八条: この法律に定めるもののほか、この法律の規定による免許、許可、認可、承認、
登録、認定又は指定に関する申請の手続、書類の提出の手続その他この法律を実施するため
必要な事項は、内閣府令で定める。内閣府令への委任事項であり、府令が符号化されるまでは
入力とする。 -/
@[provision "58/1", term "この法律に定めるもののほか、この法律の規定による免許、許可、認可、承認、登録、認定又は指定に関する申請の手続、書類の提出の手続その他この法律を実施するため必要な事項は、内閣府令で定める" en
    "beyond what this Act provides, procedures for applications, procedures for submission of documents and other matters necessary for the implementation of this Act are prescribed by Cabinet Office Order" status "delegated"]
def «内閣府令で定めるところに適合する» (w : «第五十八条の手続の事実»)
    («手続» : Ref «この法律を実施するための手続») : Prop :=
  w.«内閣府令で定めるところに適合する» «手続» = true

instance (w : «第五十八条の手続の事実») (x : Ref «この法律を実施するための手続») :
    Decidable («内閣府令で定めるところに適合する» w x) := by
  unfold «内閣府令で定めるところに適合する»; infer_instance

end «銀行法»
