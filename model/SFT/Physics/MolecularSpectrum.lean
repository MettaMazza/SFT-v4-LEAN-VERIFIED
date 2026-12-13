import SFT.Physics.CubicAtomicSupport
namespace SFT.Physics.MolecularSpectrum
open LeptonIntervals VacuumLedgerProofs
set_option genInjectivity false in
structure Hierarchy where
 electronic : Rat
 molecularRotationVibration : Rat
 twoMolecularQuanta : Rat

theorem Hierarchy.mk.inj {x0 x1 x2 y0 y1 y2} (h : Hierarchy.mk x0 x1 x2 = Hierarchy.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Hierarchy.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Hierarchy.mk x0 x1 x2 = Hierarchy.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Hierarchy.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def molecularSpectrumHierarchy : Except String Hierarchy := do
 let binary ← AlphaCovers.binaryCount
 let electronic ← LeptonRatios.divide (wholeRatio 1) (wholeRatio binary)
 let molecular ← LeptonRatios.divide (wholeRatio 1) (wholeRatio (binary^binary))
 pure ⟨electronic,molecular,multiply (wholeRatio binary) molecular⟩
def originalHierarchy : Hierarchy := ⟨normalize 1 2 (by decide),normalize 1 4 (by decide),normalize 1 2 (by decide)⟩
theorem completeSourceRecord : molecularSpectrumHierarchy=.ok originalHierarchy := rfl
theorem completeRecomposition : add originalHierarchy.molecularRotationVibration originalHierarchy.molecularRotationVibration=originalHierarchy.electronic := rfl
theorem strictSpectralOrder : originalHierarchy.molecularRotationVibration.blt originalHierarchy.electronic=true := rfl
end SFT.Physics.MolecularSpectrum
