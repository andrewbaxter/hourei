import Law.L129AC0000000089.Persons
import Horei.Vectors

/-! # 民法 第二十二条・第二十三条・第三十三条・第三十五条・第三十六条・第八百八十二条（人）のテスト -/

open Horei «民法»

namespace Tests.L129AC0000000089.Persons

/-- «甲»: 日本人（個人）。«乙»: 内国法人。«丙»: 外国法人（認許されていない。）。«丁»: 認許された外国法人。 -/
def «甲» : Ref «人» := ⟨1⟩
def «乙» : Ref «人» := ⟨2⟩
def «丙» : Ref «人» := ⟨3⟩
def «丁» : Ref «人» := ⟨4⟩
def «権利A» : Ref «権利» := ⟨1⟩
def «権利B» : Ref «権利» := ⟨2⟩
def «住所X» : Ref «住所» := ⟨1⟩
def «居所Y» : Ref «住所» := ⟨2⟩

def w : «人の事実» where
  «日本の国籍を有する» := fun _ => true
  «準拠法を定める法律に従いその者の住所地法によるべき» := fun _ => false
  «設立の日» := fun _ => none
  «外国である» := fun _ => false
  «国の行政区画である» := fun _ => false
  «外国会社である» := fun _ => false
  «法律又は条約中に特別の規定がある» := fun _ => false
  «就いている地位» := fun _ _ => []
  «地位を退いた日» := fun _ _ _ => none
  «常務に従事する» := fun _ _ => false
  «職務を行うべき者» := fun _ _ _ => false
  «職務を行うべき者を退いた日» := fun _ _ _ => none
  «外国の団体である» := fun _ => false
  «法人の職員である» := fun _ _ => false
  «職員の職を退いた日» := fun _ _ => none
  «解散した日» := fun _ => none
  «金融機関としての種類» := fun _ => .«いずれでもない»
  «合併により消滅した日» := fun _ => none
  «債務を負う» := fun _ _ => false
  «公的主体としての別» := fun _ => .«その他の者»
  «人としての事実» := fun p =>
    if p = «乙» then ⟨.«内国法人»⟩ else if p = «丙» ∨ p = «丁» then ⟨.«外国法人»⟩ else ⟨.«個人»⟩
  «この状況の人» := [«甲», «乙», «丙», «丁»]
  «生活の本拠» := fun p => if p = «甲» then some «住所X» else none
  «住所が知れない» := fun p => p = «乙»
  «居所» := fun p => if p = «乙» then some «居所Y» else none
  «国内に住所を有する» := fun p => p = «甲» ∨ p = «乙»
  «国内に居所を有する» := fun p => p = «丙»
  «この法律その他の法律の規定により成立した» := fun p => p ≠ «丙»
  «この法律その他の法律の定めるところによる» := fun p => p ≠ «丙»
  «法律又は条約の規定により認許された» := fun p => p = «丁»
  «外国人が享有することのできない» := fun r => r = «権利B»
  «この法律その他の法令の定めるところにより登記をした» := fun p => p = «乙» ∨ p = «丁»
  «死亡した日» := fun p => if p = «甲» then some ⟨2026, 1, 1⟩ else none

example : «個人» (w.«人としての事実» «甲») := by decide
example : «法人» (w.«人としての事実» «乙») := by decide
example : «法人» (w.«人としての事実» «丙») := by decide
example : «外国法人» (w.«人としての事実» «丙») := by decide
example : ¬ «外国法人» (w.«人としての事実» «乙») := by decide
example : ¬ «法人でない社団又は財団» (w.«人としての事実» «甲») := by decide

example : «第二十二条_住所» w «甲» = some «住所X» := by decide
example : «第二十三条第一項_住所» w «乙» = some «居所Y» := by decide
example : «第二十三条第一項_住所» w «甲» = some «住所X» := by decide
example : «第二十三条第二項_日本における住所» w «甲» := by decide
example : «第二十三条第二項_日本における住所» w «丙» := by decide
example : ¬ «第二十三条第二項_日本における住所» w «丁» := by decide

example : «第三十三条第一項_成立しない» w «丙» := by decide
example : ¬ «第三十三条第一項_成立しない» w «乙» := by decide
example : ¬ «第三十三条第一項_成立しない» w «甲» := by decide
example : «第三十三条第二項_法人の設立、組織、運営及び管理» w «乙» := by decide
example : ¬ «第三十三条第二項_法人の設立、組織、運営及び管理» w «丙» := by decide

example : «第三十五条第一項_成立を認許しない» w «丙» := by decide
example : ¬ «第三十五条第一項_成立を認許しない» w «丁» := by decide
example : ¬ «第三十五条第一項_成立を認許しない» w «乙» := by decide
example : «第三十五条第二項_私権» w «丁» «権利A» := by decide
example : ¬ «第三十五条第二項_私権» w «丁» «権利B» := by decide
example : ¬ «第三十五条第二項_私権» w «丙» «権利A» := by decide

example : «第三十六条_登記» w «乙» := by decide
example : «第三十六条_登記» w «甲» := by decide
example : ¬ «第三十六条_登記» w «丙» := by decide

example : «相続の開始» w «甲» := by decide
example : ¬ «相続の開始» w «乙» := by decide

#vector «第二十三条第二項_日本における住所» w «丙»
#vector «第三十三条第一項_成立しない» w «丙»
#vector «第三十五条第一項_成立を認許しない» w «丙»
#vector «第三十五条第二項_私権» w «丁» «権利A»
#vector «第三十六条_登記» w «乙»
#vector «相続の開始» w «甲»

end Tests.L129AC0000000089.Persons
