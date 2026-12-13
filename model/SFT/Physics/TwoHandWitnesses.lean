import SFT.Physics.TwoHandDirac
namespace SFT.Physics.TwoHandWitnesses
open TwoHandDirac
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def same (a b : Rat) : Bool := !a.blt b && !b.blt a
def partsCheck : Bool := match twoHandDiracSquare with
 | .error _ => false
 | .ok x => same x.momentum ⟨3,5,by decide,by decide⟩ && same x.mass ⟨4,5,by decide,by decide⟩
def squareCheck : Bool := match twoHandDiracSquare with
 | .error _ => false
 | .ok x => same x.energySquare ⟨1,1,by decide,by decide⟩
def witnesses : List Witness := [⟨"parts","Motion and substance are exact three-fifths and four-fifths.",partsCheck⟩,⟨"square","Their squares close exactly.",squareCheck⟩]
theorem partsCheckPassed : partsCheck=true := by unfold partsCheck;rw [sourceAssembly];rfl
theorem squareCheckPassed : squareCheck=true := by unfold squareCheck;rw [sourceAssembly];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (partsCheck && squareCheck && true)=true
 rw [partsCheckPassed,squareCheckPassed]
 rfl
end SFT.Physics.TwoHandWitnesses
