import SFT.Physics.ElectroweakMeasuredAnalysis
namespace SFT.Physics.ElectroweakMeasuredWitnesses
open ElectroweakMeasuredAnalysis
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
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

def formalShare : Bool := match exactTerminalWitness with | .error _ => false | .ok b => b
def formalComplement : Bool := match ElectroweakTerminalRatio.completeShare with | .error _ => false | .ok q => q.numerator == q.denominator
def witnesses : List Witness := [⟨"exact-terminal-share","The terminal on-shell carrier is an exact proper Fold fraction.",formalShare⟩,⟨"exact-complement","The terminal sine and cosine squared carriers partition the One exactly.",formalComplement⟩]
theorem formalSharePassed : formalShare=true := rfl
theorem formalComplementPassed : formalComplement=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.ElectroweakMeasuredWitnesses
