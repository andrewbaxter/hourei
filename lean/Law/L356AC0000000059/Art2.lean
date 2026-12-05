import Horei

/-!
# 銀行法 第二条（定義等） — 電子決済等代行業に関する部分

Encodes paragraphs 21 and 22 of Article 2 of the Banking Act: the definition of
電子決済等代行業 (electronic payment intermediary services) and of
電子決済等代行業者 (a provider registered under Article 52-61-2).

Source: e-Gov law 356AC0000000059, revision 356AC0000000059_20260812_508AC0000000064.
-/

open Horei

namespace «銀行法»

instrument "356AC0000000059" "356AC0000000059_20260812_508AC0000000064" "法律" "銀行法"

/-- 第二条第二十一項各号: 行為を委託した者。第一号は預金者、第二号は預金者等
（預金者を含む。）の委託を要件とするので、一つの事実として問う。
Who entrusted the act. Item (i) requires a depositor, item (ii) a depositor or
holder of an installment savings account; a depositor is both, so this is one
fact, not two. -/
@[provision "2/21"]
inductive «委託者» where
  /-- 銀行に預金の口座を開設している預金者。 -/
  | «預金者»
  /-- 銀行に定期積金等の口座のみを開設している預金者等。 -/
  | «定期積金等のみの預金者等»
  /-- いずれの委託も受けていない。 -/
  | «その他»
  deriving Repr, DecidableEq

/-- 第二条第二十一項に掲げる行為の判断に必要な事実。営業として行う一つの行為類型を表す。
Facts about one kind of act a business performs, as needed to decide whether it
falls under Article 2(21). -/
@[provision "2/21"]
structure «行為» where
  /-- 第一号・第二号: 誰の委託（二以上の段階にわたる委託を含む。）を受けているか。 -/
  «委託者» : «委託者»
  /-- 第一号・第二号: 電子情報処理組織を使用する方法によるか。 -/
  «電子情報処理組織を使用する» : Bool
  /-- 第一号: 口座に係る資金を移動させる為替取引を行うことの銀行に対する指図（内容のみを含む。）の伝達を受け、これを銀行に伝達するか。 -/
  «為替取引の指図の伝達を受け銀行に伝達する» : Bool
  /-- 第一号括弧書: 伝達するのは指図の内容のみか。 -/
  «指図の内容のみの伝達である» : Bool
  /-- 第一号括弧書: 指図の内容のみの伝達が内閣府令で定める方法によるか。内容のみの伝達である場合にだけ問う。 -/
  «内容のみの伝達が内閣府令で定める方法による» : Bool
  /-- 第二号: 銀行から口座に係る情報を取得し、これを預金者等に提供するか（他の者を介する提供及び加工した情報の提供を含む。）。 -/
  «口座情報を銀行から取得し預金者等に提供する» : Bool
  /-- 柱書括弧書: 預金者による特定の者に対する定期的な支払を目的として行う第一号の行為その他の利用者の保護に欠けるおそれが少ないと認められるものとして内閣府令で定める行為に該当するか。 -/
  «内閣府令で定める除外行為に該当する» : Bool
  deriving Repr, DecidableEq

/-- 第一号: 銀行に預金の口座を開設している預金者の委託を受けている。 -/
@[provision "2/21/1", term "預金者の委託" en "entrusted by a depositor"]
def «預金者の委託を受けている» (x : «行為») : Prop := x.«委託者» = .«預金者»

instance (x : «行為») : Decidable («預金者の委託を受けている» x) := by
  unfold «預金者の委託を受けている»; infer_instance

/-- 第二号: 銀行に預金又は定期積金等の口座を開設している預金者等の委託を受けている。 -/
@[provision "2/21/2", term "預金者等の委託" en "entrusted by a depositor or installment savings holder"]
def «預金者等の委託を受けている» (x : «行為») : Prop :=
  x.«委託者» = .«預金者» ∨ x.«委託者» = .«定期積金等のみの預金者等»

