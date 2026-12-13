import SFT.MathematicsTranslation.CombEnumeration
namespace SFT.MathematicsTranslation.Comb
open CombEnumeration
theorem complementaryWitness :
    selected (words [0,1] 3) 129 = [[0,0,0],[1,1,1]] ∧
    hamming [0,0,0] [1,1,1] = 3 := by decide +kernel
end SFT.MathematicsTranslation.Comb

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration

def oppositeWord (w : List Nat) := w.map (1 - ·)

theorem exactSeparatedWords :
    (words [0,1] 3).all (fun w =>
      ((words [0,1] 3).filter fun v => decide (3 ≤ hamming w v)) == [oppositeWord w]) = true := by
  decide +kernel

theorem forcedPartner (w : List Nat) (hw : w ∈ words [0,1] 3) :
    ((words [0,1] 3).filter fun v => decide (3 ≤ hamming w v)) = [oppositeWord w] := by
  change w ∈ [ [0,0,0], [0,0,1], [0,1,0], [0,1,1], [1,0,0], [1,0,1], [1,1,0], [1,1,1] ] at hw
  cases hw with
  | head => rfl
  | tail _ hw =>
    cases hw with
    | head => rfl
    | tail _ hw =>
      cases hw with
      | head => rfl
      | tail _ hw =>
        cases hw with
        | head => rfl
        | tail _ hw =>
          cases hw with
          | head => rfl
          | tail _ hw =>
            cases hw with
            | head => rfl
            | tail _ hw =>
              cases hw with
              | head => rfl
              | tail _ hw =>
                cases hw with
                | head => rfl
                | tail _ hw =>
                  cases hw


end SFT.MathematicsTranslation.Comb
