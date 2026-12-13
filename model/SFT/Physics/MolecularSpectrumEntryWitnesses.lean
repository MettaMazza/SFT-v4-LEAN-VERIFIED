import SFT.Physics.MolecularSpectrum
namespace SFT.Physics.MolecularSpectrumEntryWitnesses
open MolecularSpectrum LeptonIntervals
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

def halfCheck : Bool := originalHierarchy.electronic == normalize 1 2 (by decide)
def quarterCheck : Bool := originalHierarchy.molecularRotationVibration == normalize 1 4 (by decide)
def recomposeCheck : Bool := originalHierarchy.twoMolecularQuanta == normalize 1 2 (by decide)
def witnesses : List Witness := [⟨"electronic-half","Electronic support is the first half-One level.",halfCheck⟩,⟨"molecular-quarter","Molecular rotation/vibration occupies the next quarter level.",quarterCheck⟩,⟨"recomposition","Two molecular quanta recompose the electronic support.",recomposeCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.MolecularSpectrumEntryWitnesses