instance (x : «行為») : Decidable («預金者等の委託を受けている» x) := by
  unfold «預金者等の委託を受けている»; infer_instance

/-- 第一号括弧書: 指図の内容のみを伝達する場合の方法。内閣府令への委任事項であり、
府令が符号化されるまでは入力とする。 -/
@[provision "2/21/1", term "内閣府令で定める方法" en "method specified by Cabinet Office Ordinance"
    status "delegated"]
def «内閣府令で定める方法による» (x : «行為») : Prop := x.«内容のみの伝達が内閣府令で定める方法による»

instance (x : «行為») : Decidable («内閣府令で定める方法による» x) := by
  unfold «内閣府令で定める方法による»; infer_instance

/-- 第二条第二十一項第一号の行為（為替取引の指図の伝達）。指図の内容のみを伝達する
ものは、内閣府令で定める方法による場合に限る。 -/
@[provision "2/21/1", term "第一号に掲げる行為" en "act listed in item (i): relaying payment instructions"]
def «第一号行為» (x : «行為») : Prop :=
  «預金者の委託を受けている» x ∧
  x.«電子情報処理組織を使用する» ∧
  x.«為替取引の指図の伝達を受け銀行に伝達する» ∧
  (x.«指図の内容のみの伝達である» → «内閣府令で定める方法による» x)

instance (x : «行為») : Decidable («第一号行為» x) := by
  unfold «第一号行為»; infer_instance

/-- 第二条第二十一項第二号の行為（口座情報の取得及び提供）。 -/
@[provision "2/21/2", term "第二号に掲げる行為" en "act listed in item (ii): obtaining and providing account information"]
def «第二号行為» (x : «行為») : Prop :=
  «預金者等の委託を受けている» x ∧
  x.«電子情報処理組織を使用する» ∧
  x.«口座情報を銀行から取得し預金者等に提供する»

instance (x : «行為») : Decidable («第二号行為» x) := by
  unfold «第二号行為»; infer_instance

/-- 柱書括弧書の除外行為。内閣府令への委任事項であり、府令が符号化されるまでは入力とする。 -/
@[provision "2/21", term "利用者の保護に欠けるおそれが少ないと認められるものとして内閣府令で定める行為"
    en "acts specified by Cabinet Office Ordinance as posing little risk to user protection"
    status "delegated"]
def «除外行為» (x : «行為») : Prop := x.«内閣府令で定める除外行為に該当する»

instance (x : «行為») : Decidable («除外行為» x) := by
  unfold «除外行為»; infer_instance

/-- 第二条第二十一項: 電子決済等代行業とは、第一号又は第二号の行為（除外行為を除く。）のいずれかを行う営業をいう。 -/
@[provision "2/21", term "電子決済等代行業" en "electronic payment intermediary services"]
def «電子決済等代行業» («営む行為» : List «行為») : Prop :=
  ∃ x ∈ «営む行為», unless' («第一号行為» x ∨ «第二号行為» x) («除外行為» x)

instance (acts : List «行為») : Decidable («電子決済等代行業» acts) := by
  unfold «電子決済等代行業»; infer_instance

/-- 電子決済等代行業者かどうかを判断するための、ある者に関する事実。 -/
@[provision "2/22"]
structure «者» where
  /-- 第五十二条の六十一の二の登録を受けているか。 -/
  «第五十二条の六十一の二の登録を受けている» : Bool
  /-- 営業として行う行為。 -/
  «営む行為» : List «行為»
  deriving Repr, DecidableEq

/-- 第二条第二十二項: 電子決済等代行業者とは、第五十二条の六十一の二の登録を受けて電子決済等代行業を営む者をいう。 -/
@[provision "2/22", term "電子決済等代行業者" en "electronic payment intermediary service provider"]
def «電子決済等代行業者» (p : «者») : Prop :=
  p.«第五十二条の六十一の二の登録を受けている» ∧ «電子決済等代行業» p.«営む行為»

instance (p : «者») : Decidable («電子決済等代行業者» p) := by
  unfold «電子決済等代行業者»; infer_instance

end «銀行法»
