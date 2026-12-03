import SFT.Physics.NewSectorBeta
namespace SFT.Physics.HeptaBetaEntryWitnesses
structure Witness where
 name : String
 statement : String
 passed : Bool
def exactSlopeCheck : Bool := match NewSectorBeta.sectorBetaSlope (.integer 7) with
 | .error _=>false
 | .ok q=>q==LeptonIntervals.normalize 6 1 (by decide)
def reconstructionCheck : Bool := match NewSectorPhenotype.phenotype .hepta with
 | .error _=>false
 | .ok row=>LeptonIntervals.add row.coupling row.shortfall==NewSectorPhenotype.one
def distinctCheck : Bool := match NewSectorBeta.sectorBetaSlope (.integer 5) with
 | .error _=>false
 | .ok a=>match NewSectorBeta.sectorBetaSlope (.integer 7) with
  | .error _=>false
  | .ok b=>!(a==b)
def witnesses : List Witness := [⟨"exact-slope","The exact unbundled sector-7 slope is 6.",exactSlopeCheck⟩,⟨"reconstruction","Coupling plus shortfall reconstructs the One.",reconstructionCheck⟩,⟨"distinct","The two new-sector slopes remain distinct.",distinctCheck⟩]
theorem exactSlopeCheckPassed : exactSlopeCheck=true := rfl
theorem reconstructionCheckPassed : reconstructionCheck=true := rfl
theorem distinctCheckPassed : distinctCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.HeptaBetaEntryWitnesses
