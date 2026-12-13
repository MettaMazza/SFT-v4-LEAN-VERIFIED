import SFT.Computation.StateWords
import SFT.Computation.ProcessFailure
namespace SFT.Computation.ProcessWitnesses
open StateTransition StateWords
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


def traceCheck : Bool := match create ["held","returned"] ["fold"] [("held","fold","returned"),("returned","fold","held")] with
 | .error _ => false
 | .ok system => match run system "held" ["fold","fold"] with
   | .error _ => false
   | .ok trace => decide (trace = ["held","returned","held"])
def wordsCheck : Bool := match generatedWords ["held","returned"] ["place-1","place-2"] with
 | .error _ => false
 | .ok words => decide (words.length = 7)
def rewriteCheck : Bool := match exactRewrite ["held","held"] "place-2" ["place-1","place-2"] "returned" with
 | .error _ => false
 | .ok word => decide (word = ["held","returned"])
def witnesses : List Witness := [
 ⟨"formal_computation-witness-1","formal_computation exact operational witness 1 for SFT-COMP-FORM-OPERATIONAL-PROCESS-001",traceCheck⟩,
 ⟨"formal_computation-witness-2","formal_computation exact operational witness 2 for SFT-COMP-FORM-OPERATIONAL-PROCESS-001",wordsCheck⟩,
 ⟨"formal_computation-witness-3","formal_computation exact operational witness 3 for SFT-COMP-FORM-OPERATIONAL-PROCESS-001",rewriteCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Computation.ProcessWitnesses
