import SFT.Physics.ElectroweakMixing
namespace SFT.Physics.MixingWitnesses
open ElectroweakMixing SFT.Foundation SFT.Foundation.ExactPartCarrier SFT.Foundation.ExactOperations
set_option maxRecDepth 20000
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


def preimagesCheck : Bool :=
 match halfOnePreimages with
 | .error _ => false
 | .ok parts => (parts.map fun p => (p.numerator,p.denominator)) == [(1,4),(3,4)]

def returnCheck : Bool :=
 match halfOnePreimages with
 | .error _ => false
 | .ok parts => parts.all (fun p => FoldUniformCheck.samePart (foldPart p) HalfOneDerivation.halfOne)

def partitionCheck : Bool :=
 match mixing with
 | .error _ => false
 | .ok result =>
   let sum := FoldDynamics.sumParts result.sinSquared result.cosSquared
   sum.numerator == sum.denominator

theorem preimagesPass : preimagesCheck = true := by unfold preimagesCheck; rw [nativeFibre]; rfl
theorem returnPass : returnCheck = true := by unfold returnCheck; rw [nativeFibre]; rfl
theorem partitionPass : partitionCheck = true := by unfold partitionCheck; rw [nativeMixing]; rfl

def witnesses : List Witness := [⟨"preimages","The complete half-One fibre is one-quarter and three-quarters.",preimagesCheck⟩,⟨"return","Both channel parts Fold to the same balance carrier.",returnCheck⟩,⟨"partition","The two channel parts reassemble the One.",partitionCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
 change (preimagesCheck && (returnCheck && (partitionCheck && true))) = true
 rw [preimagesPass,returnPass,partitionPass]
 rfl
end SFT.Physics.MixingWitnesses
