import SFT.Biology.BoundedEcosystemOrbit
namespace SFT.Biology.BoundedEcosystemOrbitEntryWitnesses
open BoundedEcosystemOrbit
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

def orbitCheck : Bool := match completeOrbit with
 | .error _ => false
 | .ok trace => trace.map (fun p => (p.numerator,p.denominator)) == [(3,5),(1,5),(2,5),(4,5),(3,5)]
def boundedCheck : Bool := match completeOrbit with
 | .error _ => false
 | .ok trace => trace.all (fun p => 1≤p.numerator && p.numerator≤p.denominator)
def witnesses : List Witness := [⟨"orbit","The complete orbit is reconstructed exactly.",orbitCheck⟩,⟨"bounded","Every orbit state is a positive part of One.",boundedCheck⟩]
theorem orbitCheckPassed : orbitCheck=true := rfl
theorem boundedCheckPassed : boundedCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.BoundedEcosystemOrbitEntryWitnesses
