import SFT.Physics.HydrogenSpectrum
namespace SFT.Physics.HydrogenSpectrumEntryWitnesses
open HydrogenSpectrum LeptonIntervals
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

def groundCheck : Bool := match hydrogenLevel (.integer 1) with
 | .error _ => false
 | .ok q => q == normalize 1 1 (by decide)
def lymanCheck : Bool := match hydrogenTransition (.integer 2) (.integer 1) with
 | .error _ => false
 | .ok q => q == normalize 3 4 (by decide)
def balmerCheck : Bool := match hydrogenTransition (.integer 3) (.integer 2) with
 | .error _ => false
 | .ok q => q == normalize 5 36 (by decide)
def witnesses : List Witness := [⟨"ground","The first principal support is the One.",groundCheck⟩,⟨"lyman-alpha","The second-to-first gap is three-quarters.",lymanCheck⟩,⟨"balmer-alpha","The third-to-second gap is five-thirty-sixths.",balmerCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.HydrogenSpectrumEntryWitnesses
