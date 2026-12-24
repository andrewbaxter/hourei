import Horei
import Law.L323AC0000000120.Organs

/-!
# 金融庁設置法 — 証券取引等監視委員会（第八条）

第八条（証券取引等監視委員会）を符号化する。内閣府設置法 第四十四条第二項第二号が総合事務局の事務の指揮監督をする者として
名指す証券取引等監視委員会は、本条第一項の「証券取引等監視委員会（以下「委員会」という。）」を
`«国家行政組織法».«行政機関»` の定数で表したものである。

* 委員会の処理する事項は、金融商品取引法その他同項に列挙する法律の規定によりその権限に属させられた事項である。
  それらの法律は本法典にないので、その事項がそれに当たるかは外部の事実として問う。
-/

open Horei

namespace «金融庁設置法»

instrument "410AC1000000130" "410AC1000000130_20260723_508AC0000000064" "法律" "金融庁設置法"

/-! ## 第八条（証券取引等監視委員会） -/

/-- 第八条第一項: 証券取引等監視委員会（委員会）。 -/
@[provision "8/1", term "証券取引等監視委員会（以下「委員会」という" en "Securities and Exchange Surveillance Commission (hereinafter the Commission)"]
def «証券取引等監視委員会» : Ref «国家行政組織法».«行政機関» := named% "証券取引等監視委員会"

/-- 第八条第一項: 事項（委員会が処理するかを問う一の事項）。 -/
@[provision "8/1", term "事項" context "属させられた事項を" en "matter", entity]
structure «第八条_事項» where
  deriving Repr, DecidableEq

/-- 第八条の判断に必要な、事項に関する事実。 -/
@[provision "8", situation]
structure «第八条の事実» where
  /-- 第一項: その事項が、委員会の処理する事項、すなわち金融商品取引法その他同項に掲げる法律の規定により委員会の権限に
  属させられた事項であるか（それらの法律は未符号化なので、外部の事実として問う。）。 -/
  «第八条_委員会が処理する事項である» : Ref «第八条_事項» → Bool
attribute [provision "8/1", term "証券取引等監視委員会（以下「委員会」という。）は、金融商品取引法、投資信託及び投資法人に関する法律（昭和二十六年法律第百九十八号）、不当景品類及び不当表示防止法（昭和三十七年法律第百三十四号）、預金保険法、資産の流動化に関する法律、金融サービスの提供及び利用環境の整備等に関する法律、社債、株式等の振替に関する法律（平成十三年法律第七十五号）、個人情報の保護に関する法律（平成十五年法律第五十七号）及び犯罪による収益の移転防止に関する法律（平成十九年法律第二十二号）の規定によりその権限に属させられた事項を処理する" en "the Securities and Exchange Surveillance Commission (the Commission) handles the matters placed under its authority by the provisions of the Financial Instruments and Exchange Act, the Act on Investment Trusts and Investment Corporations, the Act against Unjustifiable Premiums and Misleading Representations, the Deposit Insurance Act, the Act on Securitization of Assets, the Act on the Provision of Financial Services, the Act on Book-Entry Transfer of Bonds and Shares, the Act on the Protection of Personal Information and the Act on Prevention of Transfer of Criminal Proceeds" status "external"] «金融庁設置法».«第八条の事実».«第八条_委員会が処理する事項である»

end «金融庁設置法»
