import SFT.Physics.HeptaPhenotype
namespace SFT.Physics.HeptaPhenotypeEntryWitnesses
structure Witness where
 name : String
 statement : String
 passed : Bool
def countsCheck : Bool := match NewSectorPhenotype.phenotype .hepta with
 | .error _ => false
 | .ok row => row.mediators==48 && row.confinementPairCount==3
def neutralPairsCheck : Bool := match NewSectorPhenotype.phenotype .hepta with
 | .error _ => false
 | .ok row => row.neutralPairs.all (fun q=>q==NewSectorPhenotype.one)
def carrierCheck : Bool := match NewSectorPhenotype.phenotype .hepta with
 | .error _ => false
 | .ok row => row.carrierSpeed==NewSectorPhenotype.one && row.tubeClosesTo==NewSectorPhenotype.one
def neutralFibreCheck : Bool := match NewSectorPhenotype.phenotype .hepta with
 | .error _ => false
 | .ok row => row.neutralCompleteFibre==NewSectorPhenotype.one
def witnesses : List Witness := [⟨"counts","Sector 7 has the exact carrier and antipodal-pair counts.",countsCheck⟩,⟨"neutral-pairs","Every generated antipodal pair closes to the One.",neutralPairsCheck⟩,⟨"carrier","The carrier is One-speed and its half-One tube closes to the One.",carrierCheck⟩,⟨"neutral-fibre","The complete constituent fibre closes to the One.",neutralFibreCheck⟩]
theorem countsCheckPassed : countsCheck=true := rfl
theorem neutralPairsCheckPassed : neutralPairsCheck=true := rfl
theorem carrierCheckPassed : carrierCheck=true := rfl
theorem neutralFibreCheckPassed : neutralFibreCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.HeptaPhenotypeEntryWitnesses
