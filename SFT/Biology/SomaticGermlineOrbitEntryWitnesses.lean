import SFT.Biology.SomaticGermlineOrbit
namespace SFT.Biology.SomaticGermlineOrbitEntryWitnesses
open SomaticGermlineOrbit
structure Witness where
 name : String
 statement : String
 passed : Bool
def threeStepCheck : Bool :=
 let result := transient 3 (seed 3 3 (by decide))
 result.1.length==3 && result.2.numerator==1 && result.2.denominator==3
def recurrenceCheck : Bool := match SFT.Physics.FoldFirstReturn.firstReturn (unit 3 (by decide)) with
 | .error _ => false
 | .ok trace => match trace.reverse with
   | [] => false
   | last::_ => last.numerator==1 && last.denominator==3
def witnesses : List Witness := [⟨"three-step","The 1/24 witness reaches 1/3 after exactly three Fold steps.",threeStepCheck⟩,⟨"recurrence","The odd carrier returns exactly.",recurrenceCheck⟩]
theorem threeStepCheckPassed : threeStepCheck=true := rfl
theorem recurrenceCheckPassed : recurrenceCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.SomaticGermlineOrbitEntryWitnesses
