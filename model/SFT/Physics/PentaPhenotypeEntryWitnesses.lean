import SFT.Physics.NewSectorPhenotype
namespace SFT.Physics.PentaPhenotypeEntryWitnesses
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

def countsCheck : Bool := match NewSectorPhenotype.phenotype .penta with
 | .error _ => false
 | .ok row => row.mediators==24 && row.confinementPairCount==2
def neutralPairsCheck : Bool := match NewSectorPhenotype.phenotype .penta with
 | .error _ => false
 | .ok row => row.neutralPairs.all (fun q=>q==NewSectorPhenotype.one)
def carrierCheck : Bool := match NewSectorPhenotype.phenotype .penta with
 | .error _ => false
 | .ok row => row.carrierSpeed==NewSectorPhenotype.one && row.tubeClosesTo==NewSectorPhenotype.one
def neutralFibreCheck : Bool := match NewSectorPhenotype.phenotype .penta with
 | .error _ => false
 | .ok row => row.neutralCompleteFibre==NewSectorPhenotype.one
def witnesses : List Witness := [⟨"counts","Sector 5 has the exact carrier and antipodal-pair counts.",countsCheck⟩,⟨"neutral-pairs","Every generated antipodal pair closes to the One.",neutralPairsCheck⟩,⟨"carrier","The carrier is One-speed and its half-One tube closes to the One.",carrierCheck⟩,⟨"neutral-fibre","The complete constituent fibre closes to the One.",neutralFibreCheck⟩]
theorem countsCheckPassed : countsCheck=true := rfl
theorem neutralPairsCheckPassed : neutralPairsCheck=true := rfl
theorem carrierCheckPassed : carrierCheck=true := rfl
theorem neutralFibreCheckPassed : neutralFibreCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.PentaPhenotypeEntryWitnesses
