import Horei
import Law.L323AC0000000120.Organs

/-!
# 財務省設置法 — 財務大臣: placeholder

財務省設置法 is not encoded yet and has no pinned snapshot. The organ 財務大臣 (the head of the 財務省, named by
銀行法 第五十七条の七 and others) is declared here as a constant of `«国家行政組織法».«行政機関»`. The article
(第二条, 財務省の設置) has not been checked against a snapshot.
-/

open Horei

namespace «財務省設置法»

instrument "411AC0000000095" "" "法律" "財務省設置法"

/-- 財務大臣（財務省の長）。 -/
@[provision "2", term "財務大臣" en "Minister of Finance" status "external"]
def «財務大臣» : Ref «国家行政組織法».«行政機関» := named% "財務大臣"

/-- 北海道財務局長。 -/
@[provision "13", term "北海道財務局長" status "external"]
def «北海道財務局長» : Ref «国家行政組織法».«行政機関» := named% "北海道財務局長"

/-- 東北財務局長。 -/
@[provision "13", term "東北財務局長" status "external"]
def «東北財務局長» : Ref «国家行政組織法».«行政機関» := named% "東北財務局長"

/-- 関東財務局長。 -/
@[provision "13", term "関東財務局長" status "external"]
def «関東財務局長» : Ref «国家行政組織法».«行政機関» := named% "関東財務局長"

/-- 北陸財務局長。 -/
@[provision "13", term "北陸財務局長" status "external"]
def «北陸財務局長» : Ref «国家行政組織法».«行政機関» := named% "北陸財務局長"

/-- 東海財務局長。 -/
@[provision "13", term "東海財務局長" status "external"]
def «東海財務局長» : Ref «国家行政組織法».«行政機関» := named% "東海財務局長"

/-- 近畿財務局長。 -/
@[provision "13", term "近畿財務局長" status "external"]
def «近畿財務局長» : Ref «国家行政組織法».«行政機関» := named% "近畿財務局長"

/-- 中国財務局長。 -/
@[provision "13", term "中国財務局長" status "external"]
def «中国財務局長» : Ref «国家行政組織法».«行政機関» := named% "中国財務局長"

/-- 四国財務局長。 -/
@[provision "13", term "四国財務局長" status "external"]
def «四国財務局長» : Ref «国家行政組織法».«行政機関» := named% "四国財務局長"

/-- 九州財務局長。 -/
@[provision "13", term "九州財務局長" status "external"]
def «九州財務局長» : Ref «国家行政組織法».«行政機関» := named% "九州財務局長"

/-- 福岡財務支局長。 -/
@[provision "13", term "福岡財務支局長" status "external"]
def «福岡財務支局長» : Ref «国家行政組織法».«行政機関» := named% "福岡財務支局長"

/-- 沖縄総合事務局長。 -/
@[provision "13", term "沖縄総合事務局長" status "external"]
def «沖縄総合事務局長» : Ref «国家行政組織法».«行政機関» := named% "沖縄総合事務局長"

/-- 財務局長又は財務支局長（沖縄総合事務局長を含む。）。財務局の管轄区域は財務省設置法・財務省組織規則が定める。 -/
@[provision "13", term "財務局長又は財務支局長" status "external"]
def «財務局長又は財務支局長» (o : Ref «国家行政組織法».«行政機関») : Prop :=
  o ∈ [«北海道財務局長», «東北財務局長», «関東財務局長», «北陸財務局長», «東海財務局長», «近畿財務局長», «中国財務局長», «四国財務局長», «九州財務局長», «福岡財務支局長», «沖縄総合事務局長»]

instance (o : Ref «国家行政組織法».«行政機関») : Decidable («財務局長又は財務支局長» o) := by
  unfold «財務局長又は財務支局長»; infer_instance


end «財務省設置法»
