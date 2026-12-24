import Horei

/-! # 銀行法施行規則 第三十六条の三 — 電磁的記録に記録された事項を表示する措置

銀行法第六十三条第一号の二及び第一号の三（罰則）が「内閣府令で定める措置」として委ねる、
電磁的記録に記録された事項を表示する方法を定める。

銀行法第六十三条はまだ符号化されていない。同条が符号化されたときは、同条第一号の二の
措置の判断に `«第一号の二の措置»`、第一号の三の措置の判断に `«第一号の三の措置»` を呼ぶ。

関係による符号化（`Horei.Relation`）: 電磁的記録に記録された事項を表示するためにとられた一の措置は実体
（`«表示の措置»`）であり、何を表示するか（第二項に挙げるもののいずれか）と、紙面又は映像面に表示するかはその
措置の事実として `«第三十六条の三の事実»` で問う。規定は措置を `Ref «表示の措置»` として受け取る。
措置をとる者は本条の定めるところではなく、法第六十三条の移行で同条の事実として結び付ける。 -/

open Horei

namespace «銀行法施行規則»

instrument "357M50000040010" "357M50000040010_20260930_508M60000002086" "府省令" "銀行法施行規則"

/-! ## 第三十六条の三（電磁的記録に記録された事項を表示する措置） -/

/-- 第二項: 表示するものの別。 -/
@[provision "36_3/2", term "電磁的記録に記録された事項又は当該電磁的記録に記録された事項を掲載したウェブサイトのアドレス（二次元コードその他のこれに代わるものを含む。）"
    en "matters recorded in the electromagnetic record, or the address of a website carrying those matters (including a two-dimensional code or other substitute)"]
inductive «表示するもの» where
  /-- 電磁的記録に記録された事項。 -/
  | «記録された事項»
  /-- 当該電磁的記録に記録された事項を掲載したウェブサイトのアドレス。 -/
  | «ウェブサイトのアドレス»
  /-- 第二項括弧書: 当該アドレスに代わるもの（二次元コードその他のこれに代わるもの）。 -/
  | «二次元コードその他のアドレスに代わるもの»
  deriving Repr, DecidableEq
attribute [provision "36_3/2", term "電磁的記録に記録された事項" context "電磁的記録に記録された事項又は" en "matters recorded in the electromagnetic record"] «銀行法施行規則».«表示するもの».«記録された事項»
attribute [provision "36_3/2", term "当該電磁的記録に記録された事項を掲載したウェブサイトのアドレス" en "address of a website carrying the matters recorded in the electromagnetic record"] «銀行法施行規則».«表示するもの».«ウェブサイトのアドレス»
attribute [provision "36_3/2", term "二次元コードその他のこれに代わるもの" en "a two-dimensional code or other substitute for it"] «銀行法施行規則».«表示するもの».«二次元コードその他のアドレスに代わるもの»

/-- 電磁的記録に記録された事項を表示するためにとられた一の措置。 -/
@[provision "36_3/1", term "措置" en "measure", entity]
structure «表示の措置» where
  deriving Repr, DecidableEq

/-- 第三十六条の三の判断に必要な、表示の措置に関する事実。 -/
@[provision "36_3", situation]
structure «第三十六条の三の事実» where
  /-- その措置により何を表示するか。 -/
  «表示するもの» : Ref «表示の措置» → «表示するもの»
  /-- その措置により紙面又は映像面に表示するか。 -/
  «紙面又は映像面に表示する» : Ref «表示の措置» → Bool
attribute [provision "36_3/2", term "電磁的記録に記録された事項又は当該電磁的記録に記録された事項を掲載したウェブサイトのアドレス（二次元コードその他のこれに代わるものを含む。）" en "what is displayed"] «銀行法施行規則».«第三十六条の三の事実».«表示するもの»
attribute [provision "36_3/1", term "紙面又は映像面に表示する" en "displays on paper or on a screen"] «銀行法施行規則».«第三十六条の三の事実».«紙面又は映像面に表示する»

/-- 第一項: 法第六十三条第一号の二に規定する内閣府令で定める措置は、電磁的記録に記録
された事項を紙面又は映像面に表示する方法とする。 -/
@[provision "36_3/1", term "法第六十三条第一号の二に規定する内閣府令で定める措置は、電磁的記録に記録された事項を紙面又は映像面に表示する方法とする"
    en "the measure specified by Cabinet Office Order under Article 63(i-2) of the Act is the method of displaying the matters recorded in the electromagnetic record on paper or on a screen"]
def «第一号の二の措置» (w : «第三十六条の三の事実») («措置» : Ref «表示の措置») : Prop :=
  w.«表示するもの» «措置» = .«記録された事項» ∧ w.«紙面又は映像面に表示する» «措置» = true

instance (w : «第三十六条の三の事実») (x : Ref «表示の措置») : Decidable («第一号の二の措置» w x) := by
  unfold «第一号の二の措置»; infer_instance

/-- 第二項: 法第六十三条第一号の三に規定する内閣府令で定める措置は、電磁的記録に記録
された事項又は当該事項を掲載したウェブサイトのアドレス（二次元コードその他のこれに
代わるものを含む。）を紙面又は映像面に表示する方法とする（何を表示するかは第二項に挙げるものの
いずれかである。）。 -/
@[provision "36_3/2", term "法第六十三条第一号の三に規定する内閣府令で定める措置は、電磁的記録に記録された事項又は当該電磁的記録に記録された事項を掲載したウェブサイトのアドレス（二次元コードその他のこれに代わるものを含む。）を紙面又は映像面に表示する方法とする"
    en "the measure specified by Cabinet Office Order under Article 63(i-3) of the Act is the method of displaying the matters recorded in the electromagnetic record, or the address of a website carrying them (including a two-dimensional code or other substitute), on paper or on a screen"]
def «第一号の三の措置» (w : «第三十六条の三の事実») («措置» : Ref «表示の措置») : Prop :=
  (w.«表示するもの» «措置» = .«記録された事項» ∨
   w.«表示するもの» «措置» = .«ウェブサイトのアドレス» ∨
   w.«表示するもの» «措置» = .«二次元コードその他のアドレスに代わるもの») ∧
  w.«紙面又は映像面に表示する» «措置» = true

instance (w : «第三十六条の三の事実») (x : Ref «表示の措置») : Decidable («第一号の三の措置» w x) := by
  unfold «第一号の三の措置»; infer_instance

end «銀行法施行規則»
