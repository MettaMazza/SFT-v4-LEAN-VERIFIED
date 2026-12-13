import SFT.Physics.AtomicPostsealMeasurement
namespace SFT.Physics.HydrogenPostsealValidationWitnesses
open AtomicPostsealMeasurement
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

def witnesses : List Witness := [⟨"sealed-lyman-ratio","The sealed first gap remains exactly three-quarters.",lymanRatioCheck⟩,⟨"sealed-balmer-ratio","The sealed second gap remains exactly five-thirty-sixths.",balmerRatioCheck⟩,⟨"lyman-interval","The target-inaccessible exact Lyman prediction lies inside the full NIST interval.",lymanIntervalCheck⟩,⟨"balmer-interval","The target-inaccessible exact Balmer prediction lies inside the full NIST interval.",balmerIntervalCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (lymanRatioCheck && balmerRatioCheck && lymanIntervalCheck && balmerIntervalCheck && true)=true
 rw [lymanRatioCheckPassed,balmerRatioCheckPassed,lymanIntervalCheckPassed,balmerIntervalCheckPassed]
 rfl
end SFT.Physics.HydrogenPostsealValidationWitnesses
