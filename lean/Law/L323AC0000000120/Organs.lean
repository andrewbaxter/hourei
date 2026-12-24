import Horei
import Law.L129AC0000000089.Persons

/-!
# 国家行政組織法 — 行政機関（第一条）と行政機関の長の権限（第十条）

This module declares the kind of entity other instruments refer to when they
name an organ that acts, decides or receives (「内閣総理大臣は、…登録を拒否しな
ければならない」): `«行政機関»`, the 「内閣の統轄の下における行政機関」 of 第一条
(the organs under the Cabinet, including 内閣府 and its 外局, whose 「国の行政機関」
subset this law organises). An organ is not a person (`«民法».«人»`): the legal
person behind it is 国 or a 地方公共団体. The organs a statute names are
constants of this kind (`named%`), declared in the module of the law that
establishes them; which organ exercises a power in a case is decided by the
rules on competence (権限の委任), not by the form.

第一条 (目的) is encoded as a purpose clause. 第十条 (行政機関の長の権限) states
that the head of an organ supervises its staff (「職員」): the fact that a person
is a 職員 of an organ, which other instruments ask (身分を示す証明書の携帯・提示
…), lives in `«行政機関の職員の事実»`; the rule of 第十条 reads it through
`«第十条の事実»`. Both articles are pinned under `snapshots/`.
-/

open Horei

namespace «国家行政組織法»

instrument "323AC0000000120" "323AC0000000120_20261102_508AC0000000062" "法律" "国家行政組織法"

/-- 行政機関: 内閣の統轄の下における行政機関（第一条）。法令の定める権限を行使し、又は義務を負う機関（内閣総理大臣、
金融庁長官、財務局長、公正取引委員会 …）。この種の実体は人（`«民法».«人»`）ではない。 -/
@[provision "1/1", entity, term "行政機関" context "内閣の統轄の下における行政機関で" en "administrative organ"]
structure «行政機関» where
  deriving Repr, DecidableEq

/-- 第一条: この法律の目的。 -/
@[provision "1/1", term "目的" en "purpose", entity]
structure «目的» where
  deriving Repr, DecidableEq

/-- 第一条: この法律は、内閣の統轄の下における行政機関で内閣府、デジタル庁及び防災庁以外のもの（国の行政機関）の組織の
基準を定め、もつて国の行政事務の能率的な遂行のために必要な国家行政組織を整えることを目的とする。 -/
@[provision "1/1", term "この法律は、内閣の統轄の下における行政機関で内閣府、デジタル庁及び防災庁以外のもの（以下「国の行政機関」という。）の組織の基準を定め、もつて国の行政事務の能率的な遂行のために必要な国家行政組織を整えることを目的とする" en "the purpose of this Act is to lay down the standards for the organization of the administrative organs under the control of the Cabinet other than the Cabinet Office, the Digital Agency and the Disaster Management Agency (national administrative organs), and thereby to arrange the national administrative organization necessary for the efficient conduct of the national administrative affairs"]
def «この法律の目的» : Ref «目的» := named% "国家行政組織法の目的"

/-- 行政機関の職員に関する事実（第十条）。「当該職員」に課される義務（身分を示す証明書の携帯・提示 …）は、その職員（人）
が負う。 -/
@[provision "10", situation]
structure «行政機関の職員の事実» where
  /-- その者（人）がその行政機関の職員であるか。 -/
  «職員である» : («職員» : Ref «民法».«人») → («行政機関» : Ref «行政機関») → Bool
attribute [provision "10/1", term "職員" en "official (staff member) of the organ"] «国家行政組織法».«行政機関の職員の事実».«職員である»

/-- 第十条の事実: 行政機関の長（各省大臣、各委員会の委員長及び各庁の長官）と、その機関の事務の統括及び職員の服務の統督。 -/
@[provision "10", situation]
structure «第十条の事実» extends «行政機関の職員の事実» where
  /-- その者（人）がその行政機関の長（各省大臣、各委員会の委員長又は各庁の長官）であるか。 -/
  «各省大臣、各委員会の委員長又は各庁の長官である» : («長» : Ref «民法».«人») → («行政機関» : Ref «行政機関») → Bool
  /-- その長がその機関の事務を統括しているか。 -/
  «その機関の事務を統括している» : («長» : Ref «民法».«人») → («行政機関» : Ref «行政機関») → Bool
  /-- その長が職員の服務について統督しているか。 -/
  «職員の服務について統督している» : («長» : Ref «民法».«人») → («行政機関» : Ref «行政機関») → Bool
attribute [provision "10/1", term "各省大臣、各委員会の委員長及び各庁の長官" en "the Minister of each Ministry, the chairperson of each Commission and the Commissioner of each Agency"] «国家行政組織法».«第十条の事実».«各省大臣、各委員会の委員長又は各庁の長官である»
attribute [provision "10/1", term "その機関の事務を統括し" en "exercises general control over the affairs of the organ"] «国家行政組織法».«第十条の事実».«その機関の事務を統括している»
attribute [provision "10/1", term "職員の服務について、これを統督する" en "supervises the service of the officials"] «国家行政組織法».«第十条の事実».«職員の服務について統督している»

/-- 第十条: 各省大臣、各委員会の委員長及び各庁の長官は、その機関の事務を統括し、職員の服務について、これを統督する。 -/
@[provision "10/1", term "各省大臣、各委員会の委員長及び各庁の長官は、その機関の事務を統括し、職員の服務について、これを統督する" en "the Minister of each Ministry, the chairperson of each Commission and the Commissioner of each Agency exercise general control over the affairs of the organ and supervise the service of its officials"]
def «第十条_行政機関の長の権限» (w : «第十条の事実») («長» : Ref «民法».«人») («行政機関» : Ref «行政機関») : Prop :=
  w.«各省大臣、各委員会の委員長又は各庁の長官である» «長» «行政機関» = true →
    (w.«その機関の事務を統括している» «長» «行政機関» = true ∧ w.«職員の服務について統督している» «長» «行政機関» = true)

instance (w : «第十条の事実») (p : Ref «民法».«人») (o : Ref «行政機関») : Decidable («第十条_行政機関の長の権限» w p o) := by
  unfold «第十条_行政機関の長の権限»; infer_instance

end «国家行政組織法»
