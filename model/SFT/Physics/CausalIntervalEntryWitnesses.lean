import SFT.Physics.CausalInterval
namespace SFT.Physics.CausalIntervalEntryWitnesses
open CausalInterval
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
def massiveCheck : Bool := match intervalWitness with
 | .error _ => false
 | .ok x => (match x.intervalSquare with | none => false | some q => same q ⟨16,25,by decide,by decide⟩) && same x.properTime ⟨4,5,by decide,by decide⟩
def boundaryCheck : Bool := match exactInterval ⟨1,1,by decide,by decide⟩ ⟨1,1,by decide,by decide⟩ with
 | .error _ => false
 | .ok x => x.intervalSquare.isNone
def witnesses : List Witness := [⟨"massive","The generated causal triple closes.",massiveCheck⟩,⟨"boundary","Equal claims produce structural absence, not numerical zero.",boundaryCheck⟩]
theorem massiveCheckPassed : massiveCheck=true := by unfold massiveCheck;rw [originalMassiveRecord];rfl
theorem boundaryCheckPassed : boundaryCheck=true := by unfold boundaryCheck;rw [originalBoundary];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (massiveCheck && boundaryCheck && true)=true
 rw [massiveCheckPassed,boundaryCheckPassed]
 rfl
end SFT.Physics.CausalIntervalEntryWitnesses
